
-- PostgreSQL seed file for OGMJ Branding Agency

-- Drop existing tables if they exist
DROP TABLE IF EXISTS users CASCADE;
DROP TABLE IF EXISTS services CASCADE;

-- Users table
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    email VARCHAR(255) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    role VARCHAR(50) NOT NULL DEFAULT 'user',
    created_at TIMESTAMP DEFAULT NOW()
);

-- Services table
CREATE TABLE services (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    price NUMERIC(10,2),
    created_at TIMESTAMP DEFAULT NOW()
);

-- Insert default admin account
INSERT INTO users (email, password, role)
VALUES ('admin@ogmj.com', 'Admin123!', 'admin');

-- Insert sample services
INSERT INTO services (name, description, price) VALUES
('Social Media Boosting', 'Boost engagement and followers across social platforms.', 49.99),
('AI Website Builder', 'Generate a professional website with just a prompt.', 99.99),
('AI Logo Designer', 'Design luxurious logos with simple text prompts.', 39.99),
('Domain Registration', 'Register and manage domains easily.', 14.99),
('Business Registration', 'Register your business in multiple countries.', 199.99);
