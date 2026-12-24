<?php
function getCategorie($pdo)
{
    $sql = "SELECT * FROM categorie";
    $result = $pdo->query($sql);
    return $result->fetchALL(PDO::FETCH_ASSOC);


}


?>