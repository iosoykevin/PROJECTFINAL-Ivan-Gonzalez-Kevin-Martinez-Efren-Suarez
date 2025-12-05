package demo.factory;
import demo.model.*;

/**
 * Patrón Factory: Crea instancias de Usuario según el tipo
 */
public interface UsuarioFactory {
    Usuario crearUsuario(String nombre, String email, String password);
}