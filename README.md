Application Overview

This project is a multi-feature Flutter application designed to showcase a modern approach to mobile and web development. It integrates essential functionalities like secure user authentication, real-time data fetching from public APIs, personalized profile management, and a robust notification system using Firebase services.

User Authentication and Security

The app includes a fully functional authentication system that allows users to register for a new account or sign in to an existing one. By using Firebase Authentication, the app ensures that user credentials are handled securely. The registration process collects the user's name and email, creating a unique profile for them in the system. The login state is tracked throughout the application so that users are automatically directed to the correct screen upon opening the app.

Data Integration and User Directory

A major component of the app is the community directory which pulls information from a public REST API. This feature displays a list of users with their contact details and company information. The networking layer is built to handle various connection states, ensuring that users see a loading indicator while data is being retrieved and helpful messages if there are any network issues.

Profile Customization

Once logged in, every user has access to a personal profile screen. Here, they can see their details and update their profile picture. The app is specifically optimized for both mobile and web platforms. On mobile devices, it allows picking images from the camera or gallery, while on the web, it processes image data directly in memory to ensure that updates are visible instantly across the entire application without any technical errors.

Firebase Cloud Messaging and Notifications

To keep users engaged, the app is equipped with push notification capabilities through Firebase Cloud Messaging. The system is designed to handle notifications in different ways depending on how the user is interacting with the app. If the app is currently open, a notification will appear as a professional dialog box. If the app is running in the background or closed, a standard system notification will be delivered to the device or browser tray.

Project Architecture

The code is organized with a focus on maintainability and clarity. It follows a structured approach where the logic for networking, authentication, and UI screens is kept separate. This makes the project easy to understand and extend. To run the app, you simply need to fetch the project dependencies and have a basic Firebase configuration ready for your preferred platform.
