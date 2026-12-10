const express = require('express');
const router = express.Router();

const {
    listarCategorias,
    crearCategoria,
    actualizarCategoria,
    eliminarCategoria,
} = require('../controller/categoria.controller');

const {
    verificarToken,
    autorizarRoles,
} = require('../middleware/auth.middleware');

router.get('/', listarCategorias);

router.use(verificarToken, autorizarRoles('Administrador'));

router.post('/', crearCategoria);
router.put('/:id', actualizarCategoria);
router.delete('/:id', eliminarCategoria);

module.exports = router;
