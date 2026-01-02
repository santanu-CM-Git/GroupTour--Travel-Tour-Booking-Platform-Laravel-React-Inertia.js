# Group Tour Application

## Overview

This is a Laravel-based group tour booking application with a React/TypeScript frontend using Inertia.js.

## Technology Stack

### Backend Framework and Core
- Laravel 12.x (PHP 8.2+)
- Laravel Sanctum (API Authentication)
- Laravel Inertia.js (Server-side rendering bridge)
- Ziggy (Route helper for JavaScript)

### Database
- SQLite (Development/Production database)
- Eloquent ORM (Database abstraction layer)

### Authentication and Security
- Laravel Sanctum (Token-based authentication)
- Firebase Authentication (kreait/laravel-firebase)
- Password hashing and encryption

### Payment Processing
- Razorpay SDK (Payment gateway integration)
- Transaction management system
- Support for full and partial payments
- Refund processing

### Real-time Communication
- Agora RTC Token Builder (Video/Audio communication)
- Firebase Cloud Messaging (Push notifications)

### PDF Generation
- Laravel DomPDF (Invoice and document generation)
- Spatie Browsershot (Advanced PDF rendering)

### Frontend Framework
- React 19.x
- TypeScript 5.7
- Inertia.js React adapter
- Vite 6.0 (Build tool and dev server)

### UI Components and Styling
- Tailwind CSS 4.0 (Utility-first CSS framework)
- Radix UI Components (Headless UI primitives)
  - Avatar, Checkbox, Dialog, Dropdown Menu
  - Navigation Menu, Select, Separator, Tooltip
  - Toggle, Toggle Group
- Headless UI React (Accessible UI components)
- Lucide React (Icon library)
- Tailwind CSS Animate (Animation utilities)
- Class Variance Authority (Component variants)
- clsx and tailwind-merge (Conditional class utilities)

### Data Management
- DataTables.net (Advanced table functionality)
- jQuery 3.7 (DOM manipulation)
- XLSX (Excel file import/export)
- Day.js (Date manipulation library)

### Development Tools
- ESLint (Code linting)
- Prettier (Code formatting)
- TypeScript ESLint (TypeScript linting)
- Pest PHP (Testing framework)
- Laravel Pint (Code style fixer)
- Laravel Pail (Log viewer)

### Additional Libraries
- Guzzle HTTP (HTTP client)
- Ramsey UUID (UUID generation)
- SweetAlert2 (Beautiful alert dialogs)
- Concurrently (Run multiple commands simultaneously)

## Project Structure

### Key Directories

- `app/` - Application core files
  - `Http/Controllers/` - API and web controllers
  - `Models/` - Eloquent models
  - `Jobs/` - Queue jobs for notifications and actions
  - `Console/Commands/` - Artisan commands

- `resources/` - Frontend resources
  - `js/` - React/TypeScript components and pages
  - `css/` - Stylesheets

- `routes/` - Application routes
  - `api.php` - API endpoints
  - `web.php` - Web routes
  - `auth.php` - Authentication routes

- `database/` - Database files
  - `migrations/` - Database migrations
  - `seeders/` - Database seeders

## Project Functionality

### User Management
- Customer registration and authentication
- User profile management
- OTP-based verification system
- Account deletion functionality
- Multiple user types (Customer, Agent, Sub-Agent, Admin)
- User notification system

### Agent Management
- Agent registration and profile management
- Sub-agent assignment and management
- Agent-specific package creation
- Agent commission tracking
- Agent notification system
- Agent payment account management

### Package Management
- Package creation with detailed information
  - Package name, description, and location
  - Cover photo and gallery images
  - Seat slots and availability tracking
  - Pricing (adult, children, discounted prices)
  - Date types (fixed date or custom date range)
  - Detailed itinerary with day-wise plans
  - Package inclusions and exclusions
  - Refund policy and conditions
  - Document attachments
- Package status management (active, inactive)
- Location-based package filtering
- Package search and filtering

### Booking System
- Multi-channel booking support
  - App-based bookings
  - Website bookings
  - Offline bookings
  - Other booking sources
- Booking details management
  - Start and end date selection
  - Adult and children count
  - Co-traveller information management
  - Booking status tracking (pending, accepted, cancelled, rejected)
- Booking calculations
  - Base amount calculation
  - Tax calculation (configurable tax rate)
  - Booking fee calculation
  - Coupon discount application
  - Final amount computation
  - Agency received amount tracking
- Booking reminders and notifications
- Booking history and tracking

### Payment Processing
- Razorpay payment gateway integration
- Multiple payment statuses
  - Full payment
  - Partial payment
- Payment transaction tracking
- Order ID and transaction number management
- Payment signature verification
- Transfer ID (TRF ID) management
- Transaction history
- Credit and debit transaction types

### Refund Management
- Refund condition configuration
- Refund amount calculation
- Admin refund amount tracking
- Agent refund amount tracking
- Refund notification system

### Coupon System
- Coupon code creation and management
- Discount calculation
- Coupon validation
- Coupon usage tracking

### Quote Request System
- Request quote functionality
- Quote lead assignment to agents
- Agent quote submission
- Quote notification system
- Quote lead tracking

### Wishlist Functionality
- Add packages to wishlist
- Remove packages from wishlist
- View wishlist items
- Wishlist notifications

### Review and Rating System
- Package reviews and ratings
- Review submission
- Review display and management

### Search and Discovery
- Search history tracking
- Location-based search
- Package filtering and sorting
- Recent view tracking

### Notification System
- Firebase Cloud Messaging integration
- Real-time push notifications
- User notifications
- Agent notifications
- Booking notifications
- Quote notifications
- Refund notifications
- Wishlist notifications
- Queue-based notification processing

### Invoice Generation
- Automated invoice generation
- PDF invoice download
- Invoice viewing
- Invoice URL generation

### Admin Panel
- Admin authentication
- Dashboard and analytics
- User management
- Agent management
- Package management
- Booking management
- Transaction management
- Settings configuration
  - App name and logo
  - Tax configuration
  - Booking fees configuration
  - Meta tags and SEO settings

### Location Management
- Location creation and management
- Location-based package association
- Location filtering

### Data Export
- Excel file export functionality
- Data reporting capabilities

## Installation

1. Install PHP dependencies:
   ```
   composer install
   ```

2. Install Node dependencies:
   ```
   npm install
   ```

3. Configure environment variables in `.env` file

4. Run database migrations:
   ```
   php artisan migrate
   ```

5. Seed database:
   ```
   php artisan db:seed
   ```

6. Build frontend assets:
   ```
   npm run build
   ```

## Development

- Start Laravel development server:
  ```
  php artisan serve
  ```

- Start Vite development server:
  ```
  npm run dev
  ```

## Configuration

Key configuration files:
- `config/app.php` - Application configuration
- `config/database.php` - Database configuration
- `config/firebase-auth.json` - Firebase credentials
- `config/services.php` - Third-party service configurations

