CREATE TABLE IF NOT EXISTS orders (
    id SERIAL PRIMARY KEY,
    email VARCHAR(255) NOT NULL,
    alt_email VARCHAR(255),
    phone VARCHAR(50) NOT NULL,
    product VARCHAR(255) DEFAULT 'اشتراك يوتيوب بريميوم شهر | على ايميلك',
    created_at TIMESTAMP DEFAULT NOW()
);
