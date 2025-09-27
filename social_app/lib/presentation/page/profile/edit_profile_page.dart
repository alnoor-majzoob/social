import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:social_app/core/util/pick_image.dart';
import 'package:social_app/presentation/common_widget/loader.dart';
import 'package:social_app/presentation/page/profile/cubit/profile_cubit.dart';
import 'package:social_app/presentation/page/profile/widget/profile_image.dart';

import 'widget/bio_editor.dart';

class EditProfilePage extends StatefulWidget {
  const EditProfilePage({super.key});

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  String? imagePath;
  final TextEditingController bioController = TextEditingController();

  void pickProfileImage() async {
    final pickedImage = await pickImage();
    if (pickedImage != null) {
      setState(() {
        imagePath = pickedImage;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        scrolledUnderElevation: 0,
      ),
      body: BlocConsumer<ProfileCubit, ProfileState>(
        listener: (context, state) {
          if (state is ProfileLoadedState) {
            Navigator.pop(context);
          }
        },
        builder: (context, state) {
          if (state is ProfileLoadingState) {
            return const Loader();
          } else if (state is ProfileLoadedState) {
            return Column(
              children: [
                Center(
                  child: Stack(
                    children: [
                      Hero(
                        tag: 'avatar',
                        child: imagePath != null
                            ? Container(
                                width: 125,
                                height: 125,
                                decoration: const BoxDecoration(
                                  shape: BoxShape.circle,
                                ),
                                clipBehavior: Clip.hardEdge,
                                child: Image.asset(
                                  imagePath!,
                                  fit: BoxFit.cover,
                                ),
                              )
                            : ProfileImage(
                                url: state.profile.image,
                                size: 125,
                              ),
                      ),
                      GestureDetector(
                        onTap: pickProfileImage,
                        child: Container(
                          color: Colors.transparent,
                          width: 120,
                          height: 120,
                          child: Align(
                            alignment: Alignment.bottomRight,
                            child: Icon(
                              Icons.camera_alt_rounded,
                              size: 28,
                              color: Theme.of(context).colorScheme.surfaceTint,
                            ),
                          ),
                        ),
                      )
                    ],
                  ),
                ),
                const SizedBox(
                  height: 25,
                ),
                BioEditor(
                  controller: bioController,
                  initialText: state.profile.bio,
                ),
              ],
            );
          } else {
            return const SizedBox();
          }
        },
      ),
      floatingActionButton: FloatingActionButton(
        heroTag: 'save',
        onPressed: saveProfile,
        child: const Icon(CupertinoIcons.pencil),
      ),
    );
  }

  void saveProfile() {
    final bio = bioController.text;
    context.read<ProfileCubit>().updateProfile(
        imagePath: imagePath, bio: bio.trim().isEmpty ? null : bio);
  }
}
