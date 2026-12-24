<?php




function getPlanteById($pdo, $id)
{

    $sql = "SELECT * FROM plante WHERE id_plante = :id";

    $stmt = $pdo->prepare($sql);

    $stmt->execute([
        'id' => $id
    ]);

    return $stmt->fetch(PDO::FETCH_ASSOC);
}



function ajouterPlante($pdo, $nom, $prixAchat)
{

    $sql = "INSERT INTO plante (nom, prix_achat) VALUES (:nom, :prix_achat)";

    $stmt = $pdo->prepare($sql);

    return $stmt->execute([
        'nom' => $nom,
        'prix_achat' => $prixAchat
    ]);
}



function modifierPlante($pdo, $id, $nom)
{

    $sql = "UPDATE plante SET nom = :nom WHERE id_plante = :id";

    $stmt = $pdo->prepare($sql);

    return $stmt->execute([
        'nom' => $nom,
        'id' => $id
    ]);
}




function getPlantes($pdo)
{
    $sql = "SELECT p.*, c.nom AS categorie
            FROM plante AS p
            INNER JOIN categorie AS c
            ON p.id_categorie = c.id_categorie;";

    $stmt = $pdo->query($sql);

    return $stmt->fetchAll(PDO::FETCH_ASSOC);
}