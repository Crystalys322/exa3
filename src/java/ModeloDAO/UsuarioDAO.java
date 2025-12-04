package ModeloDAO;

import Config.ClsConexion;
import Interfaces.IUsuarioDAO;
import Modelo.Usuario;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class UsuarioDAO implements IUsuarioDAO {
    private final ClsConexion conexion;

    public UsuarioDAO() {
        this.conexion = new ClsConexion();
    }

    @Override
    public Usuario validarCredenciales(String usuario, String clave) {
        String sql = "SELECT id, usuario, clave, nombres, rol, activo FROM usuarios WHERE usuario=? AND clave=? AND activo=1";
        try (Connection cn = conexion.getConnection();
             PreparedStatement ps = cn.prepareStatement(sql)) {
            ps.setString(1, usuario);
            ps.setString(2, clave);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return mapearUsuario(rs);
                }
            }
        } catch (SQLException e) {
            System.err.println("No se pudo validar credenciales: " + e.getMessage());
        }
        return null;
    }

    @Override
    public List<Usuario> listar() {
        List<Usuario> listado = new ArrayList<>();
        String sql = "SELECT id, usuario, clave, nombres, rol, activo FROM usuarios ORDER BY nombres";
        try (Connection cn = conexion.getConnection();
             PreparedStatement ps = cn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                listado.add(mapearUsuario(rs));
            }
        } catch (SQLException e) {
            System.err.println("No se pudo listar usuarios: " + e.getMessage());
        }
        return listado;
    }

    @Override
    public boolean registrar(Usuario usuario) {
        String sql = "INSERT INTO usuarios(usuario, clave, nombres, rol, activo) VALUES(?,?,?,?,?)";
        try (Connection cn = conexion.getConnection();
             PreparedStatement ps = cn.prepareStatement(sql)) {
            ps.setString(1, usuario.getUsuario());
            ps.setString(2, usuario.getClave());
            ps.setString(3, usuario.getNombres());
            ps.setString(4, usuario.getRol());
            ps.setBoolean(5, usuario.isActivo());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            System.err.println("No se pudo registrar usuario: " + e.getMessage());
        }
        return false;
    }

    @Override
    public boolean actualizar(Usuario usuario) {
        String sql = "UPDATE usuarios SET usuario=?, clave=?, nombres=?, rol=?, activo=? WHERE id=?";
        try (Connection cn = conexion.getConnection();
             PreparedStatement ps = cn.prepareStatement(sql)) {
            ps.setString(1, usuario.getUsuario());
            ps.setString(2, usuario.getClave());
            ps.setString(3, usuario.getNombres());
            ps.setString(4, usuario.getRol());
            ps.setBoolean(5, usuario.isActivo());
            ps.setInt(6, usuario.getId());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            System.err.println("No se pudo actualizar usuario: " + e.getMessage());
        }
        return false;
    }

    @Override
    public boolean eliminar(int id) {
        String sql = "DELETE FROM usuarios WHERE id=?";
        try (Connection cn = conexion.getConnection();
             PreparedStatement ps = cn.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            System.err.println("No se pudo eliminar usuario: " + e.getMessage());
        }
        return false;
    }

    private Usuario mapearUsuario(ResultSet rs) throws SQLException {
        Usuario usuario = new Usuario();
        usuario.setId(rs.getInt("id"));
        usuario.setUsuario(rs.getString("usuario"));
        usuario.setClave(rs.getString("clave"));
        usuario.setNombres(rs.getString("nombres"));
        usuario.setRol(rs.getString("rol"));
        usuario.setActivo(rs.getBoolean("activo"));
        return usuario;
    }
}
