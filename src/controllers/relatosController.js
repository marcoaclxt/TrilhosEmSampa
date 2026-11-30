var relatosModel = require("../models/relatosModel");

function realizarPost(req, res) {
    var idUsuario = req.body.idUsuarioServer;
    var mensagem = req.body.mensagemServer;

    relatosModel.realizarPost(idUsuario, mensagem)
        .then((resultado) => {
            res.status(201).json(resultado);
        }
        ).catch((erro) => {
            console.log(erro);
            console.log(
                "\nHouve um erro ao realizar o post do RELATO! Erro: ",
                erro.sqlMessage
            );
            res.status(500).json(erro.sqlMessage);
        });
}

function getRelato(req, res) {

    relatosModel.getRelato()
        .then((result) => {
            res.json(result)
        })
}

module.exports = {
    realizarPost, getRelato
}