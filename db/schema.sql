CREATE EXTENSION IF NOT EXISTS btree_gist;

CREATE TABLE customer (
    customer_id bigint GENERATED ALWAYS AS IDENTITY CONSTRAINT pk_customer PRIMARY KEY,
    email text NOT NULL,
    first_name text NOT NULL,
    last_name text NOT NULL,
    country_code char(2) NOT NULL,
    registered_at timestamptz NOT NULL DEFAULT now(),
    is_active boolean NOT NULL DEFAULT true,
    CONSTRAINT uq_customers_email UNIQUE (email),
    CONSTRAINT ck_customers_email CHECK (email ~* '^[A-Z0-9._%+-]+@[A-Z0-9.-]+\.[A-Z]{2,}$'),
    CONSTRAINT ck_customers_country CHECK (country_code ~ '^[A-Z]{2}$'),
    CONSTRAINT ck_customers_name CHECK (length(trim(first_name)) > 0 AND length(trim(last_name)) > 0)
);

CREATE TABLE product (
    product_id bigint GENERATED ALWAYS AS IDENTITY CONSTRAINT pk_product PRIMARY KEY,
    sku varchar(24) NOT NULL,
    product_type varchar(8) NOT NULL,
    title varchar(200) NOT NULL,
    release_date date NOT NULL,
    age_rating varchar(8) NOT NULL,
    price numeric(10,2) NOT NULL,
    description text NOT NULL,
    is_active boolean NOT NULL DEFAULT true,
    CONSTRAINT uq_products_sku UNIQUE (sku),
    CONSTRAINT ck_products_type CHECK (product_type IN ('film','game')),
    CONSTRAINT ck_products_rating CHECK (age_rating IN ('G','PG','PG-13','R','E','E10+','T','M','AO')),
    CONSTRAINT ck_products_price CHECK (price >= 0),
    CONSTRAINT ck_products_title CHECK (length(trim(title)) > 0)
);

CREATE TABLE genre (
    genre_id bigint GENERATED ALWAYS AS IDENTITY CONSTRAINT pk_genre PRIMARY KEY,
    name varchar(50) NOT NULL,
    applies_to varchar(8) NOT NULL,
    CONSTRAINT uq_genres_name_type UNIQUE (name, applies_to),
    CONSTRAINT ck_genres_type CHECK (applies_to IN ('film','game','both'))
);

CREATE TABLE product_genre (
    product_id bigint NOT NULL,
    genre_id bigint NOT NULL,
    CONSTRAINT pk_product_genre PRIMARY KEY (product_id, genre_id),
    CONSTRAINT fk_product_genres_product FOREIGN KEY (product_id) REFERENCES product(product_id) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_product_genres_genre FOREIGN KEY (genre_id) REFERENCES genre(genre_id) ON DELETE RESTRICT ON UPDATE CASCADE
);

CREATE TABLE product_detail (
    product_id bigint CONSTRAINT pk_product_detail PRIMARY KEY,
    director varchar(120),
    duration_minutes smallint,
    studio varchar(120),
    platform varchar(40),
    developer varchar(120),
    CONSTRAINT fk_product_details_product FOREIGN KEY (product_id) REFERENCES product(product_id) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT ck_product_details_type_fields CHECK (
        (director IS NOT NULL AND duration_minutes > 0 AND studio IS NOT NULL AND platform IS NULL AND developer IS NULL)
        OR (director IS NULL AND duration_minutes IS NULL AND studio IS NULL AND platform IS NOT NULL AND developer IS NOT NULL)
    )
);

CREATE TABLE customer_order (
    order_id bigint GENERATED ALWAYS AS IDENTITY CONSTRAINT pk_customer_order PRIMARY KEY,
    customer_id bigint NOT NULL,
    ordered_at timestamptz NOT NULL DEFAULT now(),
    status varchar(12) NOT NULL,
    currency char(3) NOT NULL,
    CONSTRAINT fk_orders_customer FOREIGN KEY (customer_id) REFERENCES customer(customer_id) ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT ck_orders_status CHECK (status IN ('pending','paid','fulfilled','cancelled','refunded')),
    CONSTRAINT ck_orders_currency CHECK (currency ~ '^[A-Z]{3}$')
);

CREATE TABLE order_item (
    order_item_id bigint GENERATED ALWAYS AS IDENTITY CONSTRAINT pk_order_item PRIMARY KEY,
    order_id bigint NOT NULL,
    product_id bigint NOT NULL,
    quantity smallint NOT NULL DEFAULT 1,
    unit_price numeric(10,2) NOT NULL,
    CONSTRAINT fk_order_items_order FOREIGN KEY (order_id) REFERENCES customer_order(order_id) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_order_items_product FOREIGN KEY (product_id) REFERENCES product(product_id) ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT ck_order_items_quantity CHECK (quantity > 0),
    CONSTRAINT ck_order_items_price CHECK (unit_price >= 0),
    CONSTRAINT ex_order_items_one_product_per_order EXCLUDE USING gist (order_id WITH =, product_id WITH =)
);

-- Indexes supporting foreign-key joins, filtering, sorting and catalog search.
CREATE INDEX ix_products_catalog ON product (product_type, is_active, release_date DESC);
CREATE INDEX ix_products_title_lower ON product (lower(title));
CREATE INDEX ix_product_genres_genre ON product_genre (genre_id, product_id);
CREATE INDEX ix_product_details_studio ON product_detail (studio) WHERE studio IS NOT NULL;
CREATE INDEX ix_orders_customer_date ON customer_order (customer_id, ordered_at DESC);
CREATE INDEX ix_orders_status_date ON customer_order (status, ordered_at DESC);
CREATE INDEX ix_order_items_product ON order_item (product_id, order_id);
