<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Nuestros Servicios - Fundación Ai-Koi</title>
    <jsp:include page="/WEB-INF/views/layout/head.jsp"/>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/global.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/productos-servicios.css">
</head>
<body>
    <jsp:include page="/WEB-INF/views/layout/header.jsp"/>

    <main class="main-content">
        <!-- Hero Section -->
        <section class="services-hero">
            <div class="container">
                <div class="hero-content">
                    <div class="hero-badge">
                        <i class="fas fa-heart"></i>
                        <span>Nuestros Servicios</span>
                    </div>
                    <h1 class="hero-title">Productos y Servicios</h1>
                    <p class="hero-subtitle">
                        Desarrollamos una amplia gama de productos y servicios con un enfoque inclusivo, 
                        terapéutico y solidario, diseñados para mejorar la calidad de vida de personas 
                        con discapacidad, adultos mayores y niños en situación vulnerable.
                    </p>
                </div>
            </div>
        </section>

        <!-- Mission Statement -->
        <section class="services-mission">
            <div class="container">
                <div class="mission-grid">
                    <div class="mission-content">
                        <h2 class="section-title">Nuestra Filosofía de Servicio</h2>
                        <p class="mission-text">
                            Nuestros servicios no solo brindan apoyo directo a quienes más lo necesitan, 
                            sino que también fomentan la autonomía, el desarrollo personal y la inclusión 
                            social y laboral. Cada producto que ofrecemos es elaborado con dedicación por 
                            nuestros propios beneficiarios, generando oportunidades reales de crecimiento, 
                            aprendizaje y sustento.
                        </p>
                        <div class="mission-stats">
                            <div class="stat-item">
                                <div class="stat-number">4</div>
                                <div class="stat-label">Áreas de Servicio</div>
                            </div>
                            <div class="stat-item">
                                <div class="stat-number">100%</div>
                                <div class="stat-label">Enfoque Inclusivo</div>
                            </div>
                        </div>
                    </div>
                    <div class="mission-visual">
                        <div class="visual-card">
                            <i class="fas fa-hands-helping"></i>
                            <h3>Impacto Social</h3>
                            <p>Transformando vidas a través del servicio</p>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <!-- Services Grid -->
        <section class="services-grid">
            <div class="container">
                <div class="section-header">
                    <h2 class="section-title">Nuestras Áreas de Servicio</h2>
                    <p class="section-subtitle">Cada servicio está diseñado para generar un impacto positivo y duradero</p>
                </div>

                <div class="services-container">
                    <div class="service-card" data-aos="fade-up">
                        <div class="card-image">
                            <img src="${pageContext.request.contextPath}/images/Inclusión Laboral.png" alt="Inclusión Laboral">
                            <div class="image-overlay">
                                <i class="fas fa-briefcase"></i>
                            </div>
                        </div>
                        <div class="card-content">
                            <div class="service-category">
                                <i class="fas fa-briefcase"></i>
                                <span>Empleo</span>
                            </div>
                            <h3 class="service-title">Inclusión Laboral</h3>
                            <p class="service-description">
                                Conectamos a personas en situación de vulnerabilidad con empresas y empleadores 
                                que ofrecen oportunidades laborales adecuadas y accesibles, promoviendo la 
                                autonomía económica.
                            </p>
                            <div class="service-features">
                                <span class="feature-tag">Capacitación</span>
                                <span class="feature-tag">Vinculación</span>
                                <span class="feature-tag">Seguimiento</span>
                            </div>
                            <a href="${pageContext.request.contextPath}/inclusion-laboral.jsp" class="service-link">
                                <span>Conocer Más</span>
                                <i class="fas fa-arrow-right"></i>
                            </a>
                        </div>
                    </div>

                    <div class="service-card" data-aos="fade-up" data-aos-delay="100">
                        <div class="card-image">
                            <img src="${pageContext.request.contextPath}/images/Productos Solidarios.png" alt="Productos Solidarios">
                            <div class="image-overlay">
                                <i class="fas fa-heart"></i>
                            </div>
                        </div>
                        <div class="card-content">
                            <div class="service-category">
                                <i class="fas fa-heart"></i>
                                <span>Productos</span>
                            </div>
                            <h3 class="service-title">Productos Solidarios</h3>
                            <p class="service-description">
                                Artesanías, alimentos orgánicos y material didáctico hechos por nuestros 
                                beneficiarios para generar ingresos propios y fomentar la inclusión social 
                                a través del trabajo digno.
                            </p>
                            <div class="service-features">
                                <span class="feature-tag">Artesanías</span>
                                <span class="feature-tag">Orgánicos</span>
                                <span class="feature-tag">Didácticos</span>
                            </div>
                            <a href="${pageContext.request.contextPath}/productos-solidarios.jsp" class="service-link">
                                <span>Ver Productos</span>
                                <i class="fas fa-arrow-right"></i>
                            </a>
                        </div>
                    </div>

                    <div class="service-card" data-aos="fade-up" data-aos-delay="200">
                        <div class="card-image">
                            <img src="${pageContext.request.contextPath}/images/programas educativos.png" alt="Programas Educativos">
                            <div class="image-overlay">
                                <i class="fas fa-graduation-cap"></i>
                            </div>
                        </div>
                        <div class="card-content">
                            <div class="service-category">
                                <i class="fas fa-graduation-cap"></i>
                                <span>Educación</span>
                            </div>
                            <h3 class="service-title">Programas Educativos</h3>
                            <p class="service-description">
                                Garantizamos el acceso, permanencia y aprendizaje para todos, eliminando 
                                barreras sociales y de discapacidad a través de talleres y campañas inclusivas 
                                de formación integral.
                            </p>
                            <div class="service-features">
                                <span class="feature-tag">Talleres</span>
                                <span class="feature-tag">Inclusión</span>
                                <span class="feature-tag">Formación</span>
                            </div>
                            <a href="${pageContext.request.contextPath}/programas-educativos.jsp" class="service-link">
                                <span>Explorar Programas</span>
                                <i class="fas fa-arrow-right"></i>
                            </a>
                        </div>
                    </div>

                    <div class="service-card" data-aos="fade-up" data-aos-delay="300">
                        <div class="card-image">
                            <img src="${pageContext.request.contextPath}/images/servicios de salud.png" alt="Servicios de Salud">
                            <div class="image-overlay">
                                <i class="fas fa-medkit"></i>
                            </div>
                        </div>
                        <div class="card-content">
                            <div class="service-category">
                                <i class="fas fa-medkit"></i>
                                <span>Salud</span>
                            </div>
                            <h3 class="service-title">Servicios de Salud</h3>
                            <p class="service-description">
                                Ofrecemos atención médica y terapéutica especializada para mejorar la 
                                calidad de vida de nuestros beneficiarios, con un enfoque integral y 
                                humanizado en cada tratamiento.
                            </p>
                            <div class="service-features">
                                <span class="feature-tag">Consultas</span>
                                <span class="feature-tag">Terapias</span>
                                <span class="feature-tag">Seguimiento</span>
                            </div>
                            <a href="${pageContext.request.contextPath}/servicios-salud.jsp" class="service-link">
                                <span>Ver Servicios</span>
                                <i class="fas fa-arrow-right"></i>
                            </a>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <!-- Call to Action -->
        <section class="services-cta">
            <div class="container">
                <div class="cta-content">
                    <h2 class="cta-title">¿Necesitas Más Información?</h2>
                    <p class="cta-subtitle">
                        Estamos aquí para ayudarte. Contacta con nosotros para conocer más sobre 
                        nuestros servicios o para acceder a ellos.
                    </p>
                    <div class="cta-actions">
                        <a href="${pageContext.request.contextPath}/contacto.jsp" class="btn btn-primary btn-lg">
                            <i class="fas fa-envelope"></i>
                            Contactar Ahora
                        </a>
                        <a href="${pageContext.request.contextPath}/quienes-somos.jsp" class="btn btn-outline btn-lg">
                            <i class="fas fa-info-circle"></i>
                            Conocer Más
                        </a>
                    </div>
                </div>
            </div>
        </section>
    </main>

    <jsp:include page="/WEB-INF/views/layout/footer.jsp"/>

    <style>
        /* Services Page Styles - Colores Fundación Ai-Koi */
        .services-hero {
            background: linear-gradient(135deg, #ff6b35 0%, #d4380d 100%);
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

        /* Mission Section */
        .services-mission {
            padding: 80px 0;
            background: #fff5f2;
        }

        .mission-grid {
            display: grid;
            grid-template-columns: 2fr 1fr;
            gap: 60px;
            align-items: center;
        }

        .mission-content .section-title {
            font-size: 2.5rem;
            font-weight: 700;
            color: #2d6a4f;
            margin-bottom: 25px;
        }

        .mission-text {
            font-size: var(--font-size-lg);
            color: #666;
            line-height: 1.7;
            margin-bottom: 40px;
        }

        .mission-stats {
            display: flex;
            gap: 40px;
        }

        .stat-item {
            text-align: center;
        }

        .stat-number {
            font-size: 2.5rem;
            font-weight: 800;
            color: #ff6b35;
            margin-bottom: 8px;
        }

        .stat-label {
            font-size: var(--font-size-sm);
            color: #2d6a4f;
            font-weight: 500;
        }

        .visual-card {
            background: #fff;
            padding: 40px 30px;
            border-radius: var(--border-radius-xl);
            text-align: center;
            box-shadow: 0 8px 25px rgba(255, 107, 53, 0.15);
            border: 2px solid #ff9a8b;
        }

        .visual-card i {
            font-size: 3rem;
            color: #ff6b35;
            margin-bottom: 20px;
        }

        .visual-card h3 {
            font-size: 1.5rem;
            font-weight: 600;
            color: #2d6a4f;
            margin-bottom: 15px;
        }

        .visual-card p {
            color: #3a7d2c;
            line-height: 1.5;
        }

        /* Services Grid */
        .services-grid {
            padding: 100px 0;
            background: #f6fff6;
        }

        .section-header {
            text-align: center;
            max-width: 600px;
            margin: 0 auto 60px;
        }

        .section-title {
            font-size: 3rem;
            font-weight: 700;
            color: #234d1a;
            margin-bottom: 20px;
        }

        .section-subtitle {
            font-size: var(--font-size-lg);
            color: #3a7d2c;
            line-height: 1.6;
        }

        .services-container {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(320px, 1fr));
            gap: 40px;
        }

        .service-card {
            background: linear-gradient(135deg, #eaffea 0%, #f8fff8 100%);
            border-radius: var(--border-radius-xl);
            overflow: hidden;
            box-shadow: 0 0.5rem 1rem rgba(131, 235, 87, 0.10);
            border: 1.5px solid #83eb57;
            transition: var(--transition);
        }

        .service-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 1rem 3rem rgba(131, 235, 87, 0.18);
            border-color: #5bbd2a;
        }

        .card-image {
            position: relative;
            height: 250px;
            overflow: hidden;
        }

        .card-image img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            object-position: center;
            transition: var(--transition);
        }

        .service-card:hover .card-image img {
            transform: scale(1.05);
        }

        .image-overlay {
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background: linear-gradient(135deg, rgba(131, 235, 87, 0.85), rgba(58, 125, 44, 0.85));
            display: flex;
            align-items: center;
            justify-content: center;
            opacity: 0;
            transition: var(--transition);
        }

        .image-overlay i {
            font-size: 3rem;
            color: white;
        }

        .service-card:hover .image-overlay {
            opacity: 1;
        }

        .card-content {
            padding: 30px;
        }

        .service-category {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            background: #5bbd2a;
            color: #fff;
            padding: 6px 14px;
            border-radius: 20px;
            font-size: var(--font-size-sm);
            font-weight: 500;
            margin-bottom: 20px;
        }

        .service-title {
            font-size: 1.5rem;
            font-weight: 700;
            color: #3a7d2c;
            margin-bottom: 15px;
            line-height: 1.3;
        }

        .service-description {
            color: #3a7d2c;
            line-height: 1.6;
            margin-bottom: 25px;
        }

        .service-features {
            display: flex;
            flex-wrap: wrap;
            gap: 8px;
            margin-bottom: 25px;
        }

        .feature-tag {
            background: #eaffea;
            color: #234d1a;
            padding: 6px 12px;
            border-radius: 15px;
            font-size: var(--font-size-xs);
            font-weight: 500;
            border: 1px solid #83eb57;
        }

        .service-link {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            color: #5bbd2a;
            text-decoration: none;
            font-weight: 600;
            font-size: var(--font-size-lg);
            transition: var(--transition);
        }

        .service-link:hover {
            color: #83eb57;
            gap: 12px;
        }

        /* CTA Section */
        .services-cta {
            padding: 80px 0;
            background: #eaffea;
            text-align: center;
        }

        .cta-content {
            max-width: 700px;
            margin: 0 auto;
        }

        .cta-title {
            font-size: 2.5rem;
            font-weight: 700;
            color: #234d1a;
            margin-bottom: 20px;
        }

        .cta-subtitle {
            font-size: var(--font-size-lg);
            color: #3a7d2c;
            line-height: 1.6;
            margin-bottom: 40px;
        }

        .cta-actions {
            display: flex;
            gap: 20px;
            justify-content: center;
            flex-wrap: wrap;
        }

        /* Responsive Design */
        @media (max-width: 1024px) {
            .mission-grid {
                grid-template-columns: 1fr;
                gap: 40px;
                text-align: center;
            }

            .mission-stats {
                justify-content: center;
            }
        }

        @media (max-width: 768px) {
            .hero-title {
                font-size: 2.5rem;
            }

            .section-title {
                font-size: 2rem;
            }

            .mission-content .section-title {
                font-size: 2rem;
            }

            .cta-title {
                font-size: 2rem;
            }

            .services-hero,
            .services-mission,
            .services-grid,
            .services-cta {
                padding: 60px 0;
            }

            .services-container {
                grid-template-columns: 1fr;
            }

            .cta-actions {
                flex-direction: column;
                align-items: center;
            }

            .mission-stats {
                flex-direction: column;
                gap: 20px;
            }
        }

        @media (max-width: 480px) {
            .hero-title {
                font-size: 2rem;
            }

            .card-content {
                padding: 20px;
            }

            .service-features {
                justify-content: center;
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
    </style>

    <script>
        document.addEventListener('DOMContentLoaded', function() {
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
    </script>
</body>
</html>