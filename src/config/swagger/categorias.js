const {
  respuestaError,
  respuestasProtegidas,
  seguridad,
} = require('./helpers');

const parametroCategoriaId = {
  name: 'id',
  in: 'path',
  required: true,
  description: 'ID numérico de la categoría',
  schema: { type: 'integer', minimum: 1, example: 1 },
};

module.exports = {
  '/categorias': {
    get: {
      tags: ['Categorías'],
      summary: 'Listar categorías',
      responses: {
        200: {
          description: 'Lista de categorías',
          content: {
            'application/json': {
              schema: {
                type: 'array',
                items: { $ref: '#/components/schemas/Categoria' },
              },
            },
          },
        },
        500: respuestasProtegidas[500],
      },
    },
    post: {
      tags: ['Categorías'],
      summary: 'Crear una categoría',
      description: 'Solo el Administrador puede crear categorías.',
      security: seguridad,
      requestBody: {
        required: true,
        content: {
          'application/json': {
            schema: { $ref: '#/components/schemas/CategoriaRequest' },
          },
        },
      },
      responses: {
        201: respuestaError('Categoría creada', 'Categoría creada exitosamente'),
        400: respuestaError('Datos inválidos', 'nombre y slug son obligatorios'),
        401: respuestasProtegidas[401],
        403: respuestasProtegidas[403],
        409: respuestaError('Nombre o slug duplicado', 'Ya existe una categoría con ese nombre o slug'),
        500: respuestasProtegidas[500],
      },
    },
  },
  '/categorias/{id}': {
    put: {
      tags: ['Categorías'],
      summary: 'Modificar una categoría',
      description: 'Renombra la categoría y actualiza todos los productos asociados.',
      security: seguridad,
      parameters: [parametroCategoriaId],
      requestBody: {
        required: true,
        content: {
          'application/json': {
            schema: { $ref: '#/components/schemas/ActualizarCategoriaRequest' },
          },
        },
      },
      responses: {
        200: respuestaError('Categoría actualizada', 'Categoría actualizada'),
        400: respuestaError('Datos inválidos', 'Debe enviar nombre o slug'),
        401: respuestasProtegidas[401],
        403: respuestasProtegidas[403],
        404: respuestaError('Categoría inexistente', 'Categoría no encontrada'),
        409: respuestaError('Nombre o slug duplicado', 'Ya existe una categoría con ese nombre o slug'),
        500: respuestasProtegidas[500],
      },
    },
    delete: {
      tags: ['Categorías'],
      summary: 'Eliminar una categoría',
      description: 'Solo permite eliminar categorías que no estén asignadas a productos.',
      security: seguridad,
      parameters: [parametroCategoriaId],
      responses: {
        200: respuestaError('Categoría eliminada', 'Categoría eliminada correctamente'),
        401: respuestasProtegidas[401],
        403: respuestasProtegidas[403],
        404: respuestaError('Categoría inexistente', 'Categoría no encontrada'),
        409: respuestaError('Categoría en uso', 'No se puede eliminar una categoría asignada a productos'),
        500: respuestasProtegidas[500],
      },
    },
  },
};
