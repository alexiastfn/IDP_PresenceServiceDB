CREATE DATABASE presenceservice;

\c presenceservice;

CREATE TABLE status_lookup (
    status_id INT PRIMARY KEY,
    status_description VARCHAR(50) NOT NULL
);

INSERT INTO status_lookup (status_id, status_description) VALUES
(0, 'ONLINE'),
(1, 'OFFLINE'),
(2, 'AWAY'),
(3, 'BUSY'),
(4, 'DO NOT DISTURB');

CREATE TABLE user_status (
    username VARCHAR(255) PRIMARY KEY,
    status_id INT REFERENCES status_lookup(status_id),
    last_changed_timestamp TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

