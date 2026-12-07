USE `ALA-world-cup-connect`;

CREATE TABLE gebruikers (
    gebruikers_id INT AUTO_INCREMENT PRIMARY KEY,
    voornaam VARCHAR(50) NOT NULL,
    achternaam VARCHAR(50) NOT NULL,
    email VARCHAR(50) UNIQUE,
    wachtwoord VARCHAR(255) NOT NULL,
    rol VARCHAR(50) NOT NULL
);

CREATE TABLE scheidsrechters (
    scheidsrechter_id INT AUTO_INCREMENT PRIMARY KEY,
    gebruikers_id INT,
    nationaliteit VARCHAR(50),
    beschikbaarheid VARCHAR(50) NOT NULL,
    FOREIGN KEY (gebruikers_id) REFERENCES gebruikers(gebruikers_id)
);

CREATE TABLE supporters (
    supporter_id INT AUTO_INCREMENT PRIMARY KEY,
    gebruikers_id INT,
    adres VARCHAR(100) NOT NULL,
    postcode VARCHAR(10) NOT NULL,
    woonplaats VARCHAR(50) NOT NULL,
    land VARCHAR(50) NOT NULL,
    identiteitsbewijs VARCHAR(50) NOT NULL,
    fan_id VARCHAR(50) NOT NULL,
    status_ VARCHAR(50) NOT NULL,
    FOREIGN KEY (gebruikers_id) REFERENCES gebruikers(gebruikers_id)
);

CREATE TABLE poules (
    poule_id INT AUTO_INCREMENT PRIMARY KEY,
    naam VARCHAR(50) NOT NULL
);

CREATE TABLE teams (
    team_id INT AUTO_INCREMENT PRIMARY KEY,
    landnaam VARCHAR(50) NOT NULL,
    poule_id INT,
    FOREIGN KEY (poule_id) REFERENCES poules(poule_id)
);

CREATE TABLE stadions (
    stadion_id INT AUTO_INCREMENT PRIMARY KEY,
    naam VARCHAR(50) NOT NULL,
    plaats VARCHAR(50) NOT NULL,
    land VARCHAR(50) NOT NULL,
    capaciteit INT NOT NULL
);

CREATE TABLE wedstrijden (
    wedstrijd_id INT AUTO_INCREMENT PRIMARY KEY,
    datum DATE NOT NULL,
    tijd TIME NOT NULL,
    status_ VARCHAR(50) NOT NULL,
    ticketcapaciteit INT NOT NULL,
    poule_id INT,
    thuisteam_id INT,
    uitteam_id INT,
    scheidsrechter_id INT,
    stadion_id INT,
    FOREIGN KEY (poule_id) REFERENCES poules(poule_id),
    FOREIGN KEY (thuisteam_id) REFERENCES teams(team_id),
    FOREIGN KEY (uitteam_id) REFERENCES teams(team_id),
    FOREIGN KEY (scheidsrechter_id) REFERENCES scheidsrechters(scheidsrechter_id),
    FOREIGN KEY (stadion_id) REFERENCES stadions(stadion_id)
);

CREATE TABLE ticketbestellingen (
    bestelling_id INT AUTO_INCREMENT PRIMARY KEY,
    aantal INT NOT NULL,
    besteldatum DATE NOT NULL,
    status_ VARCHAR(50) NOT NULL,
    wedstrijd_id INT NOT NULL,
    supporter_id INT NOT NULL,
    FOREIGN KEY (wedstrijd_id) REFERENCES wedstrijden(wedstrijd_id),
    FOREIGN KEY (supporter_id) REFERENCES supporters(supporter_id)
);

CREATE TABLE scheidsrechterverzoeken (
    verzoek_id INT AUTO_INCREMENT PRIMARY KEY,
    status_ VARCHAR(50) NOT NULL,
    datum_verzoek DATE,
    scheidsrechter_id INT NOT NULL,
    wedstrijd_id INT NOT NULL,
    FOREIGN KEY (scheidsrechter_id) REFERENCES scheidsrechters(scheidsrechter_id),
    FOREIGN KEY (wedstrijd_id) REFERENCES wedstrijden(wedstrijd_id)
);

CREATE TABLE wedstrijdverslagen (
    verslag_id INT AUTO_INCREMENT PRIMARY KEY,
    score_thuis INT NOT NULL,
    score_uit INT NOT NULL,
    gele_kaarten INT NOT NULL,
    rode_kaarten INT NOT NULL,
    opmerkingen TEXT,
    wedstrijd_id INT NOT NULL,
    scheidsrechter_id INT NOT NULL,
    FOREIGN KEY (wedstrijd_id) REFERENCES wedstrijden(wedstrijd_id),
    FOREIGN KEY (scheidsrechter_id) REFERENCES scheidsrechters(scheidsrechter_id)
);