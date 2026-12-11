CREATE DATABASE Sante;
USE Sante;

CREATE TABLE t_patient(  
    id int NOT NULL PRIMARY KEY AUTO_INCREMENT,
    nom VARCHAR(255) NOT NULL,
    prenom VARCHAR(255) NOT NULL,
    genre CHAR(1) NOT NULL,
    date_naissance DATE NOT NULL,
    lieu_naissance VARCHAR(255) NOT NULL,
    num_tel int,
    CIN BIGINT,
    adresse VARCHAR(255) NOT NULL,
    is_archived BOOLEAN NOT NULL DEFAULT FALSE
);

CREATE TABLE t_medecin(  
    id int NOT NULL PRIMARY KEY,
    nom VARCHAR(255) NOT NULL,
    prenom VARCHAR(255) NOT NULL,
    genre CHAR(1) NOT NULL,
    date_naissance DATE NOT NULL,
    lieu_naissance VARCHAR(255) NOT NULL,
    num_tel int,
    CIN BIGINT,
    adresse VARCHAR(255) NOT NULL,
    is_archived BOOLEAN NOT NULL DEFAULT FALSE
);

CREATE TABLE t_specialite(  
    id int NOT NULL PRIMARY KEY,
    libelle VARCHAR(255) NOT NULL
);

CREATE TABLE t_medecin_spe(  
    id int NOT NULL PRIMARY KEY AUTO_INCREMENT,
    id_medecin int NOT NULL,
    id_specialite int NOT NULL,
    CONSTRAINT fk_ms_medecin FOREIGN KEY (id_medecin) REFERENCES t_medecin(id),
    CONSTRAINT fk_ms_specialite FOREIGN KEY (id_specialite) REFERENCES t_specialite(id)
);

INSERT INTO t_specialite(id, libelle) VALUES
(1, 'Addictologie'),
(2, 'Allergologie'),
(3, 'Algologie'),
(4, 'Anatomopathologie'),
(5, 'Andrologie'),
(6, 'Andrologie chirurgicale'),
(7, 'Anesthésie-réanimation'),
(8, 'Assistance médicale à la procréation'),
(9, 'Biochimie médicale'),
(10, 'Biologie médicale'),
(11, 'Cancérologie'),
(12, 'Cardiologie'),
(13, 'Cardiologie interventionnelle'),
(14, 'Cardiologie pédiatrique'),
(15, 'Chirurgie bariatrique'),
(16, 'Chirurgie cardiovasculaire'),
(17, 'Chirurgie de la main'),
(18, 'Chirurgie digestive'),
(19, 'Chirurgie esthétique'),
(20, 'Chirurgie générale'),
(21, 'Chirurgie gynécologique'),
(22, 'Chirurgie maxillo-faciale'),
(23, 'Chirurgie oncologique'),
(24, 'Chirurgie orthopédique et traumatologique'),
(25, 'Chirurgie pédiatrique'),
(26, 'Chirurgie plastique et reconstructrice'),
(27, 'Chirurgie thoracique'),
(28, 'Chirurgie urologique'),
(29, 'Chirurgie vasculaire'),
(30, 'Chirurgie viscérale'),
(31, 'Cytogénétique'),
(32, 'Dermatologie'),
(33, 'Dermatologie pédiatrique'),
(34, 'Diabétologie'),
(35, 'Diététique médicale'),
(36, 'Échographie'),
(37, 'Épidémiologie'),
(38, 'Endocrinologie'),
(39, 'Endocrinologie pédiatrique'),
(40, 'Gastro-entérologie'),
(41, 'Gastro-entérologie pédiatrique'),
(42, 'Gériatrie'),
(43, 'Génétique médicale'),
(44, 'Génétique oncologique'),
(45, 'Gynécologie'),
(46, 'Gynécologie médicale'),
(47, 'Gynécologie-obstétrique'),
(48, 'Hématologie'),
(49, 'Hématologie pédiatrique'),
(50, 'Hépatologie'),
(51, 'Hygiène hospitalière'),
(52, 'Imagerie médicale'),
(53, 'Immunologie clinique'),
(54, 'Immunopathologie'),
(55, 'Infectiologie'),
(56, 'Médecine de catastrophe'),
(57, 'Médecine de la douleur'),
(58, 'Médecine de la reproduction'),
(59, 'Médecine des voyages'),
(60, 'Médecine du sommeil'),
(61, 'Médecine du sport'),
(62, 'Médecine du travail'),
(63, 'Médecine familiale'),
(64, 'Médecine générale'),
(65, 'Médecine humanitaire'),
(66, 'Médecine intensive et réanimation'),
(67, 'Médecine interne'),
(68, 'Médecine légale'),
(69, 'Médecine materno-fœtale'),
(70, 'Médecine nucléaire'),
(71, 'Médecine physique'),
(72, 'Médecine physique et de réadaptation'),
(73, 'Médecine préventive'),
(74, 'Médecine transfusionnelle'),
(75, 'Médecine tropicale'),
(76, 'Médecine vasculaire'),
(77, 'Microbiologie médicale'),
(78, 'Néphrologie'),
(79, 'Néphrologie pédiatrique'),
(80, 'Néonatologie'),
(81, 'Neurochirurgie'),
(82, 'Neurochirurgie pédiatrique'),
(83, 'Neuro-oncologie'),
(84, 'Neurophysiologie clinique'),
(85, 'Neurologie'),
(86, 'Neurologie pédiatrique'),
(87, 'Neuropsychiatrie'),
(88, 'Nutrition clinique'),
(89, 'Obstétrique'),
(90, 'Odontologie'),
(91, 'Oncologie médicale'),
(92, 'Oncologie pédiatrique'),
(93, 'Oncologie radiothérapique'),
(94, 'Ophtalmologie'),
(95, 'Orthodontie'),
(96, 'ORL pédiatrique'),
(97, 'Oto-rhino-laryngologie'),
(98, 'Parasitologie'),
(99, 'Parodontologie'),
(100, 'Pathologie cardiovasculaire'),
(101, 'Pathologie digestive'),
(102, 'Pathologie infectieuse'),
(103, 'Pathologie moléculaire'),
(104, 'Pathologie neurologique'),
(105, 'Pathologie rénale'),
(106, 'Pathologie respiratoire'),
(107, 'Pathologie tumorale'),
(108, 'Pharmacologie médicale'),
(109, 'Phlébologie'),
(110, 'Pédiatrie'),
(111, 'Psychiatrie'),
(112, 'Psychiatrie adulte'),
(113, 'Psychologie clinique'),
(114, 'Proctologie'),
(115, 'Prothèse dentaire'),
(116, 'Radiologie'),
(117, 'Radiologie interventionnelle'),
(118, 'Radiothérapie'),
(119, 'Rééducation fonctionnelle'),
(120, 'Rhumatologie'),
(121, 'Rhumatologie pédiatrique'),
(122, 'Santé publique'),
(123, 'Sexologie médicale'),
(124, 'Soins palliatifs'),
(125, 'Somnologie'),
(126, 'Stomatologie'),
(127, 'Toxicologie médicale'),
(128, 'Urologie'),
(129, 'Urgences cardiologiques'),
(130, 'Urgences neurologiques'),
(131, 'Urgences pédiatriques'),
(132, 'Virologie');

INSERT INTO t_medecin
(id, nom, prenom, genre, date_naissance, lieu_naissance, num_tel, CIN, adresse)
VALUES
(1, 'RAKOTO', 'Jean Marc', 'M', '1985-04-12', 'Antananarivo', 341234567, 101851234567, 'Analamahitsy, Antananarivo'),
(2, 'RABE', 'Marie Claire', 'F', '1990-08-25', 'Toamasina', 321234567, 201901234567, 'Ankorondrano, Antananarivo'),
(3, 'ANDRIAMAMPIANINA', 'Hery', 'M', '1982-11-03', 'Fianarantsoa', 331234567, 101821234567, 'Ambohijatovo, Antananarivo'),
(4, 'RANDRIANARISOA', 'Sarah', 'F', '1988-06-17', 'Mahajanga', 381234567, 201881234567, 'Ivandry, Antananarivo');

INSERT INTO t_medecin_spe (id, id_medecin, id_specialite) VALUES
(1, 1, 12),  
(2, 1, 64),  

(3, 2, 32),  
(4, 2, 94),  

(5, 3, 85), 
(6, 3, 78),  

(7, 4, 45), 
(8, 4, 110);

CREATE OR REPLACE VIEW t_spe_dispo as 
    SELECT s.id, s.libelle FROM t_medecin_spe ms 
    JOIN t_specialite s ON ms.id_specialite = s.id 
    JOIN t_medecin m ON ms.id_medecin = m.id 
    WHERE m.is_archived = false 
    GROUP BY s.id, s.libelle 
    ORDER BY s.id;

CREATE TABLE t_etablissement (
    id INT AUTO_INCREMENT PRIMARY KEY,
    libelle VARCHAR(150) NOT NULL
);

INSERT INTO t_etablissement (libelle) VALUES
('Centre de sante Alasora'),
('Centre de sante Andohalo'),
('Centre de sante Ankadikely Ilafy'),
('Centre Infectiologie Charles Merieux'),
('Centre Medical 67 Hectares'),
('Centre Medical Isotry'),
('CHU Andohatapenaka'),
('CHU Anosiala'),
('CHU Fenoarivo'),
('CHU Gynecologie Obstetrique Befelatanana'),
('CHU Joseph Ravoahangy Andrianavalona'),
('CHU Joseph Raseta Befelatanana'),
('CHU Mere Enfant Tsaralalana'),
('CHU Sante Mentale Anjanamasina'),
('Clinique Aina Henintsoa'),
('Clinique Esperance'),
('Clinique Fidy'),
('Clinique Gyneco Obstetrique Noa'),
('Clinique Imaho'),
('Clinique La Serenite'),
('Clinique Mere Enfant Antsakaviro'),
('Clinique Miadana'),
('Clinique Nathan'),
('Clinique Saint Francois d Assise'),
('Clinique et Maternite d Anosibe'),
('Espace Medical Ambodivona'),
('Health Labo'),
('Hopital Militaire CENHOSOA'),
('Institut Pasteur de Madagascar'),
('Polyclinique d Ilafy');

CREATE TABLE t_consultation (
    id INT AUTO_INCREMENT PRIMARY KEY,
    id_medecin INT NOT NULL,
    id_patient INT NOT NULL,
    id_etablissement INT NOT NULL,
    date_consultation DATE NOT NULL,
    poids DECIMAL(5,2),
    temperature DECIMAL(4,2),
    BPM INT,
    tension_systolique INT,
    tension_diastolique INT,
    symptome TEXT,
    diagnostic TEXT,

    CONSTRAINT fk_consultation_medecin FOREIGN KEY (id_medecin) REFERENCES t_medecin(id),
    CONSTRAINT fk_consultation_patient FOREIGN KEY (id_patient) REFERENCES t_patient(id),
    CONSTRAINT fk_consultation_etablissement FOREIGN KEY (id_etablissement) REFERENCES t_etablissement(id)
);