USE `ALA-world-cup-connect`;

INSERT INTO gebruikers (voornaam, achternaam, email, wachtwoord, rol) VALUES
('Admin', 'Beheerder', 'admin@wkconnect.nl', 'VERVANG_DOOR_ECHTE_HASH', 'admin'),
('Pieter', 'de Vries', 'pieter.devries@wkconnect.nl', 'VERVANG_DOOR_ECHTE_HASH', 'scheidsrechter'),
('Marco', 'Rossi', 'marco.rossi@wkconnect.nl', 'VERVANG_DOOR_ECHTE_HASH', 'scheidsrechter'),
('Hans', 'Müller', 'hans.muller@wkconnect.nl', 'VERVANG_DOOR_ECHTE_HASH', 'scheidsrechter'),
('Sanne', 'Jansen', 'sanne.jansen@mail.nl', 'VERVANG_DOOR_ECHTE_HASH', 'supporter'),
('Mohamed', 'El Amrani', 'mohamed.elamrani@mail.nl', 'VERVANG_DOOR_ECHTE_HASH', 'supporter'),
('Lisa', 'Bakker', 'lisa.bakker@mail.nl', 'VERVANG_DOOR_ECHTE_HASH', 'supporter'),
('Tom', 'Visser', 'tom.visser@mail.nl', 'VERVANG_DOOR_ECHTE_HASH', 'supporter');

INSERT INTO scheidsrechters (gebruikers_id, nationaliteit, beschikbaarheid) VALUES
(2, 'Nederlands', 'Beschikbaar'),
(3, 'Italiaans', 'Beschikbaar'),
(4, 'Duits', 'Niet beschikbaar');

INSERT INTO supporters (gebruikers_id, adres, postcode, woonplaats, land, identiteitsbewijs, fan_id, status_) VALUES
(5, 'Rijnsburgerweg 12', '2334 BA', 'Leiden', 'Nederland', 'NL123456789', 'FAN-0001', 'Actief'),
(6, 'Hoofdstraat 45', '3011 AB', 'Rotterdam', 'Nederland', 'NL987654321', 'FAN-0002', 'Actief'),
(7, 'Kerkplein 3', '1012 CD', 'Amsterdam', 'Nederland', 'NL456789123', 'FAN-0003', 'Actief'),
(8, 'Stationsweg 8', '2312 EF', 'Leiden', 'Nederland', 'NL321654987', 'FAN-0004', 'Geblokkeerd');

INSERT INTO poules (naam) VALUES
('Poule A'),
('Poule B');

INSERT INTO teams (landnaam, poule_id) VALUES
('Nederland', 1),
('Marokko', 1),
('Argentinië', 1),
('Japan', 1),
('Brazilië', 2),
('Duitsland', 2),
('Spanje', 2),
('Mexico', 2);

INSERT INTO stadions (naam, plaats, land, capaciteit) VALUES
('MetLife Stadium', 'East Rutherford', 'Verenigde Staten', 82500),
('Estadio Azteca', 'Mexico-Stad', 'Mexico', 83000),
('BC Place', 'Vancouver', 'Canada', 54000);

INSERT INTO wedstrijden (datum, tijd, status_, ticketcapaciteit, poule_id, thuisteam_id, uitteam_id, scheidsrechter_id, stadion_id) VALUES
('2026-06-12', '18:00:00', 'Gespeeld', 80000, 1, 1, 2, 1, 1),
('2026-06-13', '21:00:00', 'Gespeeld', 80000, 1, 3, 4, 2, 2),
('2026-06-20', '20:00:00', 'Gepland', 52000, 2, 5, 6, 1, 3),
('2026-06-21', '18:00:00', 'Gepland', 80000, 2, 7, 8, 2, 1);

INSERT INTO ticketbestellingen (aantal, besteldatum, status_, wedstrijd_id, supporter_id) VALUES
(2, '2026-05-01', 'Betaald', 1, 1),
(4, '2026-05-03', 'Betaald', 1, 2),
(1, '2026-05-10', 'In behandeling', 3, 3),
(3, '2026-05-12', 'Geannuleerd', 4, 4);

INSERT INTO scheidsrechterverzoeken (status_, datum_verzoek, scheidsrechter_id, wedstrijd_id) VALUES
('Goedgekeurd', '2026-04-15', 1, 1),
('Goedgekeurd', '2026-04-16', 2, 2),
('In afwachting', '2026-05-20', 1, 3);

INSERT INTO wedstrijdverslagen (score_thuis, score_uit, gele_kaarten, rode_kaarten, opmerkingen, wedstrijd_id, scheidsrechter_id) VALUES
(2, 1, 3, 0, 'Rustige wedstrijd, geen bijzonderheden.', 1, 1),
(1, 1, 5, 1, 'Rode kaart in de 78e minuut na een overtreding.', 2, 2);