-- 1. Create the Debezium replication user
CREATE ROLE debezium
    WITH LOGIN
    REPLICATION
    PASSWORD 'dbz';

-- 2. Allow Debezium to connect to the database
GRANT CONNECT ON DATABASE inventory TO debezium;

-- 3. Create a sample products table
CREATE TABLE products (
                          id BIGSERIAL PRIMARY KEY,
                          name VARCHAR(150) NOT NULL,
                          description TEXT,
                          price NUMERIC(10, 2) NOT NULL,
                          quantity INTEGER NOT NULL DEFAULT 0,
                          updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- 4. Grant Debezium permission to read the table
GRANT USAGE ON SCHEMA public TO debezium;
GRANT SELECT ON TABLE products TO debezium;
GRANT USAGE, SELECT ON SEQUENCE products_id_seq TO debezium;

-- 5. Create a PostgreSQL publication for CDC
CREATE PUBLICATION debezium_inventory_publication
    FOR TABLE products;

-- 6. Insert sample data
INSERT INTO products (name, description, price, quantity)
VALUES
    ('Laptop', 'Dell business laptop', 899.99, 10),
    ('Keyboard', 'Mechanical keyboard', 59.99, 25),
    ('Mouse', 'Wireless mouse', 29.99, 40);
