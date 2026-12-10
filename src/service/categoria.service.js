const categoriaRepository = require('../repository/categoria.repository');
const AppError = require('./app-error');

const esTextoNoVacio = (valor) =>
    typeof valor === 'string' && valor.trim().length > 0;

const esSlugValido = (valor) =>
    typeof valor === 'string'
    && /^[a-z0-9]+(?:-[a-z0-9]+)*$/.test(valor);

const validarNombreYSlug = (datos, requiereAmbos) => {
    if (requiereAmbos && (!esTextoNoVacio(datos.nombre) || !esTextoNoVacio(datos.slug))) {
        throw new AppError('nombre y slug son obligatorios', 400);
    }

    if (datos.nombre !== undefined && !esTextoNoVacio(datos.nombre)) {
        throw new AppError('nombre debe ser texto no vacío', 400);
    }

    if (datos.slug !== undefined && !esSlugValido(datos.slug.trim())) {
        throw new AppError(
            'slug debe contener letras minúsculas, números y guiones',
            400
        );
    }
};

const listarCategorias = async () =>
    categoriaRepository.listarCategorias();

const crearCategoria = async (datos) => {
    if (!datos || typeof datos !== 'object') {
        throw new AppError('nombre y slug son obligatorios', 400);
    }

    validarNombreYSlug(datos, true);

    const nombre = datos.nombre.trim();
    const slug = datos.slug.trim();
    const duplicada = await categoriaRepository.existeNombreOSlug(nombre, slug);

    if (duplicada) {
        throw new AppError('Ya existe una categoría con ese nombre o slug', 409);
    }

    return categoriaRepository.crearCategoria(nombre, slug);
};

const actualizarCategoria = async (id, datos) => {
    if (!Number.isInteger(Number(id)) || Number(id) <= 0) {
        throw new AppError('ID de categoría inválido', 400);
    }
    if (!datos || typeof datos !== 'object' || Array.isArray(datos)) {
        throw new AppError('Debe enviar nombre o slug', 400);
    }

    const cambios = {};
    if (datos.nombre !== undefined) cambios.nombre = datos.nombre;
    if (datos.slug !== undefined) cambios.slug = datos.slug;

    if (Object.keys(cambios).length === 0) {
        throw new AppError('Debe enviar nombre o slug', 400);
    }

    validarNombreYSlug(cambios, false);
    if (cambios.nombre) cambios.nombre = cambios.nombre.trim();
    if (cambios.slug) cambios.slug = cambios.slug.trim();

    const categoriaActual = await categoriaRepository.obtenerCategoria(Number(id));
    if (!categoriaActual) {
        throw new AppError('Categoría no encontrada', 404);
    }

    const nombreFinal = cambios.nombre ?? categoriaActual.nombre;
    const slugFinal = cambios.slug ?? categoriaActual.slug;
    const duplicada = await categoriaRepository.existeNombreOSlug(
        nombreFinal,
        slugFinal,
        Number(id)
    );

    if (duplicada) {
        throw new AppError('Ya existe una categoría con ese nombre o slug', 409);
    }

    return categoriaRepository.actualizarCategoria(Number(id), cambios);
};

const eliminarCategoria = async (id) => {
    if (!Number.isInteger(Number(id)) || Number(id) <= 0) {
        throw new AppError('ID de categoría inválido', 400);
    }

    const categoria = await categoriaRepository.obtenerCategoria(Number(id));
    if (!categoria) {
        throw new AppError('Categoría no encontrada', 404);
    }

    const totalProductos =
        await categoriaRepository.contarProductosCategoria(
            categoria.nombre,
            categoria.slug
        );

    if (totalProductos > 0) {
        throw new AppError(
            'No se puede eliminar una categoría asignada a productos',
            409
        );
    }

    return categoriaRepository.eliminarCategoria(Number(id));
};

module.exports = {
    listarCategorias,
    crearCategoria,
    actualizarCategoria,
    eliminarCategoria,
};
