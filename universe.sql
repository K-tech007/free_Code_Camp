-- Drop and recreate database
DROP DATABASE IF EXISTS universe;
CREATE DATABASE universe;

\c universe

-- =========================
-- GALAXY TABLE
-- =========================
CREATE TABLE galaxy (
    galaxy_id SERIAL PRIMARY KEY,
    name VARCHAR(100) UNIQUE NOT NULL,
    age_million_years INT NOT NULL,
    diameter_light_years INT NOT NULL,
    galaxy_type VARCHAR(50) NOT NULL,
    has_life BOOLEAN NOT NULL,
    description TEXT,
    distance_from_earth NUMERIC(12,2)
);

INSERT INTO galaxy (name, age_million_years, diameter_light_years, galaxy_type, has_life, description, distance_from_earth) VALUES
('Milky Way', 13600, 100000, 'Spiral', true, 'Our home galaxy', 0),
('Andromeda', 10000, 220000, 'Spiral', false, 'Nearest large galaxy', 2537000),
('Triangulum', 12000, 60000, 'Spiral', false, 'Small spiral galaxy', 3000000),
('Whirlpool', 400, 76000, 'Spiral', false, 'Interacting galaxy', 23000000),
('Sombrero', 9000, 49000, 'Elliptical', false, 'Bright core galaxy', 29000000),
('Messier 87', 13000, 120000, 'Elliptical', false, 'Has supermassive black hole', 53000000);

-- =========================
-- STAR TABLE
-- =========================
CREATE TABLE star (
    star_id SERIAL PRIMARY KEY,
    name VARCHAR(100) UNIQUE NOT NULL,
    galaxy_id INT NOT NULL REFERENCES galaxy(galaxy_id),
    temperature INT NOT NULL,
    mass NUMERIC(10,2) NOT NULL,
    is_spherical BOOLEAN NOT NULL,
    is_visible BOOLEAN NOT NULL,
    description TEXT
);

INSERT INTO star (name, galaxy_id, temperature, mass, is_spherical, is_visible, description) VALUES
('Sun', 1, 5500, 1.00, true, true, 'Our star'),
('Proxima Centauri', 1, 3000, 0.12, true, false, 'Closest star'),
('Sirius', 1, 9900, 2.02, true, true, 'Brightest visible star'),
('Betelgeuse', 1, 3500, 11.60, true, true, 'Red supergiant'),
('Rigel', 2, 12000, 21.00, true, true, 'Blue supergiant'),
('Vega', 3, 9600, 2.10, true, true, 'Bright star in Lyra');

-- =========================
-- PLANET TABLE
-- =========================
CREATE TABLE planet (
    planet_id SERIAL PRIMARY KEY,
    name VARCHAR(100) UNIQUE NOT NULL,
    star_id INT NOT NULL REFERENCES star(star_id),
    radius_km INT NOT NULL,
    mass NUMERIC(12,2) NOT NULL,
    has_life BOOLEAN NOT NULL,
    is_habitable BOOLEAN NOT NULL,
    description TEXT
);

INSERT INTO planet (name, star_id, radius_km, mass, has_life, is_habitable, description) VALUES
('Mercury', 1, 2440, 0.33, false, false, 'Closest planet'),
('Venus', 1, 6052, 4.87, false, false, 'Very hot planet'),
('Earth', 1, 6371, 5.97, true, true, 'Supports life'),
('Mars', 1, 3390, 0.64, false, false, 'Red planet'),
('Jupiter', 1, 69911, 1898.00, false, false, 'Gas giant'),
('Saturn', 1, 58232, 568.00, false, false, 'Has rings'),
('Uranus', 1, 25362, 86.80, false, false, 'Ice giant'),
('Neptune', 1, 24622, 102.00, false, false, 'Farthest planet'),
('Proxima b', 2, 7000, 1.30, false, true, 'Exoplanet'),
('Sirius b1', 3, 5000, 0.98, false, false, 'Orbits Sirius'),
('Rigel b1', 5, 8000, 2.50, false, false, 'Orbits Rigel'),
('Vega b1', 6, 9000, 3.00, false, false, 'Orbits Vega');

-- =========================
-- MOON TABLE
-- =========================
CREATE TABLE moon (
    moon_id SERIAL PRIMARY KEY,
    name VARCHAR(100) UNIQUE NOT NULL,
    planet_id INT NOT NULL REFERENCES planet(planet_id),
    radius_km INT NOT NULL,
    is_spherical BOOLEAN NOT NULL,
    has_water BOOLEAN NOT NULL,
    description TEXT
);

INSERT INTO moon (name, planet_id, radius_km, is_spherical, has_water, description) VALUES
('Moon', 3, 1737, true, true, 'Earth moon'),
('Phobos', 4, 11, false, false, 'Mars moon'),
('Deimos', 4, 6, false, false, 'Mars moon'),
('Io', 5, 1821, true, false, 'Jupiter moon'),
('Europa', 5, 1560, true, true, 'Icy moon'),
('Ganymede', 5, 2634, true, true, 'Largest moon'),
('Callisto', 5, 2410, true, false, 'Cratered moon'),
('Titan', 6, 2575, true, true, 'Saturn moon'),
('Enceladus', 6, 252, true, true, 'Water geysers'),
('Mimas', 6, 198, true, false, 'Small moon'),
('Triton', 8, 1353, true, true, 'Neptune moon'),
('Nereid', 8, 170, false, false, 'Irregular moon'),
('Miranda', 7, 235, true, false, 'Uranus moon'),
('Ariel', 7, 578, true, false, 'Uranus moon'),
('Umbriel', 7, 584, true, false, 'Uranus moon'),
('Titania', 7, 789, true, false, 'Uranus moon'),
('Oberon', 7, 761, true, false, 'Uranus moon'),
('MoonX1', 9, 1000, true, false, 'Exomoon'),
('MoonX2', 10, 1100, true, false, 'Exomoon'),
('MoonX3', 11, 1200, true, false, 'Exomoon');

-- =========================
-- ASTEROID TABLE (5th table requirement)
-- =========================
CREATE TABLE asteroid (
    asteroid_id SERIAL PRIMARY KEY,
    name VARCHAR(100) UNIQUE NOT NULL,
    diameter_km INT NOT NULL,
    is_potentially_hazardous BOOLEAN NOT NULL,
    composition TEXT NOT NULL
);

INSERT INTO asteroid (name, diameter_km, is_potentially_hazardous, composition) VALUES
('Ceres', 946, false, 'Rock and ice'),
('Vesta', 525, false, 'Rocky'),
('Apophis', 370, true, 'Rocky');
