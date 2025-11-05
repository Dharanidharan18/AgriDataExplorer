CREATE TABLE crop_stats (
    id INT AUTO_INCREMENT PRIMARY KEY,
    state_name VARCHAR(100),
    dist_name VARCHAR(100),
    year INT,
    crop_name VARCHAR(50),
    area_ha DOUBLE,
    production_tons DOUBLE,
    yield_kg_per_ha DOUBLE
);