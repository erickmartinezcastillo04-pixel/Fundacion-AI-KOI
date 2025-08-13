<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Eventos - Fundación Ai-Koi</title>
    <jsp:include page="/WEB-INF/views/layout/head.jsp"/>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/global.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <jsp:include page="/WEB-INF/views/layout/header.jsp"/>

    <main class="main-content">
        <!-- Hero Section -->
        <section class="events-hero">
            <div class="container">
                <div class="hero-content">
                    <div class="hero-badge">
                        <i class="fas fa-calendar-alt"></i>
                        <span>Nuestros Eventos</span>
                    </div>
                    <h1 class="hero-title">Eventos y Actividades</h1>
                    <p class="hero-subtitle">
                        Únete a nuestras actividades y sé parte del cambio. Cada evento es una oportunidad 
                        para aprender, compartir y contribuir a nuestra misión de inclusión social.
                    </p>
                </div>
            </div>
        </section>

        <!-- Events Filter -->
        <section class="events-filter">
            <div class="container">
                <div class="filter-tabs">
                    <button class="filter-tab active" data-filter="all">
                        <i class="fas fa-calendar"></i>
                        Todos los Eventos
                    </button>
                    <button class="filter-tab" data-filter="upcoming">
                        <i class="fas fa-clock"></i>
                        Próximos
                    </button>
                    <button class="filter-tab" data-filter="workshops">
                        <i class="fas fa-chalkboard-teacher"></i>
                        Talleres
                    </button>
                    <button class="filter-tab" data-filter="fundraising">
                        <i class="fas fa-heart"></i>
                        Recaudación
                    </button>
                </div>
            </div>
        </section>

        <!-- Events Grid -->
        <section class="events-grid">
            <div class="container">
                <div class="events-container">
                    <!-- Event Card 1 -->
                    <div class="event-card upcoming workshops" data-aos="fade-up">
                        <img src="${pageContext.request.contextPath}/images/taller-de-inclusion-laboral.png" alt="Taller de Inclusión Laboral" class="event-img" style="width:100%;height:auto;border-radius:16px 16px 0 0;object-fit:cover;">
                        <div class="event-date">
                            <div class="date-day">25</div>
                            <div class="date-month">JUL</div>
                            <div class="date-year">2025</div>
                        </div>
                        <div class="event-content">
                            <div class="event-category workshops">
                                <i class="fas fa-chalkboard-teacher"></i>
                                <span>Taller</span>
                            </div>
                            <h3 class="event-title">Taller de Inclusión Laboral</h3>
                            <p class="event-description">
                                Aprende técnicas y estrategias para facilitar la inserción laboral de personas 
                                con discapacidad. Dirigido a empleadores y profesionales de recursos humanos.
                            </p>
                            <div class="event-details">
                                <div class="event-time">
                                    <i class="fas fa-clock"></i>
                                    <span>10:00 - 14:00</span>
                                </div>
                                <div class="event-location">
                                    <i class="fas fa-map-marker-alt"></i>
                                    <span>Sede Fundación</span>
                                </div>
                            </div>
                            <div class="event-actions">
                                <button class="btn btn-primary" onclick="abrirModalInscripcion('Taller de Inclusión Laboral', 'inscribirse')">Inscribirse</button>
                                <button class="btn btn-outline" onclick="mostrarDetalles('Taller de Inclusión Laboral')">Más Info</button>
                            </div>
                        </div>
                    </div>

                    <!-- Event Card 2 -->
                    <div class="event-card upcoming fundraising" data-aos="fade-up" data-aos-delay="100">
                        <img src="${pageContext.request.contextPath}/images/kilometro-del-juguete.png" alt="Kilómetro del Juguete" class="event-img" style="width:100%;height:auto;border-radius:16px 16px 0 0;object-fit:cover;">
                        <div class="event-date">
                            <div class="date-day">02</div>
                            <div class="date-month">AGO</div>
                            <div class="date-year">2025</div>
                        </div>
                        <div class="event-content">
                            <div class="event-category fundraising">
                                <i class="fas fa-heart"></i>
                                <span>Recaudación</span>
                            </div>
                            <h3 class="event-title">Kilómetro del Juguete</h3>
                            <p class="event-description">
                                Campaña de recolección de juguetes para niños en situación vulnerable. 
                                Únete a nosotros y ayuda a llevar sonrisas a quienes más lo necesitan.
                            </p>
                            <div class="event-details">
                                <div class="event-time">
                                    <i class="fas fa-clock"></i>
                                    <span>09:00 - 17:00</span>
                                </div>
                                <div class="event-location">
                                    <i class="fas fa-map-marker-alt"></i>
                                    <span>Centro Comercial Plaza Norte</span>
                                </div>
                            </div>
                            <div class="event-actions">
                                <button class="btn btn-primary" onclick="abrirModalInscripcion('Kilómetro del Juguete', 'participar')">Participar</button>
                                <button class="btn btn-outline" onclick="mostrarDetalles('Kilómetro del Juguete')">Más Info</button>
                            </div>
                        </div>
                    </div>

                    <!-- Event Card 3 -->
                    <div class="event-card upcoming" data-aos="fade-up" data-aos-delay="200">
                        <img src="${pageContext.request.contextPath}/images/dia-de-la-mujer-emprendedora.png" alt="Día de la Mujer Emprendedora" class="event-img" style="width:100%;height:auto;border-radius:16px 16px 0 0;object-fit:cover;">
                        <div class="event-date">
                            <div class="date-day">08</div>
                            <div class="date-month">AGO</div>
                            <div class="date-year">2025</div>
                        </div>
                        <div class="event-content">
                            <div class="event-category community">
                                <i class="fas fa-users"></i>
                                <span>Comunitario</span>
                            </div>
                            <h3 class="event-title">Día de la Mujer Emprendedora</h3>
                            <p class="event-description">
                                Celebramos el empoderamiento femenino con talleres de emprendimiento, 
                                conferencias inspiradoras y networking para mujeres en situación de vulnerabilidad.
                            </p>
                            <div class="event-details">
                                <div class="event-time">
                                    <i class="fas fa-clock"></i>
                                    <span>08:00 - 16:00</span>
                                </div>
                                <div class="event-location">
                                    <i class="fas fa-map-marker-alt"></i>
                                    <span>Auditorio Municipal</span>
                                </div>
                            </div>
                            <div class="event-actions">
                                <button class="btn btn-primary" onclick="abrirModalInscripcion('Día de la Mujer Emprendedora', 'registrarse')">Registrarse</button>
                                <button class="btn btn-outline" onclick="mostrarDetalles('Día de la Mujer Emprendedora')">Más Info</button>
                            </div>
                        </div>
                    </div>

                    <!-- Event Card 4 -->
                    <div class="event-card upcoming fundraising" data-aos="fade-up" data-aos-delay="300">
                        <img src="${pageContext.request.contextPath}/images/te-abrigamos-con-amor.png" alt="Te Abrigamos con Amor" class="event-img" style="width:100%;height:auto;border-radius:16px 16px 0 0;object-fit:cover;">
                        <div class="event-date">
                            <div class="date-day">15</div>
                            <div class="date-month">AGO</div>
                            <div class="date-year">2025</div>
                        </div>
                        <div class="event-content">
                            <div class="event-category fundraising">
                                <i class="fas fa-heart"></i>
                                <span>Solidaridad</span>
                            </div>
                            <h3 class="event-title">Te Abrigamos con Amor</h3>
                            <p class="event-description">
                                Campaña de recolección de ropa de invierno para familias necesitadas. 
                                Dona prendas en buen estado y ayuda a que nadie pase frío este invierno.
                            </p>
                            <div class="event-details">
                                <div class="event-time">
                                    <i class="fas fa-clock"></i>
                                    <span>08:00 - 18:00</span>
                                </div>
                                <div class="event-location">
                                    <i class="fas fa-map-marker-alt"></i>
                                    <span>Múltiples puntos de recolección</span>
                                </div>
                            </div>
                            <div class="event-actions">
                                <button class="btn btn-primary" onclick="abrirModalInscripcion('Te Abrigamos con Amor', 'donar')">Donar</button>
                                <button class="btn btn-outline" onclick="mostrarDetalles('Te Abrigamos con Amor')">Ver Puntos</button>
                            </div>
                        </div>
                    </div>

                    <!-- Event Card 5 -->
                    <div class="event-card upcoming workshops" data-aos="fade-up">
                        <img src="${pageContext.request.contextPath}/images/cuidados-basicos-para-cuidadores.png" alt="Cuidados Básicos para Cuidadores" class="event-img" style="width:100%;height:auto;border-radius:16px 16px 0 0;object-fit:cover;">
                        <div class="event-date">
                            <div class="date-day">22</div>
                            <div class="date-month">AGO</div>
                            <div class="date-year">2025</div>
                        </div>
                        <div class="event-content">
                            <div class="event-category workshops">
                                <i class="fas fa-hands-helping"></i>
                                <span>Taller</span>
                            </div>
                            <h3 class="event-title">Cuidados Básicos para Cuidadores</h3>
                            <p class="event-description">
                                Taller dirigido a familiares y cuidadores de personas con discapacidad. 
                                Aprende técnicas de cuidado, manejo del estrés y autocuidado del cuidador.
                            </p>
                            <div class="event-details">
                                <div class="event-time">
                                    <i class="fas fa-clock"></i>
                                    <span>14:00 - 18:00</span>
                                </div>
                                <div class="event-location">
                                    <i class="fas fa-map-marker-alt"></i>
                                    <span>Centro de Capacitación</span>
                                </div>
                            </div>
                            <div class="event-actions">
                                <button class="btn btn-primary" onclick="abrirModalInscripcion('Cuidados Básicos para Cuidadores', 'inscribirse')">Inscribirse</button>
                                <button class="btn btn-outline" onclick="mostrarDetalles('Cuidados Básicos para Cuidadores')">Más Info</button>
                            </div>
                        </div>
                    </div>

                    <!-- Event Card 6 -->
                    <div class="event-card upcoming" data-aos="fade-up" data-aos-delay="100">
                        <img src="${pageContext.request.contextPath}/images/seminario-de-educacion-inclusiva.png" alt="Seminario de Educación Inclusiva" class="event-img" style="width:100%;height:auto;border-radius:16px 16px 0 0;object-fit:cover;">
                        <div class="event-date">
                            <div class="date-day">05</div>
                            <div class="date-month">SEP</div>
                            <div class="date-year">2025</div>
                        </div>
                        <div class="event-content">
                            <div class="event-category workshops">
                                <i class="fas fa-graduation-cap"></i>
                                <span>Educativo</span>
                            </div>
                            <h3 class="event-title">Seminario de Educación Inclusiva</h3>
                            <p class="event-description">
                                Expertos compartirán estrategias para implementar modelos educativos inclusivos. 
                                Dirigido a educadores, padres de familia y profesionales de la educación.
                            </p>
                            <div class="event-details">
                                <div class="event-time">
                                    <i class="fas fa-clock"></i>
                                    <span>09:00 - 17:00</span>
                                </div>
                                <div class="event-location">
                                    <i class="fas fa-map-marker-alt"></i>
                                    <span>Universidad Tecnológica</span>
                                </div>
                            </div>
                            <div class="event-actions">
                                <button class="btn btn-primary" onclick="abrirModalInscripcion('Seminario de Educación Inclusiva', 'registrarse')">Registrarse</button>
                                <button class="btn btn-outline" onclick="mostrarDetalles('Seminario de Educación Inclusiva')">Programa</button>
                            </div>
                        </div>
                    </div>

                    <!-- Event Card 7 -->
                    <div class="event-card upcoming" data-aos="fade-up" data-aos-delay="200">
                        <img src="${pageContext.request.contextPath}/images/carrera-inclusiva.png" alt="Carrera Inclusiva 5K" class="event-img" style="width:100%;height:auto;border-radius:16px 16px 0 0;object-fit:cover;">
                        <div class="event-date">
                            <div class="date-day">12</div>
                            <div class="date-month">SEP</div>
                            <div class="date-year">2025</div>
                        </div>
                        <div class="event-content">
                            <div class="event-category community">
                                <i class="fas fa-running"></i>
                                <span>Deportivo</span>
                            </div>
                            <h3 class="event-title">Carrera Inclusiva 5K</h3>
                            <p class="event-description">
                                Carrera deportiva inclusiva donde participan personas con y sin discapacidad. 
                                Promovemos el deporte adaptado y la integración a través del ejercicio.
                            </p>
                            <div class="event-details">
                                <div class="event-time">
                                    <i class="fas fa-clock"></i>
                                    <span>07:00 - 11:00</span>
                                </div>
                                <div class="event-location">
                                    <i class="fas fa-map-marker-alt"></i>
                                    <span>Parque Metropolitano</span>
                                </div>
                            </div>
                            <div class="event-actions">
                                <button class="btn btn-primary" onclick="abrirModalInscripcion('Carrera Inclusiva 5K', 'inscribirse')">Inscribirse</button>
                                <button class="btn btn-outline">Reglamento</button>
                            </div>
                        </div>
                    </div>

                    <!-- Event Card 8 -->
                    <div class="event-card upcoming fundraising" data-aos="fade-up" data-aos-delay="300">
                        <img src="${pageContext.request.contextPath}/images/cena-benefica-de-gala.png" alt="Cena Benéfica de Gala" class="event-img" style="width:100%;height:auto;border-radius:16px 16px 0 0;object-fit:cover;">
                        <div class="event-date">
                            <div class="date-day">20</div>
                            <div class="date-month">SEP</div>
                            <div class="date-year">2025</div>
                        </div>
                        <div class="event-content">
                            <div class="event-category fundraising">
                                <i class="fas fa-utensils"></i>
                                <span>Beneficencia</span>
                            </div>
                            <h3 class="event-title">Cena Benéfica de Gala</h3>
                            <p class="event-description">
                                Elegante cena benéfica para recaudar fondos destinados a nuestros programas. 
                                Una noche de música, gastronomía y solidaridad en apoyo a nuestra causa.
                            </p>
                            <div class="event-details">
                                <div class="event-time">
                                    <i class="fas fa-clock"></i>
                                    <span>19:00 - 23:00</span>
                                </div>
                                <div class="event-location">
                                    <i class="fas fa-map-marker-alt"></i>
                                    <span>Hotel Gran Presidente</span>
                                </div>
                            </div>
                            <div class="event-actions">
                                <button class="btn btn-primary" onclick="abrirModalInscripcion('Cena Benéfica de Gala', 'registrarse')">Reservar Mesa</button>
                                <button class="btn btn-outline">Detalles</button>
                            </div>
                        </div>
                    </div>

                    <!-- Event Card 9 -->
                    <div class="event-card upcoming workshops" data-aos="fade-up">
                        <img src="${pageContext.request.contextPath}/images/taller-de-arte-terapia.png" alt="Taller de Arte Terapia" class="event-img" style="width:100%;height:auto;border-radius:16px 16px 0 0;object-fit:cover;">
                        <div class="event-date">
                            <div class="date-day">03</div>
                            <div class="date-month">OCT</div>
                            <div class="date-year">2025</div>
                        </div>
                        <div class="event-content">
                            <div class="event-category workshops">
                                <i class="fas fa-palette"></i>
                                <span>Arte Terapia</span>
                            </div>
                            <h3 class="event-title">Taller de Arte Terapia</h3>
                            <p class="event-description">
                                Sesiones de arte terapia para personas con discapacidad intelectual y sus familias. 
                                Expresión artística como herramienta de comunicación y desarrollo emocional.
                            </p>
                            <div class="event-details">
                                <div class="event-time">
                                    <i class="fas fa-clock"></i>
                                    <span>15:00 - 17:00</span>
                                </div>
                                <div class="event-location">
                                    <i class="fas fa-map-marker-alt"></i>
                                    <span>Taller de Arte</span>
                                </div>
                            </div>
                            <div class="event-actions">
                                <button class="btn btn-primary" onclick="abrirModalInscripcion('Taller de Arte Terapia', 'inscribirse')">Apuntarse</button>
                                <button class="btn btn-outline">Requisitos</button>
                            </div>
                        </div>
                    </div>

                    <!-- Event Card 10 -->
                    <div class="event-card upcoming" data-aos="fade-up" data-aos-delay="100">
                        <img src="${pageContext.request.contextPath}/images/festival-de-talentos-especiales.png" alt="Festival de Talentos Especiales" class="event-img" style="width:100%;height:auto;border-radius:16px 16px 0 0;object-fit:cover;">
                        <div class="event-date">
                            <div class="date-day">15</div>
                            <div class="date-month">OCT</div>
                            <div class="date-year">2025</div>
                        </div>
                        <div class="event-content">
                            <div class="event-category community">
                                <i class="fas fa-gift"></i>
                                <span>Celebración</span>
                            </div>
                            <h3 class="event-title">Festival de Talentos Especiales</h3>
                            <p class="event-description">
                                Celebración anual donde nuestros beneficiarios muestran sus talentos artísticos, 
                                musicales y deportivos. Una fiesta de inclusión, alegría y reconocimiento.
                            </p>
                            <div class="event-details">
                                <div class="event-time">
                                    <i class="fas fa-clock"></i>
                                    <span>16:00 - 20:00</span>
                                </div>
                                <div class="event-location">
                                    <i class="fas fa-map-marker-alt"></i>
                                    <span>Teatro de la Ciudad</span>
                                </div>
                            </div>
                            <div class="event-actions">
                                <button class="btn btn-primary" onclick="abrirModalInscripcion('Festival de Talentos Especiales', 'registrarse')">Reservar Lugar</button>
                                <button class="btn btn-outline">Ver Programa</button>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <!-- Newsletter Section -->
        <section class="events-newsletter">
            <div class="container">
                <div class="newsletter-content">
                    <h2 class="newsletter-title">No Te Pierdas Ningún Evento</h2>
                    <p class="newsletter-subtitle">
                        Suscríbete a nuestro boletín y recibe notificaciones sobre próximos eventos, 
                        talleres y actividades especiales.
                    </p>
                    <form class="newsletter-form">
                        <div class="form-group">
                            <input type="email" placeholder="Tu correo electrónico" class="form-control" required>
                            <button type="submit" class="btn btn-primary">
                                <i class="fas fa-paper-plane"></i>
                                Suscribirse
                            </button>
                        </div>
                    </form>
                </div>
            </div>
        </section>
    </main>

    <!-- Modal de Inscripción a Eventos -->
    <div id="modalInscripcion" class="modal-overlay" style="display: none;">
        <div class="modal-container">
            <div class="modal-header">
                <h3 id="modalTitulo">Inscribirse al Evento</h3>
                <button class="modal-close" onclick="cerrarModal()">&times;</button>
            </div>
            <div class="modal-body">
                <form id="formInscripcionEvento">
                    <div class="form-row">
                        <div class="form-group">
                            <label for="nombreCompleto" class="form-label">
                                <i class="fas fa-user"></i> Nombre Completo *
                            </label>
                            <input type="text" id="nombreCompleto" name="nombreCompleto" class="form-control" 
                                   placeholder="Ingresa tu nombre completo" required>
                        </div>
                    </div>

                    <div class="form-row">
                        <div class="form-group col-half">
                            <label for="correoElectronico" class="form-label">
                                <i class="fas fa-envelope"></i> Correo Electrónico *
                            </label>
                            <input type="email" id="correoElectronico" name="correoElectronico" class="form-control" 
                                   placeholder="tu@ejemplo.com" required>
                        </div>
                        <div class="form-group col-half">
                            <label for="telefono" class="form-label">
                                <i class="fas fa-phone"></i> Teléfono *
                            </label>
                            <input type="tel" id="telefono" name="telefono" class="form-control" 
                                   placeholder="+52 55 1234 5678" required>
                        </div>
                    </div>

                    <div class="form-row">
                        <div class="form-group col-half">
                            <label for="edad" class="form-label">
                                <i class="fas fa-calendar"></i> Edad
                            </label>
                            <input type="number" id="edad" name="edad" class="form-control" 
                                   placeholder="Tu edad" min="1" max="100">
                        </div>
                        <div class="form-group col-half">
                            <label for="ocupacion" class="form-label">
                                <i class="fas fa-briefcase"></i> Ocupación
                            </label>
                            <input type="text" id="ocupacion" name="ocupacion" class="form-control" 
                                   placeholder="Tu ocupación">
                        </div>
                    </div>

                    <div class="form-row">
                        <div class="form-group">
                            <label for="motivoParticipacion" class="form-label">
                                <i class="fas fa-comment"></i> ¿Por qué te interesa participar?
                            </label>
                            <textarea id="motivoParticipacion" name="motivoParticipacion" class="form-control" rows="3"
                                      placeholder="Cuéntanos qué te motiva a participar en este evento..."></textarea>
                        </div>
                    </div>

                    <div class="form-row">
                        <div class="form-group">
                            <label for="necesidadesEspeciales" class="form-label">
                                <i class="fas fa-wheelchair"></i> Necesidades Especiales o Comentarios
                            </label>
                            <textarea id="necesidadesEspeciales" name="necesidadesEspeciales" class="form-control" rows="2"
                                      placeholder="Si tienes alguna necesidad especial o comentario adicional..."></textarea>
                        </div>
                    </div>

                    <div class="form-row checkbox-row">
                        <label class="checkbox-container">
                            <input type="checkbox" id="aceptaTerminos" name="aceptaTerminos" required>
                            <span class="checkmark"></span>
                            Acepto los términos y condiciones de participación
                        </label>
                    </div>

                    <div class="form-row checkbox-row">
                        <label class="checkbox-container">
                            <input type="checkbox" id="aceptaComunicaciones" name="aceptaComunicaciones">
                            <span class="checkmark"></span>
                            Acepto recibir comunicaciones sobre futuros eventos
                        </label>
                    </div>

                    <input type="hidden" id="eventoNombre" name="eventoNombre">
                    <input type="hidden" id="tipoAccion" name="tipoAccion">

                    <div class="modal-actions">
                        <button type="button" class="btn btn-outline" onclick="cerrarModal()">Cancelar</button>
                        <button type="submit" class="btn btn-primary">
                            <i class="fas fa-paper-plane"></i>
                            <span id="btnTextoAccion">Inscribirse</span>
                        </button>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <!-- Modal de Confirmación -->
    <div id="modalConfirmacion" class="modal-overlay" style="display: none;">
        <div class="modal-container modal-success">
            <div class="modal-header">
                <h3>¡Gracias por tu Interés!</h3>
                <button class="modal-close" onclick="cerrarModalConfirmacion()">&times;</button>
            </div>
            <div class="modal-body text-center">
                <div class="success-icon">
                    <i class="fas fa-check-circle"></i>
                </div>
                <h4 id="mensajeAgradecimiento">¡Tu inscripción ha sido registrada exitosamente!</h4>
                <p id="mensajeDetalle">
                    Hemos recibido tu información y nos pondremos en contacto contigo pronto 
                    con más detalles sobre el evento.
                </p>
                <div class="contact-info">
                    <p><strong>Para cualquier consulta:</strong></p>
                    <p><i class="fas fa-envelope"></i> eventos@fundacionaikoi.org</p>
                    <p><i class="fas fa-phone"></i> +52 56 1015 2625</p>
                </div>
                <button class="btn btn-primary" onclick="cerrarModalConfirmacion()">
                    <i class="fas fa-heart"></i>
                    ¡Perfecto!
                </button>
            </div>
        </div>
    </div>

    <jsp:include page="/WEB-INF/views/layout/footer.jsp"/>

    <style>
        /* Events Page Styles */
        .events-hero {
            background: linear-gradient(135deg, var(--primary-color, #ff9a8b) 0%, var(--primary-dark, #ff6b35) 100%);
            color: white;
            padding: 100px 0;
            text-align: center;
        }

        .hero-content {
            max-width: 800px;
            margin: 0 auto;
        }

        .hero-badge {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            background: rgba(255, 255, 255, 0.2);
            backdrop-filter: blur(10px);
            padding: 8px 20px;
            border-radius: 50px;
            margin-bottom: 20px;
            font-size: var(--font-size-sm);
            font-weight: 500;
            border: 1px solid rgba(255, 255, 255, 0.3);
        }

        .hero-title {
            font-size: 3.5rem;
            font-weight: 800;
            margin-bottom: 25px;
            text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.3);
            line-height: 1.1;
        }

        .hero-subtitle {
            font-size: var(--font-size-lg);
            line-height: 1.6;
            opacity: 0.95;
            text-shadow: 1px 1px 2px rgba(0, 0, 0, 0.3);
        }

        /* Filter Tabs */
        .events-filter {
            padding: 40px 0;
            background: var(--gray-50);
            border-bottom: 1px solid var(--gray-200);
        }

        .filter-tabs {
            display: flex;
            justify-content: center;
            gap: 20px;
            flex-wrap: wrap;
        }

        .filter-tab {
            display: flex;
            align-items: center;
            gap: 8px;
            padding: 12px 24px;
            border: 2px solid var(--primary-color, #ff6b35);
            background: #fff5f2;
            color: var(--secondary-color, #ff6b35);
            border-radius: var(--border-radius);
            font-weight: 500;
            cursor: pointer;
            transition: var(--transition);
            text-decoration: none;
        }

        .filter-tab:hover,
        .filter-tab.active,
        .filter-tab:hover {
            background: var(--primary-dark, #ff6b35);
            color: #fff;
            border-color: var(--primary-dark, #ff6b35);
            transform: translateY(-2px);
            box-shadow: 0 0.5rem 1rem rgba(255,107,53,0.10);
        }

        /* Events Grid */
        .events-grid {
            padding: 80px 0;
            background: white;
        }

        .events-container {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(380px, 1fr));
            gap: 40px;
        }

        .event-card {
            background: linear-gradient(135deg, #fff5f2 0%, #fffaf9 100%);
            border-radius: var(--border-radius-xl);
            box-shadow: 0 0.5rem 1rem rgba(255,107,53,0.10);
            border: 1.5px solid var(--primary-color, #ff6b35);
            overflow: hidden;
            transition: var(--transition);
            display: flex;
            flex-direction: column;
        }

        .event-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 1rem 3rem rgba(255,107,53,0.18);
            border-color: var(--primary-dark, #ff6b35);
        }

        .event-img {
            width: 100%;
            height: 240px;
            max-height: 240px;
            object-fit: cover;
            border-radius: 16px 16px 0 0;
            display: block;
        }

        .event-date {
            background: linear-gradient(135deg, var(--primary-color, #ff9a8b), var(--primary-dark, #ff6b35));
            color: white;
            padding: 20px;
            text-align: center;
            position: relative;
        }

        .date-day {
            font-size: 2.5rem;
            font-weight: 800;
            line-height: 1;
        }

        .date-month {
            font-size: 1rem;
            font-weight: 600;
            margin-top: 5px;
            opacity: 0.9;
        }

        .date-year {
            font-size: 0.85rem;
            opacity: 0.8;
            margin-top: 2px;
        }

        .event-content {
            padding: 30px;
            flex: 1;
            display: flex;
            flex-direction: column;
        }

        .event-category {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            padding: 6px 12px;
            border-radius: 20px;
            font-size: var(--font-size-xs);
            font-weight: 500;
            margin-bottom: 20px;
            align-self: flex-start;
        }

        .event-category.workshops {
            background: rgba(255, 107, 53, 0.15);
            color: var(--primary-dark, #ff6b35);
        }

        .event-category.fundraising {
            background: rgba(220, 53, 69, 0.1);
            color: var(--danger-color);
        }

        .event-category.community {
            background: rgba(108, 99, 255, 0.1);
            color: var(--info-color);
        }

        .event-title {
            font-size: 1.4rem;
            font-weight: 700;
            color: var(--secondary-color, #ff6b35);
            margin-bottom: 15px;
            line-height: 1.3;
        }

        .event-description {
            color: var(--gray-600);
            line-height: 1.6;
            margin-bottom: 25px;
            flex: 1;
        }

        .event-details {
            display: flex;
            flex-direction: column;
            gap: 12px;
            margin-bottom: 25px;
            padding: 15px 0;
            border-top: 1px solid var(--gray-200);
            border-bottom: 1px solid var(--gray-200);
        }

        .event-time,
        .event-location {
            display: flex;
            align-items: center;
            gap: 10px;
            color: var(--gray-600);
            font-size: var(--font-size-sm);
        }

        .event-time i,
        .event-location i {
            color: var(--primary-dark, #ff6b35);
            width: 16px;
        }

        .event-actions {
            display: flex;
            gap: 15px;
        }

        .event-actions .btn {
            flex: 1;
            padding: 12px 20px;
            font-size: var(--font-size-sm);
            font-weight: 600;
        }

        /* Newsletter Section */
        .events-newsletter {
            padding: 80px 0;
            background: var(--gray-100);
            text-align: center;
        }

        .newsletter-content {
            max-width: 600px;
            margin: 0 auto;
        }

        .newsletter-title {
            font-size: 2.5rem;
            font-weight: 700;
            color: var(--primary-color, #ff6b35);
            margin-bottom: 20px;
        }

        .newsletter-subtitle {
            font-size: var(--font-size-lg);
            color: var(--gray-600);
            line-height: 1.6;
            margin-bottom: 40px;
        }

        .newsletter-form .form-group {
            display: flex;
            gap: 15px;
            max-width: 400px;
            margin: 0 auto;
        }

        .newsletter-form .form-control {
            flex: 1;
            padding: 15px 20px;
            font-size: var(--font-size-base);
            border: 2px solid var(--gray-300);
            border-radius: var(--border-radius);
            background: white;
            transition: var(--transition);
        }

        .newsletter-form .form-control:focus {
            outline: none;
            border-color: var(--primary-color);
            box-shadow: 0 0 0 3px rgba(0, 123, 255, 0.25);
        }

        .newsletter-form .btn {
            padding: 15px 25px;
            font-weight: 600;
            white-space: nowrap;
        }

        /* Responsive Design */
        @media (max-width: 768px) {
            .hero-title {
                font-size: 2.5rem;
            }

            .newsletter-title {
                font-size: 2rem;
            }

            .events-hero,
            .events-grid,
            .events-newsletter {
                padding: 60px 0;
            }

            .filter-tabs {
                justify-content: center;
                gap: 10px;
            }

            .filter-tab {
                padding: 10px 16px;
                font-size: var(--font-size-sm);
            }

            .events-container {
                grid-template-columns: 1fr;
            }

            .event-actions {
                flex-direction: column;
            }

            .newsletter-form .form-group {
                flex-direction: column;
            }

            .newsletter-form .form-control {
                margin-bottom: 15px;
            }
        }

        @media (max-width: 480px) {
            .hero-title {
                font-size: 2rem;
            }

            .event-content {
                padding: 20px;
            }

            .date-day {
                font-size: 2rem;
            }

            .event-actions .btn {
                padding: 10px 16px;
            }
        }

        /* Animation Styles */
        [data-aos] {
            opacity: 0;
            transition: opacity 0.6s ease-out;
        }

        [data-aos].aos-animate {
            opacity: 1;
        }

        [data-aos="fade-up"] {
            transform: translateY(50px);
            transition: opacity 0.6s ease-out, transform 0.6s ease-out;
        }

        [data-aos="fade-up"].aos-animate {
            transform: translateY(0);
        }

        /* Modal Styles */
        .modal-overlay {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(0, 0, 0, 0.7);
            display: flex;
            justify-content: center;
            align-items: center;
            z-index: 1000;
            padding: 20px;
            backdrop-filter: blur(5px);
        }

        .modal-container {
            background: white;
            border-radius: var(--border-radius-xl);
            max-width: 600px;
            width: 100%;
            max-height: 90vh;
            overflow-y: auto;
            box-shadow: 0 20px 60px rgba(0, 0, 0, 0.3);
            animation: modalFadeIn 0.3s ease-out;
        }

        .modal-container.modal-success {
            max-width: 500px;
        }

        @keyframes modalFadeIn {
            from {
                opacity: 0;
                transform: scale(0.8) translateY(-50px);
            }
            to {
                opacity: 1;
                transform: scale(1) translateY(0);
            }
        }

        .modal-header {
            padding: 25px 30px 20px;
            border-bottom: 2px solid var(--gray-200);
            display: flex;
            justify-content: space-between;
            align-items: center;
            background: linear-gradient(135deg, var(--primary-color, #83eb57) 0%, var(--primary-dark, #5bbd2a) 100%);
            color: white;
            border-radius: var(--border-radius-xl) var(--border-radius-xl) 0 0;
        }

        .modal-header h3 {
            margin: 0;
            font-size: 1.5rem;
            font-weight: 700;
        }

        .modal-close {
            background: none;
            border: none;
            font-size: 2rem;
            color: white;
            cursor: pointer;
            padding: 0;
            width: 40px;
            height: 40px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            transition: var(--transition);
        }

        .modal-close:hover {
            background: rgba(255, 255, 255, 0.2);
            transform: scale(1.1);
        }

        .modal-body {
            padding: 30px;
        }

        .form-row {
            display: flex;
            gap: 20px;
            margin-bottom: 25px;
        }

        .form-row.checkbox-row {
            margin-bottom: 15px;
        }

        .form-group {
            flex: 1;
        }

        .form-group.col-half {
            flex: 0 0 calc(50% - 10px);
        }

        .form-label {
            display: flex;
            align-items: center;
            gap: 8px;
            margin-bottom: 8px;
            font-weight: 600;
            color: var(--secondary-color, #3a7d2c);
        }

        .form-control {
            width: 100%;
            padding: 12px 16px;
            font-size: var(--font-size-base);
            border: 2px solid var(--gray-300);
            border-radius: var(--border-radius);
            background-color: #fff;
            transition: var(--transition);
            box-sizing: border-box;
        }

        .form-control:focus {
            outline: none;
            border-color: var(--primary-color, #83eb57);
            box-shadow: 0 0 0 3px rgba(131,235,87,0.18);
        }

        .form-control:hover {
            border-color: var(--primary-dark, #5bbd2a);
        }

        textarea.form-control {
            resize: vertical;
            min-height: 80px;
        }

        /* Checkbox Styles */
        .checkbox-container {
            display: flex;
            align-items: flex-start;
            gap: 12px;
            cursor: pointer;
            font-size: var(--font-size-sm);
            line-height: 1.5;
            color: var(--gray-700);
        }

        .checkbox-container input[type="checkbox"] {
            position: absolute;
            opacity: 0;
            cursor: pointer;
        }

        .checkmark {
            width: 20px;
            height: 20px;
            background-color: #fff;
            border: 2px solid var(--gray-300);
            border-radius: 4px;
            display: flex;
            align-items: center;
            justify-content: center;
            transition: var(--transition);
            flex-shrink: 0;
            margin-top: 2px;
        }

        .checkbox-container:hover .checkmark {
            border-color: var(--primary-color, #83eb57);
        }

        .checkbox-container input:checked ~ .checkmark {
            background-color: var(--primary-color, #83eb57);
            border-color: var(--primary-color, #83eb57);
        }

        .checkbox-container input:checked ~ .checkmark:after {
            content: '✓';
            color: white;
            font-weight: bold;
            font-size: 14px;
        }

        .modal-actions {
            display: flex;
            gap: 15px;
            justify-content: flex-end;
            margin-top: 30px;
            padding-top: 20px;
            border-top: 1px solid var(--gray-200);
        }

        .modal-actions .btn {
            padding: 12px 25px;
            font-weight: 600;
            min-width: 120px;
        }

        /* Success Modal Styles */
        .text-center {
            text-align: center;
        }

        .success-icon {
            font-size: 4rem;
            color: var(--success-color, #28a745);
            margin-bottom: 20px;
        }

        .success-icon i {
            animation: successPulse 1.5s ease-in-out infinite;
        }

        @keyframes successPulse {
            0%, 100% {
                transform: scale(1);
            }
            50% {
                transform: scale(1.1);
            }
        }

        .contact-info {
            background: var(--gray-50);
            border-radius: var(--border-radius);
            padding: 20px;
            margin: 25px 0;
            border-left: 4px solid var(--primary-color, #83eb57);
        }

        .contact-info p {
            margin: 8px 0;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
        }

        .contact-info i {
            color: var(--primary-color, #83eb57);
            width: 16px;
        }

        /* Responsive Modal */
        @media (max-width: 768px) {
            .modal-container {
                margin: 10px;
                max-height: 95vh;
            }

            .modal-header {
                padding: 20px;
            }

            .modal-body {
                padding: 20px;
            }

            .form-row {
                flex-direction: column;
                gap: 0;
            }

            .form-group.col-half {
                flex: 1;
            }

            .modal-actions {
                flex-direction: column-reverse;
            }

            .modal-actions .btn {
                width: 100%;
                margin-bottom: 10px;
            }
        }
    </style>

    <script>
        document.addEventListener('DOMContentLoaded', function() {
            // Filter functionality
            const filterTabs = document.querySelectorAll('.filter-tab');
            const eventCards = document.querySelectorAll('.event-card');

            filterTabs.forEach(tab => {
                tab.addEventListener('click', function() {
                    // Remove active class from all tabs
                    filterTabs.forEach(t => t.classList.remove('active'));
                    
                    // Add active class to clicked tab
                    this.classList.add('active');
                    
                    const filter = this.getAttribute('data-filter');
                    
                    // Filter cards
                    eventCards.forEach(card => {
                        if (filter === 'all' || card.classList.contains(filter)) {
                            card.style.display = 'flex';
                        } else {
                            card.style.display = 'none';
                        }
                    });
                });
            });

            // Simple AOS-like animation system
            function initScrollAnimations() {
                const animatedElements = document.querySelectorAll('[data-aos]');
                
                const observer = new IntersectionObserver((entries) => {
                    entries.forEach(entry => {
                        if (entry.isIntersecting) {
                            entry.target.classList.add('aos-animate');
                        }
                    });
                }, {
                    threshold: 0.1,
                    rootMargin: '50px'
                });

                animatedElements.forEach(element => {
                    observer.observe(element);
                });
            }

            // Newsletter form submission
            const newsletterForm = document.querySelector('.newsletter-form');
            if (newsletterForm) {
                newsletterForm.addEventListener('submit', function(e) {
                    e.preventDefault();
                    const email = this.querySelector('input[type="email"]').value;
                    alert('¡Gracias por suscribirte! Te mantendremos informado sobre nuestros próximos eventos.');
                    this.reset();
                });
            }

            // Initialize animations
            initScrollAnimations();

            // Add delay to animations
            setTimeout(() => {
                const delayedElements = document.querySelectorAll('[data-aos-delay]');
                delayedElements.forEach(element => {
                    const delay = element.getAttribute('data-aos-delay');
                    element.style.transitionDelay = delay + 'ms';
                });
            }, 100);
        });

        // Funciones para manejar modales de inscripción
        function abrirModalInscripcion(nombreEvento, tipoAccion) {
            const modal = document.getElementById('modalInscripcion');
            const modalTitulo = document.getElementById('modalTitulo');
            const eventoNombreInput = document.getElementById('eventoNombre');
            const tipoAccionInput = document.getElementById('tipoAccion');
            const btnTextoAccion = document.getElementById('btnTextoAccion');

            // Configurar el modal según el tipo de acción
            const configuraciones = {
                'inscribirse': {
                    titulo: `Inscribirse a: ${nombreEvento}`,
                    boton: 'Inscribirse'
                },
                'participar': {
                    titulo: `Participar en: ${nombreEvento}`,
                    boton: 'Participar'
                },
                'registrarse': {
                    titulo: `Registrarse para: ${nombreEvento}`,
                    boton: 'Registrarse'
                },
                'donar': {
                    titulo: `Colaborar con: ${nombreEvento}`,
                    boton: 'Colaborar'
                }
            };

            const config = configuraciones[tipoAccion] || configuraciones['inscribirse'];
            
            modalTitulo.textContent = config.titulo;
            btnTextoAccion.textContent = config.boton;
            eventoNombreInput.value = nombreEvento;
            tipoAccionInput.value = tipoAccion;

            modal.style.display = 'flex';
            document.body.style.overflow = 'hidden';

            // Enfocar el primer campo
            setTimeout(() => {
                document.getElementById('nombreCompleto').focus();
            }, 300);
        }

        function cerrarModal() {
            const modal = document.getElementById('modalInscripcion');
            modal.style.display = 'none';
            document.body.style.overflow = 'auto';
            
            // Limpiar formulario
            document.getElementById('formInscripcionEvento').reset();
        }

        function mostrarDetalles(nombreEvento) {
            alert(`Próximamente tendremos más detalles sobre: ${nombreEvento}\n\nPor ahora puedes contactarnos:\n📧 eventos@fundacionaikoi.org\n📞 +52 56 1015 2625`);
        }

        function cerrarModalConfirmacion() {
            const modal = document.getElementById('modalConfirmacion');
            modal.style.display = 'none';
            document.body.style.overflow = 'auto';
        }

        // Manejar envío del formulario de inscripción
        document.addEventListener('DOMContentLoaded', function() {
            const formInscripcion = document.getElementById('formInscripcionEvento');
            
            if (formInscripcion) {
                formInscripcion.addEventListener('submit', function(e) {
                    e.preventDefault();
                    
                    // Validaciones básicas
                    const nombreCompleto = document.getElementById('nombreCompleto').value.trim();
                    const correoElectronico = document.getElementById('correoElectronico').value.trim();
                    const telefono = document.getElementById('telefono').value.trim();
                    const aceptaTerminos = document.getElementById('aceptaTerminos').checked;

                    if (!nombreCompleto || !correoElectronico || !telefono) {
                        alert('Por favor completa todos los campos obligatorios marcados con *');
                        return;
                    }

                    if (!aceptaTerminos) {
                        alert('Debes aceptar los términos y condiciones para continuar');
                        return;
                    }

                    // Validar formato de email
                    const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
                    if (!emailRegex.test(correoElectronico)) {
                        alert('Por favor ingresa un correo electrónico válido');
                        return;
                    }

                    // Enviar datos al servlet
                    const eventoNombre = document.getElementById('eventoNombre').value;
                    const tipoAccion = document.getElementById('tipoAccion').value;
                    
                    // Crear URLSearchParams con todos los datos (como curl exitoso)
                    const formData = new URLSearchParams();
                    const eventoId = getEventoIdPorNombre(eventoNombre);
                    
                    // Debug: Log de todos los valores antes de enviar
                    console.log('=== DATOS A ENVIAR ===');
                    console.log('Evento nombre:', eventoNombre);
                    console.log('Evento ID:', eventoId);
                    console.log('Nombre:', nombreCompleto);
                    console.log('Email:', correoElectronico);
                    console.log('Teléfono:', telefono);
                    console.log('Tipo acción:', tipoAccion);
                    console.log('Términos aceptados:', aceptaTerminos);
                    
                    // Validación crítica antes de enviar
                    if (!eventoId || eventoId === null || eventoId === undefined) {
                        alert('Error: No se pudo obtener el ID del evento. Evento: ' + eventoNombre);
                        console.error('Error: eventoId es null o undefined para evento:', eventoNombre);
                        return;
                    }
                    
                    if (!tipoAccion || tipoAccion.trim() === '') {
                        alert('Error: No se pudo obtener el tipo de acción');
                        console.error('Error: tipoAccion está vacío');
                        return;
                    }
                    
                    formData.append('evento_id', eventoId);
                    formData.append('nombre', nombreCompleto);
                    formData.append('email', correoElectronico);
                    formData.append('telefono', telefono);
                    formData.append('edad', document.getElementById('edad').value || '');
                    formData.append('ocupacion', document.getElementById('ocupacion').value || '');
                    formData.append('motivo', document.getElementById('motivoParticipacion').value || '');
                    formData.append('necesidades', document.getElementById('necesidadesEspeciales').value || '');
                    formData.append('terminos', aceptaTerminos ? 'true' : 'false');
                    formData.append('comunicaciones', document.getElementById('aceptaComunicaciones').checked ? 'true' : 'false');
                    formData.append('tipo_accion', tipoAccion);
                    
                    // Validación final de parámetros críticos
                    const paramsRequeridos = ['evento_id', 'nombre', 'email', 'telefono', 'tipo_accion'];
                    for (let param of paramsRequeridos) {
                        const valor = formData.get(param);
                        if (!valor || valor.trim() === '' || valor === 'null' || valor === 'undefined') {
                            alert('Error: Falta el parámetro requerido: ' + param + ' (valor: "' + valor + '")');
                            console.error('Parámetro faltante:', param, 'valor:', valor);
                            return;
                        }
                    }
                    
                    // Debug: Log FormData contents
                    console.log('=== FORMDATA CONTENTS ===');
                    for (let pair of formData.entries()) {
                        console.log(pair[0] + ': ' + pair[1]);
                    }

                    // Construir URL del servlet
                    const servletUrl = '/ProyectoAiKoiWeb/inscripcion-evento';
                    console.log('=== URL DEL SERVLET ===');
                    console.log('URL a usar:', servletUrl);

                    // Deshabilitar botón de envío
                    const btnSubmit = formInscripcion.querySelector('button[type="submit"]');
                    btnSubmit.disabled = true;
                    btnSubmit.innerHTML = '<i class="fas fa-spinner fa-spin"></i> Procesando...';

                    // Enviar petición al servlet
                    fetch(servletUrl, {
                        method: 'POST',
                        headers: {
                            'Content-Type': 'application/x-www-form-urlencoded'
                        },
                        body: formData
                    })
                    .then(response => {
                        console.log('=== RESPUESTA DEL SERVIDOR ===');
                        console.log('Status:', response.status);
                        console.log('StatusText:', response.statusText);
                        console.log('Headers:', response.headers);
                        
                        if (!response.ok) {
                            throw new Error(`HTTP error! status: ${response.status}`);
                        }
                        
                        return response.text().then(text => {
                            console.log('Respuesta raw:', text);
                            try {
                                return JSON.parse(text);
                            } catch (e) {
                                console.error('Error parsing JSON:', e);
                                console.error('Texto recibido:', text);
                                throw new Error('La respuesta del servidor no es JSON válido: ' + text);
                            }
                        });
                    })
                    .then(data => {
                        console.log('=== DATOS PROCESADOS ===');
                        console.log('Data:', data);
                        
                        // Cerrar modal de inscripción
                        cerrarModal();
                        
                        if (data && data.success) {
                            // Mostrar modal de confirmación exitosa
                            mostrarConfirmacionExitosa(data.titulo, data.detalle);
                        } else {
                            // Mostrar error
                            const errorMsg = data && data.message ? data.message : 'Error desconocido en el servidor';
                            alert('Error: ' + errorMsg);
                        }
                    })
                    .catch(error => {
                        console.error('=== ERROR COMPLETO ===');
                        console.error('Error:', error);
                        console.error('Stack:', error.stack);
                        alert('Error de conexión o procesamiento: ' + error.message);
                    })
                    .finally(() => {
                        // Rehabilitar botón
                        btnSubmit.disabled = false;
                        btnSubmit.innerHTML = '<i class="fas fa-paper-plane"></i> <span id="btnTextoAccion">Inscribirse</span>';
                    });
                });
            }
        });

        function mostrarConfirmacion(eventoNombre, tipoAccion) {
            const modal = document.getElementById('modalConfirmacion');
            const mensajeAgradecimiento = document.getElementById('mensajeAgradecimiento');
            const mensajeDetalle = document.getElementById('mensajeDetalle');

            const mensajes = {
                'inscribirse': {
                    titulo: '¡Tu inscripción ha sido registrada exitosamente!',
                    detalle: `Te has inscrito correctamente a "${eventoNombre}". Nos pondremos en contacto contigo pronto con todos los detalles del evento.`
                },
                'participar': {
                    titulo: '¡Gracias por querer participar!',
                    detalle: `Hemos registrado tu interés en participar en "${eventoNombre}". Te contactaremos con la información necesaria para tu participación.`
                },
                'registrarse': {
                    titulo: '¡Registro completado exitosamente!',
                    detalle: `Tu registro para "${eventoNombre}" ha sido procesado. Recibirás un correo de confirmación con todos los detalles.`
                },
                'donar': {
                    titulo: '¡Gracias por tu generosidad!',
                    detalle: `Hemos registrado tu interés en colaborar con "${eventoNombre}". Te contactaremos para coordinar tu donación y participación.`
                }
            };

            const mensaje = mensajes[tipoAccion] || mensajes['inscribirse'];
            
            mensajeAgradecimiento.textContent = mensaje.titulo;
            mensajeDetalle.textContent = mensaje.detalle;

            modal.style.display = 'flex';
            document.body.style.overflow = 'hidden';
        }

        // Función para obtener el ID del evento por nombre
        function getEventoIdPorNombre(nombreEvento) {
            console.log('=== getEventoIdPorNombre ===');
            console.log('Buscando ID para evento:', nombreEvento);
            
            const eventos = {
                'Taller de Inclusión Laboral': 1,
                'Kilómetro del Juguete': 2,
                'Día de la Mujer Emprendedora': 3,
                'Te Abrigamos con Amor': 4,
                'Cuidados Básicos para Cuidadores': 5,
                'Seminario de Educación Inclusiva': 6,
                'Carrera Inclusiva 5K': 7,
                'Cena Benéfica de Gala': 8,
                'Taller de Arte Terapia': 9,
                'Festival de Talentos Especiales': 10
            };
            
            const eventoId = eventos[nombreEvento] || 1;
            console.log('ID encontrado:', eventoId);
            console.log('Eventos disponibles:', Object.keys(eventos));
            
            if (!eventos[nombreEvento]) {
                console.warn('⚠️ Evento no encontrado en el mapeo, usando ID por defecto (1)');
                console.warn('Evento buscado:', nombreEvento);
                console.warn('Eventos válidos:', Object.keys(eventos));
            }
            
            return eventoId;
        }

        function mostrarConfirmacionExitosa(titulo, detalle) {
            const modal = document.getElementById('modalConfirmacion');
            const mensajeAgradecimiento = document.getElementById('mensajeAgradecimiento');
            const mensajeDetalle = document.getElementById('mensajeDetalle');

            mensajeAgradecimiento.textContent = titulo;
            mensajeDetalle.textContent = detalle;

            modal.style.display = 'flex';
            document.body.style.overflow = 'hidden';

            // Limpiar formulario
            document.getElementById('formInscripcionEvento').reset();
        }

        // Cerrar modales al hacer clic fuera
        document.addEventListener('click', function(e) {
            const modalInscripcion = document.getElementById('modalInscripcion');
            const modalConfirmacion = document.getElementById('modalConfirmacion');
            
            if (e.target === modalInscripcion) {
                cerrarModal();
            }
            
            if (e.target === modalConfirmacion) {
                cerrarModalConfirmacion();
            }
        });

        // Cerrar modales con tecla Escape
        document.addEventListener('keydown', function(e) {
            if (e.key === 'Escape') {
                cerrarModal();
                cerrarModalConfirmacion();
            }
        });
    </script>
</body>
</html>
