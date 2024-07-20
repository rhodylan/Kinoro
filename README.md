# Kinoro - Forest of Life

## Overview

Kinoro is a centralized digital platform designed to streamline and enhance tree planting services. The platform aims to eliminate inefficiencies and manual processes typically associated with tree planting orders, fostering a more accessible and transparent ecosystem for organizations and customers alike. Kinoro stands for "Forest of Life" in the Kadazan-Dusun language, symbolizing our mission to promote sustainable environmental practices and restore natural habitats.

## Problem Background

Tree planting initiatives are increasingly recognized as vital for improving ecological environments and human well-being. However, the process of ordering tree planting services can be cumbersome, especially for first-time users. Many organizations rely on manual order processing, leading to inefficiencies and errors. Such challenges are exacerbated when managing large-scale planting programs, where order delays and communication breakdowns are common.

Key issues include:
- Manual order processing via third-party apps like Shopee and Lazada.
- Order status updates and cancellations managed through spreadsheets.
- Limited internet connectivity affecting real-time data access for planting teams.
- Difficulty in notifying customers of order completion and providing certificates and photos.

Without a centralized system, these issues hinder the effectiveness of tree planting programs, causing customer dissatisfaction and endangering unique biodiversity by planting trees in unsuitable locations.

## Project Aim

Kinoro aims to provide a digital platform that centralizes the order process for tree planting services, improving efficiency and customer experience. The platform seeks to:
- Centralize and streamline order management for organizations and customers.
- Provide real-time order tracking and status updates.
- Enable planting teams to access and update order data offline.
- Enhance transparency and customer engagement through feedback and ratings.

## Features

### Customer Features
- **Order Placement**: Customers can easily place orders for tree planting services and receive real-time status updates.
- **Order Tracking**: Track order progress using a unique order ID.
- **Digital Certificates**: Receive digital certificates and photos of planted trees upon order completion.
- **Organization Search**: Search and view details of participating organizations.
- **Feedback and Ratings**: Access feedback and ratings from other customers.

### Organization Features
- **Order Management**: Manage and update order status, assign orders to planting teams, and add new order packages.
- **User Management**: Manage organization and planting team member details.
- **Offline Functionality**: Planting teams can upload tree photos, species, and GPS coordinates offline, with data syncing once connected to the internet.
- **Scalability**: Suitable for any tree planting programs and events.

## Project Objective

The objectives of the Kinoro system are:
1. To analyze and elicit requirements for the developed system.
2. To design and develop a centralized tree planting service system that eliminates manual processes.
3. To thoroughly test and evaluate the system based on requirements to ensure a defect-free experience.

## Project Scope

Kinoro caters to multiple user roles, including customers, admins, organizations, and planting team members, each with specific feature sets:
- **Authentication and Authorization**: Secure registration and access for organizations and planting team members using referral codes.
- **Customer Module**: Allows customers to place orders, fill in billing and certification details, and track orders without needing an account.
- **Order Management Module**: Enables organizations to manage orders, update statuses, and assign tasks to planting teams.
- **User Management Module**: Admins can manage user information related to organizations and planting teams.

## Project Importance

Kinoro addresses significant challenges in the tree planting service industry by:
- Promoting sustainable practices to mitigate climate change impacts.
- Enhancing community participation and awareness in environmental conservation.
- Providing a platform for diverse tree planting programs, from urban forestry to soil erosion prevention.
- Empowering rural communities through training and resources for agroforestry practices.

## Installation

To get started with Kinoro, follow these steps:

1. **Clone the Repository**:
    ```bash
    git clone https://gitlab.com/rhodylan1/kinoro.git
    ```
2. **Install Dependencies (For Front-End React)**:
    ```bash
    cd kinoro\Kinoro\kinoro.client
    npm install
    ```
3. **Run the Application in Program.cs (Kinoro.Server) - This will run both files under Kinoro.sln**:
    ```bash
    cd kinoro\Kinoro\Kinoro.Server\Program.cs
    dotnet run
    ```

## Contributing

We welcome contributions from the community. To contribute, please fork the repository, create a new branch, and submit a pull request.

## Contact

For more information, please contact us at kinoro.edu@gmail.com


