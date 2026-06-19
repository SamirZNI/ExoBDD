<nav>
    <a href="ajout_collection.php">Ajouter une collection</a>
    <a href="ajout_element.php">Ajouter un élément</a>
    <a href="emprunts.php">Enregistrer un emprunt</a>
    <a href="collections.php">Voir les collections</a>
    <a href="elements.php">Voir les éléments</a>
    <?php if (!isset($_SESSION['user_id'])): ?>
        <a href="connexion.php">Connexion</a>
        <a href="inscription.php">Inscription</a>
    <?php else: ?>
        <a href="deconnexion.php">Déconnexion</a>
    <?php endif; ?>
</nav>

<style>
nav {
    display: flex;
    flex-direction: column;
    width: 220px;
    background-color: #1e1e2e;
    padding: 20px 12px;
    gap: 6px;
    min-height: 100vh;
    position: fixed;
    top: 0;
    left: 0;
}

nav a {
    display: block;
    color: #cdd6f4;
    text-decoration: none;
    padding: 10px 14px;
    border-radius: 6px;
    font-family: Arial, sans-serif;
    font-size: 14px;
    transition: background 0.2s, color 0.2s;
}

body {
    margin-left: 280px;
}

nav a:hover {
    background-color: #313244;
    color: #ffffff;
}
</style>