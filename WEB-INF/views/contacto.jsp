<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Contacto - Fundación Ai-Koi</title>
    <jsp:include page="/WEB-INF/views/layout/head.jsp"/>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/global.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <jsp:include page="/WEB-INF/views/layout/header.jsp"/>

    <main class="main-content">
        <div class="container">
            <!-- Hero Section -->
            <div class="contact-hero">
                <h1 class="page-title">Contáctanos</h1>
                <p class="hero-subtitle">Estamos aquí para ayudarte. Comparte tus ideas, consultas o únete a nuestra misión.</p>
            </div>

            <div class="contact-container">
                <!-- Contact Information Card -->
                <div class="contact-info-card">
                    <div class="card">
                        <div class="card-header">
                            <h3><i class="fas fa-info-circle"></i> Información de Contacto</h3>
                        </div>
                        <div class="card-body">
                            <div class="contact-info-item">
                                <div class="info-icon">
                                    <i class="fas fa-map-marker-alt"></i>
                                </div>
                                <div class="info-content">
                                    <h5>Dirección</h5>
                                    <p>
                                        <a href="https://www.google.com/search?client=safari&sca_esv=b3f6a4e4ace9f962&hl=es-mx&sxsrf=AE3TifPwF45QtQIKo0J-yMz-PX1mKp5Mzw%3A1752848317854&kgmid=%2Fg%2F11j0qzt46n&q=Fundación%20Ai%20Koi%20A.C.&shndl=30&source=sh%2Fx%2Floc%2Fact%2Fm1%2F3&kgs=01388979c144d5d9" 
                                           target="_blank" class="location-link">
                                            Tultitlán, Estado de México
                                        </a>
                                    </p>
                                </div>
                            </div>

                            <div class="contact-info-item">
                                <div class="info-icon">
                                    <i class="fas fa-phone"></i>
                                </div>
                                <div class="info-content">
                                    <h5>Teléfono</h5>
                                    <p><a href="tel:+525610152625">+52 56 1015 2625</a></p>
                                </div>
                            </div>

                            <div class="contact-info-item">
                                <div class="info-icon">
                                    <i class="fas fa-envelope"></i>
                                </div>
                                <div class="info-content">
                                    <h5>Correo Electrónico</h5>
                                    <p><a href="mailto:fundacion.aikoi@gmail.com">fundacion.aikoi@gmail.com</a></p>
                                </div>
                            </div>

                            <div class="contact-info-item">
                                <div class="info-icon">
                                    <i class="fas fa-clock"></i>
                                </div>
                                <div class="info-content">
                                    <h5>Horario de Atención</h5>
                                    <p>Lunes a Viernes<br><strong>9:00 AM - 6:00 PM</strong></p>
                                </div>
                            </div>

                            <!-- Social Media Links -->
                            <div class="contact-social">
                                <h5><i class="fas fa-share-alt"></i> Síguenos</h5>
                                <div class="social-links">
                                    <a href="https://www.facebook.com/share/1AiBUiVeJ7/" target="_blank" title="Facebook">
                                        <i class="fab fa-facebook-f"></i>
                                    </a>
                                    <a href="https://www.instagram.com/fundacionaikoi?igsh=MWhqbmxseGc1YzM3Zw==" target="_blank" title="Instagram">
                                        <i class="fab fa-instagram"></i>
                                    </a>
                                    <a href="https://x.com/FundacionAiKoi?t=vLcn9VEvJ_8k7qF1vofXBA&s=08" target="_blank" title="Twitter">
                                        <i class="fab fa-twitter"></i>
                                    </a>
                                    <a href="https://youtube.com/@fundacionaikoi7305?si=woSR_MO6YOMlnNhR" target="_blank" title="YouTube">
                                        <i class="fab fa-youtube"></i>
                                    </a>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Contact Form Card -->
                <div class="contact-form-card">
                    <div class="card">
                        <div class="card-header">
                            <h3><i class="fas fa-paper-plane"></i> Envíanos un Mensaje</h3>
                        </div>
                        <div class="card-body">
                            <!-- Mostrar mensajes de éxito o error -->
                            <% if (request.getAttribute("exito") != null) { %>
                                <div class="alert alert-success" role="alert">
                                    <i class="fas fa-check-circle"></i>
                                    <%= request.getAttribute("exito") %>
                                </div>
                            <% } %>
                            
                            <% if (request.getAttribute("error") != null) { %>
                                <div class="alert alert-danger" role="alert">
                                    <i class="fas fa-exclamation-triangle"></i>
                                    <%= request.getAttribute("error") %>
                                </div>
                            <% } %>
                            
                            <form action="${pageContext.request.contextPath}/ProcesarContactoServlet" method="post" class="contact-form">
                                <div class="form-row">
                                    <div class="form-group">
                                        <label for="nombre" class="form-label">
                                            <i class="fas fa-user"></i> Nombre Completo *
                                        </label>
                                        <input type="text" id="nombre" name="nombre" class="form-control" placeholder="Ingresa tu nombre completo" required>
                                    </div>
                                </div>

                                <div class="form-row">
                                    <div class="form-group">
                                        <label for="correo" class="form-label">
                                            <i class="fas fa-envelope"></i> Correo Electrónico *
                                        </label>
                                        <input type="email" id="correo" name="correo" class="form-control" placeholder="tu@ejemplo.com" required>
                                    </div>
                                </div>

                                <div class="form-row">
                                    <div class="form-group">
                                        <label for="telefono" class="form-label">
                                            <i class="fas fa-phone"></i> Teléfono (Opcional)
                                        </label>
                                        <input type="tel" id="telefono" name="telefono" class="form-control" placeholder="+52 55 1234 5678">
                                    </div>
                                </div>

                                <div class="form-row">
                                    <div class="form-group">
                                        <label for="asunto" class="form-label">
                                            <i class="fas fa-tag"></i> Asunto *
                                        </label>
                                        <select id="asunto" name="asunto" class="form-control" required>
                                            <option value="">Selecciona un asunto...</option>
                                            <option value="Informacion General">📋 Información General</option>
                                            <option value="Donaciones">💝 Donaciones</option>
                                            <option value="Voluntariado">🤝 Voluntariado</option>
                                            <option value="Servicios">🏥 Servicios de Salud</option>
                                            <option value="Alianzas">🤝 Alianzas Estratégicas</option>
                                            <option value="Otros">💬 Otros</option>
                                        </select>
                                    </div>
                                </div>

                                <div class="form-row">
                                    <div class="form-group">
                                        <label for="mensaje" class="form-label">
                                            <i class="fas fa-comment"></i> Mensaje *
                                        </label>
                                        <textarea id="mensaje" name="mensaje" class="form-control" rows="6" 
                                                placeholder="Cuéntanos cómo podemos ayudarte o cómo te gustaría colaborar con nosotros..." required></textarea>
                                    </div>
                                </div>

                                <div class="form-row">
                                    <button type="submit" class="btn btn-primary btn-submit">
                                        <i class="fas fa-paper-plane"></i>
                                        Enviar Mensaje
                                    </button>
                                </div>
                            </form>
                        </div>
                    </div>
                </div>

                <!-- Map Card -->
                <div class="contact-map-card">
                    <div class="card">
                        <div class="card-header">
                            <h3><i class="fas fa-map-marked-alt"></i> Nuestra Ubicación</h3>
                        </div>
                        <div class="card-body p-0">
                            <div class="map-container">
                                <iframe src="https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d3763.315123456789!2d-99.176123456789!3d19.456123456789!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x85d1f123456789ab%3A0x123456789abcdef!2sFundación%20Ai%20Koi%20A.C.!5e0!3m2!1ses-419!2smx!4v1752848317854!5m2!1ses-419!2smx" 
                                        width="100%" 
                                        height="350" 
                                        style="border:0; border-radius: 0 0 var(--border-radius-lg) var(--border-radius-lg);" 
                                        allowfullscreen="" 
                                        loading="lazy" 
                                        referrerpolicy="no-referrer-when-downgrade">
                                </iframe>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </main>

    <style>
        /* Contact Page Specific Styles - TEMA PROFESIONAL */
        .contact-hero {
            text-align: center;
            margin-bottom: 50px;
            padding: 50px 0;
            background: linear-gradient(135deg, var(--background-dark) 0%, var(--slate) 100%);
            color: var(--white);
            border-radius: var(--border-radius-xl);
            box-shadow: var(--shadow-xl);
        }
        
        .contact-hero h1 {
            color: var(--primary-light);
            margin-bottom: 15px;
        }
        
        .hero-subtitle {
            font-size: var(--font-size-lg);
            margin-top: 15px;
            opacity: 0.9;
            max-width: 600px;
            margin-left: auto;
            margin-right: auto;
            color: var(--gray-200);
        }
        
        .contact-container {
            display: grid;
            grid-template-columns: 1fr 1fr;
            grid-template-rows: auto auto;
            gap: 30px;
            margin-bottom: 40px;
        }
        
        .contact-info-card {
            grid-column: 1;
            grid-row: 1 / 3;
        }
        
        .contact-form-card {
            grid-column: 2;
            grid-row: 1;
        }
        
        .contact-map-card {
            grid-column: 2;
            grid-row: 2;
        }
        
        /* Contact Info Styles */
        .contact-info-item {
            display: flex;
            gap: 20px;
            margin-bottom: 30px;
            padding: 25px;
            background: var(--surface-color);
            border-radius: var(--border-radius);
            border-left: 4px solid var(--primary-color);
            box-shadow: var(--shadow-sm);
            transition: var(--transition);
        }
        
        .contact-info-item:hover {
            transform: translateY(-3px);
            box-shadow: var(--shadow);
        }
        
        .info-icon {
            width: 50px;
            height: 50px;
            background: var(--primary-color);
            color: var(--white);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            flex-shrink: 0;
            box-shadow: 0 2px 8px rgba(131,235,87,0.10);
        }
        
        .info-content h5 {
            margin-bottom: 8px;
            color: var(--gray-800);
            font-weight: 600;
        }
        
        .info-content p {
            color: var(--gray-600);
            margin: 0;
            line-height: 1.5;
        }
        
        .info-content a {
            color: #5bbd2a;
            text-decoration: none;
            transition: var(--transition);
        }
        
        .info-content a:hover {
            color: var(--primary-color);
            text-decoration: underline;
        }
        
        .location-link {
            font-weight: 500;
        }
        
        /* Social Media Links */
        .contact-social {
            margin-top: 30px;
            padding-top: 25px;
            border-top: 2px solid var(--gray-200);
        }
        
        .contact-social h5 {
            margin-bottom: 15px;
            color: var(--gray-800);
            display: flex;
            align-items: center;
            gap: 10px;
        }
        
        .social-links {
            display: flex;
            gap: 15px;
        }
        
        .social-links a {
            width: 45px;
            height: 45px;
            display: flex;
            align-items: center;
            justify-content: center;
            background: #5bbd2a;
            color: #fff;
            border-radius: 50%;
            transition: var(--transition);
            text-decoration: none;
            box-shadow: 0 2px 8px rgba(131,235,87,0.10);
        }
        
        .social-links a:hover {
            background: var(--primary-color);
            color: var(--white);
            transform: translateY(-2px);
            box-shadow: 0 0.5rem 1rem rgba(45, 106, 79, 0.18);
        }
        
        /* Form Styles */
        .contact-form {
            display: flex;
            flex-direction: column;
            gap: 25px;
        }
        
        /* Alert Styles */
        .alert {
            padding: 20px;
            margin-bottom: 25px;
            border-radius: var(--border-radius);
            display: flex;
            align-items: center;
            gap: 12px;
            font-weight: 500;
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
            animation: slideInDown 0.5s ease-out;
        }
        
        .alert-success {
            background: linear-gradient(135deg, rgba(116, 198, 157, 0.15) 0%, rgba(116, 198, 157, 0.08) 100%);
            color: var(--gray-800);
            border: 2px solid var(--primary-light);
            border-left: 6px solid var(--primary-color);
        }
        
        .alert-success i {
            color: var(--primary-color);
            font-size: 1.2em;
        }
        
        .alert-danger {
            background: linear-gradient(135deg, #f8d7da 0%, #f5c2c7 100%);
            color: #721c24;
            border: 2px solid #f5c2c7;
            border-left: 6px solid #dc3545;
        }
        
        .alert-danger i {
            color: #dc3545;
            font-size: 1.2em;
        }
        
        @keyframes slideInDown {
            from {
                opacity: 0;
                transform: translateY(-20px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }
        
        .form-row {
            display: flex;
            gap: 20px;
        }
        
        .form-group {
            flex: 1;
        }
        
        .form-label {
            display: flex;
            align-items: center;
            gap: 8px;
            margin-bottom: 8px;
            font-weight: 500;
            color: #ff6b35;
        }
        
        .form-control {
            width: 100%;
            padding: 12px 16px;
            font-size: var(--font-size-base);
            border: 2px solid var(--primary-light);
            border-radius: var(--border-radius);
            background-color: var(--white);
            transition: var(--transition);
        }
        
        .form-control:focus {
            outline: none;
            border-color: var(--primary-color);
            box-shadow: 0 0 0 3px rgba(45, 106, 79, 0.18);
        }
        
        .form-control:hover {
            border-color: #5bbd2a;
        }
        
        select.form-control {
            cursor: pointer;
        }
        
        textarea.form-control {
            resize: vertical;
            min-height: 120px;
        }
        
        .btn-submit {
            padding: 15px 30px;
            font-size: var(--font-size-lg);
            font-weight: 600;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
            align-self: flex-start;
            min-width: 200px;
            background: linear-gradient(135deg, var(--primary-color) 0%, var(--primary-dark) 100%);
            color: var(--white);
            border: none;
            border-radius: var(--border-radius);
            box-shadow: 0 2px 8px rgba(45, 106, 79, 0.10);
            transition: background 0.2s, color 0.2s;
        }
        
        .btn-submit:hover {
            background: var(--primary-dark);
            color: var(--white);
            transform: translateY(-2px);
            box-shadow: 0 8px 32px rgba(131,235,87,0.18);
        }
        
        /* Map Container */
        .map-container {
            border-radius: 0 0 var(--border-radius-lg) var(--border-radius-lg);
            overflow: hidden;
        }
        
        /* Responsive Design */
        @media (max-width: 1024px) {
            .contact-container {
                grid-template-columns: 1fr;
                grid-template-rows: auto;
            }
            
            .contact-info-card,
            .contact-form-card,
            .contact-map-card {
                grid-column: 1;
                grid-row: auto;
            }
        }
        
        @media (max-width: 768px) {
            .contact-hero {
                padding: 30px 20px;
            }
            
            .hero-subtitle {
                font-size: var(--font-size-base);
            }
            
            .contact-info-item {
                flex-direction: column;
                text-align: center;
                gap: 15px;
            }
            
            .form-row {
                flex-direction: column;
                gap: 0;
            }
            
            .btn-submit {
                align-self: stretch;
                min-width: auto;
            }
        }
        
        @media (max-width: 480px) {
            .social-links {
                justify-content: center;
                flex-wrap: wrap;
            }
            
            .contact-info-item {
                margin-bottom: 20px;
                padding: 15px;
            }
        }
    </style>

    <script>
        // Limpiar formulario si se envió exitosamente
        document.addEventListener('DOMContentLoaded', function() {
            const alertSuccess = document.querySelector('.alert-success');
            if (alertSuccess) {
                // Si hay mensaje de éxito, limpiar el formulario
                const form = document.querySelector('.contact-form');
                if (form) {
                    form.reset();
                }
                
                // Auto-scroll hacia el mensaje de éxito
                alertSuccess.scrollIntoView({ behavior: 'smooth', block: 'center' });
                
                // Auto-dismiss después de 8 segundos
                setTimeout(function() {
                    alertSuccess.style.opacity = '0';
                    setTimeout(function() {
                        alertSuccess.style.display = 'none';
                    }, 300);
                }, 8000);
            }
            
            // Validación del formulario
            const contactForm = document.querySelector('.contact-form');
            if (contactForm) {
                contactForm.addEventListener('submit', function(e) {
                    const nombre = document.getElementById('nombre').value.trim();
                    const correo = document.getElementById('correo').value.trim();
                    const asunto = document.getElementById('asunto').value;
                    const mensaje = document.getElementById('mensaje').value.trim();
                    
                    if (!nombre || !correo || !asunto || !mensaje) {
                        e.preventDefault();
                        alert('Por favor completa todos los campos obligatorios.');
                        return;
                    }
                    
                    // Validar formato de email
                    const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
                    if (!emailRegex.test(correo)) {
                        e.preventDefault();
                        alert('Por favor ingresa un correo electrónico válido.');
                        return;
                    }
                    
                    // Deshabilitar el botón de envío para evitar doble envío
                    const submitBtn = contactForm.querySelector('.btn-submit');
                    submitBtn.disabled = true;
                    submitBtn.innerHTML = '<i class="fas fa-spinner fa-spin"></i> Enviando...';
                });
            }
        });
    </script>

    <jsp:include page="/WEB-INF/views/layout/footer.jsp"/>
</body>
</html>
