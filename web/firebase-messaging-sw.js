importScripts("https://www.gstatic.com/firebasejs/10.7.0/firebase-app-compat.js");
importScripts("https://www.gstatic.com/firebasejs/10.7.0/firebase-messaging-compat.js");

firebase.initializeApp({
  apiKey: "AIzaSyCvw7tqLYoqFrJ6fBIntTkI9YmRu1B7sdo",
  authDomain: "project-1-793d5.firebaseapp.com",
  projectId: "project-1-793d5",
  storageBucket: "project-1-793d5.appspot.com",
  messagingSenderId: "1095887620882",
  appId: "1:1095887620882:web:e945fb229be4c38e9f41cb"
});
const messaging = firebase.messaging();

messaging.onBackgroundMessage((payload) => {
    console.log("[firebase-messaging-sw.js] Received background message ", payload);
    const notificationTitle = payload.notification.title;
    const notificationOptions = {
        body: payload.notification.body,
        icon: "/icons/Icon-192.png"
    };

    return self.registration.showNotification(notificationTitle, notificationOptions);
});
