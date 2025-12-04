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
        <title>Jefe RRHH - EXAM_JVL</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-QWTKZyjpPEjISv5WaRU9OFeRpok6YctnYmDr5pNlyT2bRjXh0JMhjY6hW+ALEwIH" crossorigin="anonymous">
    </head>
    <body>
        <nav class="navbar navbar-expand-lg bg-primary navbar-dark">
            <div class="container-fluid">
                <span class="navbar-brand">Jefe de RRHH</span>
                <div class="d-flex">
                    <span class="navbar-text me-3"><%= usuario.getNombres() %> (<%= usuario.getRol() %>)</span>
                    <a class="btn btn-outline-light" href="../ControladorJVL?accion=logout">Salir</a>
                </div>
            </div>
        </nav>
        <div class="container py-4">
            <h1 class="h4 mb-3">Validación rápida de ingresos y salidas</h1>
            <div class="alert alert-primary">Confirma registros y libera los datos para captura a detalle.</div>
            <div class="card">
                <div class="card-body">
                    <table class="table table-hover align-middle">
                        <thead>
                            <tr>
                                <th>Empleado</th>
                                <th>Ingreso</th>
                                <th>Salida</th>
                                <th>Acción</th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr>
                                <td>Empleado demo</td>
                                <td>08:03</td>
                                <td>17:10</td>
                                <td>
                                    <button class="btn btn-sm btn-success">Validar</button>
                                    <button class="btn btn-sm btn-outline-secondary">Observar</button>
                                </td>
                            </tr>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js" integrity="sha384-YvpcrYf0tY3lHB60NNkmXc5s9fDVZLESaAA55NDzOxhy9GkcIdslK1eN7N6jIeHz" crossorigin="anonymous"></script>
    </body>
</html>
