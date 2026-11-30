-- Preparacion del esquema original de retail_project (PostgreSQL).
-- Ejecutar una sola vez sobre la base original del modulo anterior,
-- antes de ejecutar pre-entrega-modulo4.sql.
-- Si ya se creo categorias y la relacion con productos, omitir este archivo.
-- Se conserva la columna productos.categoria y los datos originales.

BEGIN;

CREATE TABLE public.categorias (
    id_categoria INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL UNIQUE
);

INSERT INTO public.categorias (nombre)
SELECT DISTINCT p.categoria
FROM public.productos AS p;

ALTER TABLE public.productos
ADD COLUMN id_categoria INTEGER;

UPDATE public.productos AS p
SET id_categoria = c.id_categoria
FROM public.categorias AS c
WHERE p.categoria = c.nombre;

ALTER TABLE public.productos
ADD CONSTRAINT fk_productos_categorias
FOREIGN KEY (id_categoria)
REFERENCES public.categorias (id_categoria);

COMMIT;
