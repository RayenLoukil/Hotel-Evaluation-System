# Hotel Evaluation Web Application

## Description
This project is a dynamic web application that allows users to submit evaluations for hotels based on reception, restaurant, and extra services. Administrators can manage evaluations, prevent duplicates, and view average ratings per hotel.

## Features
- **Add an Evaluation**: Submit ratings for a selected hotel.
- **Form Validation**: Ensure hotel selection, reception and restaurant ratings, and correct Captcha input using JavaScript.
- **Captcha Security**: Prevent automated submissions with a dynamically generated 5-character Captcha.
- **Duplicate Check**: Prevent multiple evaluations for the same hotel on the same day.
- **Evaluation Summary**: Display each hotel's average ratings for all criteria.
- **Dynamic Extra Score**: Sum of selected extra service options automatically recorded.

## Requirements
- Web server (XAMPP / WAMP / LAMP)
- PHP 7+
- MySQL / MariaDB
- Web browser

## Files
- `index.html` : Homepage layout (header, navigation, content area)
- `Evaluation.html` : Evaluation submission form
- `Evaluation.php` : Handles form submission and database insertion
- `Controle.js` : JavaScript functions (`GenererCaptcha`, `Verif`)
- `mesStyles.css` : CSS styling, image transitions, and layout
- `logo.jpg` : Header logo image
- `TestDrive2018.sql` : Initial database structure and data
- `BD<Numero>.sql` : Exported database file

## Screenshots

### Main Interface
![Main Page](images/1.png)

### Evaluation Summary
![Evaluation Summary](images/2.png)

