var express = require("express");
var router = express.Router();

var relatosController = require("../controllers/relatosController");

//Recebendo os dados do html e direcionando para a função cadastrar de usuarioController.js
router.post("/realizarPost", function (req, res) {
    relatosController.realizarPost(req, res);
})

router.post("/getRelato", function (req, res) {
    relatosController.getRelato(req, res);
})

module.exports = router;