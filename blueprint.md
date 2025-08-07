# Project Blueprint: Skill & Performance Test

## Overview

This project is a Skill & Performance Test that involves developing two interconnected applications:

1.  **Web Application (Laravel):** An admin panel for managing products and customers.
2.  **Mobile Application (Flutter):** A customer-facing app for browsing products, managing a cart, and handling customer accounts.

The system aims to demonstrate proficiency in full-stack development with PHP/Laravel for the backend and Flutter for the mobile frontend, including database integration with MySQL and responsive UI design using Bootstrap 5.

## Implemented Features (Flutter Customer App)

*(As development progresses, this section will be updated to reflect completed features.)*

*   Basic Flutter project structure initialized.
*   Placeholder UI elements for initial screen layouts (Registration, Login, Home).

## Plan for Current Development (Flutter Customer App)

The current development focus is on building the core functionalities of the Flutter customer mobile application. The plan includes the following steps:

1.  **Project Setup and Dependencies:**
    *   Verify Flutter project setup.
    *   Add necessary dependencies for UI (e.g., `cupertino_icons`), state management (e.g., `provider`), and potential API interaction (e.g., `http` or `dio`).
2.  **Customer Registration Screen:**
    *   Design and implement the UI for the registration form (fname, lname, email, contact, password).
    *   Implement client-side form validation.
    *   Prepare integration points for backend API calls (actual API integration will occur later).
3.  **Customer Login Screen:**
    *   Design and implement the UI for the login form (email, password).
    *   Implement client-side form validation.
    *   Prepare integration points for backend API calls.
4.  **Home Page - Product Viewing:**
    *   Design the UI to display a list of products (using ListViews or similar widgets).
    *   Design the UI for individual product items (displaying image, name, quantity, price, description, rating).
    *   Prepare integration points for fetching product data from the backend API.
5.  **Add to Cart Functionality:**
    *   Implement UI elements (e.g., buttons, quantity selectors) to add products to a cart.
    *   Prepare integration points for sending cart updates to the backend API.
6.  **Customer Logout:**
    *   Design and implement the logout functionality, likely through a button or menu item.
    *   Implement the logic to clear user session data locally.
    *   Prepare integration points for backend logout API calls.
7.  **State Management Implementation:**
    *   Integrate a chosen state management solution (e.g., Provider) to manage application state (authentication status, product list, cart state).
8.  **API Integration:**
    *   Integrate the Flutter app with the Laravel backend APIs for registration, login, product listing, adding to cart, and logout once they are available.
9.  **UI Refinement and Responsiveness:**
    *   Refine the UI design to be modern and attractive using Material Design principles.
    *   Ensure the UI is responsive and works well on different device sizes.
10. **Error Handling:**
    *   Implement comprehensive error handling for API calls and form validation.

This blueprint will be updated as development progresses and more features are implemented in both the Flutter and Laravel applications.