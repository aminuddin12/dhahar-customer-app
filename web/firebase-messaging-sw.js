importScripts("https://www.gstatic.com/firebasejs/8.10.1/firebase-app.js");
importScripts("https://www.gstatic.com/firebasejs/8.10.1/firebase-messaging.js");

firebase.initializeApp({
    apiKey: 'AIzaSyB4yq-rdrZPjf6-2YhL0tsP53gkP0rD6Gw',
    authDomain: 'dhahar-id.firebaseapp.com',
    projectId: 'dhahar-id',
    storageBucket: 'dhahar-id.firebasestorage.app',
    messagingSenderId: '1063100312311',
    appId: '1:1063100312311:web:225739f04f3cac4506c1f2',
    measurementId: 'G-1M4JERDWCG',
});

const messaging = firebase.messaging();

messaging.setBackgroundMessageHandler(function (payload) {
    const promiseChain = clients
        .matchAll({
            type: "window",
            includeUncontrolled: true
        })
        .then(windowClients => {
            for (let i = 0; i < windowClients.length; i++) {
                const windowClient = windowClients[i];
                windowClient.postMessage(payload);
            }
        })
        .then(() => {
            const title = payload.notification.title;
            const options = {
                body: payload.notification.score
              };
            return registration.showNotification(title, options);
        });
    return promiseChain;
});
self.addEventListener('notificationclick', function (event) {
    console.log('notification received: ', event)
});