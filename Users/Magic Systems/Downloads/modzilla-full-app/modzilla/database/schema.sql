-- MODZILLA Database Schema (PostgreSQL / Supabase)
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

CREATE TABLE users (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(120) UNIQUE NOT NULL,
    country_code VARCHAR(5) NOT NULL DEFAULT 'JO',
    preferred_lang VARCHAR(5) NOT NULL DEFAULT 'ar',
    preferred_currency VARCHAR(5) NOT NULL DEFAULT 'JOD',
    avatar_url TEXT,
    is_verified BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

CREATE TABLE wallets (
    user_id UUID PRIMARY KEY REFERENCES users(id) ON DELETE CASCADE,
    coins_balance INTEGER NOT NULL DEFAULT 0,
    earnings_usd NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

CREATE TABLE cars (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    owner_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    make VARCHAR(60) NOT NULL,
    model VARCHAR(60) NOT NULL,
    year INTEGER NOT NULL,
    nickname VARCHAR(80),
    horsepower INTEGER,
    mods_summary TEXT,
    image_url TEXT,
    is_unique_verified BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

CREATE TABLE events (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    organizer_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    title VARCHAR(150) NOT NULL,
    description TEXT,
    event_type VARCHAR(30) NOT NULL CHECK (event_type IN ('track_race', 'car_meet', 'online_showdown')),
    country_code VARCHAR(5),
    city VARCHAR(80),
    is_online BOOLEAN DEFAULT FALSE,
    entry_fee_usd NUMERIC(10, 2) DEFAULT 0.00,
    prize_pool_usd NUMERIC(10, 2) DEFAULT 0.00,
    starts_at TIMESTAMP WITH TIME ZONE NOT NULL,
    status VARCHAR(20) DEFAULT 'upcoming' CHECK (status IN ('upcoming', 'live', 'completed', 'cancelled')),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

CREATE TABLE event_participants (
    event_id UUID REFERENCES events(id) ON DELETE CASCADE,
    user_id UUID REFERENCES users(id) ON DELETE CASCADE,
    car_id UUID REFERENCES cars(id) ON DELETE SET NULL,
    score INTEGER DEFAULT 0,
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    PRIMARY KEY (event_id, user_id)
);

CREATE TABLE livestreams (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    host_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    event_id UUID REFERENCES events(id) ON DELETE SET NULL,
    title VARCHAR(150) NOT NULL,
    agora_channel VARCHAR(100) UNIQUE NOT NULL,
    is_live BOOLEAN DEFAULT TRUE,
    viewer_count INTEGER DEFAULT 0,
    total_gifts_usd NUMERIC(12, 2) DEFAULT 0.00,
    started_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    ended_at TIMESTAMP WITH TIME ZONE
);

CREATE TABLE gifts_catalog (
    id VARCHAR(40) PRIMARY KEY,
    name_en VARCHAR(60) NOT NULL,
    name_ar VARCHAR(60) NOT NULL,
    coins_cost INTEGER NOT NULL,
    usd_value NUMERIC(8, 2) NOT NULL,
    icon_code VARCHAR(40) NOT NULL
);

INSERT INTO gifts_catalog (id, name_en, name_ar, coins_cost, usd_value, icon_code) VALUES
('turbo_boost', 'Turbo Boost', 'توربو بوست', 50, 0.99, 'bolt'),
('nitro_flame', 'Nitro Flame', 'لهب النيترو', 250, 4.99, 'local_fire_department'),
('gold_rims', 'Gold Forged Rims', 'جنوط ذهبية', 1000, 19.99, 'tire_repair'),
('supercar_trophy', 'Modzilla Trophy', 'كأس مودزيلا', 5000, 99.99, 'emoji_events');

CREATE TABLE gift_transactions (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    stream_id UUID NOT NULL REFERENCES livestreams(id) ON DELETE CASCADE,
    sender_id UUID NOT NULL REFERENCES users(id),
    receiver_id UUID NOT NULL REFERENCES users(id),
    gift_id VARCHAR(40) NOT NULL REFERENCES gifts_catalog(id),
    gross_usd NUMERIC(10, 2) NOT NULL,
    platform_commission_usd NUMERIC(10, 2) NOT NULL,
    creator_net_usd NUMERIC(10, 2) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

CREATE TABLE products (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    source_platform VARCHAR(20) NOT NULL CHECK (source_platform IN ('alibaba', 'aliexpress', 'amazon')),
    source_url TEXT NOT NULL,
    source_sku VARCHAR(100),
    title_en VARCHAR(200) NOT NULL,
    title_ar VARCHAR(200) NOT NULL,
    description_en TEXT,
    description_ar TEXT,
    category VARCHAR(40) NOT NULL CHECK (category IN ('body_kit', 'interior', 'lighting', 'performance', 'spare_parts')),
    compatible_makes TEXT[] DEFAULT '{}',
    cost_price_usd NUMERIC(10, 2) NOT NULL,
    profit_margin NUMERIC(5, 4) NOT NULL DEFAULT 0.2000,
    selling_price_usd NUMERIC(10, 2) GENERATED ALWAYS AS (ROUND(cost_price_usd * (1 + profit_margin), 2)) STORED,
    image_url TEXT,
    ai_match_notes TEXT,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

CREATE TABLE orders (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    buyer_id UUID NOT NULL REFERENCES users(id),
    total_usd NUMERIC(12, 2) NOT NULL,
    currency_code VARCHAR(5) NOT NULL,
    total_local NUMERIC(12, 2) NOT NULL,
    shipping_country VARCHAR(5) NOT NULL,
    shipping_address TEXT NOT NULL,
    status VARCHAR(30) DEFAULT 'pending' CHECK (status IN ('pending', 'paid', 'supplier_ordered', 'shipped', 'delivered')),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

CREATE TABLE order_items (
    order_id UUID REFERENCES orders(id) ON DELETE CASCADE,
    product_id UUID REFERENCES products(id),
    quantity INTEGER NOT NULL DEFAULT 1,
    unit_price_usd NUMERIC(10, 2) NOT NULL,
    PRIMARY KEY (order_id, product_id)
);
