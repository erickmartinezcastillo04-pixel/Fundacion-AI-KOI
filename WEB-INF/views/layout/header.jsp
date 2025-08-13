<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<style>
    /* Header styles - TEMA FUNDACIÓN AI-KOI */
    header {
        display: flex;
        align-items: center;
        justify-content: space-between;
        padding: 15px 30px;
        background: linear-gradient(135deg, #ff6b35 0%, #ff9a8b 100%);
        border-bottom: 2px solid #ff6b35;
        box-shadow: 0 8px 24px rgba(255, 107, 53, 0.15);
        position: sticky;
        top: 0;
        z-index: 1000;
        min-height: 80px;
    }
    
    .logo-section {
        display: flex;
        align-items: center;
        gap: 15px;
    }
    
    .logo img {
        width: 60px;
        height: 60px;
        object-fit: cover;
        border-radius: 50%;
        border: 3px solid #ff9a8b;
        transition: all 0.3s ease;
        box-shadow: 0 2px 4px rgba(255, 107, 53, 0.08);
    }
    
    .logo img:hover {
        transform: scale(1.05);
        box-shadow: 0 4px 12px rgba(255, 107, 53, 0.12);
        border-color: #ff6b35;
    }
    
    .foundation-name {
        font-size: 1.5rem;
        font-weight: 700;
        color: #ffffff;
        text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.3);
        white-space: nowrap;
    }
    
    /* Navigation styles - Fixed to prevent conflicts */
    nav {
        position: relative;
    }
    
    nav ul {
        display: flex;
        list-style: none;
        margin: 0;
        padding: 0;
        gap: 8px;
        align-items: center;
    }
    
    nav ul li {
        position: relative;
    }
    
    /* Fixed button styles - TEMA PROFESIONAL CORREGIDO */
    nav ul li a {
        display: inline-block;
        text-decoration: none;
        color: #e9ecef;
        padding: 12px 20px;
        border-radius: 8px;
        font-weight: 500;
        font-size: 0.95rem;
        transition: all 0.3s ease;
        position: relative;
        z-index: 1;
        background: transparent;
        border: 2px solid transparent;
        white-space: nowrap;
        -webkit-user-select: none;
        -moz-user-select: none;
        -ms-user-select: none;
        user-select: none;
        outline: none;
        will-change: transform, background-color, color;
        transform: translateZ(0);
    }
    
    nav ul li a:focus {
        outline: 2px solid #ff6b35;
        outline-offset: 2px;
    }
    
    nav ul li a:hover {
        background: rgba(255, 255, 255, 0.15);
        color: #ffffff;
        transform: translateY(-2px) translateZ(0);
        box-shadow: 0 4px 12px rgba(255, 107, 53, 0.12);
        border-color: rgba(255, 255, 255, 0.3);
    }
    }
    
    nav ul li a:active {
        transform: translateY(-1px) translateZ(0);
        box-shadow: 0 2px 4px rgba(255, 107, 53, 0.08);
    }
    
    /* Active/current page styling */
    nav ul li a.active {
        background: rgba(255, 255, 255, 0.2);
        color: #ffffff;
        box-shadow: 0 2px 4px rgba(255, 107, 53, 0.08);
    }
    
    /* Responsive design */
    @media (max-width: 768px) {
        header {
            padding: 10px 20px;
            flex-direction: column;
            gap: 15px;
            min-height: auto;
        }
        
        .logo-section {
            justify-content: center;
        }
        
        .foundation-name {
            font-size: 1.3rem;
            text-align: center;
        }
        
        nav ul {
            flex-wrap: wrap;
            justify-content: center;
            gap: 5px;
        }
        
        nav ul li a {
            padding: 8px 14px;
            font-size: 0.9rem;
        }
    }
    
    @media (max-width: 480px) {
        .foundation-name {
            font-size: 1.1rem;
        }
        
        nav ul li a {
            padding: 6px 10px;
            font-size: 0.85rem;
        }
    }
</style>

<header>
    <div class="logo-section">
        <div class="logo">
            <img src="${pageContext.request.contextPath}/images/logo_aikoi.jpeg" alt="Fundación Ai-Koi">
        </div>
        <div class="foundation-name">Fundación Ai-Koi</div>
    </div>
    <nav>
        <ul>
            <li><a href="${pageContext.request.contextPath}/index.jsp">Inicio</a></li>
            <li><a href="${pageContext.request.contextPath}/quienes-somos.jsp">Quiénes Somos</a></li>
            <li><a href="${pageContext.request.contextPath}/servicios.jsp">Servicios</a></li>
            <li><a href="${pageContext.request.contextPath}/eventos">Eventos</a></li>
            <li><a href="${pageContext.request.contextPath}/publicaciones.jsp">Publicaciones</a></li>
            <li><a href="${pageContext.request.contextPath}/alianzas.jsp">Alianzas</a></li>
            <li><a href="${pageContext.request.contextPath}/contacto.jsp">Contacto</a></li>
            <li>
                <a href="${pageContext.request.contextPath}/donaciones.jsp" style="background:linear-gradient(135deg,#ff6b35 0%,#ff9a8b 100%);color:#ffffff;font-weight:bold;border:2px solid #ff6b35;box-shadow:0 2px 8px rgba(255,107,53,0.18);padding:10px 22px;">
                    <i class="fas fa-donate"></i> Donar
                </a>
            </li>
        </ul>
    </nav>
</header>