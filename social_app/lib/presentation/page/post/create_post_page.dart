import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:social_app/core/util/pick_image.dart';
import 'package:social_app/core/util/show_snackbar.dart';
import 'package:social_app/presentation/page/post/cubit/post_cubit.dart';
import 'package:social_app/presentation/page/post/widget/caption_editor.dart';

class CreatePostPage extends StatefulWidget {
  const CreatePostPage({super.key});

  @override
  State<CreatePostPage> createState() => _CreatePostPageState();
}

class _CreatePostPageState extends State<CreatePostPage> {
  final TextEditingController captionController = TextEditingController();
  String? image;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Create Post'),
        backgroundColor: Colors.transparent,
        scrolledUnderElevation: 0,
      ),
      body: BlocConsumer<PostCubit, PostState>(
          listener: (context, state) {
            if (state is PostCreatedState) {
              Navigator.pop(context);
            }
          },
          // when post is not created successflly the error state will
          // be emitted and post loaded state also will be emitted after it.
          // to make error state remin will ignore build for loaded state.
          buildWhen: (prev, current) => current is! PostLoadedState,
          builder: (context, state) {
            if (state is PostLoadingState) {
              return const Center(
                child: CircularProgressIndicator.adaptive(),
              );
            }

            if (state is PostErrorState) {
              return Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    state.error,
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: Theme.of(context).colorScheme.error,
                        ),
                  ),
                  Center(
                    child: OverflowBar(
                      children: [
                        TextButton(
                          onPressed: savePost,
                          child: const Text('Try again'),
                        ),
                        TextButton(
                          onPressed: createNew,
                          child: const Text('createNew'),
                        ),
                      ],
                    ),
                  )
                ],
              );
            }

            return SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CaptionEditor(
                    controller: captionController,
                  ),
                  const SizedBox(
                    height: 25,
                  ),
                  GestureDetector(
                    onTap: pickPostImage,
                    child: Container(
                      height: MediaQuery.of(context).size.height * 0.4,
                      width: double.infinity,
                      margin: const EdgeInsets.symmetric(horizontal: 25),
                      padding: image == null
                          ? const EdgeInsets.all(25)
                          : EdgeInsets.zero,
                      decoration: BoxDecoration(
                        color:
                            Theme.of(context).colorScheme.surfaceContainerLow,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      clipBehavior: Clip.hardEdge,
                      child: image == null
                          ? Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Select Image',
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleMedium
                                      ?.copyWith(
                                        color: Theme.of(context)
                                            .colorScheme
                                            .onSurface,
                                      ),
                                ),
                                Expanded(
                                  child: Center(
                                    child: Icon(
                                      CupertinoIcons.photo_fill,
                                      size: 55,
                                      color: Theme.of(context)
                                          .colorScheme
                                          .onSurface
                                          .withOpacity(0.7),
                                    ),
                                  ),
                                ),
                              ],
                            )
                          : Image.file(
                              File(image ?? ''),
                              width: double.infinity,
                              height: double.infinity,
                              fit: BoxFit.cover,
                            ),
                    ),
                  ),
                ],
              ),
            );
          }),
      floatingActionButton: FloatingActionButton(
        onPressed: savePost,
        child: const Icon(CupertinoIcons.arrowshape_turn_up_right_fill),
      ),
    );
  }

  savePost() {
    if (captionController.text.trim().isEmpty || image == null) {
      showSnackbar(context, 'Please enter caption and select image!');
    } else {
      context.read<PostCubit>().createPost(captionController.text, image!);
    }
  }

  void pickPostImage() async {
    final pickedImage = await pickImage();

    if (pickedImage != null) {
      setState(() {
        image = pickedImage;
      });
    }
  }

  void createNew() {
    context.read<PostCubit>().createNew();
  }
}
