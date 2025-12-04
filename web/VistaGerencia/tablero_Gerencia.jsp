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
        <title>Gerencia - EXAM_JVL</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-QWTKZyjpPEjISv5WaRU9OFeRpok6YctnYmDr5pNlyT2bRjXh0JMhjY6hW+ALEwIH" crossorigin="anonymous">
    </head>
    <body>
        <nav class="navbar navbar-expand-lg bg-info navbar-dark">
            <div class="container-fluid">
                <span class="navbar-brand">Gerencia</span>
                <div class="d-flex">
                    <span class="navbar-text me-3"><%= usuario.getNombres() %> (<%= usuario.getRol() %>)</span>
                    <a class="btn btn-outline-light" href="../ControladorJVL?accion=logout">Salir</a>
                </div>
            </div>
        </nav>
        <div class="container py-4">
            <h1 class="h4 mb-3">Aprobación de planillas y boletas</h1>
            <div class="alert alert-info">Aprueba los documentos finales y distribuye las boletas por oficina.</div>
            <div class="card">
                <div class="card-body">
                    <p>Seleccione el periodo y confirme la distribución:</p>
                    <form class="row gy-3">
                        <div class="col-md-6">
                            <label class="form-label">Periodo</label>
                            <input type="month" class="form-control" required>
                        </div>
                        <div class="col-md-6">
                            <label class="form-label">Oficina destino</label>
                            <select class="form-select">
                                <option>Todos</option>
                                <option>Oficina Tacna</option>
                                <option>Oficina Ilo</option>
                            </select>
                        </div>
                        <div class="col-12">
                            <button class="btn btn-info text-white">Aprobar y distribuir</button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js" integrity="sha384-YvpcrYf0tY3lHB60NNkmXc5s9fDVZLESaAA55NDzOxhy9GkcIdslK1eN7N6jIeHz" crossorigin="anonymous"></script>
    </body>
</html>
