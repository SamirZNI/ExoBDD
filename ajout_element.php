<?php
require 'auth.php';
require 'db.php';
require 'menu.php';

if($_SERVER["REQUEST_METHOD"] === "POST") {

$titre = $_POST['titre'];
$numero = $_POST['numero'];
$collection = $_POST['collection'];

$sql = "INSERT INTO elements_collection (titre_element, numero, id_collection) VALUES (?, ?, ?)";
$stmt = $pdo->prepare($sql);
$stmt->execute([$titre, $numero, $collection]);

echo "Élément ajouté";
}

$collections = $pdo->query("SELECT * FROM collections");
?>

<form method="post">
    Titre : <input type="text" name="titre"><br>
    Numéro : <input type="number" name="numero"><br>
    Collection :
    <select name="collection">
        <?php foreach($collections as $c): ?>
            <option value="<?= $c['id_collection'] ?>">
                <?= htmlspecialchars($c['nom_collection']) ?>
            </option>
        <?php endforeach; ?>
    </select><br>
    <button type="submit">Ajouter</button>
</form>