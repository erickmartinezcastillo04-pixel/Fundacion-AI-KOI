<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Donar - Fundación Ai-Koi</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/global.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <h1>Realiza tu Donación</h1>
    <%-- Mensaje de éxito o error --%>
    <% String exito = request.getParameter("exito"); %>
    <% String error = request.getParameter("error"); %>
    <% if (exito != null) { %>
        <div style="color: green; font-weight: bold;">¡Donación registrada correctamente!</div>
    <% } else if (error != null) { %>
        <div style="color: red; font-weight: bold;">Ocurrió un error al registrar la donación. Intenta de nuevo.</div>
    <% } %>

    <form id="formDonacion" action="procesarDonacion" method="post">
        <label for="tipo">Tipo de donación:</label>
        <select id="tipo" name="tipo" required onchange="mostrarWizard()">
            <option value="">Selecciona...</option>
            <option value="monetaria">Monetaria</option>
            <option value="especie">En especie</option>
            <option value="voluntariado">Voluntariado</option>
        </select><br><br>

        <!-- Paso 1: Datos personales -->
        <div id="wizardPaso1" style="display:none; margin-bottom:20px; padding:15px; border:2px solid #83eb57; background:#f9fff9;">
            <h3 style="color:#5bbd2a;">Paso 1: Tus datos</h3>
            <div style="margin-bottom:10px;">
                <label for="nombreDonante">Nombre completo:</label><br>
                <input type="text" id="nombreDonante" name="nombreDonante" required style="width:100%; padding:8px; margin-top:5px;">
            </div>
            <div style="margin-bottom:15px;">
                <label for="correoDonante">Correo electrónico:</label><br>
                <input type="email" id="correoDonante" name="correoDonante" required style="width:100%; padding:8px; margin-top:5px;">
            </div>
            <button type="button" onclick="siguientePasoWizard(2)" style="background:#5bbd2a; color:white; padding:10px 20px; border:none; border-radius:5px; cursor:pointer;">Continuar</button>
        </div>

        <!-- Paso 2: Selección de ítem a donar -->
        <div id="wizardPaso2" style="display:none; margin-bottom:20px; padding:15px; border:2px solid #83eb57; background:#f9fff9;">
            <h3 style="color:#5bbd2a;">Paso 2: ¿Qué deseas donar?</h3>
            <div style="margin-bottom:10px;">
                <label for="especieItem">Selecciona el tipo de donación:</label><br>
                <select id="especieItem" name="especieItem" onchange="mostrarEspecificacion()" style="width:100%; padding:8px; margin-top:5px;">
                    <option value="">Selecciona...</option>
                    <option value="ropa">Ropa</option>
                    <option value="alimentos">Alimentos</option>
                    <option value="juguetes">Juguetes</option>
                    <option value="material escolar">Material escolar</option>
                    <option value="otros">Otros</option>
                </select>
            </div>
            
            <!-- Campo para especificar "otros" -->
            <div id="especificacionOtros" style="display:none; margin-top:10px;">
                <label for="especificacionItem">Especifica qué vas a donar:</label><br>
                <input type="text" id="especificacionItem" name="especificacionItem" placeholder="Describe el artículo..." style="width:100%; padding:8px; margin-top:5px;">
            </div>
            
            <button type="button" onclick="siguientePasoWizard(3)" style="background:#5bbd2a; color:white; padding:10px 20px; border:none; border-radius:5px; cursor:pointer; margin-top:15px;">Continuar</button>
        </div>

        <!-- Paso 3: Dirección de entrega -->
        <div id="wizardPaso3" style="display:none; margin-bottom:10px;">
            <h3>Paso 3: Dirección de entrega</h3>
            <div style="background:#e6ffe6; border:1px solid #83eb57; padding:15px; margin-top:5px; border-radius: 8px;">
                <div style="display: flex; align-items: center; margin-bottom: 10px;">
                    <i class="fas fa-map-marker-alt" style="color: #5bbd2a; margin-right: 10px; font-size: 1.2em;"></i>
                    <strong>Dirección de entrega:</strong>
                </div>
                <p style="margin: 0; line-height: 1.6;">
                    <strong>Fundación Ai-Koi A.C.</strong><br>
                    Tultitlán, Estado de México<br>
                </p>
                <br>
                <div style="background: rgba(255,255,255,0.7); padding: 10px; border-radius: 4px;">
                    <em><i class="fas fa-info-circle" style="color: #3a7d2c;"></i> Por favor, acude a esta dirección para entregar tu donación en especie. Te contactaremos para coordinar la entrega. ¡Gracias por tu apoyo!</em>
                </div>
            </div>
            <button type="submit" style="background: #5bbd2a; color: white; border: none; padding: 10px 20px; border-radius: 5px; margin-top: 15px; cursor: pointer;">Registrar Donación</button>
        </div>

        <!-- Otros tipos de donación -->
        <div id="otrosTipos" style="display:none; margin-bottom:10px;">
            <div id="montoMonetario" style="margin-bottom:10px;">
                <div id="instruccionesPago" style="background:#e6ffe6; border:1px solid #83eb57; padding:10px; margin-top:5px;">
                    <strong>Paso 1:</strong> Realiza una transferencia bancaria a la cuenta:<br>
                    <b>Banco:</b> BANCO EJEMPLO<br>
                    <b>Cuenta:</b> 1234567890<br>
                    <b>CLABE:</b> 012345678901234567<br>
                    <b>Nombre:</b> Fundación Ai-Koi A.C.<br>
                    <br>
                    <strong>Paso 2:</strong> Adjunta tu comprobante de transferencia al correo: donaciones@fundacionaikoi.org<br>
                    <strong>Paso 3:</strong> ¡Listo! Te contactaremos para agradecerte y enviarte tu recibo.<br>
                </div>
            </div>
            <label for="descripcion">Descripción:</label>
            <textarea id="descripcion" name="descripcion"></textarea><br>
            <button type="submit">Donar</button>
        </div>
    </form>

    <script>
    function mostrarWizard() {
        var tipo = document.getElementById('tipo').value;
        
        // Ocultar todos los elementos
        document.getElementById('wizardPaso1').style.display = 'none';
        document.getElementById('wizardPaso2').style.display = 'none';
        document.getElementById('wizardPaso3').style.display = 'none';
        document.getElementById('otrosTipos').style.display = 'none';
        
        if (tipo === 'especie') {
            // Limpiar campos del wizard
            document.getElementById('especieItem').value = '';
            document.getElementById('nombreDonante').value = '';
            document.getElementById('correoDonante').value = '';
            document.getElementById('especificacionItem').value = '';
            
            // Mostrar primer paso del wizard
            document.getElementById('wizardPaso1').style.display = 'block';
        } else if (tipo === 'monetaria' || tipo === 'voluntariado') {
            document.getElementById('otrosTipos').style.display = 'block';
        }
    }

    function mostrarEspecificacion() {
        var especie = document.getElementById('especieItem').value;
        var divEspecificacion = document.getElementById('especificacionOtros');
        var inputEspecificacion = document.getElementById('especificacionItem');
        
        if (especie === 'otros') {
            divEspecificacion.style.display = 'block';
            inputEspecificacion.required = true;
        } else {
            divEspecificacion.style.display = 'none';
            inputEspecificacion.required = false;
            inputEspecificacion.value = '';
        }
    }

    function siguientePasoWizard(paso) {
        if (paso === 2) {
            var nombre = document.getElementById('nombreDonante').value.trim();
            var correo = document.getElementById('correoDonante').value.trim();
            if (!nombre || !correo) {
                alert('Por favor completa tu nombre y correo electrónico.');
                return;
            }
            document.getElementById('wizardPaso1').style.display = 'none';
            document.getElementById('wizardPaso2').style.display = 'block';
        } else if (paso === 3) {
            var especie = document.getElementById('especieItem').value;
            if (!especie) {
                alert('Selecciona qué deseas donar.');
                return;
            }
            if (especie === 'otros') {
                var especificacion = document.getElementById('especificacionItem').value.trim();
                if (!especificacion) {
                    alert('Por favor especifica qué artículo vas a donar.');
                    return;
                }
            }
            document.getElementById('wizardPaso2').style.display = 'none';
            document.getElementById('wizardPaso3').style.display = 'block';
        }
    }

    // Inicialización al cargar la página
    window.onload = function() {
        document.getElementById('wizardPaso1').style.display = 'none';
        document.getElementById('wizardPaso2').style.display = 'none';
        document.getElementById('wizardPaso3').style.display = 'none';
        document.getElementById('otrosTipos').style.display = 'none';
    };
    </script>
    <jsp:include page="/WEB-INF/views/layout/footer.jsp"/>
</body>
</html>
