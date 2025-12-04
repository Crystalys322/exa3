package Interfaces;

import Modelo.Usuario;
import java.util.List;

public interface IUsuarioDAO {
    Usuario validarCredenciales(String usuario, String clave);
    List<Usuario> listar();
    boolean registrar(Usuario usuario);
    boolean actualizar(Usuario usuario);
    boolean eliminar(int id);
}
