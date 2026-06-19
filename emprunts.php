<?php
require 'auth.php';
require 'db.php';
require 'menu.php';

if($_SERVER["REQUEST_METHOD"] === "POST") {
    $nom = $_POST['nom'];
    $date_emprunt = $_POST['date_emprunt'];
    $id_element = $_POST['id_element'];
    $sql = "INSERT INTO emprunts (nom_emprunteur, date_emprunt, id_element) VALUES (?, ?, ?)";
    $stmt = $pdo->prepare($sql);
    $stmt->execute([$nom, $date_emprunt, $id_element]);
    echo "Emprunt enregistré";
}

$elements = $pdo->query("SELECT id_element, titre_element FROM elements_collection");
?>

<h1>Enregistrer un emprunt</h1>
<form method="post">
    Emprunteur : <input type="text" name="nom"><br>
    Date d'emprunt : <input type="date" name="date_emprunt"><br>
    Élément emprunté :
    <select name="id_element">
        <?php foreach($elements as $el): ?>
            <option value="<?= $el['id_element'] ?>">
                <?= htmlspecialchars($el['titre_element']) ?>
            </option>
        <?php endforeach; ?>
    </select><br>
    <button type="submit">Enregistrer</button>
</form>