<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Nuestros Servicios - Fundación Ai-Koi</title>
    <jsp:include page="/WEB-INF/views/layout/head.jsp"/>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/productos-servicios.css">
</head>
<body>
    <jsp:include page="/WEB-INF/views/layout/header.jsp"/>

    <main class="page-container ps-page">
        <h1 class="page-main-title">Nuestros Productos y Servicios</h1>

        <section class="ps-intro-section">
            <div class="ps-description">
                <p>
                    En la Fundación Ai-Koi, desarrollamos una amplia gama de productos y servicios con un enfoque inclusivo, terapéutico y solidario. Cada uno de ellos está diseñado para mejorar la calidad de vida de personas con discapacidad, adultos mayores y niños en etapa terminal, promoviendo su bienestar integral y participación activa en la sociedad.
                </p>
                <p>
                    Nuestros servicios no solo brindan apoyo directo a quienes más lo necesitan, sino que también fomentan la autonomía, el desarrollo personal y la inclusión social y laboral. Además, los productos que ofrecemos son elaborados con dedicación por nuestros propios beneficiarios, generando oportunidades reales de crecimiento, aprendizaje y sustento.
                </p>
            </div>
        </section>

        <div class="ps-grid">
            <div class="ps-card">
                <a href="${pageContext.request.contextPath}/inclusion-laboral.jsp" target="_blank">
                    <img src="${pageContext.request.contextPath}/images/Inclusión Laboral.png" alt="Inclusión Laboral">
                </a>
                <h3>Inclusión Laboral</h3>
                <p>Conectamos a personas en situación de vulnerabilidad con empresas y empleadores que ofrecen oportunidades laborales adecuadas y accesibles.</p>
            </div>
            <div class="ps-card">
                <a href="${pageContext.request.contextPath}/productos-solidarios.jsp" target="_blank">
                    <img src="${pageContext.request.contextPath}/images/Productos Solidarios.png" alt="Productos Solidarios">
                </a>
                <h3>Productos Solidarios</h3>
                <p>Artesanías, alimentos orgánicos y material didáctico hechos por nuestros beneficiarios para generar ingresos propios y fomentar la inclusión social.</p>
            </div>
            <div class="ps-card">
                <a href="${pageContext.request.contextPath}/programas-educativos.jsp" target="_blank">
                    <img src="${pageContext.request.contextPath}/images/programas educativos.png" alt="Programas Educativos">
                </a>
                <h3>Programas Educativos</h3>
                <p>Garantizamos el acceso, permanencia y aprendizaje para todos, eliminando barreras sociales y de discapacidad a través de talleres y campañas inclusivas.</p>
            </div>
            <div class="ps-card">
                <a href="${pageContext.request.contextPath}/servicios-salud.jsp" target="_blank">
                    <img src="${pageContext.request.contextPath}/images/Servicios Salud.png" alt="Servicios de Salud">
                </a>
                <h3>Servicios de Salud</h3>
                <p>Ofrecemos atención médica y terapéutica especializada para mejorar la calidad de vida de nuestros beneficiarios.</p>
            </div>
        </div>
    </main>

    <jsp:include page="/WEB-INF/views/layout/footer.jsp"/>
</body>
</html>