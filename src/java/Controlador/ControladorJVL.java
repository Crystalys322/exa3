package Controlador;

import Modelo.Usuario;
import ModeloDAO.UsuarioDAO;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet(name = "ControladorJVL", urlPatterns = {"/ControladorJVL"})
public class ControladorJVL extends HttpServlet {

    private final UsuarioDAO usuarioDAO = new UsuarioDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String accion = request.getParameter("accion");
        HttpSession sesion = request.getSession();
        if ("logout".equalsIgnoreCase(accion)) {
            sesion.invalidate();
            response.sendRedirect("login_JVL.jsp");
            return;
        }
        if (sesion.getAttribute("usuario") == null) {
            response.sendRedirect("login_JVL.jsp");
            return;
        }
        redirigirPorRol(request, response, (Usuario) sesion.getAttribute("usuario"));
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String usuario = request.getParameter("usuario");
        String clave = request.getParameter("clave");
        Usuario autenticado = usuarioDAO.validarCredenciales(usuario, clave);
        if (autenticado != null) {
            HttpSession sesion = request.getSession();
            sesion.setAttribute("usuario", autenticado);
            redirigirPorRol(request, response, autenticado);
        } else {
            request.setAttribute("error", "Credenciales incorrectas o usuario inactivo.");
            request.getRequestDispatcher("login_JVL.jsp").forward(request, response);
        }
    }

    private void redirigirPorRol(HttpServletRequest request, HttpServletResponse response, Usuario usuario)
            throws IOException, ServletException {
        String rol = usuario.getRol();
        if (rol == null) {
            request.setAttribute("error", "El usuario no tiene un rol asignado.");
            try {
                request.getRequestDispatcher("login_JVL.jsp").forward(request, response);
            } catch (IllegalStateException ex) {
                response.sendRedirect("login_JVL.jsp");
            }
            return;
        }
        switch (rol) {
            case "RRHH":
                response.sendRedirect("VistaRRHH/tablero_RRHH.jsp");
                break;
            case "JEFE":
                response.sendRedirect("VistaJefe/tablero_Jefe.jsp");
                break;
            case "FINANZAS":
                response.sendRedirect("VistaFinanzas/tablero_Finanzas.jsp");
                break;
            case "GERENCIA":
                response.sendRedirect("VistaGerencia/tablero_Gerencia.jsp");
                break;
            default:
                response.sendRedirect("VistaAdmin/tablero_Admin.jsp");
                break;
        }
    }
}
