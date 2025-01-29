// import 'package:pusher_client/pusher_client.dart';
//
// class PusherService {
//   late PusherClient pusher;
//   late Channel channel;
//
//   PusherService() {
//     PusherOptions options = PusherOptions(
//       host: '127.0.0.1', // Your WebSocket server IP (localhost for testing)
//       wssPort: 6001,
//       encrypted: false, // Set this to true if using SSL
//     );
//
//     pusher = PusherClient(
//       "local", // PUSHER_APP_KEY, replace with your Pusher app key
//       options,
//       autoConnect: true,
//     );
//
//     connect();
//   }
//
//   // Connect to the WebSocket
//   void connect() {
//     pusher.connect();
//     channel = pusher.subscribe('chatroom'); // Subscribe to the 'chatroom' channel
//
//     // Listen for the 'new-message' event from the server
//     channel.bind('new-message', (event) {
//       print('New message: ${event?.data ??""}');
//       // You can trigger an update to your UI or handle the new message here
//     });
//   }
//
//   // Disconnect from the WebSocket
//   void disconnect() {
//     pusher.unsubscribe('chatroom');
//     pusher.disconnect();
//   }
// }
