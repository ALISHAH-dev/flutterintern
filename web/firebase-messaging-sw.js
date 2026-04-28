importScripts("https://www.gstatic.com/firebasejs/10.7.0/firebase-app-compat.js");
importScripts("https://www.gstatic.com/firebasejs/10.7.0/firebase-messaging-compat.js");

firebase.initializeApp({
  apiKey: "AIzaSyATuMqaZXO0dXyUzUUz5lTKRFtA4U3x6A8",
  authDomain: "flutterintern-59327.firebaseapp.com",
  projectId: "flutterintern-59327",
  storageBucket: "flutterintern-59327.firebasestorage.app",
  messagingSenderId: "622954644971",
  appId: "1:622954644971:web:e9c14b047dd32d62b0c5ae",
});

const messaging = firebase.messaging();

messaging.onBackgroundMessage((payload) => {
  console.log("Received background message: ", payload);
  const notificationTitle = payload.notification.title;
  const notificationOptions = {
    body: payload.notification.body,
    icon: "/favicon.png",
  };

  self.registration.showNotification(notificationTitle, notificationOptions);
});
