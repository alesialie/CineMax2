-- Creazione tabella Utenti
CREATE TABLE IF NOT EXISTS utenti (
                                      id_utente SERIAL PRIMARY KEY,
                                      nome VARCHAR(100) NOT NULL,
    cognome VARCHAR(100) NOT NULL,
    username VARCHAR(100) NOT NULL UNIQUE,
    password_cifrata VARCHAR(64) NOT NULL,
    data_nascita DATE NULL,
    domicilio VARCHAR(200) NOT NULL,
    ruolo VARCHAR(20) NOT NULL CHECK (ruolo IN ('CLIENTE', 'PROIEZIONISTA', 'BIGLIETTAIO'))
    );

-- Inserimento dei 2 Proiezionisti e 5 Bigliettai obbligatori
-- Nota: password cifrate con SHA-256 (compatibili con il metodo cifra() del Lab A):
-- 'proiezionista123' -> 8a5e095a93d4f3f3c7e7c5a18b8d0f2f4b2b9e3f4e0c8b6f7a9d3e2c1b0a9f8e (esempio sotto calcolato su 'password123')
-- SHA-256 di 'password123' = ef92b778bafe771e89245b89ecbc08a44a4e166c06659911881f383d4473e94f

INSERT INTO utenti (nome, cognome, username, password_cifrata, data_nascita, domicilio, ruolo)
VALUES
    -- 2 Proiezionisti
    ('Marco', 'Rossi', 'proiezionista1', 'ef92b778bafe771e89245b89ecbc08a44a4e166c06659911881f383d4473e94f', '1988-05-14', 'Varese', 'PROIEZIONISTA'),
    ('Giulia', 'Bianchi', 'proiezionista2', 'ef92b778bafe771e89245b89ecbc08a44a4e166c06659911881f383d4473e94f', NULL, 'Como', 'PROIEZIONISTA'),

    -- 5 Bigliettai
    ('Luca', 'Verdi', 'bigliettaio1', 'ef92b778bafe771e89245b89ecbc08a44a4e166c06659911881f383d4473e94f', '1995-03-22', 'Varese', 'BIGLIETTAIO'),
    ('Elena', 'Neri', 'bigliettaio2', 'ef92b778bafe771e89245b89ecbc08a44a4e166c06659911881f383d4473e94f', '1999-11-08', 'Varese', 'BIGLIETTAIO'),
    ('Davide', 'Colombo', 'bigliettaio3', 'ef92b778bafe771e89245b89ecbc08a44a4e166c06659911881f383d4473e94f', NULL, 'Como', 'BIGLIETTAIO'),
    ('Sara', 'Ferrari', 'bigliettaio4', 'ef92b778bafe771e89245b89ecbc08a44a4e166c06659911881f383d4473e94f', '1992-07-19', 'Varese', 'BIGLIETTAIO'),
    ('Matteo', 'Conti', 'bigliettaio5', 'ef92b778bafe771e89245b89ecbc08a44a4e166c06659911881f383d4473e94f', '2000-01-30', 'Como', 'BIGLIETTAIO')
    ON CONFLICT (username) DO NOTHING;