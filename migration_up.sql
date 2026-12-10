CREATE TYPE motif AS ENUM ('réunion', 'entretien', 'livraison', 'autre');

CREATE TABLE Visiteur(
    id SERIAL PRIMARY KEY,
    nom VARCHAR(50),
    prenom VARCHAR(50),
    societeOrigine VARCHAR(100) 
);

CREATE TABLE Visite(
    id SERIAL PRIMARY KEY,
    dateVisite DATE,
    motif motif,
    idVisiteur INTEGER REFERENCES Visiteur(id),
    idEmploye INTEGER REFERENCES employe(id)
);









