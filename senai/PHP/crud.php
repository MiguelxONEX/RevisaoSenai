<?php
function conectar() {
    return new PDO("mysql:host=localhost;dbname=meubanco", "root", "");
}

function criar($nome) {
    $pdo = conectar();
    $stmt = $pdo->prepare("INSERT INTO alunos (nome) VALUES (:nome)");
    $stmt->bindParam(":nome", $nome);
    $stmt->execute();
}

function ler() {
    $pdo = conectar();
    return $pdo->query("SELECT * FROM alunos")->fetchAll(PDO::FETCH_ASSOC);
}

function atualizar($id, $nome) {
    $pdo = conectar();
    $stmt = $pdo->prepare("UPDATE alunos SET nome = :nome WHERE id = :id");
    $stmt->bindParam(":nome", $nome);
    $stmt->bindParam(":id", $id);
    $stmt->execute();
}

function deletar($id) {
    $pdo = conectar();
    $stmt = $pdo->prepare("DELETE FROM alunos WHERE id = :id");
    $stmt->bindParam(":id", $id);
    $stmt->execute();
}
?>
