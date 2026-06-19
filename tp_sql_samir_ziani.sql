/* 
Consignes
Toutes les requêtes doivent être testées dans phpMyAdmin
Copier toutes les requêtes dans un fichier .sql
Nom du fichier : tp_sql_nom_prenom.sql
PARTIE 1 – Requêtes simples
Exercice 1
Afficher toutes les collections
Exercice 2
Afficher tous les éléments de collection
Exercice 3
Afficher uniquement :
titre_element
numero
Exercice 4
Afficher uniquement les types de collection 
*/

SELECT * FROM `collections`;
SELECT * FROM `elements_collection`;
SELECT titre_element, numero FROM `elements`;
SELECT * FROM types_collection;

/*
PARTIE 2 – Filtres (WHERE)
Exercice 5
Afficher les éléments possédés
Exercice 6
Afficher les éléments non possédés
Exercice 7
Afficher les éléments dont le numéro est supérieur à 2
Exercice 8
Afficher les éléments contenant "Tome"
Exercice 9
Afficher les éléments :
possédés
ET dont le numéro est supérieur à 1
Exercice 10
Afficher les éléments :
non possédés
OU dont le numéro est supérieur à 2
*/

SELECT * FROM elements_collection WHERE possede = 1;
SELECT * FROM elements_collection WHERE possede = 0;
SELECT * FROM elements_collection WHERE numero > 2;
SELECT * FROM elements_collection WHERE titre_element LIKE '%Tome%';
SELECT * FROM elements_collection WHERE possede = 1 AND numero > 1;
SELECT * FROM elements_collection WHERE possede = 0 OR numero > 2;

/*
PARTIE 3 – Tri (ORDER BY)
Exercice 11
Afficher les éléments triés par numéro croissant
Exercice 12
Afficher les éléments triés du plus grand au plus petit numéro
Exercice 13
Afficher les collections par ordre alphabétique
*/

SELECT * FROM elements_collection ORDER BY numero ASC;
SELECT * FROM elements_collection ORDER BY numero DESC;
SELECT * FROM collections ORDER BY nom_collection ASC;

/*
PARTIE 4 – Jointures
Exercice 14
Afficher :
nom_collection
nom_type
Exercice 15
Afficher :
titre_element
nom_collection
Exercice 16
Afficher :
titre_element
numero
nom_collection
Exercice 17
Afficher :
titre_element
nom_collection
nom_type
*/

SELECT c.nom_collection, t.nom_type FROM collections c JOIN types_collection t ON c.id_type = t.id_type;
SELECT e.titre_element, c.nom_collection FROM elements_collection e JOIN collections c ON e.id_collection = c.id_collection;
SELECT e.titre_element, e.numero, c.nom_collection FROM elements_collection e JOIN collections c ON e.id_collection = c.id_collection;
SELECT e.titre_element, c.nom_collection, t.nom_type FROM elements_collection e JOIN collections c ON e.id_collection = c.id_collection JOIN types_collection t ON c.id_type = t.id_type;

/*
PARTIE 5 – Emprunts
Exercice 18
Afficher :
nom_emprunteur
titre_element
Exercice 19
Afficher :
titre_element
nom_collection
nom_emprunteur
date_emprunt
Exercice 20
Afficher les emprunts en cours (non rendus)
*/

SELECT e.nom_emprunteur, ec.titre_element FROM emprunts e JOIN elements_collection ec ON e.id_element = ec.id_element;
SELECT ec.titre_element, c.nom_collection, e.nom_emprunteur, e.date_emprunt FROM emprunts e JOIN elements_collection ec ON e.id_element = ec.id_element JOIN collections c ON ec.id_collection = c.id_collection;
SELECT * FROM emprunts WHERE date_rendu IS NULL;

