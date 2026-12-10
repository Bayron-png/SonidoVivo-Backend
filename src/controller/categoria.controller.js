const categoriaService = require('../service/categoria.service');

const manejarError = (error, res, operacion) => {
    if (error.statusCode) {
        return res.status(error.statusCode).json({ error: error.message });
    }
    console.error(`Error al ${operacion}:`, error);
    return res.status(500).json({ error: 'Error interno del servidor' });
};

const listarCategorias = async (req, res) => {
    try {
        const categorias = await categoriaService.listarCategorias();
        return res.json(categorias);
    } catch (error) {
        return manejarError(error, res, 'listar categorías');
    }
};

const crearCategoria = async (req, res) => {
    try {
        const categoria = await categoriaService.crearCategoria(req.body);
        return res.status(201).json({
            mensaje: 'Categoría creada exitosamente',
            categoria,
        });
    } catch (error) {
        return manejarError(error, res, 'crear categoría');
    }
};

const actualizarCategoria = async (req, res) => {
    try {
        const categoria = await categoriaService.actualizarCategoria(
            req.params.id,
            req.body
        );
        return res.json({
            mensaje: 'Categoría actualizada',
            categoria,
        });
    } catch (error) {
        return manejarError(error, res, 'actualizar categoría');
    }
};

const eliminarCategoria = async (req, res) => {
    try {
        const categoria = await categoriaService.eliminarCategoria(req.params.id);
        return res.json({
            mensaje: 'Categoría eliminada correctamente',
            categoria,
        });
    } catch (error) {
        return manejarError(error, res, 'eliminar categoría');
    }
};

module.exports = {
    listarCategorias,
    crearCategoria,
    actualizarCategoria,
    eliminarCategoria,
};
