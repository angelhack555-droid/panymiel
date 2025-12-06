<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Mis Pedidos - Pan y Miel</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/pedidos.css">
    <script src="https://kit.fontawesome.com/d9cdfd874a.js" crossorigin="anonymous"></script>

</head>
<body>

<header class="header">
    <div class="menu container" style="position:fixed;">
        <a href="${pageContext.request.contextPath}/index" class="logo">Pan y Miel</a>
        <nav class="navbar">
            <ul>
                <li><a href="${pageContext.request.contextPath}/index">Inicio</a></li>
                <li><a href="${pageContext.request.contextPath}/producto">Productos</a></li>
                <li><a href="${pageContext.request.contextPath}/pedido/mis-pedidos">Mis Pedidos</a></li>
            </ul>
        </nav>
        <div style="display:flex; align-items:center; gap:12px;">
            <span style="color:#fb9c15; font-weight:600;">
                👤 ${sessionScope.nombreCliente}
            </span>
            <a href="${pageContext.request.contextPath}/auth/logout" class="btn-1" style="background:#dc3545; padding:8px 15px;">
                Salir
            </a>
        </div>
    </div>
</header>

<div class="mis-pedidos-container">
    <h1 style="text-align:center; color:#fb9c15; margin-bottom:10px;">
        <i class="fas fa-clipboard-list"></i> Mis Pedidos
    </h1>
    <p style="text-align:center; color:#666; margin-bottom:40px;">
        Aquí puedes ver el historial y estado de tus pedidos
    </p>

    <!-- FILTROS -->
    <div class="filtros-pedidos">
        <button class="filtro-btn activo" onclick="filtrarPedidos('TODOS')">
            📦 Todos
        </button>
        <button class="filtro-btn" onclick="filtrarPedidos('PENDIENTE')">
            ⏳ Pendientes
        </button>
        <button class="filtro-btn" onclick="filtrarPedidos('EN_PREPARACION')">
            👨‍🍳 En Preparación
        </button>
        <button class="filtro-btn" onclick="filtrarPedidos('LISTO_RECOJO')">
            ✅ Listos
        </button>
        <button class="filtro-btn" onclick="filtrarPedidos('ENTREGADO')">
            🎉 Entregados
        </button>
        <button class="filtro-btn" onclick="filtrarPedidos('CANCELADO')">
            ❌ Cancelados
        </button>
    </div>

    <!-- LISTA DE PEDIDOS -->
    <c:choose>
        <c:when test="${empty pedidos}">
            <div class="empty-state">
                <i class="fas fa-box-open"></i>
                <h3>No tienes pedidos aún</h3>
                <p>¡Realiza tu primer pedido y disfruta de nuestros deliciosos productos!</p>
                <a href="${pageContext.request.contextPath}/producto" class="btn-1">
                    <i class="fas fa-shopping-cart"></i> Ir a Comprar
                </a>
            </div>
        </c:when>
        <c:otherwise>
            <div id="pedidos-lista">
                <c:forEach var="pedido" items="${pedidos}">
                    <div class="pedido-card" data-estado="${pedido.estado}">
                        <!-- HEADER -->
                        <div class="pedido-header">
                            <div class="pedido-id">
                                <i class="fas fa-receipt"></i> Pedido #${pedido.idPedido}
                            </div>
                            <span class="estado-badge estado-${pedido.estado}">
                                ${fn:replace(pedido.estado, '_', ' ')}
                            </span>
                        </div>

                        <!-- TIMELINE DE ESTADO -->
                        <div class="timeline-estado">
                            <div class="timeline-step ${pedido.estado == 'PENDIENTE' or pedido.estado == 'CONFIRMADO' or pedido.estado == 'EN_PREPARACION' or pedido.estado == 'LISTO_RECOJO' or pedido.estado == 'ENTREGADO' ? 'completado' : ''} ${pedido.estado == 'PENDIENTE' ? 'actual' : ''}">
                                <div class="timeline-icon">
                                    <i class="fas fa-check"></i>
                                </div>
                                <div class="timeline-label">Recibido</div>
                            </div>
                            <div class="timeline-step ${pedido.estado == 'CONFIRMADO' or pedido.estado == 'EN_PREPARACION' or pedido.estado == 'LISTO_RECOJO' or pedido.estado == 'ENTREGADO' ? 'completado' : ''} ${pedido.estado == 'CONFIRMADO' ? 'actual' : ''}">
                                <div class="timeline-icon">
                                    <i class="fas fa-thumbs-up"></i>
                                </div>
                                <div class="timeline-label">Confirmado</div>
                            </div>
                            <div class="timeline-step ${pedido.estado == 'EN_PREPARACION' or pedido.estado == 'LISTO_RECOJO' or pedido.estado == 'ENTREGADO' ? 'completado' : ''} ${pedido.estado == 'EN_PREPARACION' ? 'actual' : ''}">
                                <div class="timeline-icon">
                                    <i class="fas fa-utensils"></i>
                                </div>
                                <div class="timeline-label">Preparando</div>
                            </div>
                            <div class="timeline-step ${pedido.estado == 'LISTO_RECOJO' or pedido.estado == 'ENTREGADO' ? 'completado' : ''} ${pedido.estado == 'LISTO_RECOJO' ? 'actual' : ''}">
                                <div class="timeline-icon">
                                    <i class="fas fa-box"></i>
                                </div>
                                <div class="timeline-label">Listo</div>
                            </div>
                            <div class="timeline-step ${pedido.estado == 'ENTREGADO' ? 'completado actual' : ''}">
                                <div class="timeline-icon">
                                    <i class="fas fa-check-circle"></i>
                                </div>
                                <div class="timeline-label">Entregado</div>
                            </div>
                        </div>

                        <!-- INFORMACIÓN -->
                        <div class="pedido-info">
                            <div class="info-item">
                                <i class="fas fa-calendar"></i>
                                <div>
                                    <div class="info-label">Fecha</div>
                                    <div class="info-value">
                                        ${fn:replace(fn:substring(pedido.fechaPedido, 0, 16), 'T', ' ')}
                                    </div>
                                </div>
                            </div>

                            <div class="info-item">
                                <i class="fas fa-truck"></i>
                                <div>
                                    <div class="info-label">Tipo de entrega</div>
                                    <div class="info-value">
                                        ${pedido.tipoEntrega == 'DELIVERY' ? '🚚 Delivery' : '🏪 Recojo en tienda'}
                                    </div>
                                </div>
                            </div>

                            <c:if test="${pedido.tipoEntrega == 'DELIVERY' and not empty pedido.direccionEntrega}">
                                <div class="info-item" style="grid-column: 1 / -1;">
                                    <i class="fas fa-map-marker-alt"></i>
                                    <div>
                                        <div class="info-label">Dirección de entrega</div>
                                        <div class="info-value">${pedido.direccionEntrega}</div>
                                    </div>
                                </div>
                            </c:if>

                            <c:if test="${not empty pedido.observaciones}">
                                <div class="info-item" style="grid-column: 1 / -1;">
                                    <i class="fas fa-comment"></i>
                                    <div>
                                        <div class="info-label">Observaciones</div>
                                        <div class="info-value">${pedido.observaciones}</div>
                                    </div>
                                </div>
                            </c:if>
                        </div>

                        <!-- PRODUCTOS -->
                        <div class="productos-lista">
                            <h4 style="color:#333; margin-bottom:15px;">
                                <i class="fas fa-shopping-bag"></i> Productos (${fn:length(pedido.detalles)})
                            </h4>
                            <c:forEach var="detalle" items="${pedido.detalles}">
                                <div class="producto-item">
                                    <img src="${detalle.producto.imagenUrl}" alt="${detalle.producto.nombre}">
                                    <div class="producto-nombre">${detalle.producto.nombre}</div>
                                    <div class="producto-cantidad">x${detalle.cantidad}</div>
                                    <div class="producto-precio">
                                        S/ <fmt:formatNumber value="${detalle.subtotal}" pattern="#,##0.00"/>
                                    </div>
                                </div>
                            </c:forEach>
                        </div>

                        <!-- TOTAL -->
                        <div class="pedido-total">
                            <div class="label">TOTAL PAGADO</div>
                            <div class="value">
                                S/ <fmt:formatNumber value="${pedido.total}" pattern="#,##0.00"/>
                            </div>
                        </div>
                    </div>
                </c:forEach>
            </div>
        </c:otherwise>
    </c:choose>
</div>

<footer>
    <div class="barra-footer">
        <div class="footer-container">
            <div class="footer-logo">
                <img src="${pageContext.request.contextPath}/img/logo pan.webp" class="logo-footer" alt="Logo">
                <p>Pan y Miel, saborea el buen saber jaujino</p>
            </div>
            <div>
                <h4>Datos de contacto</h4>
                <ul>
                    <li>panymielp@gmail.com</li>
                    <li>924606154</li>
                    <li>Av. sin número 555<br>Junín - Perú</li>
                </ul>
            </div>
        </div>
    </div>
    <div class="footer-copy">© PAN Y MIEL - 2025</div>
</footer>

<script>
function filtrarPedidos(estado) {
    // Actualizar botones activos
    document.querySelectorAll('.filtro-btn').forEach(btn => {
        btn.classList.remove('activo');
    });
    event.target.classList.add('activo');

    // Filtrar pedidos
    document.querySelectorAll('.pedido-card').forEach(card => {
        const cardEstado = card.dataset.estado;
        if (estado === 'TODOS' || cardEstado === estado) {
            card.style.display = 'block';
        } else {
            card.style.display = 'none';
        }
    });
}
</script>

</body>
</html>