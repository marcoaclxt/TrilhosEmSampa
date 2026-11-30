var database = require("../database/config")

function realizarPost(idUsuario, mensagem) {
    // Insira exatamente a query do banco aqui, lembrando da nomenclatura exata nos valores
    //  e na ordem de inserção dos dados.
    var instrucaoSql = `
        INSERT INTO relato(mensagem, fk_usuario) VALUES ("${mensagem}", ${idUsuario});
    `;

    return database.executar(instrucaoSql);
}

function getRelato() {
    // Insira exatamente a query do banco aqui, lembrando da nomenclatura exata nos valores
    //  e na ordem de inserção dos dados.
    var instrucaoSql = `
        SELECT * FROM relato;
    `;

    return database.executar(instrucaoSql);
}


module.exports = {
    realizarPost, getRelato
};