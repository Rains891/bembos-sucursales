<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!doctype html>
<html lang="es">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Nueva sucursal | Bembos</title>
  <link rel="stylesheet" href="<c:url value='/css/bootstrap.min.css'/>">
</head>
<body>
  <header class="bg-primary text-white py-3"><div class="container fw-bold">Bembos · Sucursales</div></header>
  <main class="container py-4">
    <a href="<c:url value='/sucursales'/>">Volver al listado</a>
    <h1 class="mt-3">Nueva sucursal</h1>
    <p>Completa todos los campos. El sistema asigna la fecha al guardar.</p>
    <form method="post" action="<c:url value='/sucursales'/>" class="row g-3">
      <div class="col-md-6">
        <label for="nombre" class="form-label">Nombre de la sucursal</label>
        <input class="form-control ${empty errores.nombre ? '' : 'is-invalid'}" id="nombre" name="nombre"
               maxlength="100" required aria-describedby="error-nombre"
               value="<c:out value='${param.nombre}'/>">
        <div class="invalid-feedback" id="error-nombre"><c:out value="${errores.nombre}"/></div>
      </div>
      <div class="col-md-6">
        <label for="region" class="form-label">Región</label>
        <input class="form-control ${empty errores.region ? '' : 'is-invalid'}" id="region" name="region"
               maxlength="80" required aria-describedby="error-region"
               value="<c:out value='${param.region}'/>">
        <div class="invalid-feedback" id="error-region"><c:out value="${errores.region}"/></div>
      </div>
      <div class="col-md-6">
        <label for="provincia" class="form-label">Provincia</label>
        <input class="form-control ${empty errores.provincia ? '' : 'is-invalid'}" id="provincia" name="provincia"
               maxlength="80" required aria-describedby="error-provincia"
               value="<c:out value='${param.provincia}'/>">
        <div class="invalid-feedback" id="error-provincia"><c:out value="${errores.provincia}"/></div>
      </div>
      <div class="col-md-6">
        <label for="distrito" class="form-label">Distrito</label>
        <input class="form-control ${empty errores.distrito ? '' : 'is-invalid'}" id="distrito" name="distrito"
               maxlength="80" required aria-describedby="error-distrito"
               value="<c:out value='${param.distrito}'/>">
        <div class="invalid-feedback" id="error-distrito"><c:out value="${errores.distrito}"/></div>
      </div>
      <div class="col-md-12">
        <label for="direccion" class="form-label">Dirección</label>
        <input class="form-control ${empty errores.direccion ? '' : 'is-invalid'}" id="direccion" name="direccion"
               maxlength="180" required aria-describedby="error-direccion"
               value="<c:out value='${param.direccion}'/>">
        <div class="invalid-feedback" id="error-direccion"><c:out value="${errores.direccion}"/></div>
      </div>
      <div class="col-md-6">
        <label for="gerente" class="form-label">Gerente asignado</label>
        <input class="form-control ${empty errores.gerente ? '' : 'is-invalid'}" id="gerente" name="gerente"
               maxlength="100" required aria-describedby="error-gerente"
               value="<c:out value='${param.gerente}'/>">
        <div class="invalid-feedback" id="error-gerente"><c:out value="${errores.gerente}"/></div>
      </div>
      <div class="col-md-6">
        <label for="dni" class="form-label">DNI del gerente</label>
        <input class="form-control ${empty errores.dni ? '' : 'is-invalid'}" id="dni" name="dni"
               maxlength="8" inputmode="numeric" pattern="[0-9]{8}" required aria-describedby="error-dni"
               value="<c:out value='${param.dni}'/>">
        <div class="invalid-feedback" id="error-dni"><c:out value="${errores.dni}"/></div>
      </div>
      <div class="col-md-6">
        <label for="estado" class="form-label">Estado de la sucursal</label>
        <select id="estado" name="estado" class="form-select ${empty errores.estado ? '' : 'is-invalid'}" required aria-describedby="error-estado">
          <option value="">Selecciona el estado</option>
          <option value="true" ${param.estado eq 'true' ? 'selected' : ''}>Abierta</option>
          <option value="false" ${param.estado eq 'false' ? 'selected' : ''}>Cerrada</option>
        </select>
        <div id="error-estado" class="invalid-feedback"><c:out value="${errores.estado}"/></div>
      </div>
      <div class="col-12"><button class="btn btn-primary" type="submit">Guardar sucursal</button></div>
    </form>
  </main>
</body>
</html>
