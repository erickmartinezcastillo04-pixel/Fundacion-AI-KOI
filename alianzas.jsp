<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.fundacionaikoi.model.Alianza" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Nuestras Alianzas - Fundación Ai-Koi</title>
    <jsp:include page="/WEB-INF/views/layout/head.jsp"/>
    
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/global.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/alianzas.css">
    
    <style>
        /* Estilos específicos para la página de alianzas - COLORES FUNDACIÓN AI-KOI */
        .alliances-intro {
            background: linear-gradient(135deg, #ff6b35 0%, #d4380d 100%);
            color: #ffffff;
            padding: 40px;
            border-radius: 16px;
            margin-bottom: 50px;
            text-align: center;
            box-shadow: 0 8px 24px rgba(255, 107, 53, 0.25);
        }
        
        .alliances-intro h2 {
            color: white;
            margin-bottom: 15px;
            font-weight: 700;
        }
        
        .alliance-card {
            transition: all 0.3s ease;
            border: 2px solid #ff9a8b;
            background: #ffffff;
            border-radius: 12px;
            overflow: hidden;
            box-shadow: 0 4px 12px rgba(255, 107, 53, 0.15);
            height: 320px;
            display: flex;
            flex-direction: column;
            position: relative;
        }
        
        .alliance-card:hover {
            transform: translateY(-8px);
            box-shadow: 0 12px 40px rgba(255, 107, 53, 0.3);
            border-color: #ff6b35;
        }
        
        .alliance-card img {
            width: 100%;
            height: 200px;
            object-fit: contain;
            object-position: center;
            background-color: #fff5f2;
            padding: 15px;
            border-bottom: 2px solid #ff9a8b;
            transition: all 0.3s ease;
            flex-shrink: 0;
        }
        
        .alliance-card:hover img {
            transform: scale(1.02);
            background-color: rgba(255, 154, 139, 0.1);
        }
        
        .alliance-card .card-body {
            padding: 20px;
            text-align: center;
            flex: 1;
            display: flex;
            align-items: center;
            justify-content: center;
            background: #ffffff;
        }
        
        .alliance-card .card-title {
            font-size: 1rem;
            font-weight: 600;
            color: #ff6b35;
            margin-bottom: 0;
            line-height: 1.3;
            text-align: center;
            hyphens: auto;
            word-wrap: break-word;
        }
        
        .alliance-link {
            text-decoration: none;
            color: inherit;
            display: block;
        }
        
        .alliance-link:hover {
            text-decoration: none;
            color: inherit;
        }
        
        .alliances-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 30px;
            margin: 40px 0;
            justify-items: center; /* Centers the cards in their grid areas */
        }
        
        /* Ensure consistent card sizing */
        .alliance-card {
            width: 100%;
            max-width: 350px; /* Maximum width for better proportions */
        }
        
        /* Animaciones para las tarjetas */
        .alliance-card {
            animation: fadeInUp 0.6s ease-out;
            animation-fill-mode: both; /* Maintains animation end state */
            opacity: 0; /* Start invisible for animation */
        }
        
        .alliance-card:nth-child(1) { animation-delay: 0.1s; }
        .alliance-card:nth-child(2) { animation-delay: 0.2s; }
        .alliance-card:nth-child(3) { animation-delay: 0.3s; }
        .alliance-card:nth-child(4) { animation-delay: 0.4s; }
        .alliance-card:nth-child(5) { animation-delay: 0.5s; }
        .alliance-card:nth-child(6) { animation-delay: 0.6s; }
        .alliance-card:nth-child(7) { animation-delay: 0.7s; }
        .alliance-card:nth-child(8) { animation-delay: 0.8s; }
        .alliance-card:nth-child(9) { animation-delay: 0.9s; }
        .alliance-card:nth-child(10) { animation-delay: 1.0s; }
        .alliance-card:nth-child(11) { animation-delay: 1.1s; }
        .alliance-card:nth-child(12) { animation-delay: 1.2s; }
        .alliance-card:nth-child(13) { animation-delay: 1.3s; }
        
        /* Responsive adjustments */
        @media (max-width: 768px) {
            .alliances-grid {
                grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
                gap: 25px;
            }
            
            .alliance-card {
                max-width: none;
                height: 300px; /* Slightly smaller on mobile */
            }
            
            .alliance-card img {
                height: 180px; /* Smaller image height on mobile */
                padding: 10px; /* Less padding on mobile */
            }
        }
        
        @media (max-width: 480px) {
            .alliances-grid {
                grid-template-columns: 1fr;
                gap: 20px;
            }
            
            .alliance-card {
                height: 280px;
            }
            
            .alliance-card img {
                height: 160px;
                padding: 8px; /* Minimal padding on small screens */
            }
        }

        /* Animation keyframes */
        @keyframes fadeInUp {
            from {
                opacity: 0;
                transform: translateY(30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        /* Additional styles for better logo presentation */
        .alliance-card img {
            filter: drop-shadow(0 2px 4px rgba(0,0,0,0.1)); /* Subtle shadow for logos */
        }

        .alliance-card:hover img {
            filter: drop-shadow(0 4px 8px rgba(0,0,0,0.15)); /* Enhanced shadow on hover */
        }

        /* Better text presentation */
        .alliance-card .card-title {
            font-size: var(--font-size-sm);
            font-weight: 600;
            color: #ff6b35;
            margin-bottom: 0;
            line-height: 1.4;
            text-align: center;
            hyphens: auto;
            word-wrap: break-word;
            padding: 0 5px; /* Small horizontal padding for text */
        }
        
    </style>
</head>
<body>
    <jsp:include page="/WEB-INF/views/layout/header.jsp"/>

    <main class="main-content" style="background: linear-gradient(135deg, #fff5f2 0%, #ffffff 100%);">
        <div class="container">
            <h1 class="page-title" style="color: #ff6b35;">Nuestras Alianzas</h1>
            
            <div class="alliances-intro">
                <h2>Construyendo Juntos un Futuro Mejor</h2>
                <p>Trabajamos con organizaciones comprometidas para multiplicar nuestro impacto social y crear oportunidades que transforman vidas.</p>
            </div>

            <div class="alliances-grid">
                <div class="alliance-card">
                    <a href="https://www.impo.org.mx/" target="_blank" class="alliance-link">
                        <img src="${pageContext.request.contextPath}/images/WhatsApp Image 2025-07-17 at 10.53.41 PM (1).jpeg" alt="Instituto Mexicano de Psicooncologia">
                        <div class="card-body">
                            <h3 class="card-title">Instituto Mexicano de Psicooncología</h3>
                        </div>
                    </a>
                </div>
                
                <div class="alliance-card">
                    <a href="https://www.industrialesmx.org/afiliate/" target="_blank" class="alliance-link">
                        <img src="${pageContext.request.contextPath}/images/WhatsApp Image 2025-07-17 at 10.53.41 PM (2).jpeg" alt="Industriales MX">
                        <div class="card-body">
                            <h3 class="card-title">Industriales MX</h3>
                        </div>
                    </a>
                </div>
                
                <div class="alliance-card">
                    <a href="https://www.facebook.com/COSCEMEX/?locale=es_LA" target="_blank" class="alliance-link">
                        <img src="${pageContext.request.contextPath}/images/WhatsApp Image 2025-07-17 at 10.53.41 PM (3).jpeg" alt="COSCEMEX">
                        <div class="card-body">
                            <h3 class="card-title">COSCEMEX</h3>
                        </div>
                    </a>
                </div>
                
                <div class="alliance-card">
                    <a href="https://www.colibrix.mx/inicio/" target="_blank" class="alliance-link">
                        <img src="${pageContext.request.contextPath}/images/WhatsApp Image 2025-07-17 at 10.53.41 PM (4).jpeg" alt="Colibrix">
                        <div class="card-body">
                            <h3 class="card-title">Colibrix</h3>
                        </div>
                    </a>
                </div>
                
                <div class="alliance-card">
                    <a href="https://www.arisingredientes.com/" target="_blank" class="alliance-link">
                        <img src="${pageContext.request.contextPath}/images/WhatsApp Image 2025-07-17 at 10.53.41 PM (5).jpeg" alt="Aris Ingredientes">
                        <div class="card-body">
                            <h3 class="card-title">Aris Ingredientes</h3>
                        </div>
                    </a>
                </div>
                
                <div class="alliance-card">
                    <a href="https://www.codhem.org.mx/" target="_blank" class="alliance-link">
                        <img src="${pageContext.request.contextPath}/images/WhatsApp Image 2025-07-17 at 10.53.42 PM (1).jpeg" alt="CODHEM">
                        <div class="card-body">
                            <h3 class="card-title">Comisión de Derechos Humanos del Estado de México</h3>
                        </div>
                    </a>
                </div>
                
                <div class="alliance-card">
                    <a href="https://www.gob.mx/difnacional" target="_blank" class="alliance-link">
                        <img src="${pageContext.request.contextPath}/images/WhatsApp Image 2025-07-17 at 10.53.42 PM (2).jpeg" alt="DIF Nacional">
                        <div class="card-body">
                            <h3 class="card-title">DIF Nacional</h3>
                        </div>
                    </a>
                </div>
                
                <div class="alliance-card">
                    <a href="https://imedis.edomex.gob.mx/" target="_blank" class="alliance-link">
                        <img src="${pageContext.request.contextPath}/images/WhatsApp Image 2025-07-17 at 10.53.42 PM (3).jpeg" alt="IMEDIS">
                        <div class="card-body">
                            <h3 class="card-title">Instituto Mexiquense para la Discapacidad</h3>
                        </div>
                    </a>
                </div>
                
                <div class="alliance-card">
                    <a href="https://academiadeperitos.mx/" target="_blank" class="alliance-link">
                        <img src="${pageContext.request.contextPath}/images/WhatsApp Image 2025-07-17 at 10.53.42 PM (4).jpeg" alt="Academia de Peritos">
                        <div class="card-body">
                            <h3 class="card-title">Academia de Peritos en Ciencias Forenses</h3>
                        </div>
                    </a>
                </div>
                
                <div class="alliance-card">
                    <a href="https://www.facebook.com/SARMexico/" target="_blank" class="alliance-link">
                        <img src="${pageContext.request.contextPath}/images/WhatsApp Image 2025-07-17 at 10.53.42 PM (5).jpeg" alt="SARMexico">
                        <div class="card-body">
                            <h3 class="card-title">SARMexico</h3>
                        </div>
                    </a>
                </div>
                
                <div class="alliance-card">
                    <a href="https://www.papalote.org.mx/" target="_blank" class="alliance-link">
                        <img src="${pageContext.request.contextPath}/images/WhatsApp Image 2025-07-17 at 10.53.42 PM (6).jpeg" alt="Papalote Museo del Niño">
                        <div class="card-body">
                            <h3 class="card-title">Papalote Museo del Niño</h3>
                        </div>
                    </a>
                </div>
                
                <div class="alliance-card">
                    <a href="https://fundacioncaly.org/fundacion-calyayuda-celebra-su-9-aniversario-al-estilo-carnaval/" target="_blank" class="alliance-link">
                        <img src="${pageContext.request.contextPath}/images/WhatsApp Image 2025-07-17 at 10.53.42 PM (7).jpeg" alt="CALYAYUDA">
                        <div class="card-body">
                            <h3 class="card-title">CALYAYUDA</h3>
                        </div>
                    </a>
                </div>
                
                <div class="alliance-card">
                    <a href="https://seguridad-privada-metropolis.ueniweb.com/legal-notice" target="_blank" class="alliance-link">
                        <img src="${pageContext.request.contextPath}/images/WhatsApp Image 2025-07-17 at 10.53.41 PM.jpeg" alt="Metropolis Seguridad">
                        <div class="card-body">
                            <h3 class="card-title">Metropolis Seguridad Privada</h3>
                        </div>
                    </a>
                </div>
            </div>
        </div>
    </main>

    <jsp:include page="/WEB-INF/views/layout/footer.jsp"/>
    
    <!-- Bootstrap JavaScript -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
