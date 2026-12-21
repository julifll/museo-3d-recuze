# Museo 3D ReCuZe

Aplicación web cliente-servidor para un museo escolar de réplicas impresas en 3D de piezas de la cultura Zenú. Funciona en una **red local sin internet**: un computador actúa como servidor, un router distribuye el Wi-Fi y los visitantes acceden desde celulares o desde un quiosco. Cada pieza física tiene un código QR que abre su ficha, y el visitante gana puntos por descubrirlas.

Proyecto de etapa productiva del programa Tecnología en Análisis y Desarrollo de Software (SENA, ficha 2977344), desarrollado en la Institución Educativa San José de Jaraquiel (Montería, Córdoba) para el macroproyecto Museo 3D-ReCuZe.

---

## 1. Módulos

| Módulo | Función | Ruta |
|---|---|---|
| Quiosco | Registro de visitantes, elección de apodo y consulta de "Mi recorrido" (puntos, posición y piezas descubiertas) | `/quiosco/` |
| Galería y Bóveda Zenú | Catálogo de piezas, ficha y video; registro de descubrimientos por QR o por código escrito | `/galeria/` |
| Contenido | Imágenes y videos de las piezas | `/contenido/` |
| Administración | Puntos por pieza, contraseñas, desbloqueo de usuarios y borrado de datos. Solo accesible desde el equipo servidor | `/admin/` |

---

## 2. Arquitectura

```
 Celulares y quiosco ──Wi-Fi──► Router (192.168.0.1) ──► Servidor (192.168.0.200)
                                                               │
                                                     Node.js + Express (puerto 3000)
                                                     páginas estáticas + API REST
                                                               │
                                                     MariaDB (XAMPP): museo_recuze_db
```

Express sirve las páginas estáticas y la API desde el mismo origen, por lo que el frontend usa rutas relativas (`/api/...`). No se usan CDN ni servicios externos: fuentes, íconos e imágenes se incluyen en el proyecto.

### Tecnologías

| Capa | Tecnología |
|---|---|
| Frontend | HTML5, CSS3 y JavaScript sin frameworks |
| Servidor | Node.js 20 o superior (probado con 24) y Express 5 |
| Base de datos | MariaDB 10.4 (XAMPP) con el cliente `mysql2` |
| Seguridad | `bcrypt` (contraseñas), `dotenv` (secretos), consultas parametrizadas |
| Códigos QR | Paquete `qrcode` (solo para generar la hoja imprimible) |

---

## 3. Estructura del repositorio

```
museo_recuze/
├── appquiosco/            Quiosco (index.html, css/, js/)
├── galeria-web/           Galería y Bóveda Zenú
├── admin/                 Panel de administración
├── contenido/             imagenes/ (versionadas) y videos/ (no se versionan)
├── database/
│   ├── esquema.sql        Estructura de las tablas (sin datos)
│   ├── datos_piezas.sql   Las 8 piezas con sus fichas actualizadas
│   └── seed_piezas.sql    Carga inicial antigua (obsoleta; no usar sobre la base actual)
├── server/
│   ├── server.js          Arranque, rutas y API pública
│   ├── admin.js           API y protección del panel de administración
│   ├── validaciones.js    Reglas de validación de los datos recibidos
│   ├── apodos.js          Generador de apodos (animal + cualidad)
│   ├── limiteIntentos.js  Limitador de intentos fallidos
│   ├── db.js              Pool de conexiones a la base de datos
│   ├── scripts/generar_qr.js
│   ├── .env.example
│   └── package.json
├── respaldos/             Copias de la base de datos (no se versiona)
├── qr/                    Hoja de QR generada con generar_qr.js (no se versiona)
├── iniciar_museo.bat      Inicia el servidor con reinicio automático
├── respaldar.bat          Crea una copia de la base de datos
└── restaurar.bat          Restaura la base desde una copia
```

---

## 4. Modelo de datos

Base de datos `museo_recuze_db` (InnoDB, `utf8mb4`).

| Tabla | Campos principales | Restricciones |
|---|---|---|
| `visitante` | `id_visitante`, `nombre`, `apellido`, `apodo`, `lugar_residencia`, `edad`, `numero_identificacion`, `correo`, `password_hash`, `grado`, `autoriza_datos`, `fecha_registro` | `numero_identificacion` único; `apodo` único; `correo` opcional y único |
| `pieza3d` | `id_pieza`, `slug`, `nombre_pieza`, `categoria`, `resena_historica`, `ruta_imagen`, `ruta_video`, `codigo_qr`, `puntos`, `suma_puntos`, `activa`, `periodo`, `material_original`, `procedencia`, `dimensiones`, `fuente` | `codigo_qr` y `slug` únicos |
| `registrogamificacion` | `id_descubrimiento`, `id_visitante`, `id_pieza`, `puntos_obtenidos`, `metodo` (`qr` o `codigo_manual`), `fecha_hora` | Único `(id_visitante, id_pieza)`; claves foráneas con `ON DELETE CASCADE` |

`suma_puntos = 0` indica que la pieza solo muestra su ficha y no registra puntos.

---

## 5. API

API pública (`server.js`):

| Método y ruta | Descripción |
|---|---|
| `GET /api/apodos` | Devuelve tres apodos libres para elegir en el registro (503 si no quedan) |
| `POST /api/visitantes` | Registra un visitante; valida los datos antes de guardar |
| `POST /api/login` | Ingreso a "Mi recorrido" con documento y contraseña; devuelve apodo, grado, puntos, posición en su grado y piezas descubiertas |
| `POST /api/descubrimientos` | Registra el descubrimiento de una pieza (`numero_identificacion`, `codigo`, `metodo`) |
| `GET /api/ranking?grado=` | Ranking de los 10 primeros (apodo, grado y puntos), con filtro opcional por grado |

Respuestas de `POST /api/descubrimientos`:

| Código | Situación |
|---|---|
| 201 | Descubrimiento registrado; devuelve ficha, puntos y total acumulado |
| 200 | Pieza que hoy no suma puntos; devuelve solo la ficha |
| 400 | Documento, código o método inválidos |
| 404 | Código de pieza no encontrado o documento no registrado |
| 409 | La pieza ya fue descubierta por ese visitante |
| 500 | Error interno |

Otras respuestas: `POST /api/visitantes` devuelve 400 con los errores por campo, 409 si el documento, el correo o el apodo ya existen y 201 al registrar; `POST /api/login` devuelve 401 (documento o contraseña incorrectos, con un solo mensaje para no revelar qué documentos existen) y 429 tras 5 fallos con el mismo documento.

API de administración (`admin.js`, montada en `/api/admin`). Todas las rutas exigen el encabezado `x-admin-clave` y solo responden desde el equipo servidor (403 desde otros equipos; 503 si `ADMIN_CLAVE` tiene menos de 8 caracteres):

| Método y ruta | Descripción |
|---|---|
| `GET /api/admin/estado` | Comprueba la clave |
| `GET /api/admin/piezas` | Lista las piezas con sus puntos y estado |
| `PATCH /api/admin/piezas/:id` | Cambia `suma_puntos` y/o `puntos` (0 a 1000) |
| `GET /api/admin/visitantes?q=` | Busca por documento, apodo, nombre o apellido; sin texto, los 50 más recientes |
| `POST /api/admin/visitantes/:id/clave` | Asigna una contraseña nueva y quita el bloqueo |
| `POST /api/admin/visitantes/:id/desbloquear` | Quita el bloqueo por intentos sin cambiar la contraseña |
| `POST /api/admin/visitantes/:id/reiniciar-puntos` | Borra los descubrimientos de un visitante |
| `DELETE /api/admin/visitantes/:id` | Borra un visitante y, por cascada, sus descubrimientos |
| `POST /api/admin/cierre/reiniciar-puntos` | Borra todos los descubrimientos (confirmación: `REINICIAR`) |
| `POST /api/admin/cierre/borrar-visitantes` | Borra todos los visitantes (confirmación: `BORRAR`) |

### Reglas de validación (servidor)

| Dato | Regla |
|---|---|
| Documento | Solo dígitos, de 6 a 20 |
| Nombre y apellido | De 2 a 50 caracteres |
| Lugar de residencia | De 3 a 100 caracteres |
| Edad | Entero de 1 a 120 |
| Contraseña | De 4 a 8 caracteres; se almacena con bcrypt |
| Correo | Opcional |
| Apodo | Propuesto por el servidor; único |
| Grado | Debe pertenecer a la lista definida (prejardín a 11.°) |
| Autorización de datos | Obligatoria |

---

## 6. Requisitos

- Windows con Node.js LTS.
- XAMPP con MariaDB (instalado en `C:\xampp`).
- Navegador moderno.
- Internet únicamente para instalar paquetes la primera vez.

---

## 7. Instalación

1. Copiar el proyecto a una carpeta sin espacios, por ejemplo `C:\museo_recuze`.
2. En `server`, instalar dependencias:
   ```
   npm install
   ```
3. En phpMyAdmin, crear la base `museo_recuze_db` (cotejamiento `utf8mb4_general_ci`) e importar los datos. Para una base nueva: importar `database/esquema.sql` y luego `database/datos_piezas.sql` (estructura y piezas, sin visitantes). Para recuperar una base ya usada: `restaurar.bat` con un archivo de `respaldos/`.
4. Crear el usuario de la aplicación con permisos mínimos:
   ```sql
   CREATE USER IF NOT EXISTS 'museo_app'@'localhost' IDENTIFIED BY '<clave>';
   GRANT SELECT, INSERT, UPDATE, DELETE ON museo_recuze_db.* TO 'museo_app'@'localhost';
   FLUSH PRIVILEGES;
   ```
5. Copiar `server/.env.example` a `server/.env` y completar:

   | Variable | Descripción |
   |---|---|
   | `PORT` | Puerto del servidor (3000) |
   | `DB_HOST` | Host de la base (`localhost`) |
   | `DB_USER` / `DB_PASSWORD` | Credenciales de la aplicación |
   | `DB_NAME` | `museo_recuze_db` |
   | `ADMIN_CLAVE` | Clave del panel de administración (mínimo 8 caracteres) |

6. Iniciar con `iniciar_museo.bat` o, desde `server`, `npm start` (`npm run dev` para desarrollo).
7. Verificar en `http://localhost:3000/quiosco/`. Debe abrirse por el puerto 3000 y no con extensiones como Live Server, porque la API solo existe en ese puerto.

---

## 8. Despliegue en red local

Configuración usada en el despliegue:

| Elemento | Valor |
|---|---|
| Router | Cisco DPC3825, red Wi-Fi de 2.4 GHz |
| IP del router | `192.168.0.1` |
| IP fija del servidor | `192.168.0.200`, máscara `255.255.255.0`, puerta de enlace `192.168.0.1` |
| Rango DHCP | `.10` a `.128` (la IP del servidor queda fuera) |
| Firewall de Windows | Regla de entrada TCP 3000, perfil Privado |
| Perfil de red | Privado |

Regla de firewall:

```
New-NetFirewallRule -DisplayName "Museo 3D ReCuZe" -Direction Inbound -Protocol TCP -LocalPort 3000 -Action Allow -Profile Private
```

Recomendaciones de operación:

- MySQL como servicio en XAMPP.
- `iniciar_museo.bat` en `shell:startup`; energía configurada para no suspender con corriente conectada.
- Desactivar los datos móviles en los celulares: Android puede abandonar un Wi-Fi sin internet.
- Wi-Fi con WPA2-Personal (AES), clave larga, WPS desactivado y contraseña de administración del router distinta de la predeterminada.

---

## 9. Códigos QR

Cada QR contiene la dirección completa de la pieza:

```
http://192.168.0.200:3000/galeria/?pieza=AVE-47#boveda-zenu
```

Generación (desde `server`):

```
node scripts/generar_qr.js 192.168.0.200
```

Se crea `qr/hoja-qr.html`, con un QR por pieza activa y su código impreso debajo. Si cambia la IP del servidor, los QR deben regenerarse.

---

## 10. Respaldos

- **Respaldar:** `respaldar.bat` crea `respaldos\museo_FECHA.sql` (`mysqldump` con `--single-transaction`).
- **Restaurar:** arrastrar el `.sql` sobre `restaurar.bat`. Reemplaza todos los datos de la base, que debe existir. El usuario `museo_app` no viaja en el respaldo y se crea aparte.
- **Compatibilidad entre versiones de MariaDB:** un respaldo creado con MariaDB 10.11 o superior inicia con la línea `/*M!999999\- enable the sandbox mode */`, que MariaDB 10.4 no reconoce y provoca `ERROR at line 1: Unknown command '\-'`. Se resuelve eliminando esa primera línea del archivo antes de restaurar.
- **Mantenimiento de piezas:** las fichas se editan en la tabla `pieza3d`; no ejecutar de nuevo `seed_piezas.sql` sobre una base en uso porque reemplaza el catálogo.
- **Cierre del año escolar:** el panel de administración permite reiniciar puntos o borrar visitantes (requiere escribir `REINICIAR` o `BORRAR`).

---

## 11. Seguridad y privacidad

- El servidor valida todos los datos recibidos y calcula los puntos; el navegador no los define.
- Consultas SQL parametrizadas.
- Contraseñas cifradas con bcrypt.
- Los textos se muestran con `textContent` para evitar inyección de código en pantalla.
- Bloqueo de 5 minutos tras 5 intentos fallidos de ingreso (`limiteIntentos.js`). Se cuenta por documento y no por IP, porque el quiosco es un único equipo usado por todos los visitantes. El estado se guarda en la memoria del servidor y se reinicia al apagarlo.
- El panel `/admin/` solo responde desde el equipo servidor (403 desde otros equipos), exige `ADMIN_CLAVE` (comparada en tiempo constante) y limita los intentos con un contador propio.
- Las confirmaciones de borrado masivo (`REINICIAR`, `BORRAR`) evitan acciones por clic accidental.
- Los secretos están en `.env`, excluido del repositorio junto con `respaldos/`, `qr/` y `contenido/videos/`.

Datos de menores (Ley 1581 de 2012):

- Se solicitan solo los datos necesarios; el correo es opcional.
- El ranking y las pantallas públicas muestran el apodo, no el nombre.
- El tratamiento de datos reales requiere la autorización de los acudientes. Las pruebas se realizaron con datos ficticios.

Limitaciones conocidas:

- La red usa `http` sin cifrado, aceptable en una red local cerrada.
- La Bóveda Zenú solicita solo el documento para agilizar el recorrido; los puntos son un juego y no una calificación.

---

## 12. Solución de problemas

| Síntoma | Revisión |
|---|---|
| El celular no abre la página | Conexión a la red del museo, datos móviles apagados, servidor encendido, regla de firewall, IP `192.168.0.200` y contraseña correcta del router |
| El quiosco no conecta con el servidor | Abrir por `localhost:3000`, no por Live Server |
| Error de base de datos al iniciar | MySQL en verde en XAMPP; credenciales del `.env` |
| `/admin/` responde 403 | Comportamiento esperado fuera del equipo servidor |
| El QR no abre la pieza | Se generó con otra IP; regenerar e imprimir |
| `restaurar.bat` falla con `Unknown command '\-'` | Eliminar la primera línea del `.sql` (ver sección 10); el mensaje final del `.bat` es genérico |
| Error 1064 al crear el usuario | Escribir `'museo_app'@'localhost'` sin espacios alrededor de la `@` |

---

## 13. Trabajo futuro

- QR de acceso directo al quiosco y a la galería.
- Mostrar los puntos solo después de ver la información de la pieza.
- Reubicar el ranking en pantallas pequeñas y evitar el doble envío del formulario.
- Categoría para docentes y directivos en el registro.
- Mejorar el rendimiento con muchas conexiones simultáneas.
- Edición de fichas y alta de piezas desde el panel de administración.
- Quitar automáticamente la línea de compatibilidad de MariaDB en `restaurar.bat`.

---

## 14. Créditos

- Desarrollo: Juliana Flórez Llorente, aprendiz SENA (ficha 2977344).
- Institución: Institución Educativa San José de Jaraquiel, grupo de investigación SPARCJ.
- Fichas de las piezas basadas en el Museo del Oro (Banco de la República), citadas en el campo `fuente`.
