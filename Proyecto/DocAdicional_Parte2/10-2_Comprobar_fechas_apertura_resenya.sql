USE restaurantes;

  SELECT re.pk_resenya,
         r.pk_restaurante,
         r.nombre_restaurante,
         r.fecha_apertura,
         re.fecha_resenya,
         DATEDIFF(re.fecha_resenya, r.fecha_apertura) AS diferencia_dias
    FROM resenyas re
         INNER JOIN restaurantes r 
                    ON re.fk_restaurante = r.pk_restaurante
   WHERE (r.fecha_apertura IS NOT NULL AND re.fecha_resenya < r.fecha_apertura)
         OR re.fecha_resenya > CURDATE()
ORDER BY diferencia_dias ASC
;

/* 
   Resultados de la consulta:
   - Si la consulta devuelve 0 filas: Todos los registros existentes cumplen la 
                                      regla temporal y puedes crear el trigger directamente.
   - Si devuelve alguna fila: Muestra el ID de la reseña (pk_resenya), el restaurante afectado y los días 
                                      de desfase (diferencia_dias negativo si es anterior a la apertura) 
                                      para que se pueda corregir esas fechas con un UPDATE antes de activar 
                                      el trigger.
*/