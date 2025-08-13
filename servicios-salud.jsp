<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Servicios de Salud - Fundación Ai-Koi</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/quienes-somos.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
</head>
<body>
    <main style="min-height:100vh; background:linear-gradient(135deg,#eaffea 0%,#83eb57 100%); display:flex; align-items:center; justify-content:center;">
        <div style="background:#fff; border-radius:30px; box-shadow:0 8px 32px rgba(131,235,87,0.10); padding:40px 32px; max-width:600px; width:100%; text-align:center; border:1.5px solid #83eb57;">
            <h1 style="font-size:2.2rem; font-weight:800; color:#3a7d2c; margin-bottom:25px; letter-spacing:1px;">Servicios de Salud</h1>
            <img src="${pageContext.request.contextPath}/images/servicios de salud.png" alt="Servicios de Salud" style="width:100%; max-width:320px; border-radius:18px; margin-bottom:28px; box-shadow:0 4px 18px rgba(131,235,87,0.10); background:#fff; border:1.5px solid #83eb57;">
            <p style="font-size:1.15em; color:#222; margin-bottom:18px;">La salud integral es uno de los pilares de Fundación Ai-Koi. Ofrecemos terapias de rehabilitación, atención psicológica y apoyo emocional para mejorar la calidad de vida de nuestros beneficiarios y sus familias, adaptándonos a sus necesidades específicas.</p>
            <ul style="color:#3a7d2c; margin-bottom:22px; text-align:left; padding-left:18px;">
                <li style="margin-bottom:8px;"><b>Terapias de rehabilitación:</b> Fisioterapia, terapia ocupacional y actividades físicas adaptadas.</li>
                <li style="margin-bottom:8px;"><b>Atención psicológica:</b> Consultas individuales y grupales para fortalecer el bienestar emocional.</li>
                <li style="margin-bottom:8px;"><b>Apoyo emocional:</b> Espacios de escucha y contención para beneficiarios y familiares.</li>
                <li style="margin-bottom:8px;"><b>Impacto:</b> Más de 80 personas han recibido atención especializada, logrando avances en su salud y autonomía.</li>
            </ul>
            <p style="font-size:1em; color:#222; margin-bottom:18px;">Nuestro equipo profesional trabaja con empatía y compromiso, promoviendo el bienestar físico y emocional. <b>¡Contáctanos para recibir apoyo!</b></p>
            <a href="${pageContext.request.contextPath}/servicios.jsp" class="btn" style="margin-top:18px; background:#83eb57; color:#222; padding:12px 32px; border-radius:12px; text-decoration:none; font-weight:700; font-size:1.08em; box-shadow:0 2px 8px rgba(131,235,87,0.10); border:1.5px solid #3a7d2c; transition:background 0.2s;">Volver a Servicios</a>
        </div>
    </main>
</body>
</html>
