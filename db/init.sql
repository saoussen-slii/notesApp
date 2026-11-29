-- Exécuté automatiquement par MySQL au PREMIER démarrage (volume vide).
-- Pour repartir de zéro : npm run docker:reset
-- Pour migrer vos données locales : mysqldump -u root notes_app > db/init.sql

CREATE TABLE IF NOT EXISTS notes (
  id INT AUTO_INCREMENT PRIMARY KEY,
  content TEXT NOT NULL,
  important BOOLEAN NOT NULL DEFAULT FALSE,
  completed BOOLEAN NOT NULL DEFAULT FALSE,
  category ENUM('PERSONAL', 'SCHOOL', 'WORK') NOT NULL,
  user_id INT NOT NULL
);

INSERT INTO notes (content, important, category, user_id)
VALUES ('Bienvenue dans Notes (Docker)', TRUE, 'SCHOOL', 1);
