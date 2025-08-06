<?php
require_once "crud.php";

// criar("João");
// atualizar(1, "João Silva");
// deletar(1);

$alunos = ler();

foreach ($alunos as $aluno) {
    echo "ID: {$aluno['id']} - Nome: {$aluno['nome']}<br>";
}
?>
