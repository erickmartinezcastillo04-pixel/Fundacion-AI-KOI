<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Productos Solidarios - Fundación Ai-Koi</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/quienes-somos.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
</head>
<body>
    <main style="min-height:100vh; background:linear-gradient(135deg,#eaffea 0%,#83eb57 100%); display:flex; align-items:center; justify-content:center;">
        <div style="background:#fff; border-radius:30px; box-shadow:0 8px 32px rgba(131,235,87,0.10); padding:40px 32px; max-width:600px; width:100%; text-align:center; border:1.5px solid #83eb57;">
            <h1 style="font-size:2.2rem; font-weight:800; color:#3a7d2c; margin-bottom:25px; letter-spacing:1px;">Productos Solidarios</h1>
            <img src="${pageContext.request.contextPath}/images/Productos Solidarios.png" alt="Productos Solidarios" style="width:100%; max-width:320px; border-radius:18px; margin-bottom:28px; box-shadow:0 4px 18px rgba(131,235,87,0.10); background:#fff; border:1.5px solid #83eb57;">
            <p style="font-size:1.15em; color:#222; margin-bottom:18px;">Nuestros Productos Solidarios son elaborados por beneficiarios de la Fundación Ai-Koi, quienes encuentran en la producción artesanal una oportunidad para generar ingresos, fortalecer su autoestima y fomentar la inclusión social. Ofrecemos artesanías, alimentos orgánicos y material didáctico, cada uno con una historia de esfuerzo y superación.</p>
            <ul style="color:#3a7d2c; margin-bottom:22px; text-align:left; padding-left:18px;">
                <li style="margin-bottom:8px;"><b>Artesanías:</b> Creaciones únicas hechas a mano, que reflejan la cultura y el talento de nuestros participantes.</li>
                <li style="margin-bottom:8px;"><b>Alimentos orgánicos:</b> Productos saludables cultivados y procesados por personas en situación de vulnerabilidad.</li>
                <li style="margin-bottom:8px;"><b>Material didáctico:</b> Herramientas educativas inclusivas para escuelas y familias.</li>
                <li style="margin-bottom:8px;"><b>Impacto:</b> Más de 50 familias han mejorado su economía y calidad de vida gracias a la venta de productos solidarios.</li>
            </ul>
            <p style="font-size:1em; color:#222; margin-bottom:18px;">Al adquirir nuestros productos, contribuyes directamente a la inclusión y el desarrollo de quienes más lo necesitan. <b>¡Conoce, apoya y comparte!</b></p>
            <a href="${pageContext.request.contextPath}/servicios.jsp" class="btn" style="margin-top:18px; background:#83eb57; color:#222; padding:12px 32px; border-radius:12px; text-decoration:none; font-weight:700; font-size:1.08em; box-shadow:0 2px 8px rgba(131,235,87,0.10); border:1.5px solid #3a7d2c; transition:background 0.2s;">Volver a Servicios</a>
        </div>
    </main>
</body>
</html>
