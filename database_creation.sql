-- СОЗДАНИЕ ТАБЛИЦ 

-- 1. Таблица организаций 
CREATE TABLE organizations (
    organization_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    country_code CHAR(2) NOT NULL,
    founded_date DATE NOT NULL,
    total_price_money NUMERIC(14,2) DEFAULT 0
);

-- 2. Таблица тренеров
CREATE TABLE coaches (
    coach_id SERIAL PRIMARY KEY,
    nickname VARCHAR(50) NOT NULL,
    full_name VARCHAR(100) NOT NULL,
    country_code CHAR(2) NOT NULL,
    coaching_style VARCHAR(50) NOT NULL
);

-- 3. Таблица команд 
CREATE TABLE teams (
    team_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    organization_id INTEGER REFERENCES organizations(organization_id),
    game_id INTEGER NOT NULL,
    coach_id INTEGER REFERENCES coaches(coach_id),
    founded_date DATE NOT NULL
);

-- 4. Таблица игроков 
CREATE TABLE players (
    player_id SERIAL PRIMARY KEY,
    nickname VARCHAR(50) NOT NULL,
    full_name VARCHAR(100) NOT NULL,
    country_code CHAR(2) NOT NULL,
    birth_date DATE NOT NULL,
    main_role VARCHAR(30) NOT NULL,
    team_id INTEGER REFERENCES teams(team_id)
);

-- 5. Таблица турниров 
CREATE TABLE tournaments (
    tournament_id SERIAL PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    game_id INTEGER NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    prize_pool NUMERIC(12,2) NOT NULL,
    location VARCHAR(100) NOT NULL
);

-- 6. Таблица стадий турнира 
CREATE TABLE stages (
    stage_id SERIAL PRIMARY KEY,
    tournament_id INTEGER REFERENCES tournaments(tournament_id),
    stage_name VARCHAR(50) NOT NULL,
    stage_order INTEGER NOT NULL,
    format VARCHAR(20) NOT NULL
);

-- 7. Таблица матчей 
CREATE TABLE matches (
    match_id SERIAL PRIMARY KEY,
    stage_id INTEGER REFERENCES stages(stage_id),
    team1_id INTEGER REFERENCES teams(team_id),
    team2_id INTEGER REFERENCES teams(team_id),
    match_date TIMESTAMP NOT NULL,
    winner_id INTEGER REFERENCES teams(team_id),
    score_team1 INTEGER NOT NULL DEFAULT 0,
    score_team2 INTEGER NOT NULL DEFAULT 0,
    duration INTEGER NOT NULL -- в минутах
);

-- 8. Таблица участия в турнирах 
CREATE TABLE tournament_participation (
    participation_id SERIAL PRIMARY KEY,
    tournament_id INTEGER REFERENCES tournaments(tournament_id),
    team_id INTEGER REFERENCES teams(team_id),
    placement INTEGER NOT NULL,
    prize_money NUMERIC(12,2) DEFAULT 0
);

-- 9. Таблица статистики игроков 
CREATE TABLE player_stats (
    stat_id SERIAL PRIMARY KEY,
    match_id INTEGER REFERENCES matches(match_id),
    player_id INTEGER REFERENCES players(player_id),
    team_id INTEGER REFERENCES teams(team_id),
    kills INTEGER NOT NULL DEFAULT 0,
    deaths INTEGER NOT NULL DEFAULT 0,
    assists INTEGER NOT NULL DEFAULT 0,
    damage INTEGER NOT NULL DEFAULT 0,
    headshots INTEGER NOT NULL DEFAULT 0,
    rating NUMERIC(4,2) NOT NULL DEFAULT 0.00,
    mvp BOOLEAN NOT NULL DEFAULT FALSE
);

-- ЗАПОЛНЕНИЕ ТАБЛИЦ ДАННЫМИ

-- 1. Заполняем таблицу организаций
INSERT INTO organizations (name, country_code, founded_date, total_price_money) VALUES
('Natus Vincere', 'UA', '2009-12-17', 10000000.00),
('Team Liquid', 'NL', '2000-01-01', 15000000.00),
('Fnatic', 'GB', '2004-07-23', 12000000.00),
('Virtus.pro', 'RU', '2003-11-01', 8000000.00),
('Astralis', 'DK', '2016-01-18', 9000000.00),
('G2 Esports', 'DE', '2013-11-15', 11000000.00),
('Cloud9', 'US', '2013-01-01', 13000000.00),
('Team Secret', 'GB', '2014-08-27', 7000000.00),
('Evil Geniuses', 'US', '1999-01-01', 14000000.00),
('OG', 'GB', '2015-08-15', 8500000.00);

-- 2. Заполняем таблицу тренеров
INSERT INTO coaches (nickname, full_name, country_code, coaching_style) VALUES
('B1ad3', 'Andrey Gorchakov', 'UA', 'Tactical'),
('adreN', 'Eric Hoag', 'US', 'Strategic'),
('mithR', 'Allan Jensen', 'DK', 'Aggressive'),
('kane', 'Sergey Bragin', 'RU', 'Disciplined'),
('zonic', 'Danny Sørensen', 'DK', 'Analytical'),
('maLeK', 'Rémy Quoniam', 'FR', 'Innovative'),
('Elmapuddy', 'Chris Tebbit', 'AU', 'Adaptive'),
('ppasarel', 'Ivan Ivanov', 'BG', 'Flexible'),
('Heen', 'Lee Seung Gon', 'KR', 'Methodical'),
('Notail', 'Johan Sundstein', 'DK', 'Creative');

-- 3. Заполняем таблицу команд
INSERT INTO teams (name, organization_id, game_id, coach_id, founded_date) VALUES
('NaVi CS:GO', 1, 1, 1, '2009-12-17'),
('Liquid CS:GO', 2, 1, 2, '2015-01-01'),
('Fnatic CS:GO', 3, 1, 3, '2004-07-23'),
('Virtus.pro CS:GO', 4, 1, 4, '2003-11-01'),
('Astralis CS:GO', 5, 1, 5, '2016-01-18'),
('G2 CS:GO', 6, 1, 6, '2013-11-15'),
('Cloud9 CS:GO', 7, 1, 7, '2013-01-01'),
('Team Secret Dota2', 8, 2, 8, '2014-08-27'),
('EG Dota2', 9, 2, 9, '1999-01-01'),
('OG Dota2', 10, 2, 10, '2015-08-15');

-- 4. Заполняем таблицу игроков
INSERT INTO players (nickname, full_name, country_code, birth_date, main_role, team_id) VALUES
('s1mple', 'Oleksandr Kostyliev', 'UA', '1997-10-02', 'AWPer', 1),
('electronic', 'Denis Sharipov', 'RU', '1998-09-02', 'Rifler', 1),
('EliGE', 'Jonathan Jablonowski', 'US', '1997-07-16', 'Entry Fragger', 2),
('NAF', 'Keith Markovic', 'CA', '1997-11-28', 'Lurker', 2),
('KRIMZ', 'Freddy Johansson', 'SE', '1994-08-20', 'Anchor', 3),
('JW', 'Jesper Wecksell', 'SE', '1995-07-26', 'AWPer', 3),
('Jame', 'Dzhami Ali', 'RU', '1998-10-11', 'AWPer', 4),
('FL1T', 'Evgeny Lebedev', 'RU', '2000-06-01', 'Rifler', 4),
('device', 'Nicolai Reedtz', 'DK', '1995-09-08', 'AWPer', 5),
('blameF', 'Benjamin Bremer', 'DK', '1997-09-03', 'IGL', 5),
('NiKo', 'Nikola Kovač', 'BA', '1997-02-16', 'Star Player', 6),
('huNter-', 'Nemanja Kovač', 'BA', '1996-03-25', 'Rifler', 6),
('Ax1Le', 'Sergey Rykhtorov', 'RU', '2000-04-01', 'Rifler', 7),
('sh1ro', 'Dmitry Sokolov', 'RU', '2001-04-02', 'AWPer', 7),
('Nisha', 'Michal Jankowski', 'PL', '2000-05-21', 'Midlaner', 8),
('Puppey', 'Clement Ivanov', 'EE', '1990-03-06', 'Captain', 8),
('Arteezy', 'Artour Babaev', 'CA', '1996-07-01', 'Carry', 9),
('Abed', 'Abed Azel Yusop', 'PH', '1999-01-04', 'Midlaner', 9),
('Ceb', 'Sébastien Debs', 'FR', '1992-05-11', 'Offlaner', 10),
('Topson', 'Topias Taavitsainen', 'FI', '1998-04-14', 'Midlaner', 10);

-- 5. Заполняем таблицу турниров
INSERT INTO tournaments (name, game_id, start_date, end_date, prize_pool, location) VALUES
('PGL Major Antwerp 2022', 1, '2022-05-09', '2022-05-22', 1000000.00, 'Antwerp, Belgium'),
('IEM Cologne 2022', 1, '2022-07-05', '2022-07-17', 1000000.00, 'Cologne, Germany'),
('BLAST Premier World Final 2022', 1, '2022-12-14', '2022-12-18', 1000000.00, 'Abu Dhabi, UAE'),
('ESL Pro League S16', 1, '2022-08-31', '2022-10-02', 835000.00, 'Malta'),
('IEM Katowice 2023', 1, '2023-01-31', '2023-02-12', 1000000.00, 'Katowice, Poland'),
('The International 2022', 2, '2022-10-15', '2022-10-30', 18900000.00, 'Singapore'),
('The International 2023', 2, '2023-10-27', '2023-10-29', 3000000.00, 'Seattle, USA'),
('Riyadh Masters 2023', 2, '2023-07-17', '2023-07-30', 15000000.00, 'Riyadh, Saudi Arabia'),
('DreamLeague S20', 2, '2023-06-11', '2023-06-25', 1000000.00, 'Online'),
('ESL One Berlin 2023', 2, '2023-04-26', '2023-05-07', 500000.00, 'Berlin, Germany');

-- 6. Заполняем таблицу стадий турнира
INSERT INTO stages (tournament_id, stage_name, stage_order, format) VALUES
(1, 'Challengers Stage', 1, 'Swiss System'),
(1, 'Legends Stage', 2, 'Swiss System'),
(1, 'Champions Stage', 3, 'Single Elimination'),
(2, 'Group Stage', 1, 'Round Robin'),
(2, 'Playoffs', 2, 'Double Elimination'),
(3, 'Group Stage', 1, 'Round Robin'),
(3, 'Finals', 2, 'Single Elimination'),
(6, 'Group Stage', 1, 'Round Robin'),
(6, 'Main Event', 2, 'Double Elimination'),
(6, 'Grand Finals', 3, 'Best of 5');

-- 7. Заполняем таблицу матчей
INSERT INTO matches (stage_id, team1_id, team2_id, match_date, winner_id, score_team1, score_team2, duration) VALUES
(1, 1, 2, '2022-05-09 14:00:00', 1, 16, 12, 45),
(1, 3, 4, '2022-05-09 16:00:00', 3, 16, 10, 38),
(1, 5, 6, '2022-05-10 14:00:00', 5, 16, 14, 52),
(2, 1, 3, '2022-05-12 15:00:00', 1, 2, 1, 120),
(2, 5, 7, '2022-05-13 16:00:00', 5, 2, 0, 90),
(3, 1, 5, '2022-05-21 19:00:00', 1, 3, 2, 180),
(8, 8, 9, '2022-10-15 12:00:00', 8, 2, 1, 110),
(8, 9, 10, '2022-10-16 13:00:00', 10, 2, 0, 75),
(9, 8, 10, '2022-10-28 18:00:00', 10, 2, 1, 95),
(10, 10, 8, '2022-10-30 20:00:00', 10, 3, 1, 210);

-- 8. Заполняем таблицу участия в турнирах
INSERT INTO tournament_participation (tournament_id, team_id, placement, prize_money) VALUES
(1, 1, 1, 500000.00),
(1, 5, 2, 150000.00),
(1, 3, 3, 100000.00),
(2, 2, 1, 400000.00),
(2, 6, 2, 180000.00),
(2, 1, 3, 120000.00),
(6, 10, 1, 8500000.00),
(6, 9, 2, 2500000.00),
(6, 8, 3, 1700000.00),
(7, 8, 1, 1500000.00);

-- 9. Заполняем таблицу статистики игроков
INSERT INTO player_stats (match_id, player_id, team_id, kills, deaths, assists, damage, headshots, rating, mvp) VALUES
(1, 1, 1, 25, 12, 8, 2800, 15, 1.85, TRUE),
(1, 3, 2, 18, 20, 5, 2100, 9, 0.92, FALSE),
(1, 2, 1, 20, 15, 10, 2400, 12, 1.45, FALSE),
(3, 9, 5, 22, 14, 6, 2600, 11, 1.65, TRUE),
(3, 11, 6, 19, 18, 7, 2300, 10, 1.12, FALSE),
(6, 1, 1, 78, 45, 32, 8900, 42, 1.78, TRUE),
(6, 9, 5, 65, 52, 28, 7800, 35, 1.45, FALSE),
(7, 15, 8, 12, 4, 20, 15000, 0, 9.50, TRUE),
(7, 17, 9, 8, 7, 15, 12000, 0, 8.20, FALSE),
(10, 19, 10, 25, 10, 30, 32000, 0, 10.00, TRUE),
(10, 15, 8, 18, 12, 22, 28000, 0, 9.10, FALSE),
(9, 20, 10, 15, 8, 25, 19000, 0, 9.80, TRUE),
(9, 16, 8, 10, 10, 18, 16000, 0, 8.50, FALSE);

-- ИНДЕКСЫ 
CREATE INDEX idx_teams_organization ON teams(organization_id);
CREATE INDEX idx_teams_coach ON teams(coach_id);
CREATE INDEX idx_players_team ON players(team_id);
CREATE INDEX idx_stages_tournament ON stages(tournament_id);
CREATE INDEX idx_matches_stage ON matches(stage_id);
CREATE INDEX idx_matches_team1 ON matches(team1_id);
CREATE INDEX idx_matches_team2 ON matches(team2_id);
CREATE INDEX idx_matches_winner ON matches(winner_id);
CREATE INDEX idx_participation_tournament ON tournament_participation(tournament_id);
CREATE INDEX idx_participation_team ON tournament_participation(team_id);
CREATE INDEX idx_stats_match ON player_stats(match_id);
CREATE INDEX idx_stats_player ON player_stats(player_id);
CREATE INDEX idx_stats_team ON player_stats(team_id);



