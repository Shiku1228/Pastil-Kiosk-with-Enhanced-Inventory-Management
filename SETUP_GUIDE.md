# Kiosk System Setup Guide
   
This guide will help you set up the Kiosk System on different PCs in your network.

## Prerequisites

1. XAMPP installed on all PCs
2. MySQL server running on the main server PC
3. All PCs connected to the same network

## Server PC Setup (Main Database Server)

1. Install XAMPP on the server PC
2. Start Apache and MySQL services
3. Import the database:
   - Open phpMyAdmin (http://localhost/phpmyadmin)
   - Create a new database named `kiosk_system`
   - Import the `kiosk_system_backup.sql` file

4. Configure the server:
   - Open `API/config.php`
   - Set `DB_HOST` to `localhost`
   - Set `SERVER_IP` to your server's IP address (e.g., `192.168.1.100`)
   - Set `SERVER_PORT` to your Apache port (usually `80`)

5. Share the project folder:
   - Copy the entire project to `C:\xampp\htdocs\puss'n_till_kiosk`
   - Ensure the folder has proper read/write permissions

## Client PC Setup

1. Install XAMPP on each client PC
2. Start Apache service
3. Copy the project files:
   - Copy the entire project to `C:\xampp\htdocs\puss'n_till_kiosk`
   - Ensure the folder has proper read/write permissions

4. Configure the client:
   - Open `API/config.php`
   - Set `DB_HOST` to the server's IP address (e.g., `192.168.1.100`)
   - Set `SERVER_IP` to the server's IP address
   - Set `SERVER_PORT` to the server's Apache port

## Testing the Setup

1. On the server PC:
   - Open http://localhost/puss'n_till_kiosk
   - Verify that you can log in and access all features

2. On client PCs:
   - Open http://localhost/puss'n_till_kiosk
   - Verify that you can log in and access all features
   - Test creating and processing orders

## Troubleshooting

1. Database Connection Issues:
   - Verify MySQL is running on the server
   - Check if the server's IP address is correct
   - Ensure the database user has proper permissions

2. File Access Issues:
   - Check folder permissions
   - Verify the project path is correct
   - Ensure all required files are present

3. Network Issues:
   - Verify all PCs are on the same network
   - Check if the server's firewall allows MySQL connections
   - Test network connectivity between PCs

## Security Notes

1. Change default database credentials
2. Set up proper user permissions
3. Configure firewall rules
4. Use HTTPS in production
5. Regularly backup the database

## Support

If you encounter any issues, please check the error logs in:
- Apache: `C:\xampp\apache\logs\error.log`
- PHP: `C:\xampp\php\logs\php_error.log`
- Application: Check the error logs in the project directory 