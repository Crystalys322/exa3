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
        <title>RRHH - EXAM_JVL</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-QWTKZyjpPEjISv5WaRU9OFeRpok6YctnYmDr5pNlyT2bRjXh0JMhjY6hW+ALEwIH" crossorigin="anonymous">
    </head>
    <body>
        <nav class="navbar navbar-expand-lg bg-dark navbar-dark">
            <div class="container-fluid">
                <span class="navbar-brand">RRHH</span>
                <div class="d-flex">
                    <span class="navbar-text me-3"><%= usuario.getNombres() %> (<%= usuario.getRol() %>)</span>
                    <a class="btn btn-outline-light" href="../ControladorJVL?accion=logout">Salir</a>
                </div>
            </div>
        </nav>
        <div class="container py-4">
            <h1 class="h4 mb-3">Captura de asistencia y permisos</h1>
            <div class="alert alert-info">Asigna roles, permisos y captura ingresos/salidas aleatorios dentro de la jornada.</div>
            <div class="row g-3">
                <div class="col-md-6">
                    <div class="card">
                        <div class="card-body">
                            <h2 class="h5">Registrar ingreso</h2>
                            <form>
                                <div class="mb-3">
                                    <label class="form-label">Empleado</label>
                                    <input type="text" class="form-control" placeholder="Código o nombre" required>
                                </div>
                                <div class="mb-3">
                                    <label class="form-label">Observación</label>
                                    <textarea class="form-control" rows="2" placeholder="Trabajo normal o con supervisión"></textarea>
                                </div>
                                <button type="submit" class="btn btn-primary">Guardar</button>
                            </form>
                        </div>
                    </div>
                </div>
                <div class="col-md-6">
                    <div class="card">
                        <div class="card-body">
                            <h2 class="h5">Marcar salida</h2>
                            <form>
                                <div class="mb-3">
                                    <label class="form-label">Empleado</label>
                                    <input type="text" class="form-control" placeholder="Código o nombre" required>
                                </div>
                                <div class="mb-3">
                                    <label class="form-label">Motivo</label>
                                    <input type="text" class="form-control" placeholder="Salida programada">
                                </div>
                                <button type="submit" class="btn btn-success">Cerrar jornada</button>
                            </form>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js" integrity="sha384-YvpcrYf0tY3lHB60NNkmXc5s9fDVZLESaAA55NDzOxhy9GkcIdslK1eN7N6jIeHz" crossorigin="anonymous"></script>
    </body>
</html>
