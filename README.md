# 🌐 Social App  

A **social networking application** built with **Flutter** (frontend) and **Express.js + MongoDB** (backend).  
Inspired by **Instagram**, the app allows users to share posts, interact with others posts, and manage profiles in a **secure and engaging environment**.  

<p align="center">
  <img src="https://img.shields.io/badge/Flutter-Frontend-blue?logo=flutter&logoColor=white" />
  <img src="https://img.shields.io/badge/Express.js-Backend-green?logo=express&logoColor=white" />
  <img src="https://img.shields.io/badge/MongoDB-Database-darkgreen?logo=mongodb&logoColor=white" />
  <img src="https://img.shields.io/badge/License-MIT-yellow" />
</p>  

---

## ✨ Features  

- 🔐 **Authentication & Security**  
  - Email + Password authentication  
  - JWT-based secure sessions  
  - Role-based access control  

- 👤 **User Profiles**  
  - Profile picture, bio & birthday  
  - Update & manage profile info  

- 📸 **Social Interactions**  
  - Create posts with images + captions  
  - Like & comment on posts  
  - Follow / unfollow other users  
  - Search for users  

- 🎨 **UI & UX**  
  - **Dark & Light themes** supported  

---

## 🏗️ Tech Stack  

### **Frontend (Flutter)**  
- [Flutter](https://flutter.dev/) – UI toolkit  
- [Dio](https://pub.dev/packages/dio) – API client  
- [BLoC](https://bloclibrary.dev/) – State management  
- **Clean Architecture** – Maintainable & testable code  

### **Backend (Express.js + MongoDB)**  
- [Node.js](https://nodejs.org/) + [Express.js](https://expressjs.com/) – REST API backend  
- [MongoDB](https://www.mongodb.com/) + [Mongoose](https://mongoosejs.com/) – NoSQL database  
- [JWT](https://jwt.io/) – Authentication & authorization  
- **MVC pattern** – Organized backend structure  

---

## 🚀 Getting Started  

### 📌 Prerequisites  
- [Flutter SDK](https://docs.flutter.dev/get-started/install)  
- [Node.js](https://nodejs.org/) (>= 18)  
- [MongoDB](https://www.mongodb.com/) instance  

---

### 🔧 Backend Setup  
```bash
# Clone repository
git clone https://github.com/alnoor-majzoob/social.git
cd social-server

# Install dependencies
npm install

# Create .env file
PORT = 8000
MONGO_URL = Your mogodb url
JWT_SECRET = Secret key for json web token

# Start server
npm start
```

---

### 📱 Frontend Setup  
```bash
cd social-app

# Install dependencies
flutter pub get

# Run app
flutter run
```

---

## 🔒 Security  

- All routes secured with **JWT**  
- Role-based access → prevents unauthorized edits/deletions  
- Encrypted user credentials  

---

## 🎨 UI Preview

<p align="center">
  <img src="screenshots/screen1.png" width="200" />
  <img src="screenshots/screen2.png" width="200" />
</p>

<p align="center">
   <img src="screenshots/screen3.png" width="200" />
   <img src="screenshots/screen4.png" width="200" />
   <img src="screenshots/screen5.png" width="200" />
</p>

<p align="center">
  <img src="screenshots/screen6.png" width="200" />
  <img src="screenshots/screen7.png" width="200" />
  <img src="screenshots/screen8.png" width="200" />
</p>

<p align="center">
  <img src="screenshots/screen9.png" width="200" />
  <img src="screenshots/screen10.png" width="200" />
  <img src="screenshots/screen11.png" width="200" />
</p>

<p align="center">
  <img src="screenshots/screen12.png" width="200" />
  <img src="screenshots/screen13.png" width="200" />
  <img src="screenshots/screen14.png" width="200" />
</p>


**🎬 Demo Video:** [Click here to watch](screenshots/demo.mp4)

---

## 🌟 Roadmap  

- [ ] Some enhancements
- [ ] Multi-language support 
- [ ] Real-time chat & messaging  
- [ ] Push notifications  
 

---

## 📜 License  

This project is licensed under the [MIT License](LICENSE)