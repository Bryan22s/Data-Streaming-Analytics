# Data: Análisis de Comportamiento de Usuarios en una Plataforma de Streaming

## Contexto

Este es un proyecto personal de análisis de datos enfocado en una plataforma de streaming (similar a Netflix o Spotify), utilizando un conjunto de datos simulado.  

La idea es entender cómo se comportan los usuarios cuando ven series o películas: qué géneros consumen más, cuánto tiempo pasan viendo contenido, desde qué dispositivos se conectan y cómo se diferencian los patrones de uso entre distintos grupos de edad y tipos de suscripción.

El objetivo principal no es replicar una plataforma real, sino practicar el ciclo completo de trabajo de un analista de datos: desde la preparación de los datos hasta la creación de un dashboard que apoye la toma de decisiones.

---

## Objetivo

El proyecto busca responder, de forma clara y visual, preguntas como:

- ¿Qué géneros de contenido acumulan más minutos vistos?
- ¿Qué grupos de edad consumen más contenido?
- ¿Qué dispositivos son los más utilizados?
- ¿Existe diferencia en el consumo entre usuarios Free y Premium?
- ¿Qué calidades de reproducción (SD, HD, 4K) se usan más en términos de tiempo visto?

Para lograrlo se sigue un flujo de trabajo donde:

- Se preparan los datos de usuarios, contenido y visualizaciones.
- Se analizan patrones de uso mediante SQL.
- Se construye un dashboard interactivo en Power BI para explorar los resultados.

---

## Stack tecnológico

- **Python**: limpieza y transformación de datos (pandas).
- **SQL**: consultas analíticas sobre las tablas limpias.
- **Power BI**: creación del dashboard interactivo.
- **CSV + Base de datos relacional (SQLite/PostgreSQL)**: almacenamiento de los datos.
- **GitHub** (opcional): documentación y control de versiones.

---

## Datos

Para este proyecto se utilizaron tres tablas principales:

### 1. Tabla de usuarios (`usuarios`)

Contiene información básica de cada usuario de la plataforma.

Campos principales (ejemplos):

- `User_ID`: identificador único del usuario.
- `Country`: país de residencia.
- `Gender`: género del usuario.
- `Age`: edad.
- `Subscription_Status`: tipo de suscripción (`Free`, `Premium`).

A partir de la edad se creó una variable agrupada:

- `grupo_edad`:
  - `13–17`
  - `18–24`
  - `25–34`
  - `35–44`
  - `45+`

### 2. Tabla de contenido (`contenido`)

Describe el contenido disponible en la plataforma.

Campos principales (ejemplos):

- `genre`: género principal (Documentary, Thriller, Sci-Fi, Action, Comedy, Drama, etc.).
- `playback_quality`: calidad de reproducción (`SD`, `HD`, `4K`).
- Otros campos informativos (por ejemplo, identificador del contenido, título, tipo, etc.) según el dataset.

### 3. Tabla de visualizaciones (`visualizaciones`)

Registra las sesiones de visualización de los usuarios. Cada fila representa una ocasión en la que un usuario vio un contenido.

Campos principales:

- `view_id`: identificador de la visualización.
- `user_id`: usuario que vio el contenido.
- `duration_watched_minutes`: minutos vistos en esa sesión.
- `device_type`: tipo de dispositivo (Smart TV, Desktop, Smartphone, Laptop, Tablet).
- Otros campos según el dataset original (fechas, IDs de contenido, etc.).

---

## Limpieza de datos

La limpieza y preparación de datos se realizó con **Python** (usando `pandas`):

- Se eliminaron filas vacías o claramente inconsistentes.
- Se convirtieron columnas al tipo correcto:
  - Edad y minutos vistos a valores numéricos.
  - Fechas y horas (cuando aplicaba) a formato de fecha/hora.
- Se crearon columnas derivadas:
  - `grupo_edad` a partir de la edad (`Age`).

Las versiones limpias de las tablas se guardaron como archivos CSV en una carpeta `data_clean` y se utilizaron tanto para el análisis en SQL como para el dashboard en Power BI.

---

## Proceso

El proyecto se desarrolló en cuatro pasos principales:

### 1. Obtención y organización de los datos

- Descarga/uso de un dataset de una aplicación de streaming.
- Separación lógica en tres tablas: `usuarios`, `contenido` y `visualizaciones`.
- Organización de la estructura del proyecto en carpetas:
  - `data_raw/`: datos originales.
  - `data_clean/`: datos limpios.
  - `notebooks/` o `scripts/`: código de Python.
  - `sql/`: consultas SQL.
  - `dashboard/`: archivo de Power BI y capturas.

### 2. Limpieza y transformación con Python

- Carga de los archivos CSV originales.
- Limpieza de valores vacíos o inválidos.
- Conversión de tipos (numéricos y fechas).
- Creación de la variable `grupo_edad`.
- Exportación de los datos limpios a nuevos CSV para su análisis posterior.

### 3. Análisis con SQL

Con las tablas limpias cargadas en una base de datos, se realizaron consultas para responder preguntas clave:

- **Minutos vistos por género**: se calcularon los minutos totales vistos para cada género de contenido.
- **Top de usuarios más activos**: se identificaron los usuarios que acumulan más minutos vistos, junto con su país y género.
- **Minutos por tipo de dispositivo**: se analizaron los minutos totales consumidos desde Smart TV, Desktop, Smartphone, Laptop y Tablet.
- **Minutos por grupo de edad**: se calculó el tiempo total consumido por cada rango de edad (`13–17`, `18–24`, `25–34`, `35–44`, `45+`).
- **Minutos por calidad de reproducción**: se agregaron los minutos vistos en SD, HD y 4K.
- **Minutos por tipo de suscripción**: se comparó el consumo total entre usuarios `Free` y `Premium`.

### 4. Construcción del dashboard en Power BI

- Conexión de las tablas limpias (`usuarios_clean`, `contenido_clean`, `visualizaciones_clean`) a Power BI.
- Creación de relaciones entre:
  - `usuarios.User_ID` y `visualizaciones.user_id`.
  - `contenido` y `visualizaciones` (según las claves disponibles).
- Definición de medidas básicas (por ejemplo, “Minutos totales vistos”).
- Diseño de visualizaciones como:
  - Gráfico de barras por género.
  - Gráfico por grupo de edad.
  - Gráfico por tipo de dispositivo.
  - Comparación Free vs Premium.
  - Tarjetas con indicadores de minutos totales y número de usuarios.
- Inclusión de filtros por país, género y otros campos para permitir la exploración interactiva de los datos.

---

## Resultados y hallazgos principales

De las consultas y del dashboard se obtuvieron los siguientes insights:

### 1. Géneros más consumidos

- Los géneros con mayor tiempo total de visualización son **Documentary**, **Thriller** y **Sci-Fi**, seguidos muy de cerca por **Action**, **Comedy** y **Drama**.
- Esto indica que los usuarios dedican una gran cantidad de tiempo a contenido documental y de suspenso/ficción, sin dejar de lado géneros más tradicionales como la acción y la comedia.

### 2. Uso por tipo de dispositivo

- Los dispositivos con mayor tiempo de visualización son:
  - **Smart TV** (primer lugar),
  - seguido por **Desktop** y **Smartphone**, con **Laptop** y **Tablet** muy cerca detrás.
- Aunque el consumo está bastante repartido, se observa una ligera preferencia por pantallas grandes (Smart TV y computadoras), lo que sugiere que muchos usuarios prefieren una experiencia de “pantalla grande” para ver contenido.

### 3. Consumo por grupo de edad

- El grupo de edad **45+** concentra, por amplio margen, la mayor cantidad de minutos vistos.
- Los grupos **35–44** y **25–34** presentan niveles de consumo similares, mientras que los rangos más jóvenes (`18–24` y `13–17`) acumulan menos minutos totales.
- Esto sugiere que los usuarios de mayor edad pasan más tiempo viendo contenido en esta plataforma, ya sea por mayor disponibilidad de tiempo o por un hábito de consumo más estable.

### 4. Calidad de reproducción

- Las tres calidades analizadas (**SD**, **HD** y **4K**) presentan volúmenes de minutos relativamente similares, con una ligera ventaja de **SD**, seguida muy de cerca por **4K** y **HD**.
- Este patrón puede reflejar una mezcla de:
  - Usuarios con buena conexión y dispositivos preparados para alta resolución.
  - Usuarios que prefieren (o solo pueden utilizar) una calidad estándar.

### 5. Tipo de suscripción (Free vs Premium)

- El tiempo total consumido por usuarios **Free** y **Premium** es muy parecido:
  - Los Premium acumulan apenas un poco más de minutos que los Free.
- Esto indica que ambos tipos de usuarios están muy comprometidos con la plataforma y consumen cantidades similares de contenido, lo cual es interesante desde el punto de vista de negocio, ya que:
  - Los usuarios Free tienen potencial de ser convertidos a planes de pago.
  - Los Premium podrían recibir beneficios adicionales personalizados para aumentar su fidelidad.

---

## Conclusiones

A partir del análisis realizado se pueden destacar varias conclusiones relevantes:

1. **Los géneros documentales y de suspenso/ficción científica son muy fuertes** en términos de tiempo de visualización, lo que podría guiar decisiones sobre licenciamiento y producción de contenido original en estos géneros.

2. **La audiencia mayor de 45 años es un segmento clave**, ya que concentra la mayor cantidad de minutos vistos. Esto abre la puerta a:
   - Diseñar contenidos y campañas específicas para este grupo.
   - Ajustar la experiencia de usuario pensando en sus preferencias y hábitos.

3. **Los dispositivos de pantalla grande (Smart TV y Desktop) son protagonistas**, lo que refuerza la importancia de garantizar una buena experiencia en estos entornos (calidad de streaming, interfaz, rendimiento).

4. **La calidad de reproducción se distribuye de forma equilibrada entre SD, HD y 4K**, lo que sugiere que la plataforma atiende usuarios con diferentes capacidades de conexión y dispositivos. En un contexto real, esto podría orientar decisiones sobre optimización de ancho de banda y soporte técnico.

5. **El consumo similar entre usuarios Free y Premium** indica que:
   - Los usuarios Free tienen un engagement alto y pueden ser un objetivo atractivo para estrategias de conversión.
   - Los Premium, aunque ya pagan, no consumen mucho más que los Free, por lo que se podría trabajar en proponer beneficios adicionales basados en su patrón de uso.

En un entorno real, estos hallazgos serían útiles para áreas como:

- **Contenido**: decisiones sobre qué géneros reforzar.
- **Marketing**: campañas segmentadas por edad, país, dispositivo o tipo de suscripción.
- **Producto y UX**: mejoras en la experiencia para los dispositivos más usados y para los segmentos más activos.

