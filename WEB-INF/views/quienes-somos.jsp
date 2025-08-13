<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Quiénes Somos - Fundación Ai-Koi</title>
    <jsp:include page="/WEB-INF/views/layout/head.jsp"/>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/global.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/quienes-somos.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
</head>
<body>
    <jsp:include page="/WEB-INF/views/layout/header.jsp"/>

    <main class="main-content">
        <div class="container">
            <!-- Hero Section -->
            <div class="hero-section">
                <h1 class="page-title">Quiénes Somos</h1>
                <p class="hero-subtitle">Transformando vidas a través del amor y la solidaridad</p>
            </div>

            <!-- Introduction Section -->
            <section class="intro-section">
                <div class="card">
                    <div class="card-body">
                        <div class="intro-content">
                            <div class="intro-text">
                                <h2 class="section-title">
                                    <i class="fas fa-heart text-primary"></i>
                                    Nuestra Fundación
                                </h2>
                                <p class="lead">
                                    La Fundación Ai-Koi A.C. es una organización sin fines de lucro cuyo principal objetivo es mejorar la calidad de vida de personas en situación de vulnerabilidad.
                                </p>
                                <div class="beneficiaries">
                                    <h4>Grupos que atendemos:</h4>
                                    <div class="beneficiary-list">
                                        <div class="beneficiary-item">
                                            <i class="fas fa-wheelchair"></i>
                                            <span>Personas con discapacidad</span>
                                        </div>
                                        <div class="beneficiary-item">
                                            <i class="fas fa-user-clock"></i>
                                            <span>Adultos mayores</span>
                                        </div>
                                        <div class="beneficiary-item">
                                            <i class="fas fa-baby"></i>
                                            <span>Niños en etapa terminal</span>
                                        </div>
                                    </div>
                                </div>
                                <p>
                                    Trabajamos para garantizar una atención integral que incluye asistencia médica, emocional, social y educativa, dependiendo de las necesidades específicas de cada grupo.
                                </p>
                            </div>
                            <div class="intro-image">
                                <div class="image-placeholder">
                                    <i class="fas fa-hands-helping"></i>
                                    <p>Ayudando a construir un mejor futuro</p>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </section>

            <!-- Mission and Vision Section -->
            <section class="mission-vision-section">
                <div class="mv-grid">
                    <!-- Mission Card -->
                    <div class="card mv-card">
                        <div class="card-header">
                            <h3><i class="fas fa-bullseye"></i> Nuestra Misión</h3>
                        </div>
                        <div class="card-body">
                            <p class="mission-text">
                                Transformar la sociedad a través del amor y la solidaridad, brindando apoyo integral a personas y comunidades en situación de vulnerabilidad.
                            </p>
                            <div class="mission-points">
                                <div class="mission-point">
                                    <div class="point-icon">
                                        <i class="fas fa-heartbeat"></i>
                                    </div>
                                    <div class="point-content">
                                        <h5>Salud y Bienestar</h5>
                                        <p>Promoción de la salud física y emocional, ofreciendo servicios que mejoran la calidad de vida de nuestras comunidades.</p>
                                    </div>
                                </div>
                                <div class="mission-point">
                                    <div class="point-icon">
                                        <i class="fas fa-briefcase"></i>
                                    </div>
                                    <div class="point-content">
                                        <h5>Capacitación y Empleo</h5>
                                        <p>Facilitamos la conexión entre empresas y personas en busca de oportunidades laborales, especialmente poblaciones marginadas.</p>
                                    </div>
                                </div>
                                <div class="mission-point">
                                    <div class="point-icon">
                                        <i class="fas fa-users"></i>
                                    </div>
                                    <div class="point-content">
                                        <h5>Concientización Social</h5>
                                        <p>Organizamos conferencias y eventos sobre temas sociales relevantes como violencia de género e inclusión social.</p>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Vision Card -->
                    <div class="card mv-card">
                        <div class="card-header">
                            <h3><i class="fas fa-eye"></i> Nuestra Visión</h3>
                        </div>
                        <div class="card-body">
                            <p class="vision-text">
                                Ser una organización líder en la promoción de la inclusión social y el bienestar integral de personas en situación de vulnerabilidad, mediante programas que fomenten la equidad, la dignidad y el desarrollo humano.
                            </p>
                            <div class="vision-goals">
                                <div class="goal-item">
                                    <i class="fas fa-star"></i>
                                    <span>Liderazgo en inclusión social</span>
                                </div>
                                <div class="goal-item">
                                    <i class="fas fa-balance-scale"></i>
                                    <span>Promoción de la equidad</span>
                                </div>
                                <div class="goal-item">
                                    <i class="fas fa-crown"></i>
                                    <span>Defensa de la dignidad humana</span>
                                </div>
                                <div class="goal-item">
                                    <i class="fas fa-chart-line"></i>
                                    <span>Desarrollo integral</span>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </section>

            <!-- Gallery Section -->
            <section class="gallery-section">
                <div class="card">
                    <div class="card-body">
                        <h3 class="section-title text-center">
                            <i class="fas fa-images text-primary"></i>
                            Nuestra Fundación en Imágenes
                        </h3>
                        <p class="gallery-subtitle text-center">
                            Conoce más sobre nuestro trabajo y las actividades que realizamos para transformar vidas
                        </p>
                        <div class="gallery-grid">
                            <div class="gallery-item" data-aos="fade-up">
                                <img src="${pageContext.request.contextPath}/images/fundacion.jpeg" alt="Fundación Ai-Koi" class="gallery-image">
                                <div class="gallery-overlay">
                                    <i class="fas fa-expand-alt"></i>
                                </div>
                            </div>
                            <div class="gallery-item" data-aos="fade-up" data-aos-delay="100">
                                <img src="${pageContext.request.contextPath}/images/fundacion1.jpeg" alt="Actividades de la Fundación" class="gallery-image">
                                <div class="gallery-overlay">
                                    <i class="fas fa-expand-alt"></i>
                                </div>
                            </div>
                            <div class="gallery-item" data-aos="fade-up" data-aos-delay="200">
                                <img src="${pageContext.request.contextPath}/images/fundacion2.jpeg" alt="Trabajo comunitario" class="gallery-image">
                                <div class="gallery-overlay">
                                    <i class="fas fa-expand-alt"></i>
                                </div>
                            </div>
                            <div class="gallery-item" data-aos="fade-up" data-aos-delay="300">
                                <img src="${pageContext.request.contextPath}/images/fundacion3.jpeg" alt="Eventos solidarios" class="gallery-image">
                                <div class="gallery-overlay">
                                    <i class="fas fa-expand-alt"></i>
                                </div>
                            </div>
                            <div class="gallery-item" data-aos="fade-up" data-aos-delay="400">
                                <img src="${pageContext.request.contextPath}/images/fundacion4.jpeg" alt="Talleres y capacitación" class="gallery-image">
                                <div class="gallery-overlay">
                                    <i class="fas fa-expand-alt"></i>
                                </div>
                            </div>
                            <div class="gallery-item" data-aos="fade-up" data-aos-delay="500">
                                <img src="${pageContext.request.contextPath}/images/fundacion5.jpeg" alt="Apoyo a la comunidad" class="gallery-image">
                                <div class="gallery-overlay">
                                    <i class="fas fa-expand-alt"></i>
                                </div>
                            </div>
                            <div class="gallery-item" data-aos="fade-up">
                                <img src="${pageContext.request.contextPath}/images/fundacion6.jpeg" alt="Programas de inclusión" class="gallery-image">
                                <div class="gallery-overlay">
                                    <i class="fas fa-expand-alt"></i>
                                </div>
                            </div>
                            <div class="gallery-item" data-aos="fade-up" data-aos-delay="100">
                                <img src="${pageContext.request.contextPath}/images/fundacion7.jpeg" alt="Actividades recreativas" class="gallery-image">
                                <div class="gallery-overlay">
                                    <i class="fas fa-expand-alt"></i>
                                </div>
                            </div>
                            <div class="gallery-item" data-aos="fade-up" data-aos-delay="200">
                                <img src="${pageContext.request.contextPath}/images/fundacion8.jpeg" alt="Servicios de salud" class="gallery-image">
                                <div class="gallery-overlay">
                                    <i class="fas fa-expand-alt"></i>
                                </div>
                            </div>
                            <div class="gallery-item" data-aos="fade-up" data-aos-delay="300">
                                <img src="${pageContext.request.contextPath}/images/fundacion9.jpeg" alt="Voluntariado" class="gallery-image">
                                <div class="gallery-overlay">
                                    <i class="fas fa-expand-alt"></i>
                                </div>
                            </div>
                            <div class="gallery-item" data-aos="fade-up" data-aos-delay="400">
                                <img src="${pageContext.request.contextPath}/images/fundacion10.jpeg" alt="Impacto social" class="gallery-image">
                                <div class="gallery-overlay">
                                    <i class="fas fa-expand-alt"></i>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </section>

            <!-- Únete a la Causa -->
            <section class="donate-cta-section">
                <div class="card donate-card">
                    <div class="card-body">
                        <div class="donate-content">
                            <div class="donate-icon">
                                <i class="fas fa-hands-heart"></i>
                            </div>
                            <h2 class="donate-title">Únete a la Causa</h2>
                            <p class="donate-subtitle">
                                Tu generosidad puede transformar vidas. Cada donación nos acerca más a nuestro objetivo de brindar 
                                apoyo integral a las personas más vulnerables de nuestra comunidad. Juntos podemos construir un 
                                futuro más inclusivo y lleno de esperanza.
                            </p>
                            <div class="donate-features">
                                <div class="feature-item">
                                    <i class="fas fa-check-circle"></i>
                                    <span>100% de tu donación llega a quienes más lo necesitan</span>
                                </div>
                                <div class="feature-item">
                                    <i class="fas fa-shield-alt"></i>
                                    <span>Transparencia total en el uso de fondos</span>
                                </div>
                                <div class="feature-item">
                                    <i class="fas fa-heart"></i>
                                    <span>Impacto directo en nuestra comunidad</span>
                                </div>
                            </div>
                            <a href="${pageContext.request.contextPath}/donar" class="btn btn-donate">
                                <i class="fas fa-heart"></i>
                                Donar Ahora
                            </a>
                        </div>
                    </div>
                </div>
            </section>

            <!-- Social Media Section -->
            <section class="social-section">
                <div class="card">
                    <div class="card-body text-center">
                        <h3 class="section-title">
                            <i class="fas fa-share-alt text-primary"></i>
                            Síguenos en Nuestras Redes
                        </h3>
                        <p class="social-subtitle">Mantente conectado y conoce más sobre nuestro trabajo</p>
                        <div class="social-links-grid">
                            <a href="https://www.facebook.com/share/1AiBUiVeJ7/" target="_blank" class="social-link facebook" title="Facebook">
                                <i class="bi bi-facebook"></i>
                                <span>Facebook</span>
                            </a>
                            <a href="https://www.tiktok.com/@fundacin.ai.koi.a?_t=ZS-8xtIqX9EYhV&_r=1" target="_blank" class="social-link tiktok" title="TikTok">
                                <i class="bi bi-tiktok"></i>
                                <span>TikTok</span>
                            </a>
                            <a href="https://x.com/FundacionAiKoi?t=vLcn9VEvJ_8k7qF1vofXBA&s=08" target="_blank" class="social-link twitter" title="X (Twitter)">
                                <i class="bi bi-twitter"></i>
                                <span>Twitter</span>
                            </a>
                            <a href="https://www.instagram.com/fundacionaikoi?igsh=MWhqbmxseGc1YzM3Zw==" target="_blank" class="social-link instagram" title="Instagram">
                                <i class="bi bi-instagram"></i>
                                <span>Instagram</span>
                            </a>
                            <a href="https://youtube.com/@fundacionaikoi7305?si=woSR_MO6YOMlnNhR" target="_blank" class="social-link youtube" title="YouTube">
                                <i class="bi bi-youtube"></i>
                                <span>YouTube</span>
                            </a>
                        </div>
                    </div>
                </div>
            </section>
        </div>
    </main>

    <style>
        /* Estilos específicos para la página Quiénes Somos - TEMA PROFESIONAL */
        .hero-section {
            text-align: center;
            margin-bottom: 50px;
            padding: 50px 0;
            background: linear-gradient(135deg, var(--background-dark) 0%, var(--charcoal) 100%);
            color: var(--white);
            border-radius: var(--border-radius-xl);
            box-shadow: var(--shadow-xl);
        }
        
        .hero-section h1 {
            color: var(--primary-light);
            margin-bottom: 15px;
        }
        
        .hero-subtitle {
            font-size: var(--font-size-lg);
            margin-top: 15px;
            opacity: 0.9;
            color: var(--gray-200);
        }
        
        .intro-section {
            margin-bottom: 60px;
        }
        
        .intro-content {
            display: grid;
            grid-template-columns: 2fr 1fr;
            gap: 40px;
            align-items: center;
        }
        
        .section-title {
            display: flex;
            align-items: center;
            gap: 15px;
            margin-bottom: 25px;
            color: var(--text-primary);
        }
        
        .section-title i {
            color: var(--primary-color);
        }
        
        .lead {
            font-size: var(--font-size-lg);
            color: var(--text-secondary);
            margin-bottom: 30px;
            line-height: 1.7;
        }
        
        .beneficiaries h4 {
            color: var(--primary-color);
            margin-bottom: 20px;
            font-weight: 600;
        }
        
        .beneficiary-list {
            display: flex;
            flex-direction: column;
            gap: 15px;
            margin-bottom: 25px;
        }
        
        .beneficiary-item {
            display: flex;
            align-items: center;
            gap: 15px;
            padding: 20px;
            background: var(--surface-color);
            border-radius: var(--border-radius);
            border-left: 4px solid var(--primary-color);
            box-shadow: var(--shadow-sm);
            transition: var(--transition);
        }
        
        .beneficiary-item:hover {
            transform: translateY(-2px);
            box-shadow: var(--shadow);
        }
        
        .beneficiary-item i {
            color: var(--primary-color);
            font-size: 1.2rem;
            width: 20px;
        }
        
        .image-placeholder {
            background: linear-gradient(135deg, var(--gray-100) 0%, var(--gray-200) 100%);
            border-radius: var(--border-radius-lg);
            padding: 60px 30px;
            text-align: center;
            color: var(--gray-600);
            border: 2px dashed var(--gray-400);
        }
        
        .image-placeholder i {
            font-size: 4rem;
            margin-bottom: 20px;
            color: var(--primary-color);
        }
        
        .mission-vision-section {
            margin-bottom: 60px;
        }
        
        .mv-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 40px;
        }
        
        .mv-card .card-header h3 {
            display: flex;
            align-items: center;
            gap: 12px;
            margin: 0;
            font-size: var(--font-size-xl);
        }
        
        .mission-text, .vision-text {
            font-size: var(--font-size-lg);
            line-height: 1.7;
            margin-bottom: 30px;
            color: var(--gray-700);
        }
        
        .mission-points {
            display: flex;
            flex-direction: column;
            gap: 25px;
        }
        
        .mission-point {
            display: flex;
            gap: 20px;
            align-items: flex-start;
        }
        
        .point-icon {
            background: var(--primary-color);
            color: white;
            width: 50px;
            height: 50px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            flex-shrink: 0;
        }
        
        .point-content h5 {
            margin-bottom: 8px;
            color: var(--gray-800);
            font-weight: 600;
        }
        
        .point-content p {
            color: var(--gray-600);
            line-height: 1.6;
            margin: 0;
        }
        
        .vision-goals {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 15px;
        }
        
        .goal-item {
            display: flex;
            align-items: center;
            gap: 12px;
            padding: 15px;
            background: var(--light-color);
            border-radius: var(--border-radius);
            border-left: 4px solid var(--info-color);
        }
        
        .goal-item i {
            color: var(--info-color);
            font-size: 1.1rem;
        }
        
        .social-section {
            margin-bottom: 40px;
        }
        
        .social-subtitle {
            color: var(--gray-600);
            margin-bottom: 30px;
        }
        
        .social-links-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 20px;
            max-width: 800px;
            margin: 0 auto;
        }
        
        .social-link {
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 12px;
            padding: 20px;
            border-radius: var(--border-radius-lg);
            text-decoration: none;
            font-weight: 500;
            transition: var(--transition);
            border: 2px solid transparent;
        }
        
        .social-link.facebook {
            background: #1877f2;
            color: white;
        }
        
        .social-link.tiktok {
            background: #000;
            color: white;
        }
        
        .social-link.twitter {
            background: #1da1f2;
            color: white;
        }
        
        .social-link.instagram {
            background: linear-gradient(45deg, #f09433 0%,#e6683c 25%,#dc2743 50%,#cc2366 75%,#bc1888 100%);
            color: white;
        }
        
        .social-link.youtube {
            background: #ff0000;
            color: white;
        }
        
        .social-link:hover {
            transform: translateY(-3px);
            box-shadow: var(--shadow-lg);
            color: white;
            border-color: var(--white);
        }

        /* Donate CTA Section */
        .donate-cta-section {
            margin-bottom: 40px;
        }

        .donate-card {
            background: linear-gradient(135deg, var(--primary-color) 0%, var(--primary-dark) 100%);
            border: none;
            color: white;
            box-shadow: 0 15px 35px rgba(45, 106, 79, 0.3);
        }

        .donate-content {
            text-align: center;
            padding: 20px;
        }

        .donate-icon {
            font-size: 4rem;
            margin-bottom: 25px;
            opacity: 0.9;
        }

        .donate-title {
            font-size: 2.8rem;
            font-weight: 800;
            margin-bottom: 25px;
            text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.2);
        }

        .donate-subtitle {
            font-size: var(--font-size-lg);
            line-height: 1.7;
            margin-bottom: 35px;
            opacity: 0.95;
            max-width: 800px;
            margin-left: auto;
            margin-right: auto;
            margin-bottom: 35px;
        }

        .donate-features {
            display: flex;
            flex-direction: column;
            gap: 15px;
            margin-bottom: 40px;
            max-width: 600px;
            margin-left: auto;
            margin-right: auto;
            margin-bottom: 40px;
        }

        .feature-item {
            display: flex;
            align-items: center;
            gap: 15px;
            font-size: var(--font-size-base);
            opacity: 0.95;
        }

        .feature-item i {
            font-size: 1.2rem;
            color: rgba(255, 255, 255, 0.9);
            flex-shrink: 0;
        }

        .btn-donate {
            background: white;
            color: var(--primary-dark, #5bbd2a);
            border: 3px solid white;
            padding: 18px 40px;
            font-size: var(--font-size-lg);
            font-weight: 700;
            border-radius: 50px;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            gap: 12px;
            transition: var(--transition);
            text-transform: uppercase;
            letter-spacing: 1px;
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.2);
        }

        .btn-donate:hover {
            background: rgba(255, 255, 255, 0.9);
            color: var(--primary-dark, #5bbd2a);
            transform: translateY(-3px);
            box-shadow: 0 12px 30px rgba(0, 0, 0, 0.3);
            text-decoration: none;
        }

        .btn-donate i {
            animation: heartbeat 1.5s ease-in-out infinite;
        }

        @keyframes heartbeat {
            0%, 100% {
                transform: scale(1);
            }
            50% {
                transform: scale(1.1);
            }
        }

        /* Gallery Section */
        .gallery-section {
            margin-bottom: 60px;
        }

        .gallery-subtitle {
            color: var(--gray-600);
            margin-bottom: 40px;
            font-size: var(--font-size-lg);
        }

        .gallery-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
            gap: 25px;
            margin-top: 30px;
        }

        .gallery-item {
            position: relative;
            border-radius: var(--border-radius-lg);
            overflow: hidden;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
            transition: var(--transition);
            cursor: pointer;
        }

        .gallery-item:hover {
            transform: translateY(-8px);
            box-shadow: 0 15px 35px rgba(0, 0, 0, 0.2);
        }

        .gallery-image {
            width: 100%;
            height: 250px;
            object-fit: cover;
            display: block;
            transition: var(--transition);
        }

        .gallery-overlay {
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background: linear-gradient(135deg, rgba(131, 235, 87, 0.8), rgba(58, 125, 44, 0.8));
            display: flex;
            align-items: center;
            justify-content: center;
            opacity: 0;
            transition: var(--transition);
        }

        .gallery-overlay i {
            color: white;
            font-size: 2rem;
            transform: scale(0.5);
            transition: var(--transition);
        }

        .gallery-item:hover .gallery-overlay {
            opacity: 1;
        }

        .gallery-item:hover .gallery-overlay i {
            transform: scale(1);
        }

        .gallery-item:hover .gallery-image {
            transform: scale(1.1);
        }

        /* Animation styles for AOS */
        [data-aos] {
            opacity: 0;
            transition: opacity 0.6s ease-out;
        }

        [data-aos].aos-animate {
            opacity: 1;
        }

        [data-aos="fade-up"] {
            transform: translateY(30px);
            transition: opacity 0.6s ease-out, transform 0.6s ease-out;
        }

        [data-aos="fade-up"].aos-animate {
            transform: translateY(0);
        }
        
        /* Responsive Design */
        @media (max-width: 768px) {
            .intro-content {
                grid-template-columns: 1fr;
                gap: 30px;
            }
            
            .mv-grid {
                grid-template-columns: 1fr;
                gap: 30px;
            }
            
            .vision-goals {
                grid-template-columns: 1fr;
            }
            
            .social-links-grid {
                grid-template-columns: 1fr 1fr;
            }

            .gallery-grid {
                grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
                gap: 20px;
            }

            .gallery-image {
                height: 200px;
            }

            .donate-title {
                font-size: 2.2rem;
            }

            .donate-features {
                text-align: left;
            }

            .btn-donate {
                padding: 15px 30px;
                font-size: var(--font-size-base);
            }
        }
        
        @media (max-width: 480px) {
            .social-links-grid {
                grid-template-columns: 1fr;
            }

            .gallery-grid {
                grid-template-columns: 1fr;
            }

            .gallery-image {
                height: 220px;
            }

            .donate-title {
                font-size: 1.8rem;
            }

            .donate-content {
                padding: 15px;
            }

            .donate-icon {
                font-size: 3rem;
            }

            .btn-donate {
                padding: 12px 25px;
                font-size: var(--font-size-sm);
                width: 100%;
                justify-content: center;
            }
        }
    </style>

    <script>
        // Simple AOS-like animation system for gallery
        document.addEventListener('DOMContentLoaded', function() {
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

                animatedElements.forEach((element, index) => {
                    observer.observe(element);
                    
                    // Apply delays
                    const delay = element.getAttribute('data-aos-delay');
                    if (delay) {
                        element.style.transitionDelay = delay + 'ms';
                    }
                });
            }

            // Gallery click functionality
            const galleryItems = document.querySelectorAll('.gallery-item');
            galleryItems.forEach(item => {
                item.addEventListener('click', function() {
                    const img = this.querySelector('.gallery-image');
                    const imgSrc = img.src;
                    const imgAlt = img.alt;
                    
                    // Simple modal or lightbox effect
                    const modal = document.createElement('div');
                    modal.style.cssText = `
                        position: fixed;
                        top: 0;
                        left: 0;
                        width: 100%;
                        height: 100%;
                        background: rgba(0, 0, 0, 0.9);
                        display: flex;
                        align-items: center;
                        justify-content: center;
                        z-index: 1000;
                        cursor: pointer;
                    `;
                    
                    const modalImg = document.createElement('img');
                    modalImg.src = imgSrc;
                    modalImg.alt = imgAlt;
                    modalImg.style.cssText = `
                        max-width: 90%;
                        max-height: 90%;
                        object-fit: contain;
                        border-radius: 8px;
                        box-shadow: 0 20px 60px rgba(0, 0, 0, 0.5);
                    `;
                    
                    modal.appendChild(modalImg);
                    document.body.appendChild(modal);
                    
                    modal.addEventListener('click', function() {
                        document.body.removeChild(modal);
                    });
                });
            });

            // Initialize animations
            initScrollAnimations();
        });
    </script>

    <jsp:include page="/WEB-INF/views/layout/footer.jsp"/>
</body>
</html>