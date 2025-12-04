
-- consultas_analiticas.sql
-- Consultas de análisis para el proyecto de streaming
-- Tablas usadas:
--   "usuarios"         (User_ID, Session_ID, Country, Age, Gender, Device_ID, Device_Type, Location, Subscription_Status)
--   "contenido"        (User_ID, Genre, Playback_Quality, Languages)
--   "visualizaciones"  (User_ID, Session_ID, Device_ID, Device_Type, Duration_Watched (minutes))



- ---------------------------------------------------------
-- 1. Minutos vistos por género de contenido
-- Pregunta: ¿Qué géneros acumulan más minutos vistos?
-- ---------------------------------------------------------
SELECT 
    c."genre",
    SUM(v."duration_watched_minutes") AS minutos_totales
FROM "visualizaciones" v
JOIN "contenido" c 
    ON v."user_id" = c."user_id"
GROUP BY c."genre"
ORDER BY minutos_totales DESC;



-- ---------------------------------------------------------
-- 2. Top 10 usuarios que más minutos han visto
-- Pregunta: ¿Quiénes son los usuarios más activos por tiempo de visualización?
-- ---------------------------------------------------------
SELECT 
    u."User_ID",
    u."Country",
    u."Gender",
    SUM(v."duration_watched_minutes") AS minutos_totales
FROM "visualizaciones" v
JOIN "usuarios" u 
    ON v."user_id" = u."User_ID"
GROUP BY 
    u."User_ID",
    u."Country",
    u."Gender"
ORDER BY minutos_totales DESC
LIMIT 10;


-- ---------------------------------------------------------
-- 3. Minutos vistos por tipo de dispositivo
-- Pregunta: ¿Qué tipo de dispositivo se usa más para consumir contenido?
-- ---------------------------------------------------------
SELECT 
    v."Device_Type",
    SUM(v."Duration_Watched (minutes)") AS minutos_totales
FROM "visualizaciones" v
GROUP BY v."Device_Type"
ORDER BY minutos_totales DESC;



-- ---------------------------------------------------------
-- 4. Minutos vistos por grupo de edad
-- Pregunta: ¿Qué grupo de edad consume más minutos?
-- ---------------------------------------------------------
SELECT 
    CASE
        WHEN u."Age" BETWEEN 13 AND 17 THEN '13-17'
        WHEN u."Age" BETWEEN 18 AND 24 THEN '18-24'
        WHEN u."Age" BETWEEN 25 AND 34 THEN '25-34'
        WHEN u."Age" BETWEEN 35 AND 44 THEN '35-44'
        ELSE '45+'
    END AS grupo_edad,
    SUM(v."duration_watched_minutes") AS minutos_totales
FROM "visualizaciones" v
JOIN "usuarios" u
    ON v."user_id" = u."User_ID"
GROUP BY grupo_edad
ORDER BY minutos_totales DESC;


-- ---------------------------------------------------------
-- 5. Minutos vistos por calidad de reproducción
-- Pregunta: ¿Qué calidad de reproducción se usa más (SD, HD, 4K, etc.)?
-- ---------------------------------------------------------
SELECT 
    c."playback_quality",
    SUM(v."duration_watched_minutes") AS minutos_totales
FROM "visualizaciones" v
JOIN "contenido" c
    ON v."user_id" = c."user_id"
GROUP BY c."playback_quality"
ORDER BY minutos_totales DESC;




-- 6. Minutos vistos por tipo de suscripción
-- Pregunta: ¿Qué tipo de suscripción genera más minutos vistos?

SELECT 
    u."Subscription_Status",
    SUM(v."duration_watched_minutes") AS minutos_totales
FROM "visualizaciones" v
JOIN "usuarios" u
    ON v."user_id" = u."User_ID"
GROUP BY u."Subscription_Status"
ORDER BY minutos_totales DESC;
