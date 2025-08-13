<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Programas Educativos - Fundación Ai-Koi</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/quienes-somos.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
</head>
<body>
    <main style="min-height:100vh; background:linear-gradient(135deg,#eaffea 0%,#83eb57 100%); display:flex; align-items:center; justify-content:center;">
        <div style="background:#fff; border-radius:30px; box-shadow:0 8px 32px rgba(131,235,87,0.10); padding:40px 32px; max-width:600px; width:100%; text-align:center; border:1.5px solid #83eb57;">
            <h1 style="font-size:2.2rem; font-weight:800; color:#3a7d2c; margin-bottom:25px; letter-spacing:1px;">Programas Educativos</h1>
            <img src="${pageContext.request.contextPath}/images/programas educativos.png" alt="Programas Educativos" style="width:100%; max-width:320px; border-radius:18px; margin-bottom:28px; box-shadow:0 4px 18px rgba(131,235,87,0.10); background:#fff; border:1.5px solid #83eb57;">
            <p style="font-size:1.15em; color:#222; margin-bottom:18px;">En Fundación Ai-Koi promovemos la educación inclusiva y de calidad para todos. Nuestros programas educativos están diseñados para eliminar barreras sociales y de discapacidad, garantizando el acceso, la permanencia y el aprendizaje de niños, jóvenes y adultos en situación de vulnerabilidad.</p>
            <ul style="color:#3a7d2c; margin-bottom:22px; text-align:left; padding-left:18px;">
                <li style="margin-bottom:8px;"><b>Talleres inclusivos:</b> Actividades formativas que desarrollan habilidades sociales, cognitivas y emocionales.</li>
                <li style="margin-bottom:8px;"><b>Campañas de sensibilización:</b> Acciones para promover la empatía y el respeto en la comunidad educativa.</li>
                <li style="margin-bottom:8px;"><b>Apoyo escolar:</b> Asesoría y acompañamiento para estudiantes con necesidades educativas especiales.</li>
                <li style="margin-bottom:8px;"><b>Impacto:</b> Más de 200 personas han participado en nuestros talleres y campañas, logrando avances significativos en su desarrollo personal y académico.</li>
            </ul>
            <p style="font-size:1em; color:#222; margin-bottom:18px;">La educación transforma vidas. <b>Únete a nuestros programas y sé parte del cambio hacia una sociedad más justa e inclusiva.</b></p>
            <a href="${pageContext.request.contextPath}/servicios.jsp" class="btn" style="margin-top:18px; background:#83eb57; color:#222; padding:12px 32px; border-radius:12px; text-decoration:none; font-weight:700; font-size:1.08em; box-shadow:0 2px 8px rgba(131,235,87,0.10); border:1.5px solid #3a7d2c; transition:background 0.2s;">Volver a Servicios</a>
        </div>
    </main>
</body>
</html>
