PRAGMA foreign_keys=OFF;
BEGIN TRANSACTION;
CREATE TABLE users (
                id            INTEGER PRIMARY KEY AUTOINCREMENT,
                name          TEXT NOT NULL,
                email         TEXT NOT NULL UNIQUE,
                password_hash TEXT NOT NULL,
                created_at    TEXT DEFAULT (datetime('now'))
            );
INSERT INTO users VALUES(1,'Demo User','demo@spendly.com','scrypt:32768:8:1$m7LjRbBHAPokWnOE$681ce587fdb6edc1d8c105ac36a1809f8808d5fe3bc1620a73b01a2db9ca0a156ef7e3f19d46fead12a7333673a44f18f9d54fe1b08cef7afbba3faec3ba8b4a','2026-12-15 17:47:17');
CREATE TABLE expenses (
                id          INTEGER PRIMARY KEY AUTOINCREMENT,
                user_id     INTEGER NOT NULL REFERENCES users(id),
                amount      REAL NOT NULL,
                category    TEXT NOT NULL,
                date        TEXT NOT NULL,
                description TEXT,
                created_at  TEXT DEFAULT (datetime('now'))
            );
INSERT INTO expenses VALUES(1,1,1450.0,'Food','2026-12-01','Groceries','2026-12-15 17:47:17');
INSERT INTO expenses VALUES(2,1,320.0,'Food','2026-12-12','Lunch with friends','2026-12-15 17:47:17');
INSERT INTO expenses VALUES(3,1,500.0,'Transport','2026-12-06','Metro card recharge','2026-12-15 17:47:17');
INSERT INTO expenses VALUES(4,1,2100.0,'Bills','2026-12-03','Electricity bill','2026-12-15 17:47:17');
INSERT INTO expenses VALUES(5,1,350.0,'Health','2026-12-09','Pharmacy','2026-12-15 17:47:17');
INSERT INTO expenses VALUES(6,1,899.0,'Entertainment','2026-12-15','Movie tickets','2026-12-15 17:47:17');
INSERT INTO expenses VALUES(7,1,2500.0,'Shopping','2026-12-18','Clothing','2026-12-15 17:47:17');
INSERT INTO expenses VALUES(8,1,180.0,'Other','2026-12-21','Miscellaneous','2026-12-15 17:47:17');
INSERT INTO sqlite_sequence VALUES('users',1);
INSERT INTO sqlite_sequence VALUES('expenses',8);
COMMIT;
