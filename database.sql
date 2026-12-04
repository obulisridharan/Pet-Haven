CREATE DATABASE IF NOT EXISTS pet_adoption
  CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE pet_adoption;

CREATE TABLE IF NOT EXISTS users (
  id BIGINT PRIMARY KEY AUTO_INCREMENT,
  full_name VARCHAR(100) NOT NULL,
  email VARCHAR(160) NOT NULL UNIQUE,
  password_hash VARCHAR(100) NOT NULL,
  role ENUM('USER','ADMIN') NOT NULL DEFAULT 'USER',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS pets (
  id BIGINT PRIMARY KEY AUTO_INCREMENT,
  name VARCHAR(80) NOT NULL,
  species VARCHAR(40) NOT NULL,
  breed VARCHAR(80),
  age_years INT NOT NULL DEFAULT 0,
  description VARCHAR(1000),
  image_url VARCHAR(500),
  available BOOLEAN NOT NULL DEFAULT TRUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS adoption_requests (
  id BIGINT PRIMARY KEY AUTO_INCREMENT,
  user_id BIGINT NOT NULL,
  pet_id BIGINT NOT NULL,
  phone VARCHAR(30) NOT NULL,
  address VARCHAR(500) NOT NULL,
  reason VARCHAR(1000) NOT NULL,
  status ENUM('PENDING','APPROVED','REJECTED') NOT NULL DEFAULT 'PENDING',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_request_user FOREIGN KEY (user_id) REFERENCES users(id),
  CONSTRAINT fk_request_pet FOREIGN KEY (pet_id) REFERENCES pets(id)
);

INSERT INTO pets (name, species, breed, age_years, description, image_url)
SELECT 'Milo', 'Dog', 'Indie', 2, 'Friendly and energetic; looking for a caring home.',
       'https://images.unsplash.com/photo-1552053831-71594a27632d?w=700'
WHERE NOT EXISTS (SELECT 1 FROM pets WHERE name='Milo');

INSERT INTO pets (name, species, breed, age_years, description, image_url)
SELECT 'Luna', 'Cat', 'Domestic Shorthair', 1, 'Calm, curious, and comfortable indoors.',
       'https://images.unsplash.com/photo-1514888286974-6c03e2ca1dba?w=700'
WHERE NOT EXISTS (SELECT 1 FROM pets WHERE name='Luna');

INSERT INTO pets (name, species, breed, age_years, description, image_url)
SELECT 'Kiwi', 'Bird', 'Budgerigar', 1, 'A cheerful little bird; adoption requires a safe enclosure.',
       'https://images.unsplash.com/photo-1552728089-57bdde30beb3?w=700'
WHERE NOT EXISTS (SELECT 1 FROM pets WHERE name='Kiwi');

-- Create an administrator through the application's registration flow, then update its role:
-- UPDATE users SET role='ADMIN' WHERE email='your-admin-email@example.com';
