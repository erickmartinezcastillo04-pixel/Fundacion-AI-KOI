<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Fundación Ai-Koi - Transformando vidas</title>
    <jsp:include page="/WEB-INF/views/layout/head.jsp"/>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/global.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/home.css">
</head>
<body>
    <jsp:include page="/WEB-INF/views/layout/header.jsp"/>

    <main class="main-content">
        <!-- Hero Section with Video Background -->
        <section class="hero-video">
            <div class="video-container">
                <video autoplay loop muted playsinline>
                    <source src="${pageContext.request.contextPath}/videos/transformando-vidas.mp4" type="video/mp4">
                    Tu navegador no soporta videos HTML5.
                </video>
                <div class="video-overlay"></div>
            </div>
            
            <div class="hero-content">
                <div class="hero-badge">
                    <i class="fas fa-heart"></i>
                    <span>Fundación Ai-Koi</span>
                </div>
                <h1 class="hero-title" style="color: #2d6a4f;">Transformando Vidas</h1>
                <p class="hero-subtitle" style="color: white;">A través del amor y la solidaridad. Una organización sin fines de lucro dedicada a apoyar a grupos vulnerables, promoviendo la justicia, honestidad, paz, fraternidad y progreso.</p>
                <div class="hero-actions">
                    <a href="${pageContext.request.contextPath}/quienes-somos.jsp" class="btn btn-primary btn-lg">
                        <i class="fas fa-users"></i>
                        Conócenos
                    </a>
                    <a href="${pageContext.request.contextPath}/donaciones.jsp" class="btn btn-secondary btn-lg">
                        <i class="fas fa-heart"></i>
                        Dona Ahora
                    </a>
                    <a href="${pageContext.request.contextPath}/contacto.jsp" class="btn btn-outline btn-lg">
                        <i class="fas fa-envelope"></i>
                        Contáctanos
                    </a>
                </div>
            </div>
        </section>
        
        <style>
            /* Hero Video Section */
            .hero-video {
                position: relative;
                width: 100%;
                height: 100vh;
                overflow: hidden;
                display: flex;
                align-items: center;
                justify-content: center;
            }
            .video-container {
                position: absolute;
                top: 0;
                left: 0;
                width: 100%;
                height: 100%;
                z-index: 1;
            }
            .video-container video {
                width: 100%;
                height: 100%;
                object-fit: cover;
            }
            .video-overlay {
                position: absolute;
                top: 0;
                left: 0;
                width: 100%;
                height: 100%;
                background: linear-gradient(
                    135deg,
                    rgba(255, 107, 53, 0.85) 0%,
                    rgba(255, 154, 139, 0.7) 50%,
                    rgba(0, 0, 0, 0.35) 100%
                );
                z-index: 2;
            }
            .hero-video .hero-content {
                position: relative;
                z-index: 3;
                text-align: center;
                color: white;
                max-width: 900px;
                padding: 0 20px;
            }
            .hero-badge {
                display: inline-flex;
                align-items: center;
                gap: 8px;
                background: rgba(255, 107, 53, 0.25);
                backdrop-filter: blur(10px);
                padding: 8px 20px;
                border-radius: 50px;
                margin-bottom: 20px;
                font-size: var(--font-size-sm);
                font-weight: 500;
                border: 1.5px solid #ff6b35;
                color: white;
            }
            .hero-title {
                font-size: 4.5rem;
                font-weight: 800;
                margin-bottom: 25px;
                text-shadow: 2px 2px 4px rgba(255, 107, 53, 0.25);
                line-height: 1.1;
                color: #2d6a4f;
            }
            .hero-subtitle {
                font-size: 1.4rem;
                margin-bottom: 40px;
                opacity: 0.95;
                text-shadow: 1px 1px 2px rgba(0, 0, 0, 0.5);
                line-height: 1.5;
                max-width: 700px;
                margin-left: auto;
                margin-right: auto;
                color: white;
            }
            .hero-actions {
                display: flex;
                gap: 20px;
                justify-content: center;
                flex-wrap: wrap;
            }
            .btn-primary {
                background: linear-gradient(135deg, #ff6b35 0%, #d4380d 100%);
                border: none;
                color: white;
                font-weight: 700;
                box-shadow: 0 4px 12px rgba(255, 107, 53, 0.25);
                transition: background 0.2s, color 0.2s;
            }
            .btn-primary:hover {
                background: #d4380d;
                color: #fff;
            }
            .btn-secondary {
                background: #2d6a4f;
                color: #fff;
                border: none;
                font-weight: 700;
                box-shadow: 0 2px 8px rgba(35,77,26,0.10);
                transition: background 0.2s, color 0.2s;
            }
            .btn-secondary:hover {
                background: #83eb57;
                color: #234d1a;
            }
            .btn-outline {
                background: transparent;
                color: #234d1a;
                border: 2px solid #83eb57;
                font-weight: 700;
                transition: background 0.2s, color 0.2s;
            }
            .btn-outline:hover {
                background: #83eb57;
                color: #234d1a;
            }
        </style>
        
        <script>
            document.addEventListener('DOMContentLoaded', function() {
                // Animate numbers on scroll
                function animateNumbers() {
                    const numberElements = document.querySelectorAll('.impact-number');
                    const observer = new IntersectionObserver((entries) => {
                        entries.forEach(entry => {
                            if (entry.isIntersecting) {
                                const target = entry.target;
                                const finalNumber = parseInt(target.textContent.replace(/[^0-9]/g, ''));
                                const hasPlus = target.textContent.includes('+');
                                animateNumber(target, 0, finalNumber, 2000, hasPlus);
                                observer.unobserve(target);
                            }
                        });
                    });
                    numberElements.forEach(element => observer.observe(element));
                }
                // Number animation function
                function animateNumber(element, start, end, duration, hasPlus = false) {
                    const startTime = performance.now();
                    function update(currentTime) {
                        const elapsed = currentTime - startTime;
                        const progress = Math.min(elapsed / duration, 1);
                        const current = Math.floor(start + (end - start) * progress);
                        element.textContent = current + (hasPlus ? '+' : '');
                        if (progress < 1) {
                            requestAnimationFrame(update);
                        }
                    }
                    requestAnimationFrame(update);
                }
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
                // Video optimization
                function optimizeVideo() {
                    const video = document.querySelector('.video-container video');
                    if (video) {
                        // Pause video when not visible
                        const videoObserver = new IntersectionObserver((entries) => {
                            entries.forEach(entry => {
                                if (entry.isIntersecting) {
                                    video.play().catch(() => {});
                                } else {
                                    video.pause();
                                }
                            });
                        });
                        videoObserver.observe(video);
                        // Pause video when tab is not active
                        document.addEventListener('visibilitychange', () => {
                            if (document.hidden) {
                                video.pause();
                            } else {
                                video.play().catch(() => {});
                            }
                        });
                    }
                }
                // Initialize all functionality
                animateNumbers();
                initScrollAnimations();
                optimizeVideo();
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
        </section>

        <!-- Mission Statement Section -->
        <section class="mission-statement">
            <div class="container">
                <div class="mission-content">
                    <div class="mission-text">
                        <h2 class="section-title">Nuestra Misión</h2>
                        <p class="mission-description">
                            Somos una organización comprometida con la transformación social, trabajando incansablemente 
                            para crear oportunidades, brindar esperanza y construir un futuro más justo e inclusivo 
                            para todas las personas, especialmente aquellas en situación de vulnerabilidad.
                        </p>
                        <div class="mission-values">
                            <div class="value-item">
                                <i class="fas fa-balance-scale"></i>
                                <span>Justicia</span>
                            </div>
                            <div class="value-item">
                                <i class="fas fa-handshake"></i>
                                <span>Honestidad</span>
                            </div>
                            <div class="value-item">
                                <i class="fas fa-dove"></i>
                                <span>Paz</span>
                            </div>
                            <div class="value-item">
                                <i class="fas fa-heart"></i>
                                <span>Fraternidad</span>
                            </div>
                            <div class="value-item">
                                <i class="fas fa-chart-line"></i>
                                <span>Progreso</span>
                            </div>
                        </div>
                    </div>
                    <div class="mission-visual">
                        <div class="mission-image" style="background: #fff; display: flex; align-items: center; justify-content: center; min-height: 400px;">
                            <img src="${pageContext.request.contextPath}/images/logo_aikoi.jpeg" alt="Fundación Ai-Koi" style="max-width: 80%; max-height: 80%; object-fit: contain; border-radius: 30px; box-shadow: 0 4px 24px rgba(0,0,0,0.08);">
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <!-- Impact Section -->
        <section class="impact-section">
            <div class="container">
                <div class="section-header">
                    <h2 class="section-title">Nuestro Impacto</h2>
                    <p class="section-subtitle">Los números que reflejan nuestro compromiso y dedicación</p>
                </div>
                
                <div class="impact-grid">
                    <div class="impact-card" data-aos="fade-up">
                        <div class="impact-icon">
                            <i class="fas fa-users"></i>
                        </div>
                        <div class="impact-content">
                            <div class="impact-number">5,000+</div>
                            <div class="impact-label">Personas Beneficiadas</div>
                            <p class="impact-description">Familias que han recibido apoyo directo a través de nuestros programas</p>
                        </div>
                    </div>

                    <div class="impact-card" data-aos="fade-up" data-aos-delay="100">
                        <div class="impact-icon">
                            <i class="fas fa-map-marked-alt"></i>
                        </div>
                        <div class="impact-content">
                            <div class="impact-number">50+</div>
                            <div class="impact-label">Comunidades Alcanzadas</div>
                            <p class="impact-description">Localidades donde hemos establecido presencia y programas activos</p>
                        </div>
                    </div>

                    <div class="impact-card" data-aos="fade-up" data-aos-delay="200">
                        <div class="impact-icon">
                            <i class="fas fa-clipboard-list"></i>
                        </div>
                        <div class="impact-content">
                            <div class="impact-number">12</div>
                            <div class="impact-label">Programas Activos</div>
                            <p class="impact-description">Iniciativas en ejecución que abordan diferentes áreas de necesidad</p>
                        </div>
                    </div>

                    <div class="impact-card" data-aos="fade-up" data-aos-delay="300">
                        <div class="impact-icon">
                            <i class="fas fa-handshake"></i>
                        </div>
                        <div class="impact-content">
                            <div class="impact-number">15</div>
                            <div class="impact-label">Alianzas Estratégicas</div>
                            <p class="impact-description">Organizaciones e instituciones que trabajan junto a nosotros</p>
                        </div>
                    </div>
                </div>
            </div>
        </section>
    </main>

    <jsp:include page="/WEB-INF/views/layout/footer.jsp"/>

    <style>
        /* Hero Video Section */
        .hero-video {
            position: relative;
            width: 100%;
            height: 100vh;
            overflow: hidden;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .video-container {
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            z-index: 1;
        }

        .video-container video {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }

        .video-overlay {
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: linear-gradient(
                135deg,
                rgba(131, 235, 87, 0.85) 0%,
                rgba(87, 205, 123, 0.7) 50%,
                rgba(0, 0, 0, 0.35) 100%
            );
            z-index: 2;
        }

        .hero-video .hero-content {
            position: relative;
            z-index: 3;
            text-align: center;
            color: white;
            max-width: 900px;
            padding: 0 20px;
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
            font-size: 4.5rem;
            font-weight: 800;
            margin-bottom: 25px;
            text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.5);
            line-height: 1.1;
        }

        .hero-subtitle {
            font-size: 1.4rem;
            margin-bottom: 40px;
            opacity: 0.95;
            text-shadow: 1px 1px 2px rgba(0, 0, 0, 0.5);
            line-height: 1.5;
            max-width: 700px;
            margin-left: auto;
            margin-right: auto;
        }

        .hero-actions {
            display: flex;
            gap: 20px;
            justify-content: center;
            flex-wrap: wrap;
        }

        /* Mission Statement Section */
        .mission-statement {
            padding: 100px 0;
            background: #eaffea;
        }

        .mission-content {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 60px;
            align-items: center;
        }

        .mission-text .section-title {
            font-size: 3rem;
            font-weight: 700;
            color: #5bbd2a;
            margin-bottom: 30px;
        }

        .mission-description {
            font-size: var(--font-size-lg);
            color: #234d1a;
            line-height: 1.7;
            margin-bottom: 40px;
        }

        .mission-values {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(120px, 1fr));
            gap: 20px;
        }

        .value-item {
            display: flex;
            flex-direction: column;
            align-items: center;
            text-align: center;
            padding: 20px;
            background: #f6fff6;
            border-radius: var(--border-radius);
            box-shadow: 0 2px 8px rgba(131,235,87,0.10);
            border: 1.5px solid #83eb57;
            transition: var(--transition);
        }

        .value-item:hover {
            transform: translateY(-5px);
            box-shadow: 0 8px 32px rgba(131,235,87,0.18);
        }

        .value-item i {
            font-size: 2rem;
            color: #5bbd2a;
            margin-bottom: 10px;
        }

        .value-item span {
            font-weight: 600;
            color: #3a7d2c;
        }

        .mission-visual {
            position: relative;
        }

        .mission-image {
            position: relative;
            border-radius: var(--border-radius-xl);
            overflow: hidden;
            box-shadow: 0 4px 24px rgba(131,235,87,0.10);
            width: 100%;
            min-height: 400px;
        }

        .mission-image img {
            width: 100%;
            height: 400px;
            object-fit: cover;
            object-position: center;
        }

        .image-overlay {
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(0, 0, 0, 0.3);
            display: flex;
            align-items: center;
            justify-content: center;
            opacity: 0;
            transition: var(--transition);
        }

        .image-overlay i {
            font-size: 4rem;
            color: white;
        }

        .mission-image:hover .image-overlay {
            opacity: 1;
        }

        /* Impact Section */
        .impact-section {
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

        .impact-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
            gap: 40px;
        }

        .impact-card {
            background: #fff;
            padding: 40px 30px;
            border-radius: var(--border-radius-lg);
            text-align: center;
            box-shadow: 0 2px 8px rgba(131,235,87,0.10);
            border: 1.5px solid #83eb57;
            transition: box-shadow 0.2s, border-color 0.2s, transform 0.2s;
        }

        .impact-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 8px 32px rgba(131,235,87,0.18);
            border-color: #5bbd2a;
        }

        .impact-icon {
            width: 80px;
            height: 80px;
            background: linear-gradient(135deg, #83eb57, #5bbd2a);
            color: #fff;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 2rem;
            margin: 0 auto 25px;
            box-shadow: 0 2px 8px rgba(131,235,87,0.10);
        }

        .impact-number {
            font-size: 3rem;
            font-weight: 800;
            color: #5bbd2a;
            margin-bottom: 10px;
        }

        .impact-label {
            font-size: var(--font-size-lg);
            font-weight: 600;
            color: #234d1a;
            margin-bottom: 15px;
        }

        .impact-description {
            color: #3a7d2c;
            line-height: 1.5;
        }

        /* Responsive Design */
        @media (max-width: 1024px) {
            .mission-content,
            .service-highlight {
                grid-template-columns: 1fr;
                gap: 40px;
            }

            .service-highlight:nth-child(even) {
                direction: ltr;
            }
        }

        @media (max-width: 768px) {
            .hero-title {
                font-size: 3rem;
            }

            .hero-subtitle {
                font-size: 1.2rem;
            }

            .hero-actions {
                flex-direction: column;
                align-items: center;
            }

            .mission-statement,
            .impact-section {
                padding: 60px 0;
            }

            .section-title {
                font-size: 2rem;
            }

            .mission-text .section-title {
                font-size: 2rem;
            }

            .impact-grid {
                grid-template-columns: 1fr;
            }

            .mission-values {
                grid-template-columns: repeat(2, 1fr);
            }

            /* Ensure uniform image sizes on mobile */
            .mission-image {
                min-height: 300px;
            }

            .mission-image img {
                height: 300px;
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

            .mission-values {
                grid-template-columns: 1fr;
            }

            .impact-card {
                padding: 30px 20px;
            }

            /* Further optimize image sizes for very small screens */
            .mission-image {
                min-height: 250px;
            }

            .mission-image img {
                height: 250px;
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

        [data-aos="fade-right"] {
            transform: translateX(-50px);
            transition: opacity 0.6s ease-out, transform 0.6s ease-out;
        }

        [data-aos="fade-right"].aos-animate {
            transform: translateX(0);
        }

        [data-aos="fade-left"] {
            transform: translateX(50px);
            transition: opacity 0.6s ease-out, transform 0.6s ease-out;
        }

        [data-aos="fade-left"].aos-animate {
            transform: translateX(0);
        }

        [data-aos="zoom-in"] {
            transform: scale(0.8);
            transition: opacity 0.6s ease-out, transform 0.6s ease-out;
        }

        [data-aos="zoom-in"].aos-animate {
            transform: scale(1);
        }
    </style>

    <script>
        document.addEventListener('DOMContentLoaded', function() {
            // Animate numbers on scroll
            function animateNumbers() {
                const numberElements = document.querySelectorAll('.impact-number');
                const observer = new IntersectionObserver((entries) => {
                    entries.forEach(entry => {
                        if (entry.isIntersecting) {
                            const target = entry.target;
                            const finalNumber = parseInt(target.textContent.replace(/[^0-9]/g, ''));
                            const hasPlus = target.textContent.includes('+');
                            animateNumber(target, 0, finalNumber, 2000, hasPlus);
                            observer.unobserve(target);
                        }
                    });
                });

                numberElements.forEach(element => observer.observe(element));
            }

            // Number animation function
            function animateNumber(element, start, end, duration, hasPlus = false) {
                const startTime = performance.now();
                
                function update(currentTime) {
                    const elapsed = currentTime - startTime;
                    const progress = Math.min(elapsed / duration, 1);
                    const current = Math.floor(start + (end - start) * progress);
                    
                    element.textContent = current + (hasPlus ? '+' : '');
                    
                    if (progress < 1) {
                        requestAnimationFrame(update);
                    }
                }
                
                requestAnimationFrame(update);
            }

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

            // Video optimization
            function optimizeVideo() {
                const video = document.querySelector('.video-container video');
                if (video) {
                    // Pause video when not visible
                    const videoObserver = new IntersectionObserver((entries) => {
                        entries.forEach(entry => {
                            if (entry.isIntersecting) {
                                video.play().catch(() => {});
                            } else {
                                video.pause();
                            }
                        });
                    });
                    
                    videoObserver.observe(video);

                    // Pause video when tab is not active
                    document.addEventListener('visibilitychange', () => {
                        if (document.hidden) {
                            video.pause();
                        } else {
                            video.play().catch(() => {});
                        }
                    });
                }
            }

            // Initialize all functionality
            animateNumbers();
            initScrollAnimations();
            optimizeVideo();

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
