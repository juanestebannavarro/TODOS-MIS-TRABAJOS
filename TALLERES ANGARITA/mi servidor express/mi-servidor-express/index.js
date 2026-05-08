// index.js – Tu primer servidor Express

// 1. Importar Express
const express = require('express');


// 2. Crear la aplicación
const app = express();


// 3. Definir el puerto
const PORT = 3000;


// 4. Crear una ruta GET en '/'
app.get('/', (req, res) => {
res.send('¡Hola Mundo desde Express! n');
});


// 5. Iniciar el servidor
app.listen(PORT, () => {
console.log(`Servidor corriendo en http://localhost:${PORT}`);
});