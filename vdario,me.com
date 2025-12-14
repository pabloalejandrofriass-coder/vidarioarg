<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8" />
  <title>Navegador Web con IA – Creador Automático</title>
  <style>
    body { margin: 0; font-family: Arial, sans-serif; height: 100vh; display: flex; flex-direction: column; }
    header { background: #111; color: #fff; padding: 10px; text-align: center; }
    main { flex: 1; display: flex; }
    .panel { width: 33.3%; padding: 10px; box-sizing: border-box; }
    textarea, input { width: 100%; box-sizing: border-box; }
    textarea { height: 85%; font-family: monospace; }
    iframe { width: 100%; height: 100%; border: 1px solid #ccc; }
    button { width: 100%; padding: 10px; margin-top: 5px; cursor: pointer; }
  </style>
</head>
<body>
  <header>
    <b>Navegador Web con IA (Gratis)</b><br>
    Decís lo que querés → se genera el código → se ve en pantalla
  </header>

  <main>
    <!-- Panel IA -->
    <div class="panel">
      <h3>🤖 Instrucciones a la IA</h3>
      <input id="orden" placeholder="Ej: crear una web con un título y un botón" />
      <button onclick="generarCodigo()">Generar Web</button>
      <p><small>La IA convierte texto en código automáticamente.</small></p>
    </div>

    <!-- Panel Código -->
    <div class="panel">
      <h3>💻 Código generado</h3>
      <textarea id="codigo"></textarea>
    </div>

    <!-- Panel Pantalla -->
    <div class="panel">
      <h3>🖥️ Resultado en vivo</h3>
      <iframe id="pantalla"></iframe>
    </div>
  </main>

  <script>
    function generarCodigo() {
      const orden = document.getElementById('orden').value.toLowerCase();
      let html = '<!DOCTYPE html><html><head><title>Web IA</title></head><body>';

      if (orden.includes('título') || orden.includes('titulo')) {
        html += '<h1>Mi página creada por IA</h1>';
      }
      if (orden.includes('botón') || orden.includes('boton')) {
        html += '<button onclick="alert(\'Hola!\')">Click aquí</button>';
      }
      if (orden.includes('texto')) {
        html += '<p>Este contenido fue generado automáticamente.</p>';
      }
      if (orden.includes('fondo')) {
        html += '<style>body{background:#ddeeff;}</style>';
      }

      html += '</body></html>';

      document.getElementById('codigo').value = html;
      document.getElementById('pantalla').srcdoc = html;
    }
  </script>
</body>
</html>
