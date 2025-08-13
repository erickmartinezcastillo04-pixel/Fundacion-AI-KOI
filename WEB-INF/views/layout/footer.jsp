<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<footer>
    <div class="container">
        <div class="footer-content">
            <div class="footer-section">
                <h4><i class="fas fa-heart"></i> Fundación Ai-Koi</h4>
                <p>Transformando vidas a través del amor y la solidaridad. Una organización sin fines de lucro dedicada a apoyar a grupos vulnerables.</p>
                <div class="social-links">
                    <a href="https://www.facebook.com/Ai.Koi.oficial?rdid=CD2j2XgVIe6D7mID&share_url=https%3A%2F%2Fwww.facebook.com%2Fshare%2F1AiBUiVeJ7%2F#" aria-label="Facebook"><i class="fab fa-facebook"></i></a>
                    <a href="https://x.com/FundacionAiKoi?t=vLcn9VEvJ_8k7qF1vofXBA&s=08" aria-label="X"><i class="fab fa-x-twitter"></i></a>
                    <a href="https://www.instagram.com/fundacionaikoi?igsh=MWhqbmxseGc1YzM3Zw%3D%3D" aria-label="Instagram"><i class="fab fa-instagram"></i></a>
                </div>
            </div>
            
            <div class="footer-section footer-links-info">
                <div class="footer-links-block">
                    <h4><i class="fas fa-link"></i> Enlaces Rápidos</h4>
                    <ul style="list-style: none; padding: 0; margin:0;">
                        <li><a href="${pageContext.request.contextPath}/index.jsp"><i class="fas fa-home"></i> Inicio</a></li>
                        <li><a href="${pageContext.request.contextPath}/quienes-somos.jsp"><i class="fas fa-users"></i> Quiénes Somos</a></li>
                        <li><a href="${pageContext.request.contextPath}/servicios.jsp"><i class="fas fa-hand-holding-medical"></i> Servicios</a></li>
                        <li><a href="${pageContext.request.contextPath}/servicios-salud.jsp"><i class="fas fa-stethoscope"></i> Servicios de Salud</a></li>
                        <li><a href="${pageContext.request.contextPath}/productos-solidarios.jsp"><i class="fas fa-gift"></i> Productos Solidarios</a></li>
                        <li><a href="${pageContext.request.contextPath}/programas-educativos.jsp"><i class="fas fa-graduation-cap"></i> Programas Educativos</a></li>
                        <li><a href="${pageContext.request.contextPath}/inclusion-laboral.jsp"><i class="fas fa-briefcase"></i> Inclusión Laboral</a></li>
                        <li><a href="${pageContext.request.contextPath}/eventos.jsp"><i class="fas fa-calendar-alt"></i> Eventos</a></li>
                        <li><a href="${pageContext.request.contextPath}/publicaciones.jsp"><i class="fas fa-newspaper"></i> Publicaciones</a></li>
                        <li><a href="${pageContext.request.contextPath}/alianzas.jsp"><i class="fas fa-handshake"></i> Alianzas</a></li>
                        <li><a href="${pageContext.request.contextPath}/contacto.jsp"><i class="fas fa-envelope"></i> Contacto</a></li>
                    </ul>
                </div>
                <div class="footer-info-block">
                    <h4><i class="fas fa-info-circle"></i> Información</h4>
                    <ul style="list-style: none; padding: 0;">
                        <li><a href="#">Política de Privacidad</a></li>
                        <li><a href="#">Términos y Condiciones</a></li>
                        <li><a href="#">Transparencia</a></li>
                        <li><a href="#">Donaciones</a></li>
                    </ul>
                </div>
            </div>
    <style>
    .footer-links-info {
      display: flex;
      gap: 40px;
      flex-wrap: wrap;
      align-items: flex-start;
    }
    .footer-links-block {
      min-width: 340px;
    }
    .footer-info-block {
      min-width: 180px;
      margin-top: 0;
    }
    @media (max-width: 900px) {
      .footer-links-info {
        flex-direction: column;
        gap: 0;
      }
      .footer-links-block, .footer-info-block {
        min-width: unset;
      }
    }
    </style>
    <style>
    .footer-links-columns {
      display: flex;
      gap: 24px;
      flex-wrap: wrap;
      justify-content: flex-start;
    }
    .footer-links-columns ul {
      min-width: 170px;
    }
    @media (max-width: 600px) {
      .footer-links-columns {
        flex-direction: column;
        gap: 0;
      }
      .footer-links-columns ul {
        min-width: unset;
      }
    }
    </style>
            
            <!-- Secciones duplicadas eliminadas: solo debe haber un bloque de Contacto y uno de Información -->
        </div>
        
        <div class="footer-bottom">
            <p>&copy; 2025 Fundación Ai-Koi. Todos los derechos reservados. | Hecho con <i class="fas fa-heart" style="color: #ff6b35;"></i> para un mundo mejor</p>
        </div>
    </div>
</footer>

<style>
.social-links {
    display: flex;
    gap: 15px;
    margin-top: 15px;
}

.social-links a {
    width: 40px;
    height: 40px;
    display: flex;
    align-items: center;
    justify-content: center;
    background: #ff6b35;
    color: #ffffff;
    border-radius: 50%;
    transition: var(--transition);
}

.social-links a:hover {
    background: #ff9a8b;
    color: #fff;
    transform: translateY(-2px);
}

.footer-section ul li {
    margin-bottom: 8px;
}


.footer-section ul li a {
    display: flex;
    align-items: center;
    gap: 8px;
    color: #ff6b35;
    text-decoration: none;
    transition: color 0.2s;
}

.footer-section ul li a:hover {
    color: #ff9a8b;
    text-decoration: underline;
}

.footer-section p i {
    width: 20px;
    color: #ff6b35;
}
</style>