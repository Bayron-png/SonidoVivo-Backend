
const express = require('express');
const router = express.Router();

const { register, login, me } = require('../controller/auth.controller');
const { verificarToken } = require('../middleware/auth.middleware');

router.post('/register', register);
router.post('/login', login);
router.get('/me', verificarToken, me);

module.exports = router;
