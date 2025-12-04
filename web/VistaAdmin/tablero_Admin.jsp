<%@page import="Modelo.Usuario"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    Usuario usuario = (Usuario) session.getAttribute("usuario");
    if (usuario == null) {
        response.sendRedirect("../login_JVL.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="es">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1">
        <title>Administrador - EXAM_JVL</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-QWTKZyjpPEjISv5WaRU9OFeRpok6YctnYmDr5pNlyT2bRjXh0JMhjY6hW+ALEwIH" crossorigin="anonymous">
    </head>
    <body>
        <nav class="navbar navbar-expand-lg bg-secondary navbar-dark">
            <div class="container-fluid">
                <span class="navbar-brand">Administrador General</span>
                <div class="d-flex">
                    <span class="navbar-text me-3"><%= usuario.getNombres() %> (<%= usuario.getRol() %>)</span>
                    <a class="btn btn-outline-light" href="../ControladorJVL?accion=logout">Salir</a>
                </div>
            </div>
        </nav>
        <div class="container py-4">
            <h1 class="h4 mb-3">Panel integral</h1>
            <div class="row g-3">
                <div class="col-md-4">
                    <div class="card h-100">
                        <div class="card-body">
                            <h2 class="h6">Usuarios</h2>
                            <p>Crear, editar y eliminar usuarios con roles RRHH, JEFE, GERENCIA y FINANZAS.</p>
                            <a class="btn btn-secondary" href="#">Gestionar usuarios</a>
                        </div>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="card h-100">
                        <div class="card-body">
                            <h2 class="h6">Planillas</h2>
                            <p>Revisa la planilla consolidada antes de enviarla a finanzas.</p>
                            <a class="btn btn-secondary" href="#">Revisar planilla</a>
                        </div>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="card h-100">
                        <div class="card-body">
                            <h2 class="h6">Historial</h2>
                            <p>Consulta las aprobaciones y observaciones por fase.</p>
                            <a class="btn btn-secondary" href="#">Ver historial</a>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js" integrity="sha384-YvpcrYf0tY3lHB60NNkmXc5s9fDVZLESaAA55NDzOxhy9GkcIdslK1eN7N6jIeHz" crossorigin="anonymous"></script>
    </body>
</html>
