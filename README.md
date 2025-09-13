 eFacture Maroc - Invoice Management SaaS

A comprehensive, multi-tenant invoice management system built with Laravel, designed specifically for Moroccan businesses. Create, manage, and track invoices with professional templates and integrated payment processing.

![Laravel](https://img.shields.io/badge/Laravel-10.17-red.svg)
![PHP](https://img.shields.io/badge/PHP-8.1+-blue.svg)
![License](https://img.shields.io/badge/License-MIT-green.svg)

 Features

 Multi-Tenant Architecture
- Tenant Isolation: Complete data separation between different businesses
- Custom Branding: Each tenant can customize their company information
- Scalable: Support for unlimited tenants and users

 Invoice Management
- Professional Templates: Multiple invoice templates including Morocco-specific design
- PDF Generation: High-quality PDF invoices with custom styling
- QR Code Integration: Automatic QR code generation for payments
- Multi-Language Support: Arabic, English, French, Spanish, German, Portuguese, Russian, Turkish, Chinese

 Payment Processing
- Multiple Gateways: Stripe, PayPal, Razorpay, Paystack integration
- Payment Tracking: Real-time payment status updates
- Currency Support: Multi-currency invoicing with automatic conversion

 User Management
- Role-Based Access: Super Admin, Admin, and Client roles
- Client Portal: Dedicated client dashboard for invoice viewing
- User Authentication: Secure login with email verification

 Business Intelligence
- Dashboard Analytics: Revenue tracking, invoice statistics
- Reports: Comprehensive financial reports and exports
- Tax Management: VAT and tax calculation support

 Customization
- Invoice Templates: Multiple professional templates
- Company Branding: Logo, colors, and company information
- Settings Management: Comprehensive configuration options

 Quick Start

 Prerequisites
- PHP 8.1 or higher
- Composer
- MySQL 5.7+ or MariaDB 10.2+
- Node.js & NPM
- Web server (Apache/Nginx)

 Installation

1. Clone the repository
   ```bash
   git clone https://github.com/Amine20030/efacture-maroc.git
   cd efacture-maroc
   ```

2. Install PHP dependencies
   ```bash
   composer install
   ```

3. Install Node.js dependencies
   ```bash
   npm install
   ```

4. Environment setup
   ```bash
   cp .env.example .env
   php artisan key:generate
   ```

5. Database configuration
   - Create a MySQL database (e.g., `efacture_maroc`)
   - Update `.env` file with your database credentials:
   ```env
   DB_CONNECTION=mysql
   DB_HOST=127.0.0.1
   DB_PORT=3306
   DB_DATABASE=efacture_maroc
   DB_USERNAME=root
   DB_PASSWORD=
   ```
   Note: For XAMPP, typically username is `root` with no password

6. Run migrations and seeders
   ```bash
   php artisan migrate --seed
   ```

7. Build assets
   ```bash
   npm run production
   ```

8. Start the application
   ```bash
   php artisan serve
   ```

 Configuration

 Payment Gateways
Configure your payment gateways in the admin panel:

- Stripe: Add your Stripe publishable and secret keys
- PayPal: Configure PayPal client ID and secret
- Razorpay: Set up Razorpay key and secret
- Paystack: Configure Paystack public and secret keys

 Multi-Tenancy
The system uses Laravel Tenancy for multi-tenant architecture:
- Each tenant has isolated data
- Custom domains can be configured
- Tenant-specific settings and branding

 Email Configuration
Configure SMTP settings in `.env`:
```env
MAIL_MAILER=smtp
MAIL_HOST=your-smtp-host
MAIL_PORT=587
MAIL_USERNAME=your-email
MAIL_PASSWORD=your-password
MAIL_ENCRYPTION=tls
```

 Usage

 For Super Admins
1. Access the super admin panel
2. Manage tenants and global settings
3. Configure payment gateways
4. Monitor system usage

 For Business Admins
1. Set up company information
2. Create and manage clients
3. Generate invoices and quotes
4. Track payments and reports

 For Clients
1. Access the client portal
2. View invoices and quotes
3. Make payments online
4. Download PDF invoices

 Invoice Templates

The system includes multiple professional invoice templates:

- Morocco Template: Designed specifically for Moroccan businesses
- Istanbul Template: Modern, clean design
- Tokyo Template: Minimalist Japanese-inspired design
- Paris Template: Elegant European style
- Mumbai Template: Professional business template
- Hong Kong Template: Compact, efficient design

 Multi-Language Support

Available languages:
- Arabic (العربية)
- English
- French (Français)
- Spanish (Español)
- German (Deutsch)
- Portuguese (Português)
- Russian (Русский)
- Turkish (Türkçe)
- Chinese (中文)

 Security Features

- CSRF Protection: All forms protected against CSRF attacks
- XSS Prevention: Input sanitization and output escaping
- SQL Injection Protection: Eloquent ORM with parameterized queries
- Authentication: Secure user authentication with Laravel Breeze
- Authorization: Role-based access control
- Data Encryption: Sensitive data encrypted at rest

 API Documentation

The system provides RESTful APIs for:
- Invoice management
- Client management
- Payment processing
- Report generation

API endpoints are available at `/api/v1/`

 Testing

Run the test suite:
```bash
php artisan test
```

 Performance

- Caching: Redis/Memcached support for improved performance
- Database Optimization: Indexed queries and efficient relationships
- Asset Optimization: Minified CSS and JavaScript
- Image Optimization: Compressed images and lazy loading

 Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add some amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

 Support

For support and questions:
- Email: support@efacture-maroc.com
- Phone: +212 XXX XXX XXX
- Website: https://efacture-maroc.com

 Acknowledgments

- Laravel Framework
- Laravel Tenancy
- Livewire
- DomPDF
- All the amazing open-source packages that make this project possible

 Screenshots

 Dashboard
![Dashboard](screenshots/dashboard.png)

 Invoice Creation
![Invoice Creation](screenshots/invoice-creation.png)

 Client Portal
![Client Portal](screenshots/client-portal.png)

---

eFacture Maroc - Simplifying invoice management for Moroccan businesses