<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Publicaciones - Fundación Ai-Koi</title>
    <jsp:include page="/WEB-INF/views/layout/head.jsp"/>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/global.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <jsp:include page="/WEB-INF/views/layout/header.jsp"/>

    <main class="main-content">
        <!-- Hero Section -->
        <section class="publications-hero">
            <div class="container">
                <div class="hero-content">
                    <div class="hero-badge">
                        <i class="fas fa-newspaper"></i>
                        <span>Nuestras Publicaciones</span>
                    </div>
                    <h1 class="hero-title">Noticias y Actualizaciones</h1>
                    <p class="hero-subtitle">
                        Mantente informado sobre nuestras actividades, logros y el impacto que estamos 
                        generando en la comunidad. Conoce las historias de transformación y esperanza.
                    </p>
                </div>
            </div>
        </section>

        <!-- Filter Section -->
        <section class="publications-filter">
            <div class="container">
                <div class="filter-nav">
                    <button class="filter-btn active" data-filter="all">
                        <i class="fas fa-list"></i>
                        Todas las Publicaciones
                    </button>
                    <button class="filter-btn" data-filter="noticias">
                        <i class="fas fa-newspaper"></i>
                        Noticias
                    </button>
                    <button class="filter-btn" data-filter="historias">
                        <i class="fas fa-heart"></i>
                        Historias de Éxito
                    </button>
                    <button class="filter-btn" data-filter="informes">
                        <i class="fas fa-chart-line"></i>
                        Informes
                    </button>
                    <button class="filter-btn" data-filter="eventos">
                        <i class="fas fa-calendar"></i>
                        Eventos Realizados
                    </button>
                </div>
            </div>
        </section>

        <!-- Featured Publication -->
        <section class="featured-publication">
            <div class="container">
                <div class="featured-card">
                    <div class="featured-content">
                        <div class="featured-category">
                            <i class="fas fa-star"></i>
                            <span>Publicación Destacada</span>
                        </div>
                        <h2 class="featured-title">Informe Anual 2024: Un Año de Transformaciones</h2>
                        <p class="featured-description">
                            Presentamos nuestro informe anual donde detallamos los logros alcanzados durante 2024. 
                            Más de 500 personas beneficiadas, 15 programas implementados y un impacto positivo 
                            que trasciende las cifras.
                        </p>
                        <div class="featured-meta">
                            <div class="meta-item">
                                <i class="fas fa-calendar"></i>
                                <span>15 de Enero, 2025</span>
                            </div>
                            <div class="meta-item">
                                <i class="fas fa-user"></i>
                                <span>Equipo Directivo</span>
                            </div>
                            <div class="meta-item">
                                <i class="fas fa-clock"></i>
                                <span>10 min de lectura</span>
                            </div>
                        </div>
                        <div class="featured-actions">
                            <button class="btn btn-primary">
                                <i class="fas fa-download"></i>
                                Descargar PDF
                            </button>
                            <button class="btn btn-outline">
                                <i class="fas fa-eye"></i>
                                Leer Más
                            </button>
                        </div>
                    </div>
                    <div class="featured-image">
                        <img src="${pageContext.request.contextPath}/images/informe-anual.png" 
                             alt="Informe Anual 2024" loading="lazy">
                        <div class="image-overlay">
                            <div class="stats-grid">
                                <div class="stat-item">
                                    <div class="stat-number">500+</div>
                                    <div class="stat-label">Beneficiarios</div>
                                </div>
                                <div class="stat-item">
                                    <div class="stat-number">15</div>
                                    <div class="stat-label">Programas</div>
                                </div>
                                <div class="stat-item">
                                    <div class="stat-number">85%</div>
                                    <div class="stat-label">Inserción Laboral</div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <!-- Publications Grid -->
        <section class="publications-grid">
            <div class="container">
                <div class="publications-container">
                    <!-- News Article 1 -->
                    <article class="publication-card noticias" data-aos="fade-up">
                        <div class="card-image">
                            <img src="${pageContext.request.contextPath}/images/taller-inclusion.png" 
                                 alt="Taller de Inclusión Laboral" loading="lazy">
                            <div class="card-category noticias">
                                <i class="fas fa-newspaper"></i>
                                <span>Noticias</span>
                            </div>
                        </div>
                        <div class="card-content">
                            <h3 class="card-title">Exitoso Taller de Inclusión Laboral Capacita a 50 Empresarios</h3>
                            <p class="card-excerpt">
                                Durante tres días consecutivos, empresarios de diversos sectores participaron 
                                en nuestro programa de sensibilización sobre inclusión laboral...
                            </p>
                            <div class="card-meta">
                                <div class="meta-date">
                                    <i class="fas fa-calendar"></i>
                                    <span>10 Jul 2025</span>
                                </div>
                                <div class="meta-author">
                                    <i class="fas fa-user"></i>
                                    <span>María González</span>
                                </div>
                            </div>
                            <div class="card-actions">
                                <button class="btn btn-sm btn-primary">Leer Más</button>
                                <button class="btn btn-sm btn-outline">
                                    <i class="fas fa-share"></i>
                                    Compartir
                                </button>
                            </div>
                        </div>
                    </article>

                    <!-- Success Story 1 -->
                    <article class="publication-card historias" data-aos="fade-up" data-aos-delay="100">
                        <div class="card-image">
                            <img src="${pageContext.request.contextPath}/images/carlos-benefector.png" 
                                 alt="Historia de Carlos" loading="lazy">
                            <div class="card-category historias">
                                <i class="fas fa-heart"></i>
                                <span>Historia de Éxito</span>
                            </div>
                        </div>
                        <div class="card-content">
                            <h3 class="card-title">Carlos: De Beneficiario a Mentor de Nuevas Generaciones</h3>
                            <p class="card-excerpt">
                                La historia de superación de Carlos, quien tras participar en nuestros programas 
                                ahora se desempeña como coordinador de talleres y mentor de otros jóvenes...
                            </p>
                            <div class="card-meta">
                                <div class="meta-date">
                                    <i class="fas fa-calendar"></i>
                                    <span>05 Jul 2025</span>
                                </div>
                                <div class="meta-author">
                                    <i class="fas fa-user"></i>
                                    <span>Ana Martínez</span>
                                </div>
                            </div>
                            <div class="card-actions">
                                <button class="btn btn-sm btn-primary">Leer Historia</button>
                                <button class="btn btn-sm btn-outline">
                                    <i class="fas fa-heart"></i>
                                    Me Inspira
                                </button>
                            </div>
                        </div>
                    </article>

                    <!-- Report 1 -->
                    <article class="publication-card informes" data-aos="fade-up" data-aos-delay="200">
                        <div class="card-image">
                            <img src="${pageContext.request.contextPath}/images/informe-trimestral.png" 
                                 alt="Informe Trimestral" loading="lazy">
                            <div class="card-category informes">
                                <i class="fas fa-chart-line"></i>
                                <span>Informe</span>
                            </div>
                        </div>
                        <div class="card-content">
                            <h3 class="card-title">Informe Trimestral: Segundo Quarter 2025</h3>
                            <p class="card-excerpt">
                                Presentamos los resultados del segundo trimestre del año, con destacados 
                                avances en nuestros programas de educación inclusiva y empleabilidad...
                            </p>
                            <div class="card-meta">
                                <div class="meta-date">
                                    <i class="fas fa-calendar"></i>
                                    <span>01 Jul 2025</span>
                                </div>
                                <div class="meta-author">
                                    <i class="fas fa-user"></i>
                                    <span>Departamento de Investigación</span>
                                </div>
                            </div>
                            <div class="card-actions">
                                <button class="btn btn-sm btn-primary">Ver Informe</button>
                                <button class="btn btn-sm btn-outline">
                                    <i class="fas fa-download"></i>
                                    Descargar
                                </button>
                            </div>
                        </div>
                    </article>

                    <!-- Event Coverage 1 -->
                    <article class="publication-card eventos" data-aos="fade-up" data-aos-delay="300">
                        <div class="card-image">
                            <img src="${pageContext.request.contextPath}/images/exito-carrera.png" 
                                 alt="Carrera Inclusiva" loading="lazy">
                            <div class="card-category eventos">
                                <i class="fas fa-calendar"></i>
                                <span>Evento Realizado</span>
                            </div>
                        </div>
                        <div class="card-content">
                            <h3 class="card-title">Gran Éxito de la Primera Carrera Inclusiva 5K</h3>
                            <p class="card-excerpt">
                                Más de 300 participantes se dieron cita en el Parque Metropolitano para 
                                participar en nuestra primera carrera inclusiva, promoviendo el deporte adaptado...
                            </p>
                            <div class="card-meta">
                                <div class="meta-date">
                                    <i class="fas fa-calendar"></i>
                                    <span>28 Jun 2025</span>
                                </div>
                                <div class="meta-author">
                                    <i class="fas fa-user"></i>
                                    <span>Equipo de Eventos</span>
                                </div>
                            </div>
                            <div class="card-actions">
                                <button class="btn btn-sm btn-primary">Ver Cobertura</button>
                                <button class="btn btn-sm btn-outline">
                                    <i class="fas fa-images"></i>
                                    Galería
                                </button>
                            </div>
                        </div>
                    </article>

                    <!-- News Article 2 -->
                    <article class="publication-card noticias" data-aos="fade-up">
                        <div class="card-image">
                            <img src="${pageContext.request.contextPath}/images/nueva-alianza.png" 
                                 alt="Nueva Alianza Estratégica" loading="lazy">
                            <div class="card-category noticias">
                                <i class="fas fa-newspaper"></i>
                                <span>Noticias</span>
                            </div>
                        </div>
                        <div class="card-content">
                            <h3 class="card-title">Nueva Alianza Estratégica Ampliará Nuestro Impacto</h3>
                            <p class="card-excerpt">
                                Firmamos un convenio de colaboración con la Universidad Nacional que permitirá 
                                implementar nuevos programas de investigación en inclusión social...
                            </p>
                            <div class="card-meta">
                                <div class="meta-date">
                                    <i class="fas fa-calendar"></i>
                                    <span>20 Jun 2025</span>
                                </div>
                                <div class="meta-author">
                                    <i class="fas fa-user"></i>
                                    <span>Directorio</span>
                                </div>
                            </div>
                            <div class="card-actions">
                                <button class="btn btn-sm btn-primary">Leer Más</button>
                                <button class="btn btn-sm btn-outline">
                                    <i class="fas fa-share"></i>
                                    Compartir
                                </button>
                            </div>
                        </div>
                    </article>

                    <!-- Success Story 2 -->
                    <article class="publication-card historias" data-aos="fade-up" data-aos-delay="100">
                        <div class="card-image">
                            <img src="${pageContext.request.contextPath}/images/familia-rodriguez.png" 
                                 alt="Familia Rodríguez" loading="lazy">
                            <div class="card-category historias">
                                <i class="fas fa-heart"></i>
                                <span>Historia de Éxito</span>
                            </div>
                        </div>
                        <div class="card-content">
                            <h3 class="card-title">La Familia Rodríguez: Unidos por la Inclusión</h3>
                            <p class="card-excerpt">
                                Conoce cómo el apoyo integral a la familia Rodríguez ha permitido que Sofía, 
                                su hija con síndrome de Down, desarrolle sus talentos artísticos...
                            </p>
                            <div class="card-meta">
                                <div class="meta-date">
                                    <i class="fas fa-calendar"></i>
                                    <span>15 Jun 2025</span>
                                </div>
                                <div class="meta-author">
                                    <i class="fas fa-user"></i>
                                    <span>Trabajadora Social</span>
                                </div>
                            </div>
                            <div class="card-actions">
                                <button class="btn btn-sm btn-primary">Leer Historia</button>
                                <button class="btn btn-sm btn-outline">
                                    <i class="fas fa-heart"></i>
                                    Me Conmueve
                                </button>
                            </div>
                        </div>
                    </article>

                    <!-- News Article 3 -->
                    <article class="publication-card noticias" data-aos="fade-up" data-aos-delay="200">
                        <div class="card-image">
                            <img src="${pageContext.request.contextPath}/images/campaña-juguete.png" 
                                 alt="Campaña de Juguetes" loading="lazy">
                            <div class="card-category noticias">
                                <i class="fas fa-newspaper"></i>
                                <span>Noticias</span>
                            </div>
                        </div>
                        <div class="card-content">
                            <h3 class="card-title">Campaña "Kilómetro del Juguete" Supera las Expectativas</h3>
                            <p class="card-excerpt">
                                Gracias a la generosidad de la comunidad, logramos recolectar más de 2,000 
                                juguetes que serán distribuidos entre familias en situación vulnerable...
                            </p>
                            <div class="card-meta">
                                <div class="meta-date">
                                    <i class="fas fa-calendar"></i>
                                    <span>10 Jun 2025</span>
                                </div>
                                <div class="meta-author">
                                    <i class="fas fa-user"></i>
                                    <span>Coordinación de Campañas</span>
                                </div>
                            </div>
                            <div class="card-actions">
                                <button class="btn btn-sm btn-primary">Ver Resultados</button>
                                <button class="btn btn-sm btn-outline">
                                    <i class="fas fa-images"></i>
                                    Fotos
                                </button>
                            </div>
                        </div>
                    </article>

                    <!-- Report 2 -->
                    <article class="publication-card informes" data-aos="fade-up" data-aos-delay="300">
                        <div class="card-image">
                            <img src="${pageContext.request.contextPath}/images/informe-trimestral.png" 
                                 alt="Estudio de Impacto" loading="lazy">
                            <div class="card-category informes">
                                <i class="fas fa-chart-line"></i>
                                <span>Investigación</span>
                            </div>
                        </div>
                        <div class="card-content">
                            <h3 class="card-title">Estudio de Impacto Social 2024: Midiendo Nuestro Alcance</h3>
                            <p class="card-excerpt">
                                Un análisis profundo del impacto generado en la comunidad, con metodologías 
                                científicas que validan la efectividad de nuestros programas...
                            </p>
                            <div class="card-meta">
                                <div class="meta-date">
                                    <i class="fas fa-calendar"></i>
                                    <span>05 Jun 2025</span>
                                </div>
                                <div class="meta-author">
                                    <i class="fas fa-user"></i>
                                    <span>Dr. Patricia Vásquez</span>
                                </div>
                            </div>
                            <div class="card-actions">
                                <button class="btn btn-sm btn-primary">Leer Estudio</button>
                                <button class="btn btn-sm btn-outline">
                                    <i class="fas fa-download"></i>
                                    PDF Completo
                                </button>
                            </div>
                        </div>
                    </article>
                </div>

                <!-- Load More Button -->
                <div class="load-more-section">
                    <button class="btn btn-outline btn-lg load-more-btn">
                        <i class="fas fa-plus-circle"></i>
                        Cargar Más Publicaciones
                    </button>
                </div>
            </div>
        </section>

        <!-- Newsletter Subscription -->
        <section class="publications-newsletter">
            <div class="container">
                <div class="newsletter-content">
                    <div class="newsletter-icon">
                        <i class="fas fa-envelope-open-text"></i>
                    </div>
                    <h2 class="newsletter-title">Mantente Informado</h2>
                    <p class="newsletter-description">
                        Suscríbete a nuestro boletín informativo y recibe las últimas noticias, 
                        historias inspiradoras e informes directamente en tu correo electrónico.
                    </p>
                    <form class="newsletter-form">
                        <div class="form-row">
                            <input type="email" placeholder="Tu correo electrónico" 
                                   class="form-control" required>
                            <button type="submit" class="btn btn-primary">
                                <i class="fas fa-paper-plane"></i>
                                Suscribirme
                            </button>
                        </div>
                        <div class="form-note">
                            <i class="fas fa-shield-alt"></i>
                            <small>Respetamos tu privacidad. Puedes cancelar la suscripción en cualquier momento.</small>
                        </div>
                    </form>
                </div>
            </div>
        </section>
    </main>

    <jsp:include page="/WEB-INF/views/layout/footer.jsp"/>

    <style>
        /* Publications Page Styles - Colores Fundación Ai-Koi */
        .publications-hero {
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
            margin-bottom: 25px;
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

        /* Filter Navigation */
        .publications-filter {
            padding: 40px 0;
            background: var(--gray-50);
            border-bottom: 1px solid var(--gray-200);
        }

        .filter-nav {
            display: flex;
            justify-content: center;
            gap: 20px;
            flex-wrap: wrap;
        }

        .filter-btn {
            display: flex;
            align-items: center;
            gap: 8px;
            padding: 12px 24px;
            border: 2px solid #ff6b35;
            background: #fff5f2;
            color: #2d6a4f;
            border-radius: var(--border-radius);
            font-weight: 500;
            cursor: pointer;
            transition: var(--transition);
            text-decoration: none;
        }

        .filter-btn:hover,
        .filter-btn.active,
        .filter-btn:hover {
            background: var(--primary-dark, #5bbd2a);
            color: #fff;
            border-color: var(--primary-dark, #5bbd2a);
            transform: translateY(-2px);
            box-shadow: 0 0.5rem 1rem rgba(131,235,87,0.10);
        }

        /* Featured Publication */
        .featured-publication {
            padding: 80px 0;
            background: white;
        }

        .featured-card {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 60px;
            align-items: center;
            background: var(--gray-50);
            border-radius: var(--border-radius-xl);
            padding: 60px;
            box-shadow: var(--shadow);
            border: 1px solid var(--gray-200);
        }

        .featured-category {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            background: var(--warning-color);
            color: white;
            padding: 8px 16px;
            border-radius: 25px;
            font-size: var(--font-size-xs);
            font-weight: 600;
            margin-bottom: 25px;
        }

        .featured-title {
            font-size: 2.5rem;
            font-weight: 700;
            color: var(--primary-color, #83eb57);
            margin-bottom: 20px;
            line-height: 1.2;
        }

        .featured-description {
            font-size: var(--font-size-lg);
            color: var(--gray-600);
            line-height: 1.6;
            margin-bottom: 30px;
        }

        .featured-meta {
            display: flex;
            gap: 30px;
            margin-bottom: 30px;
            flex-wrap: wrap;
        }

        .meta-item {
            display: flex;
            align-items: center;
            gap: 8px;
            color: var(--gray-600);
            font-size: var(--font-size-sm);
        }

        .meta-item i {
            color: var(--primary-color);
        }

        .featured-actions {
            display: flex;
            gap: 15px;
        }

        .featured-image {
            position: relative;
            border-radius: var(--border-radius-lg);
            overflow: hidden;
            height: 400px;
        }

        .featured-image img {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }

        .image-overlay {
            position: absolute;
            bottom: 0;
            left: 0;
            right: 0;
            background: linear-gradient(transparent, rgba(0, 0, 0, 0.8));
            padding: 40px 30px 30px;
            color: white;
        }

        .stats-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 20px;
            text-align: center;
        }

        .stat-number {
            font-size: 2rem;
            font-weight: 800;
            margin-bottom: 5px;
        }

        .stat-label {
            font-size: var(--font-size-xs);
            opacity: 0.9;
        }

        /* Publications Grid */
        .publications-grid {
            padding: 80px 0;
            background: var(--gray-50);
        }

        .publications-container {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(350px, 1fr));
            gap: 40px;
        }

        .publication-card {
            background: linear-gradient(135deg, #eaffea 0%, #f8fff8 100%);
            border-radius: var(--border-radius-lg);
            box-shadow: 0 0.5rem 1rem rgba(131,235,87,0.10);
            border: 1.5px solid var(--primary-color, #83eb57);
            overflow: hidden;
            transition: var(--transition);
            display: flex;
            flex-direction: column;
        }

        .publication-card:hover {
            transform: translateY(-8px);
            box-shadow: 0 1rem 3rem rgba(131,235,87,0.18);
            border-color: var(--primary-dark, #5bbd2a);
        }

        .card-image {
            position: relative;
            height: 200px;
            overflow: hidden;
        }

        .card-image img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            transition: var(--transition);
        }

        .publication-card:hover .card-image img {
            transform: scale(1.05);
        }

        .card-category {
            position: absolute;
            top: 15px;
            left: 15px;
            display: flex;
            align-items: center;
            gap: 6px;
            padding: 6px 12px;
            border-radius: 20px;
            font-size: var(--font-size-xs);
            font-weight: 600;
            color: white;
        }

        .card-category.noticias {
            background: var(--info-color);
        }

        .card-category.historias {
            background: var(--danger-color);
        }

        .card-category.informes {
            background: var(--success-color);
        }

        .card-category.eventos {
            background: var(--warning-color);
        }

        .card-content {
            padding: 30px;
            flex: 1;
            display: flex;
            flex-direction: column;
        }

        .card-title {
            font-size: 1.3rem;
            font-weight: 700;
            color: var(--secondary-color, #3a7d2c);
            margin-bottom: 15px;
            line-height: 1.3;
            flex: none;
        }

        .card-excerpt {
            color: var(--gray-600);
            line-height: 1.6;
            margin-bottom: 20px;
            flex: 1;
        }

        .card-meta {
            display: flex;
            gap: 20px;
            margin-bottom: 20px;
            padding-top: 15px;
            border-top: 1px solid var(--gray-200);
            flex-wrap: wrap;
        }

        .meta-date,
        .meta-author {
            display: flex;
            align-items: center;
            gap: 6px;
            color: var(--gray-600);
            font-size: var(--font-size-xs);
        }

        .meta-date i,
        .meta-author i {
            color: var(--primary-color);
        }

        .card-actions {
            display: flex;
            gap: 10px;
        }

        .card-actions .btn {
            flex: 1;
            padding: 10px 16px;
            font-size: var(--font-size-sm);
            font-weight: 500;
        }

        /* Load More Section */
        .load-more-section {
            text-align: center;
            margin-top: 60px;
        }

        .load-more-btn {
            padding: 15px 30px;
            font-size: var(--font-size-base);
            font-weight: 600;
        }

        /* Newsletter Section */
        .publications-newsletter {
            padding: 80px 0;
            background: var(--primary-color);
            color: white;
            text-align: center;
        }

        .newsletter-content {
            max-width: 600px;
            margin: 0 auto;
        }

        .newsletter-icon {
            font-size: 4rem;
            margin-bottom: 30px;
            opacity: 0.9;
        }

        .newsletter-title {
            font-size: 2.5rem;
            font-weight: 700;
            color: var(--primary-color, #83eb57);
            margin-bottom: 20px;
        }

        .newsletter-description {
            font-size: var(--font-size-lg);
            line-height: 1.6;
            margin-bottom: 40px;
            opacity: 0.95;
        }

        .newsletter-form .form-row {
            display: flex;
            gap: 15px;
            margin-bottom: 15px;
        }

        .newsletter-form .form-control {
            flex: 1;
            padding: 15px 20px;
            font-size: var(--font-size-base);
            border: 2px solid rgba(255, 255, 255, 0.3);
            border-radius: var(--border-radius);
            background: rgba(255, 255, 255, 0.1);
            color: white;
            transition: var(--transition);
        }

        .newsletter-form .form-control::placeholder {
            color: rgba(255, 255, 255, 0.7);
        }

        .newsletter-form .form-control:focus {
            outline: none;
            border-color: white;
            background: rgba(255, 255, 255, 0.2);
        }

        .newsletter-form .btn {
            padding: 15px 25px;
            font-weight: 600;
            white-space: nowrap;
            background: white;
            color: var(--primary-color);
        }

        .newsletter-form .btn:hover {
            background: var(--gray-100);
            color: var(--primary-color);
        }

        .form-note {
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
            font-size: var(--font-size-xs);
            opacity: 0.8;
        }

        /* Responsive Design */
        @media (max-width: 768px) {
            .hero-title {
                font-size: 2.5rem;
            }

            .publications-hero,
            .featured-publication,
            .publications-grid,
            .publications-newsletter {
                padding: 60px 0;
            }

            .featured-card {
                grid-template-columns: 1fr;
                gap: 40px;
                padding: 40px 30px;
            }

            .featured-title {
                font-size: 2rem;
            }

            .filter-nav {
                justify-content: center;
                gap: 10px;
            }

            .filter-btn {
                padding: 10px 16px;
                font-size: var(--font-size-sm);
            }

            .publications-container {
                grid-template-columns: 1fr;
            }

            .card-actions {
                flex-direction: column;
            }

            .newsletter-form .form-row {
                flex-direction: column;
            }

            .stats-grid {
                grid-template-columns: 1fr;
                gap: 15px;
            }
        }

        @media (max-width: 480px) {
            .hero-title {
                font-size: 2rem;
            }

            .featured-title {
                font-size: 1.5rem;
            }

            .card-content {
                padding: 20px;
            }

            .featured-card {
                padding: 30px 20px;
            }

            .featured-meta {
                flex-direction: column;
                gap: 15px;
            }

            .featured-actions {
                flex-direction: column;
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
            // Filter functionality
            const filterBtns = document.querySelectorAll('.filter-btn');
            const publicationCards = document.querySelectorAll('.publication-card');

            filterBtns.forEach(btn => {
                btn.addEventListener('click', function() {
                    // Remove active class from all buttons
                    filterBtns.forEach(b => b.classList.remove('active'));
                    
                    // Add active class to clicked button
                    this.classList.add('active');
                    
                    const filter = this.getAttribute('data-filter');
                    
                    // Filter cards with smooth transition
                    publicationCards.forEach(card => {
                        if (filter === 'all' || card.classList.contains(filter)) {
                            card.style.display = 'flex';
                            setTimeout(() => {
                                card.style.opacity = '1';
                                card.style.transform = 'translateY(0)';
                            }, 50);
                        } else {
                            card.style.opacity = '0';
                            card.style.transform = 'translateY(20px)';
                            setTimeout(() => {
                                card.style.display = 'none';
                            }, 300);
                        }
                    });
                });
            });

            // Load more functionality
            const loadMoreBtn = document.querySelector('.load-more-btn');
            if (loadMoreBtn) {
                loadMoreBtn.addEventListener('click', function() {
                    // Simulate loading more content
                    this.innerHTML = '<i class="fas fa-spinner fa-spin"></i> Cargando...';
                    
                    setTimeout(() => {
                        alert('Funcionalidad de carga implementada. Aquí se cargarían más publicaciones desde la base de datos.');
                        this.innerHTML = '<i class="fas fa-plus-circle"></i> Cargar Más Publicaciones';
                    }, 1500);
                });
            }

            // Newsletter form submission
            const newsletterForm = document.querySelector('.newsletter-form');
            if (newsletterForm) {
                newsletterForm.addEventListener('submit', function(e) {
                    e.preventDefault();
                    const email = this.querySelector('input[type="email"]').value;
                    const submitBtn = this.querySelector('.btn');
                    
                    submitBtn.innerHTML = '<i class="fas fa-spinner fa-spin"></i> Suscribiendo...';
                    
                    setTimeout(() => {
                        alert('¡Gracias por suscribirte! Recibirás nuestras últimas publicaciones en tu correo.');
                        this.reset();
                        submitBtn.innerHTML = '<i class="fas fa-paper-plane"></i> Suscribirme';
                    }, 1500);
                });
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

            // Smooth card transitions for filtering
            publicationCards.forEach(card => {
                card.style.transition = 'opacity 0.3s ease-out, transform 0.3s ease-out';
            });
        });
    </script>
</body>
</html>

