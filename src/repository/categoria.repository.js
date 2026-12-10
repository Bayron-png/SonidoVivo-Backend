const pool = require('../config/db');

const listarCategorias = async () => {
    const result = await pool.query(
        `SELECT id, nombre, slug, creado_en, actualizado_en
         FROM categorias
         ORDER BY nombre ASC`
    );
    return result.rows;
};

const obtenerCategoria = async (id) => {
    const result = await pool.query(
        `SELECT id, nombre, slug, creado_en, actualizado_en
         FROM categorias
         WHERE id = $1`,
        [id]
    );
    return result.rows[0] || null;
};

const existeNombreOSlug = async (nombre, slug, excluirId) => {
    const result = await pool.query(
        `SELECT id
         FROM categorias
         WHERE (nombre = $1 OR slug = $2)
           AND ($3::integer IS NULL OR id <> $3)
         LIMIT 1`,
        [nombre, slug, excluirId || null]
    );
    return result.rows[0] || null;
};

const crearCategoria = async (nombre, slug) => {
    const result = await pool.query(
        `INSERT INTO categorias (nombre, slug)
         VALUES ($1, $2)
         RETURNING id, nombre, slug, creado_en, actualizado_en`,
        [nombre, slug]
    );
    return result.rows[0];
};

const actualizarCategoria = async (id, cambios) => {
    const cliente = await pool.connect();

    try {
        await cliente.query('BEGIN');

        const anterior = await cliente.query(
            `SELECT id, nombre, slug
             FROM categorias
             WHERE id = $1
             FOR UPDATE`,
            [id]
        );

        if (!anterior.rows[0]) {
            await cliente.query('ROLLBACK');
            return null;
        }

        const categoriaAnterior = anterior.rows[0];
        const nombre = cambios.nombre ?? categoriaAnterior.nombre;
        const slug = cambios.slug ?? categoriaAnterior.slug;

        const actualizada = await cliente.query(
            `UPDATE categorias
             SET nombre = $1,
                 slug = $2,
                 actualizado_en = CURRENT_TIMESTAMP
             WHERE id = $3
             RETURNING id, nombre, slug, creado_en, actualizado_en`,
            [nombre, slug, id]
        );

        await cliente.query(
            `UPDATE productos
             SET categoria = $1,
                 categoria_slug = $2
             WHERE categoria = $3 OR categoria_slug = $4`,
            [nombre, slug, categoriaAnterior.nombre, categoriaAnterior.slug]
        );

        await cliente.query('COMMIT');
        return actualizada.rows[0];
    } catch (error) {
        await cliente.query('ROLLBACK');
        throw error;
    } finally {
        cliente.release();
    }
};

const contarProductosCategoria = async (nombre, slug) => {
    const result = await pool.query(
        `SELECT COUNT(*)::integer AS total
         FROM productos
         WHERE categoria = $1 OR categoria_slug = $2`,
        [nombre, slug]
    );
    return result.rows[0].total;
};

const eliminarCategoria = async (id) => {
    const result = await pool.query(
        `DELETE FROM categorias
         WHERE id = $1
         RETURNING id, nombre, slug, creado_en, actualizado_en`,
        [id]
    );
    return result.rows[0] || null;
};

module.exports = {
    listarCategorias,
    obtenerCategoria,
    existeNombreOSlug,
    crearCategoria,
    actualizarCategoria,
    contarProductosCategoria,
    eliminarCategoria,
};
