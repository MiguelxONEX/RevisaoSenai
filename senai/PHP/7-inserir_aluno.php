<?php
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    $nome = $_POST['nome'];

    $dsn = "mysql:host=localhost;dbname=meubanco";
    $usuario = "root";
    $senha = "";

    try {
        $pdo = new PDO($dsn, $usuario, $senha);
        $stmt = $pdo->prepare("INSERT INTO alunos (nome) VALUES (:nome)");
        $stmt->bindParam(':nome', $nome);
        $stmt->execute();
        echo "Aluno inserido com sucesso!";
    } catch (PDOException $e) {
        echo "Erro: " . $e->getMessage();
    }
}
?>

<form method="post">
    Nome: <input type="text" name="nome" required>
    <button type="submit">Inserir</button>
</form>
