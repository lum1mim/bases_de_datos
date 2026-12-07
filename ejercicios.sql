SELECT * 
FROM regiones;

SELECT nombre, rol, origen_lore 
FROM agentes;

SELECT nickname AS jugador, 
    nombre_real AS nombre_completo, 
    sueldo_mensual AS salario_usd 
FROM jugadores;

SELECT nickname, 
    sueldo_mensual, 
    sueldo_mensual * 12 AS sueldo_anual 
FROM jugadores;

SELECT nombre, 
    tag, 
    presupuesto_anual / 1000000 AS presupuesto_millones 
FROM equipos;

SELECT id, 
    kills, 
    assists, 
    deaths, 
    kills + assists AS participacion_ofensiva 
FROM participaciones;

SELECT nickname, pais_natal, sueldo_mensual 
FROM jugadores 
WHERE pais_natal = 'Chile';

SELECT nickname, edad, sueldo_mensual 
FROM jugadores 
WHERE sueldo_mensual > 25000;

SELECT nombre, ambientacion 
FROM mapas 
WHERE sitios_bomba = 3;

SELECT nickname, edad, sueldo_mensual 
FROM jugadores 
WHERE edad BETWEEN 19 AND 22;

SELECT nickname, pais_natal 
FROM jugadores 
WHERE pais_natal IN ('Brasil', 'Canada', 'Rusia');

SELECT * 
FROM agentes 
WHERE rol IN ('Duelista', 'Iniciador') 
AND origen_lore <> 'Desconocido';

SELECT * 
FROM partidas 
WHERE fase LIKE '%Final%' 
AND asistencia_publico > 10000;

SELECT nombre, tag, presupuesto_anual 
FROM equipos 
ORDER BY presupuesto_anual DESC;

SELECT nickname, edad, nombre_real 
FROM jugadores 
ORDER BY edad ASC;

SELECT pais_natal, nickname, sueldo_mensual 
FROM jugadores 
ORDER BY pais_natal ASC, sueldo_mensual DESC;

SELECT * 
FROM partidas 
ORDER BY fecha_partida DESC;

SELECT jugador_id, partida_id, kills, puntaje_combate 
FROM participaciones 
WHERE gano = 'S' 
ORDER BY puntaje_combate DESC;

SELECT * 
FROM patrocinios 
ORDER BY tipo_contrato ASC, monto_anual DESC;

SELECT COUNT(*) AS total_jugadores, 
    ROUND(AVG(sueldo_mensual), 2) AS sueldo_promedio, 
    MIN(sueldo_mensual) AS sueldo_minimo, 
    MAX(sueldo_mensual) AS sueldo_maximo 
FROM jugadores;

SELECT rol, COUNT(*) AS cantidad_agentes 
FROM agentes 
GROUP BY rol;

SELECT pais_natal, COUNT(*) AS cantidad_jugadores 
FROM jugadores 
GROUP BY pais_natal 
ORDER BY cantidad_jugadores DESC;

SELECT fase, 
    COUNT(*) AS partidas_jugadas, 
    ROUND(AVG(duracion_min), 1) AS duracion_promedio, 
    SUM(asistencia_publico) AS total_publico 
FROM partidas 
GROUP BY fase;

SELECT rubro, COUNT(*) AS cantidad_patrocinadores 
FROM patrocinadores 
GROUP BY rubro;

SELECT tipo_contrato, 
    COUNT(*) AS cantidad_contratos, 
    SUM(monto_anual) AS monto_total 
FROM patrocinios 
GROUP BY tipo_contrato 
ORDER BY monto_total DESC;

SELECT gano, 
    COUNT(*) AS cantidad_registros, 
    ROUND(AVG(kills), 1) AS promedio_kills, 
    ROUND(AVG(puntaje_combate), 1) AS promedio_puntaje 
FROM participaciones 
GROUP BY gano;

SELECT equipo_id, 
    COUNT(*) AS cantidad_jugadores, 
    MIN(sueldo_mensual) AS sueldo_minimo, 
    MAX(sueldo_mensual) AS sueldo_maximo, 
    SUM(sueldo_mensual) AS suma_sueldos 
FROM jugadores 
GROUP BY equipo_id;

SELECT e.nombre AS equipo, 
    e.tag, 
    e.presupuesto_anual, 
    r.nombre AS region 
FROM equipos e 
INNER JOIN regiones r ON e.region_id = r.id;

SELECT j.nickname, 
    j.sueldo_mensual, 
    e.nombre AS equipo 
FROM jugadores j 
INNER JOIN equipos e ON j.equipo_id = e.id 
ORDER BY e.nombre ASC, j.sueldo_mensual DESC;

SELECT p.id, 
    p.fase, 
    p.fecha_partida, 
    p.duracion_min, 
    m.nombre AS mapa 
FROM partidas p 
INNER JOIN mapas m ON p.mapa_id = m.id;

SELECT e.nombre AS equipo, 
    pat.nombre AS patrocinador, 
    p.tipo_contrato, 
    p.monto_anual 
FROM patrocinios p 
INNER JOIN equipos e ON p.equipo_id = e.id 
INNER JOIN patrocinadores pat ON p.patrocinador_id = pat.id;

SELECT j.nickname, 
    e.nombre AS equipo, 
    r.nombre AS region 
FROM jugadores j 
INNER JOIN equipos e ON j.equipo_id = e.id 
INNER JOIN regiones r ON e.region_id = r.id;

SELECT j.nickname, 
    a.nombre AS agente, 
    a.rol, 
    p.kills, 
    p.puntaje_combate 
FROM participaciones p 
INNER JOIN jugadores j ON p.jugador_id = j.id 
INNER JOIN agentes a ON p.agente_id = a.id 
ORDER BY p.kills DESC;

SELECT j.nickname, 
    pa.fase, 
    m.nombre AS mapa, 
    p.kills 
FROM participaciones p 
INNER JOIN jugadores j ON p.jugador_id = j.id 
INNER JOIN partidas pa ON p.partida_id = pa.id 
INNER JOIN mapas m ON pa.mapa_id = m.id 
WHERE pa.fase = 'Gran Final';

SELECT r.nombre AS region,
    SUM(e.presupuesto_anual) AS presupuesto_total
FROM regiones r
INNER JOIN equipos e ON r.id = e.region_id
GROUP BY r.nombre
ORDER BY presupuesto_total DESC;

SELECT e.nombre AS equipo,
    COUNT(p.id) AS cantidad_patrocinios,
    SUM(p.monto_anual) AS monto_total_anual
FROM equipos e
INNER JOIN patrocinios p ON e.id = p.equipo_id
GROUP BY e.nombre
ORDER BY monto_total_anual DESC;

SELECT j.nickname,
    COUNT(p.id) AS partidas_jugadas,
    SUM(p.kills) AS total_kills,
    ROUND(AVG(p.puntaje_combate), 1) AS promedio_puntaje_combate
FROM jugadores j
INNER JOIN participaciones p ON j.id = p.jugador_id
GROUP BY j.nickname
ORDER BY total_kills DESC;

SELECT a.nombre AS agente,
    a.rol,
    COUNT(p.id) AS veces_elegido,
    ROUND(AVG(p.kills), 1) AS promedio_kills
FROM agentes a
INNER JOIN participaciones p ON a.id = p.agente_id
GROUP BY a.nombre, a.rol
ORDER BY veces_elegido DESC;

SELECT m.nombre AS mapa,
    COUNT(pa.id) AS partidas_jugadas,
    ROUND(AVG(pa.duracion_min), 1) AS duracion_promedio
FROM mapas m
INNER JOIN partidas pa ON m.id = pa.mapa_id
GROUP BY m.nombre
ORDER BY duracion_promedio DESC;

SELECT e.nombre AS equipo,
    SUM(p.kills) AS total_kills_ganadas
FROM equipos e
INNER JOIN jugadores j ON e.id = j.equipo_id
INNER JOIN participaciones p ON j.id = p.jugador_id
WHERE p.gano = 'S'
GROUP BY e.nombre
ORDER BY total_kills_ganadas DESC;