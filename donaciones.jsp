<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Donaciones - Fundación Ai-Koi</title>
    <jsp:include page="/WEB-INF/views/layout/head.jsp"/>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/global.css">
    <style>
        .donaciones-container { text-align: center; padding: 40px 20px; }
        .donaciones-options { display: flex; justify-content: center; gap: 30px; flex-wrap: wrap; margin-top: 40px; }
        .donacion-card { background-color: #fff; border: 2px solid #ff9a8b; border-radius: 15px; width: 300px; padding: 30px; box-shadow: 0 8px 25px rgba(255, 107, 53, 0.15); }
        .donacion-card h3 { color: #2d6a4f; margin-bottom: 20px; }
        .donacion-card .btn { display: block; margin-top: 20px; }
    </style>
</head>
<body>
    <jsp:include page="/WEB-INF/views/layout/header.jsp"/>

    <main class="main-content">
        <div class="container">
            <div class="donaciones-container">
                <h1>Haz una Donación</h1>
                <p>Tu apoyo hace posible nuestro trabajo. Juntos podemos transformar más vidas.</p>
                
                <%-- Mensaje de éxito o error --%>
                <% String exito = request.getParameter("exito"); %>
                <% String error = request.getParameter("error"); %>
                <% if (exito != null) { %>
                    <div style="background-color: #fff5f2; border: 2px solid #ff9a8b; color: #2d6a4f; padding: 15px; border-radius: 8px; margin: 20px 0; text-align: center;">
                        <strong>¡Éxito!</strong> Tu donación ha sido registrada correctamente. Te contactaremos pronto.
                    </div>
                <% } else if (error != null) { %>
                    <div style="background-color: #f8d7da; border: 1px solid #f5c6cb; color: #721c24; padding: 15px; border-radius: 8px; margin: 20px 0; text-align: center;">
                        <strong>Error:</strong> Ocurrió un problema al registrar tu donación. Por favor intenta de nuevo.
                    </div>
                <% } %>
                
                <div class="donaciones-options">
                    <div class="donacion-card">
                        <h3>Donación Monetaria</h3>
                        <p>Contribuye económicamente para apoyar nuestros programas y servicios.</p>
                        <p><strong>Cuenta bancaria:</strong><br>BBVA: 1234567890</p>
                        <p><strong>CLABE:</strong><br>012345678901234567</p>
                        <button type="button" class="btn" onclick="mostrarPasosTransferencia()">Donar ahora</button>
                        <div id="pasosTransferencia" style="display:none; margin-top:20px; background:#fff5f2; border:2px solid #ff6b35; border-radius:8px; padding:18px; text-align:left;">
                            <strong>Paso 1:</strong> Realiza una transferencia bancaria a la cuenta:<br>
                            <b>Banco:</b> BBVA<br>
                            <b>Cuenta:</b> 1234567890<br>
                            <b>CLABE:</b> 012345678901234567<br>
                            <b>Nombre:</b> Fundación Ai-Koi A.C.<br>
                            <br>
                            <strong>Paso 2:</strong> Adjunta tu comprobante de transferencia al correo: donaciones@fundacionaikoi.org<br>
                            <strong>Paso 3:</strong> ¡Listo! Te contactaremos para agradecerte y enviarte tu recibo.<br>
                            <button type="button" class="btn" style="margin-top:10px; background:#83eb57; color:#222; border:none;" onclick="ocultarPasosTransferencia()">Regresar</button>
                        </div>
    <script>
    function mostrarPasosTransferencia() {
        document.getElementById('pasosTransferencia').style.display = 'block';
    }
    function ocultarPasosTransferencia() {
        document.getElementById('pasosTransferencia').style.display = 'none';
    }
    </script>
                    </div>
                    
                    <div class="donacion-card" id="cardEspecie">
                        <h3>Donación en Especie</h3>
                        <p>Dona ropa, alimentos, materiales educativos o productos de higiene personal.</p>
                        <p><strong>Ubicación:</strong><br>Tultitlán, Estado de México</p>
                        <button type="button" class="btn" onclick="mostrarFormularioDatos()">Donar en especie</button>
                        
                        <!-- Paso 1: Formulario de datos personales -->
                        <div id="formularioDatos" style="display:none; margin-top:20px; background:#f9fff9; border:2px solid #83eb57; border-radius:8px; padding:20px; text-align:left;">
                            <h4 style="color:#5cb85c; margin-bottom:15px;">Paso 1: Tus datos</h4>
                            <div style="margin-bottom:15px;">
                                <label for="nombreDonante" style="display:block; margin-bottom:5px; font-weight:bold;">Nombre completo:</label>
                                <input type="text" id="nombreDonante" style="width:100%; padding:8px; border:1px solid #ddd; border-radius:4px;" placeholder="Tu nombre completo">
                            </div>
                            <div style="margin-bottom:15px;">
                                <label for="correoDonante" style="display:block; margin-bottom:5px; font-weight:bold;">Correo electrónico:</label>
                                <input type="email" id="correoDonante" style="width:100%; padding:8px; border:1px solid #ddd; border-radius:4px;" placeholder="tu@email.com">
                            </div>
                            <button type="button" class="btn" onclick="validarDatosYContinuar()" style="background:#5cb85c; color:white;">Continuar</button>
                            <button type="button" class="btn" style="margin-left:10px; background:#ccc; color:#333;" onclick="cancelarDonacion()">Cancelar</button>
                        </div>
                        
                        <!-- Paso 2: Selección de qué donar -->
                        <div id="menuEspecie" style="display:none; margin-top:20px;">
                            <h4 style="color:#5cb85c; margin-bottom:15px;">Paso 2: ¿Qué deseas donar?</h4>
                            <div style="display:flex; flex-wrap:wrap; gap:12px; justify-content:center;">
                                <button type="button" class="opcion-especie" onclick="seleccionarOpcion('ropa')">
                                    <span style="font-size:2em;">👕</span><br>Ropa
                                </button>
                                <button type="button" class="opcion-especie" onclick="seleccionarOpcion('alimentos')">
                                    <span style="font-size:2em;">🍎</span><br>Alimentos
                                </button>
                                <button type="button" class="opcion-especie" onclick="seleccionarOpcion('juguetes')">
                                    <span style="font-size:2em;">🧸</span><br>Juguetes
                                </button>
                                <button type="button" class="opcion-especie" onclick="seleccionarOpcion('material escolar')">
                                    <span style="font-size:2em;">📚</span><br>Material escolar
                                </button>
                                <button type="button" class="opcion-especie" onclick="seleccionarOpcion('higiene')">
                                    <span style="font-size:2em;">🧼</span><br>Higiene
                                </button>
                                <button type="button" class="opcion-especie" onclick="seleccionarOpcion('otros')">
                                    <span style="font-size:2em;">🎁</span><br>Otros
                                </button>
                            </div>
                            <!-- Campo para especificar "otros" -->
                            <div id="especificacionOtros" style="display:none; margin-top:15px;">
                                <label for="especificacionItem" style="display:block; margin-bottom:5px; font-weight:bold;">Especifica qué vas a donar:</label>
                                <input type="text" id="especificacionItem" style="width:100%; padding:8px; border:1px solid #ddd; border-radius:4px;" placeholder="Describe el artículo...">
                            </div>
                            <button type="button" class="btn" style="margin-top:18px;" onclick="siguienteEspecie()">Siguiente</button>
                            <button type="button" class="btn" style="margin-left:10px; margin-top:18px; background:#ccc; color:#333;" onclick="regresarADatos()">Regresar</button>
                        </div>
                        
                        <!-- Paso 3: Mensaje final con dirección -->
                        <div id="mensajeEspecie" style="display:none; margin-top:20px; background:#e6ffe6; border:1px solid #83eb57; border-radius:8px; padding:18px; text-align:left;">
                            <h4 style="color:#5cb85c; margin-bottom:15px;">Paso 3: ¡Listo para tu donación!</h4>
                            <p><strong>Donante:</strong> <span id="datosPersonales"></span></p>
                            <p><strong>Donación:</strong> <span id="opcionSeleccionada"></span></p>
                            <p><strong>Dirección de entrega:</strong><br>Tultitlán, Estado de México</p>
                            <p style="background:rgba(255,255,255,0.7); padding:10px; border-radius:4px; margin-top:10px;">
                                <em><i class="fas fa-info-circle" style="color:#3a7d2c;"></i> Te contactaremos a tu correo para coordinar la entrega. ¡Gracias por tu apoyo!</em>
                            </p>
                            <button type="button" class="btn" style="background:#5cb85c; color:white;" onclick="confirmarDonacion()">Confirmar Donación</button>
                            <button type="button" class="btn" style="margin-left:10px; background:#ccc; color:#333;" onclick="regresarASeleccion()">Regresar</button>
                        </div>
                    </div>
    <style>
    .opcion-especie {
        background: #f5fff0;
        border: 2px solid #83eb57;
        border-radius: 8px;
        padding: 12px 18px;
        font-size: 1em;
        cursor: pointer;
        min-width: 90px;
        transition: background 0.2s, border 0.2s;
    }
    .opcion-especie.selected {
        background: #83eb57;
        color: #234d1a;
        border: 2px solid #3a7d2c;
    }
    </style>
    <script>
    let opcionEspecie = null;
    let datosPersonales = {};
    
    // Funciones para el flujo de donación en especie
    function mostrarFormularioDatos() {
        document.getElementById('formularioDatos').style.display = 'block';
        document.getElementById('menuEspecie').style.display = 'none';
        document.getElementById('mensajeEspecie').style.display = 'none';
        // Limpiar datos anteriores
        document.getElementById('nombreDonante').value = '';
        document.getElementById('correoDonante').value = '';
        opcionEspecie = null;
    }
    
    function validarDatosYContinuar() {
        const nombre = document.getElementById('nombreDonante').value.trim();
        const correo = document.getElementById('correoDonante').value.trim();
        
        if (!nombre) {
            alert('Por favor ingresa tu nombre completo.');
            return;
        }
        
        if (!correo) {
            alert('Por favor ingresa tu correo electrónico.');
            return;
        }
        
        // Validación básica de email
        const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
        if (!emailRegex.test(correo)) {
            alert('Por favor ingresa un correo electrónico válido.');
            return;
        }
        
        // Guardar datos
        datosPersonales = { nombre: nombre, correo: correo };
        
        // Mostrar siguiente paso
        document.getElementById('formularioDatos').style.display = 'none';
        document.getElementById('menuEspecie').style.display = 'block';
        
        // Limpiar selección anterior
        opcionEspecie = null;
        let botones = document.querySelectorAll('.opcion-especie');
        botones.forEach(btn => btn.classList.remove('selected'));
        document.getElementById('especificacionOtros').style.display = 'none';
        document.getElementById('especificacionItem').value = '';
    }
    
    function seleccionarOpcion(opcion) {
        opcionEspecie = opcion;
        let botones = document.querySelectorAll('.opcion-especie');
        botones.forEach(btn => {
            if(btn.textContent.trim().toLowerCase().includes(opcion)) {
                btn.classList.add('selected');
            } else {
                btn.classList.remove('selected');
            }
        });
        
        // Mostrar campo de especificación si es "otros"
        if (opcion === 'otros') {
            document.getElementById('especificacionOtros').style.display = 'block';
        } else {
            document.getElementById('especificacionOtros').style.display = 'none';
            document.getElementById('especificacionItem').value = '';
        }
    }
    
    function siguienteEspecie() {
        if (!opcionEspecie) {
            alert('Por favor selecciona una opción.');
            return;
        }
        
        // Si seleccionó "otros", validar especificación
        if (opcionEspecie === 'otros') {
            const especificacion = document.getElementById('especificacionItem').value.trim();
            if (!especificacion) {
                alert('Por favor especifica qué vas a donar.');
                return;
            }
        }
        
        // Mostrar mensaje final
        document.getElementById('menuEspecie').style.display = 'none';
        document.getElementById('mensajeEspecie').style.display = 'block';
        
        // Actualizar información mostrada
        document.getElementById('datosPersonales').innerHTML = datosPersonales.nombre + ' (' + datosPersonales.correo + ')';
        
        let donacionTexto = opcionEspecie.charAt(0).toUpperCase() + opcionEspecie.slice(1);
        if (opcionEspecie === 'otros') {
            const especificacion = document.getElementById('especificacionItem').value.trim();
            donacionTexto += ': ' + especificacion;
        }
        document.getElementById('opcionSeleccionada').innerHTML = donacionTexto;
    }
    
    function confirmarDonacion() {
        // Preparar datos para enviar al servidor
        let donacionTexto = opcionEspecie;
        let especificacion = '';
        
        if (opcionEspecie === 'otros') {
            especificacion = document.getElementById('especificacionItem').value.trim();
            donacionTexto = especificacion;
        }
        
        // Crear formulario para enviar datos
        const form = document.createElement('form');
        form.method = 'POST';
        form.action = '${pageContext.request.contextPath}/procesarDonacion';
        
        // Campos del formulario
        const campos = {
            'tipo': 'especie',
            'nombreDonante': datosPersonales.nombre,
            'correoDonante': datosPersonales.correo,
            'especieItem': opcionEspecie,
            'especificacionItem': especificacion
        };
        
        // Agregar campos al formulario
        for (const [nombre, valor] of Object.entries(campos)) {
            const input = document.createElement('input');
            input.type = 'hidden';
            input.name = nombre;
            input.value = valor;
            form.appendChild(input);
        }
        
        // Agregar formulario al documento y enviarlo
        document.body.appendChild(form);
        form.submit();
    }
    
    function regresarADatos() {
        document.getElementById('menuEspecie').style.display = 'none';
        document.getElementById('formularioDatos').style.display = 'block';
    }
    
    function regresarASeleccion() {
        document.getElementById('mensajeEspecie').style.display = 'none';
        document.getElementById('menuEspecie').style.display = 'block';
    }
    
    function cancelarDonacion() {
        document.getElementById('formularioDatos').style.display = 'none';
        // Limpiar datos
        datosPersonales = {};
        opcionEspecie = null;
    }
    
    function finalizarEspecie() {
        document.getElementById('mensajeEspecie').style.display = 'none';
        document.getElementById('formularioDatos').style.display = 'none';
        document.getElementById('menuEspecie').style.display = 'none';
        // Limpiar datos
        datosPersonales = {};
        opcionEspecie = null;
    }
    </script>
                    
                    <div class="donacion-card">
                        <h3>Voluntariado</h3>
                        <p>Dona tu tiempo y talento para apoyar directamente a nuestros beneficiarios.</p>
                        <p><strong>Actividades:</strong><br>Talleres, eventos, apoyo administrativo</p>
                        <a href="${pageContext.request.contextPath}/contacto.jsp" class="btn">Únete</a>
                    </div>
                </div>
            </div>
        </div>
    </main>

    <jsp:include page="/WEB-INF/views/layout/footer.jsp"/>
</body>
</html>
