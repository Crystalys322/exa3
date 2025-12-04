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
        <title>Finanzas - EXAM_JVL</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-QWTKZyjpPEjISv5WaRU9OFeRpok6YctnYmDr5pNlyT2bRjXh0JMhjY6hW+ALEwIH" crossorigin="anonymous">
    </head>
    <body>
        <nav class="navbar navbar-expand-lg bg-success navbar-dark">
            <div class="container-fluid">
                <span class="navbar-brand">Finanzas</span>
                <div class="d-flex">
                    <span class="navbar-text me-3"><%= usuario.getNombres() %> (<%= usuario.getRol() %>)</span>
                    <a class="btn btn-outline-light" href="../ControladorJVL?accion=logout">Salir</a>
                </div>
            </div>
        </nav>
        <div class="container py-4">
            <h1 class="h4 mb-3">Validación de planillas y boletas</h1>
            <div class="alert alert-success">Recibe la planilla procesada, valida conceptos y autoriza boletas firmadas.</div>
            <div class="row g-3">
                <div class="col-md-6">
                    <div class="card">
                        <div class="card-body">
                            <h2 class="h6">Cargar planilla validada</h2>
                            <form>
                                <div class="mb-3">
                                    <label class="form-label">Archivo</label>
                                    <input type="file" class="form-control">
                                </div>
                                <button type="submit" class="btn btn-success">Subir</button>
                            </form>
                        </div>
                    </div>
                </div>
                <div class="col-md-6">
                    <div class="card">
                        <div class="card-body">
                            <h2 class="h6">Autorización</h2>
                            <p>Confirma y envía boletas a imprimir con firma digital.</p>
                            <button class="btn btn-outline-success">Autorizar boletas</button>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js" integrity="sha384-YvpcrYf0tY3lHB60NNkmXc5s9fDVZLESaAA55NDzOxhy9GkcIdslK1eN7N6jIeHz" crossorigin="anonymous"></script>
    </body>
</html>
