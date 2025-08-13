<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Inicio - Fundación Ai-Koi</title>
    <jsp:include page="/WEB-INF/views/layout/head.jsp"/>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/global.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/home.css">
</head>
<body>
    <jsp:include page="/WEB-INF/views/layout/header.jsp"/>

    <main class="main-content">
        <!-- Hero Carousel Section -->
        <section class="hero-carousel">
            <div class="carousel-container">
                <div class="hero-slides">
                    <div class="hero-slide active" style="background-image: linear-gradient(rgba(0,0,0,0.4), rgba(0,0,0,0.4)), url('${pageContext.request.contextPath}/images/logo_aikoi.jpeg');">
                        <div class="hero-content">
                            <div class="hero-badge">
                                <i class="fas fa-heart"></i>
                                <span>Transformando Vidas</span>
                            </div>
                            <h1 class="hero-title">Fundación Ai-Koi</h1>
                            <p class="hero-subtitle">Construyendo un futuro mejor a través del amor, la solidaridad y la inclusión social</p>
                            <div class="hero-actions">
                                <a href="${pageContext.request.contextPath}/quienes-somos" class="btn btn-primary btn-lg">
                                    <i class="fas fa-info-circle"></i>
                                    Conoce Nuestra Misión
                                </a>
                                <a href="${pageContext.request.contextPath}/donaciones" class="btn btn-secondary btn-lg">
                                    <i class="fas fa-heart"></i>
                                    Dona Ahora
                                </a>
                            </div>
                        </div>
                    </div>

                    <div class="hero-slide" style="background-image: linear-gradient(rgba(0,0,0,0.4), rgba(0,0,0,0.4)), url('${pageContext.request.contextPath}/images/alianzas/alianza1.jpg');">
                        <div class="hero-content">
                            <div class="hero-badge">
                                <i class="fas fa-users"></i>
                                <span>Inclusión Social</span>
                            </div>
                            <h1 class="hero-title">Servicios de Salud</h1>
                            <p class="hero-subtitle">Brindamos atención médica especializada y apoyo integral para personas con discapacidad</p>
                            <div class="hero-actions">
                                <a href="${pageContext.request.contextPath}/servicios" class="btn btn-primary btn-lg">
                                    <i class="fas fa-medkit"></i>
                                    Ver Servicios
                                </a>
                            </div>
                        </div>
                    </div>

                    <div class="hero-slide" style="background-image: linear-gradient(rgba(0,0,0,0.4), rgba(0,0,0,0.4)), url('${pageContext.request.contextPath}/images/alianzas/alianza2.jpg');">
                        <div class="hero-content">
                            <div class="hero-badge">
                                <i class="fas fa-graduation-cap"></i>
                                <span>Educación</span>
                            </div>
                            <h1 class="hero-title">Programas Educativos</h1>
                            <p class="hero-subtitle">Desarrollamos habilidades y competencias para una vida independiente y productiva</p>
                            <div class="hero-actions">
                                <a href="${pageContext.request.contextPath}/programas-educativos" class="btn btn-primary btn-lg">
                                    <i class="fas fa-book"></i>
                                    Conocer Programas
                                </a>
                            </div>
                        </div>
                    </div>

                    <div class="hero-slide" style="background-image: linear-gradient(rgba(0,0,0,0.4), rgba(0,0,0,0.4)), url('${pageContext.request.contextPath}/images/alianzas/alianza3.jpg');">
                        <div class="hero-content">
                            <div class="hero-badge">
                                <i class="fas fa-briefcase"></i>
                                <span>Inclusión Laboral</span>
                            </div>
                            <h1 class="hero-title">Oportunidades de Empleo</h1>
                            <p class="hero-subtitle">Facilitamos la inserción laboral y creamos oportunidades de trabajo digno</p>
                            <div class="hero-actions">
                                <a href="${pageContext.request.contextPath}/inclusion-laboral" class="btn btn-primary btn-lg">
                                    <i class="fas fa-handshake"></i>
                                    Ver Oportunidades
                                </a>
                            </div>
                        </div>
                    </div>

                    <div class="hero-slide" style="background-image: linear-gradient(rgba(0,0,0,0.4), rgba(0,0,0,0.4)), url('${pageContext.request.contextPath}/images/alianzas/alianza4.jpg');">
                        <div class="hero-content">
                            <div class="hero-badge">
                                <i class="fas fa-calendar-alt"></i>
                                <span>Eventos</span>
                            </div>
                            <h1 class="hero-title">Únete a Nuestros Eventos</h1>
                            <p class="hero-subtitle">Participa en actividades comunitarias, talleres y eventos especiales</p>
                            <div class="hero-actions">
                                <a href="${pageContext.request.contextPath}/eventos" class="btn btn-primary btn-lg">
                                    <i class="fas fa-calendar"></i>
                                    Ver Eventos
                                </a>
                            </div>
                        </div>
                    </div>

                    <div class="hero-slide" style="background-image: linear-gradient(rgba(0,0,0,0.4), rgba(0,0,0,0.4)), url('${pageContext.request.contextPath}/images/alianzas/alianza5.jpg');">
                        <div class="hero-content">
                            <div class="hero-badge">
                                <i class="fas fa-hands-helping"></i>
                                <span>Voluntariado</span>
                            </div>
                            <h1 class="hero-title">Sé Parte del Cambio</h1>
                            <p class="hero-subtitle">Tu tiempo y dedicación pueden transformar vidas. Únete como voluntario</p>
                            <div class="hero-actions">
                                <a href="${pageContext.request.contextPath}/contacto" class="btn btn-primary btn-lg">
                                    <i class="fas fa-user-plus"></i>
                                    Ser Voluntario
                                </a>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Navigation Controls -->
                <div class="carousel-controls">
                    <button class="carousel-btn prev-btn" aria-label="Anterior">
                        <i class="fas fa-chevron-left"></i>
                    </button>
                    <button class="carousel-btn next-btn" aria-label="Siguiente">
                        <i class="fas fa-chevron-right"></i>
                    </button>
                </div>

                <!-- Indicators -->
                <div class="carousel-indicators">
                    <button class="indicator active" data-slide="0" aria-label="Ir al slide 1"></button>
                    <button class="indicator" data-slide="1" aria-label="Ir al slide 2"></button>
                    <button class="indicator" data-slide="2" aria-label="Ir al slide 3"></button>
                    <button class="indicator" data-slide="3" aria-label="Ir al slide 4"></button>
                    <button class="indicator" data-slide="4" aria-label="Ir al slide 5"></button>
                    <button class="indicator" data-slide="5" aria-label="Ir al slide 6"></button>
                </div>
            </div>
        </section>

        <!-- Quick Stats Section -->
        <section class="stats-section">
            <div class="container">
                <div class="stats-grid">
                    <div class="stat-card" data-aos="fade-up">
                        <div class="stat-icon">
                            <i class="fas fa-users"></i>
                        </div>
                        <div class="stat-content">
                            <div class="stat-number">500+</div>
                            <div class="stat-label">Personas Beneficiadas</div>
                        </div>
                    </div>

                    <div class="stat-card" data-aos="fade-up" data-aos-delay="100">
                        <div class="stat-icon">
                            <i class="fas fa-hands-helping"></i>
                        </div>
                        <div class="stat-content">
                            <div class="stat-number">15</div>
                            <div class="stat-label">Años de Experiencia</div>
                        </div>
                    </div>

                    <div class="stat-card" data-aos="fade-up" data-aos-delay="200">
                        <div class="stat-icon">
                            <i class="fas fa-heart"></i>
                        </div>
                        <div class="stat-content">
                            <div class="stat-number">100+</div>
                            <div class="stat-label">Voluntarios Activos</div>
                        </div>
                    </div>

                    <div class="stat-card" data-aos="fade-up" data-aos-delay="300">
                        <div class="stat-icon">
                            <i class="fas fa-handshake"></i>
                        </div>
                        <div class="stat-content">
                            <div class="stat-number">25+</div>
                            <div class="stat-label">Alianzas Estratégicas</div>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <!-- Services Preview Section -->
        <section class="services-preview">
            <div class="container">
                <div class="section-header">
                    <h2 class="section-title">Nuestros Servicios</h2>
                    <p class="section-subtitle">Conoce las diferentes formas en que trabajamos para crear un impacto positivo</p>
                </div>

                <div class="services-grid">
                    <div class="service-card" data-aos="fade-up">
                        <div class="service-icon">
                            <i class="fas fa-medkit"></i>
                        </div>
                        <div class="service-content">
                            <h3 class="service-title">Servicios de Salud</h3>
                            <p class="service-description">Atención médica especializada, terapias de rehabilitación y programas de bienestar integral</p>
                            <a href="${pageContext.request.contextPath}/servicios" class="service-link">
                                Más información <i class="fas fa-arrow-right"></i>
                            </a>
                        </div>
                    </div>

                    <div class="service-card" data-aos="fade-up" data-aos-delay="100">
                        <div class="service-icon">
                            <i class="fas fa-graduation-cap"></i>
                        </div>
                        <div class="service-content">
                            <h3 class="service-title">Programas Educativos</h3>
                            <p class="service-description">Talleres, cursos y programas diseñados para desarrollar habilidades y competencias</p>
                            <a href="${pageContext.request.contextPath}/programas-educativos" class="service-link">
                                Más información <i class="fas fa-arrow-right"></i>
                            </a>
                        </div>
                    </div>

                    <div class="service-card" data-aos="fade-up" data-aos-delay="200">
                        <div class="service-icon">
                            <i class="fas fa-briefcase"></i>
                        </div>
                        <div class="service-content">
                            <h3 class="service-title">Inclusión Laboral</h3>
                            <p class="service-description">Programas de capacitación laboral y vinculación con empresas inclusivas</p>
                            <a href="${pageContext.request.contextPath}/inclusion-laboral" class="service-link">
                                Más información <i class="fas fa-arrow-right"></i>
                            </a>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <!-- Call to Action Section -->
        <section class="cta-section">
            <div class="container">
                <div class="cta-content">
                    <h2 class="cta-title">¿Quieres ser parte del cambio?</h2>
                    <p class="cta-subtitle">Tu apoyo puede transformar vidas. Únete a nuestra misión de crear una sociedad más inclusiva</p>
                    <div class="cta-actions">
                        <a href="${pageContext.request.contextPath}/donaciones" class="btn btn-primary btn-lg">
                            <i class="fas fa-heart"></i>
                            Hacer una Donación
                        </a>
                        <a href="${pageContext.request.contextPath}/contacto" class="btn btn-outline btn-lg">
                            <i class="fas fa-envelope"></i>
                            Contáctanos
                        </a>
                    </div>
                </div>
            </div>
        </section>
    </main>

    <jsp:include page="/WEB-INF/views/layout/footer.jsp"/>

    <script>
        document.addEventListener('DOMContentLoaded', function() {
            const heroSlides = document.querySelector('.hero-slides');
            const slides = document.querySelectorAll('.hero-slide');
            const indicators = document.querySelectorAll('.indicator');
            const prevBtn = document.querySelector('.prev-btn');
            const nextBtn = document.querySelector('.next-btn');
            
            let currentIndex = 0;
            const totalSlides = slides.length;
            let isTransitioning = false;
            let autoplayInterval;

            // Initialize carousel
            function init() {
                updateCarousel(true);
                startAutoplay();
                setupEventListeners();
            }

            // Update carousel position and indicators
            function updateCarousel(instant = false) {
                if (isTransitioning && !instant) return;
                isTransitioning = true;

                // Update slides
                slides.forEach((slide, index) => {
                    slide.classList.toggle('active', index === currentIndex);
                });

                // Update indicators
                indicators.forEach((indicator, index) => {
                    indicator.classList.toggle('active', index === currentIndex);
                });

                // Move carousel
                if (instant) {
                    heroSlides.style.transition = 'none';
                    heroSlides.style.transform = `translateX(-${currentIndex * 100}%)`;
                    void heroSlides.offsetWidth;
                    heroSlides.style.transition = 'transform 0.8s cubic-bezier(0.25, 0.46, 0.45, 0.94)';
                    isTransitioning = false;
                } else {
                    heroSlides.style.transform = `translateX(-${currentIndex * 100}%)`;
                    setTimeout(() => {
                        isTransitioning = false;
                    }, 800);
                }
            }

            // Navigate to specific slide
            function goToSlide(index) {
                if (index === currentIndex || isTransitioning) return;
                currentIndex = index;
                updateCarousel();
                resetAutoplay();
            }

            // Next slide
            function nextSlide() {
                currentIndex = (currentIndex + 1) % totalSlides;
                updateCarousel();
                resetAutoplay();
            }

            // Previous slide
            function prevSlide() {
                currentIndex = (currentIndex - 1 + totalSlides) % totalSlides;
                updateCarousel();
                resetAutoplay();
            }

            // Start autoplay
            function startAutoplay() {
                autoplayInterval = setInterval(nextSlide, 5000);
            }

            // Stop autoplay
            function stopAutoplay() {
                clearInterval(autoplayInterval);
            }

            // Reset autoplay
            function resetAutoplay() {
                stopAutoplay();
                startAutoplay();
            }

            // Setup event listeners
            function setupEventListeners() {
                // Navigation buttons
                nextBtn.addEventListener('click', nextSlide);
                prevBtn.addEventListener('click', prevSlide);

                // Indicators
                indicators.forEach((indicator, index) => {
                    indicator.addEventListener('click', () => goToSlide(index));
                });

                // Keyboard navigation
                document.addEventListener('keydown', (e) => {
                    if (e.key === 'ArrowRight') {
                        nextSlide();
                    } else if (e.key === 'ArrowLeft') {
                        prevSlide();
                    }
                });

                // Touch/swipe support
                let startX, isDragging = false;
                
                heroSlides.addEventListener('touchstart', (e) => {
                    startX = e.touches[0].clientX;
                    isDragging = true;
                    stopAutoplay();
                });

                heroSlides.addEventListener('touchmove', (e) => {
                    if (!isDragging) return;
                    e.preventDefault();
                });

                heroSlides.addEventListener('touchend', (e) => {
                    if (!isDragging) return;
                    isDragging = false;
                    
                    const endX = e.changedTouches[0].clientX;
                    const diff = startX - endX;

                    if (Math.abs(diff) > 50) {
                        if (diff > 0) {
                            nextSlide();
                        } else {
                            prevSlide();
                        }
                    } else {
                        startAutoplay();
                    }
                });

                // Mouse hover pause
                const carouselContainer = document.querySelector('.carousel-container');
                carouselContainer.addEventListener('mouseenter', stopAutoplay);
                carouselContainer.addEventListener('mouseleave', startAutoplay);

                // Visibility API for tab switching
                document.addEventListener('visibilitychange', () => {
                    if (document.hidden) {
                        stopAutoplay();
                    } else {
                        startAutoplay();
                    }
                });
            }

            // Animate stats on scroll
            function animateStats() {
                const statNumbers = document.querySelectorAll('.stat-number');
                const observer = new IntersectionObserver((entries) => {
                    entries.forEach(entry => {
                        if (entry.isIntersecting) {
                            const target = entry.target;
                            const finalNumber = parseInt(target.textContent);
                            animateNumber(target, 0, finalNumber, 2000);
                            observer.unobserve(target);
                        }
                    });
                });

                statNumbers.forEach(stat => observer.observe(stat));
            }

            // Number animation function
            function animateNumber(element, start, end, duration) {
                const startTime = performance.now();
                const isPlus = element.textContent.includes('+');
                
                function update(currentTime) {
                    const elapsed = currentTime - startTime;
                    const progress = Math.min(elapsed / duration, 1);
                    const current = Math.floor(start + (end - start) * progress);
                    
                    element.textContent = current + (isPlus ? '+' : '');
                    
                    if (progress < 1) {
                        requestAnimationFrame(update);
                    }
                }
                
                requestAnimationFrame(update);
            }

            // Initialize everything
            init();
            animateStats();
        });
    </script>

    <style>
        /* Hero Carousel Styles */
        .hero-carousel {
            position: relative;
            width: 100%;
            height: 100vh;
            overflow: hidden;
        }

        .carousel-container {
            position: relative;
            width: 100%;
            height: 100%;
        }

        .hero-slides {
            display: flex;
            width: 100%;
            height: 100%;
            transition: transform 0.8s cubic-bezier(0.25, 0.46, 0.45, 0.94);
        }

        .hero-slide {
            min-width: 100%;
            height: 100%;
            display: flex;
            align-items: center;
            justify-content: center;
            background-size: cover;
            background-position: center;
            background-repeat: no-repeat;
            position: relative;
            flex-shrink: 0;
        }

        .hero-content {
            text-align: center;
            color: white;
            max-width: 800px;
            padding: 0 20px;
            z-index: 2;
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
            font-size: 4rem;
            font-weight: 800;
            margin-bottom: 20px;
            text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.5);
            line-height: 1.1;
        }

        .hero-subtitle {
            font-size: 1.5rem;
            margin-bottom: 40px;
            opacity: 0.95;
            text-shadow: 1px 1px 2px rgba(0, 0, 0, 0.5);
            line-height: 1.4;
        }

        .hero-actions {
            display: flex;
            gap: 20px;
            justify-content: center;
            flex-wrap: wrap;
        }

        /* Navigation Controls */
        .carousel-controls {
            position: absolute;
            top: 50%;
            transform: translateY(-50%);
            width: 100%;
            display: flex;
            justify-content: space-between;
            padding: 0 30px;
            z-index: 3;
            pointer-events: none;
        }

        .carousel-btn {
            width: 60px;
            height: 60px;
            background: rgba(255, 255, 255, 0.2);
            backdrop-filter: blur(10px);
            border: 1px solid rgba(255, 255, 255, 0.3);
            border-radius: 50%;
            color: white;
            font-size: 20px;
            cursor: pointer;
            transition: var(--transition);
            pointer-events: all;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .carousel-btn:hover {
            background: rgba(255, 255, 255, 0.3);
            transform: scale(1.1);
        }

        .carousel-btn:active {
            transform: scale(0.95);
        }

        /* Indicators */
        .carousel-indicators {
            position: absolute;
            bottom: 30px;
            left: 50%;
            transform: translateX(-50%);
            display: flex;
            gap: 12px;
            z-index: 3;
        }

        .indicator {
            width: 12px;
            height: 12px;
            border: 2px solid white;
            border-radius: 50%;
            background: transparent;
            cursor: pointer;
            transition: var(--transition);
        }

        .indicator.active {
            background: white;
        }

        .indicator:hover {
            transform: scale(1.2);
        }

        /* Stats Section */
        .stats-section {
            padding: 80px 0;
            background: var(--gray-50);
        }

        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 40px;
        }

        .stat-card {
            text-align: center;
            padding: 30px 20px;
            background: white;
            border-radius: var(--border-radius-lg);
            box-shadow: var(--shadow);
            transition: var(--transition);
        }

        .stat-card:hover {
            transform: translateY(-5px);
            box-shadow: var(--shadow-lg);
        }

        .stat-icon {
            width: 80px;
            height: 80px;
            background: linear-gradient(135deg, var(--primary-color), var(--info-color));
            color: white;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 2rem;
            margin: 0 auto 20px;
        }

        .stat-number {
            font-size: 3rem;
            font-weight: 800;
            color: var(--primary-color);
            margin-bottom: 8px;
        }

        .stat-label {
            font-size: var(--font-size-lg);
            color: var(--gray-600);
            font-weight: 500;
        }

        /* Services Preview */
        .services-preview {
            padding: 80px 0;
            background: white;
        }

        .section-header {
            text-align: center;
            max-width: 600px;
            margin: 0 auto 60px;
        }

        .section-title {
            font-size: 3rem;
            font-weight: 700;
            color: var(--gray-800);
            margin-bottom: 20px;
        }

        .section-subtitle {
            font-size: var(--font-size-lg);
            color: var(--gray-600);
            line-height: 1.6;
        }

        .services-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 40px;
        }

        .service-card {
            padding: 40px 30px;
            background: white;
            border: 1px solid var(--gray-200);
            border-radius: var(--border-radius-lg);
            transition: var(--transition);
            text-align: center;
        }

        .service-card:hover {
            transform: translateY(-5px);
            box-shadow: var(--shadow-lg);
            border-color: var(--primary-color);
        }

        .service-icon {
            width: 100px;
            height: 100px;
            background: linear-gradient(135deg, var(--primary-color), var(--info-color));
            color: white;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 3rem;
            margin: 0 auto 30px;
        }

        .service-title {
            font-size: 1.5rem;
            font-weight: 600;
            color: var(--gray-800);
            margin-bottom: 15px;
        }

        .service-description {
            color: var(--gray-600);
            line-height: 1.6;
            margin-bottom: 25px;
        }

        .service-link {
            color: var(--primary-color);
            text-decoration: none;
            font-weight: 500;
            display: inline-flex;
            align-items: center;
            gap: 8px;
            transition: var(--transition);
        }

        .service-link:hover {
            color: var(--primary-dark);
            gap: 12px;
        }

        /* Call to Action */
        .cta-section {
            padding: 100px 0;
            background: linear-gradient(135deg, var(--primary-color) 0%, var(--info-color) 100%);
            color: white;
            text-align: center;
        }

        .cta-title {
            font-size: 3rem;
            font-weight: 700;
            margin-bottom: 20px;
        }

        .cta-subtitle {
            font-size: var(--font-size-lg);
            opacity: 0.95;
            max-width: 600px;
            margin: 0 auto 40px;
            line-height: 1.6;
        }

        .cta-actions {
            display: flex;
            gap: 20px;
            justify-content: center;
            flex-wrap: wrap;
        }

        /* Responsive Design */
        @media (max-width: 768px) {
            .hero-title {
                font-size: 2.5rem;
            }

            .hero-subtitle {
                font-size: 1.2rem;
            }

            .hero-actions {
                flex-direction: column;
                align-items: center;
            }

            .carousel-controls {
                padding: 0 20px;
            }

            .carousel-btn {
                width: 50px;
                height: 50px;
                font-size: 18px;
            }

            .section-title {
                font-size: 2rem;
            }

            .cta-title {
                font-size: 2rem;
            }

            .services-grid {
                grid-template-columns: 1fr;
            }

            .cta-actions {
                flex-direction: column;
                align-items: center;
            }
        }

        @media (max-width: 480px) {
            .hero-title {
                font-size: 2rem;
            }

            .hero-subtitle {
                font-size: 1rem;
            }

            .hero-content {
                padding: 0 15px;
            }

            .service-card {
                padding: 30px 20px;
            }

            .stat-number {
                font-size: 2rem;
            }
        }
    </style>
</body>
</html>