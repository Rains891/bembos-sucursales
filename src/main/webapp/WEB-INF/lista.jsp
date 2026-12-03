<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!doctype html>
<html lang="es">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Listado de sucursales | Bembos</title>
  <link rel="stylesheet" href="<c:url value='/css/bootstrap.min.css'/>">
</head>
<body>
  <header class="bg-primary text-white py-3"><div class="container fw-bold">Bembos · Sucursales</div></header>
  <main class="container py-4">
    <div class="d-flex flex-wrap justify-content-between align-items-center gap-2 mb-3">
      <h1 class="mb-0">Listado de sucursales</h1>
      <a class="btn btn-primary" href="<c:url value='/sucursales?accion=nueva'/>">Nueva sucursal</a>
    </div>
    <c:if test="${param.guardada eq '1'}">
      <p class="alert alert-success" role="status">Sucursal registrada.</p>
    </c:if>
    <c:choose>
      <c:when test="${empty sucursales}">
        <p class="alert alert-light border">Aún no hay sucursales registradas.</p>
      </c:when>
      <c:otherwise>
        <div class="table-responsive"><table class="table table-striped align-middle">
          <thead><tr>
            <th scope="col">Sucursal</th>
            <th scope="col">Región</th>
            <th scope="col">Provincia</th>
            <th scope="col">Distrito</th>
            <th scope="col">Dirección</th>
            <th scope="col">Fecha de registro</th>
            <th scope="col">Gerente</th>
            <th scope="col">DNI</th>
            <th scope="col">Estado</th>
          </tr></thead>
          <tbody><c:forEach var="s" items="${sucursales}">
            <tr>
              <td><c:out value="${s.nombre}"/></td>
              <td><c:out value="${s.region}"/></td>
              <td><c:out value="${s.provincia}"/></td>
              <td><c:out value="${s.distrito}"/></td>
              <td><c:out value="${s.direccion}"/></td>
              <td><c:out value="${s.fechaRegistro}"/></td>
              <td><c:out value="${s.gerente}"/></td>
              <td><c:out value="${s.dni}"/></td>
              <td><span class="badge ${s.abierta ? 'text-bg-success' : 'text-bg-secondary'}">
                ${s.abierta ? 'Abierta' : 'Cerrada'}
              </span></td>
            </tr>
          </c:forEach></tbody>
        </table></div>
      </c:otherwise>
    </c:choose>
  </main>
</body>
</html>
