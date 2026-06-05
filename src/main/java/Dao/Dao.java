package Dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;

import DataBase.BaseDatos;
import Entidades.Cliente;
import Entidades.DetalleVenta;
import Entidades.Producto;
import Entidades.Proveedor;
import Entidades.Usuario;
import Entidades.Venta;

public class Dao {

    private Connection cn;
    private PreparedStatement ps;
    private ResultSet rs;

    BaseDatos basedatos = new BaseDatos();

 
    public Usuario login(String username, String password) {

        Usuario u = null;
        String sql = """
            SELECT id_usuario, username, rol, estado
            FROM usuario
            WHERE username = ?
              AND password = ?
              AND estado = 1
        """;

        try {
            cn = basedatos.Conectar();
            ps = cn.prepareStatement(sql);
            ps.setString(1, username);
            ps.setString(2, password);

            rs = ps.executeQuery();

            if (rs.next()) {
                u = new Usuario();
                u.setId_usuario(rs.getInt("id_usuario"));
                u.setUsername(rs.getString("username"));
                u.setRol(rs.getString("rol"));
                u.setEstado(rs.getInt("estado"));
            }

        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            cerrar();
        }
        return u;
    }

   
    public ArrayList<Producto> listarProductoPorEstado(int estado) {

        ArrayList<Producto> lista = new ArrayList<>();
        String sql = "SELECT * FROM producto WHERE estado = ?";

        try {
            cn = basedatos.Conectar();
            ps = cn.prepareStatement(sql);
            ps.setInt(1, estado);
            rs = ps.executeQuery();

            while (rs.next()) {
                Producto p = new Producto();
                p.setId_producto(rs.getInt("id_producto"));
                p.setNombre(rs.getString("nombre"));
                p.setPrecio(rs.getDouble("precio"));
                p.setCategoria(rs.getString("categoria"));
                p.setStock(rs.getInt("stock"));
                p.setEstado(rs.getInt("estado"));
                lista.add(p);
            }

        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            cerrar();
        }
        return lista;
    }
    public ArrayList<Cliente> listarClientePorEstado(int estado) {
        ArrayList<Cliente> lista = new ArrayList<>();
        String sql = "SELECT * FROM cliente WHERE estado = ?";

        try (Connection cn = basedatos.Conectar();
             PreparedStatement ps = cn.prepareStatement(sql)) {

            ps.setInt(1, estado);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Cliente c = new Cliente();
                c.setId_cliente(rs.getInt("id_cliente"));
                c.setNombre(rs.getString("nombre"));
                c.setDni(rs.getString("dni"));
                c.setTelefono(rs.getString("telefono"));
                c.setEstado(rs.getInt("estado"));
                lista.add(c);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return lista;
    }


    public ArrayList<Proveedor> listarProveedorPorEstado(int estado) {
        ArrayList<Proveedor> lista = new ArrayList<>();
        String sql = "SELECT * FROM proveedor WHERE estado = ?";

        try (Connection cn = basedatos.Conectar();
             PreparedStatement ps = cn.prepareStatement(sql)) {

            ps.setInt(1, estado);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Proveedor p = new Proveedor();
                p.setId_proveedor(rs.getInt("id_proveedor"));
                p.setNombre(rs.getString("nombre"));
                p.setRuc(rs.getString("ruc"));
                p.setTelefono(rs.getString("telefono"));
                p.setEstado(rs.getInt("estado"));
                lista.add(p);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return lista;
    }


    public ArrayList<Venta> listarVentaPorEstado(int estado) {
        ArrayList<Venta> lista = new ArrayList<>();

        String sql = """
            SELECT v.id_venta, v.fecha, v.total, v.id_cliente, v.estado
            FROM venta v
            WHERE v.estado = ?
        """;

        try (Connection cn = basedatos.Conectar();
             PreparedStatement ps = cn.prepareStatement(sql)) {

            ps.setInt(1, estado);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Venta v = new Venta();
                v.setId_venta(rs.getInt("id_venta"));
                v.setFecha(rs.getTimestamp("fecha"));
                v.setTotal(rs.getDouble("total"));
                v.setId_cliente(rs.getInt("id_cliente"));
                v.setEstado(rs.getInt("estado"));
                lista.add(v);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return lista;
    }


    public ArrayList<DetalleVenta> listarDetalleVenta(int idVenta) {

        ArrayList<DetalleVenta> lista = new ArrayList<>();
        String sql = """
            SELECT d.id_detalle, d.cantidad, d.subtotal,
                   p.id_producto, p.nombre, p.precio
            FROM detalle_venta d
            JOIN producto p ON d.id_producto = p.id_producto
            WHERE d.id_venta = ?
        """;

        try {
            cn = basedatos.Conectar();
            ps = cn.prepareStatement(sql);
            ps.setInt(1, idVenta);
            rs = ps.executeQuery();

            while (rs.next()) {
                DetalleVenta d = new DetalleVenta();
                d.setId_detalle(rs.getInt("id_detalle"));
                d.setCantidad(rs.getInt("cantidad"));
                d.setSubtotal(rs.getDouble("subtotal"));
                d.setId_producto(rs.getInt("id_producto"));
                d.setNombreProducto(rs.getString("nombre"));
                d.setPrecio(rs.getDouble("precio"));
                lista.add(d);
            }

        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            cerrar();
        }
        return lista;
    }

    private void cerrar() {
        try {
            if (rs != null) rs.close();
            if (ps != null) ps.close();
            if (cn != null) cn.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
    public void cambiarEstado(String tabla, String campoId, int id, int estado) {

        String sql = "UPDATE " + tabla + " SET estado = ? WHERE " + campoId + " = ?";

        try (Connection cn = basedatos.Conectar();
             PreparedStatement ps = cn.prepareStatement(sql)) {

            ps.setInt(1, estado);
            ps.setInt(2, id);
            ps.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
    public boolean insertarProducto(Producto p) {
        String sql = """
            INSERT INTO producto (nombre, precio, categoria, stock, estado)
            VALUES (?, ?, ?, ?, 1)
        """;

        try (Connection cn = basedatos.Conectar();
             PreparedStatement ps = cn.prepareStatement(sql)) {

            ps.setString(1, p.getNombre());
            ps.setDouble(2, p.getPrecio());
            ps.setString(3, p.getCategoria());
            ps.setInt(4, p.getStock());

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }
    public boolean insertarCliente(Cliente c) {
        String sql = """
            INSERT INTO cliente (nombre, dni, telefono, estado)
            VALUES (?, ?, ?, 1)
        """;

        try (Connection cn = basedatos.Conectar();
             PreparedStatement ps = cn.prepareStatement(sql)) {

            ps.setString(1, c.getNombre());
            ps.setString(2, c.getDni());
            ps.setString(3, c.getTelefono());

            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }
    public boolean insertarProveedor(Proveedor p) {
        String sql = """
            INSERT INTO proveedor (nombre, ruc, telefono, estado)
            VALUES (?, ?, ?, 1)
        """;

        try (Connection cn = basedatos.Conectar();
             PreparedStatement ps = cn.prepareStatement(sql)) {

            ps.setString(1, p.getNombre());
            ps.setString(2, p.getRuc());
            ps.setString(3, p.getTelefono());

            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }
    public boolean insertarUsuario(Usuario u) {
        String sql = """
            INSERT INTO usuario (username, password, rol, estado)
            VALUES (?, ?, ?, 1)
        """;

        try (Connection cn = basedatos.Conectar();
             PreparedStatement ps = cn.prepareStatement(sql)) {

            ps.setString(1, u.getUsername());
            ps.setString(2, u.getPassword());
            ps.setString(3, u.getRol());

            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }
    public Producto buscarProductoPorId(int id) {

        Producto p = null;
        String sql = "SELECT * FROM producto WHERE id_producto = ?";

        try (Connection cn = basedatos.Conectar();
             PreparedStatement ps = cn.prepareStatement(sql)) {

            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                p = new Producto();
                p.setId_producto(rs.getInt("id_producto"));
                p.setNombre(rs.getString("nombre"));
                p.setPrecio(rs.getDouble("precio"));
                p.setCategoria(rs.getString("categoria"));
                p.setStock(rs.getInt("stock"));
                p.setEstado(rs.getInt("estado"));
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return p;
    }
    public Proveedor buscarProveedorPorId(int id) {

        Proveedor p = null;
        String sql = "SELECT * FROM proveedor WHERE id_proveedor = ?";

        try (Connection cn = basedatos.Conectar();
             PreparedStatement ps = cn.prepareStatement(sql)) {

            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                p = new Proveedor();
                p.setId_proveedor(rs.getInt("id_proveedor"));
                p.setNombre(rs.getString("nombre"));
                p.setRuc(rs.getString("ruc"));
                p.setTelefono(rs.getString("telefono"));
                p.setEstado(rs.getInt("estado"));
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return p;
    }
    public Cliente buscarClientePorId(int id) {

        Cliente c = null;
        String sql = "SELECT * FROM cliente WHERE id_cliente = ?";

        try (Connection cn = basedatos.Conectar();
             PreparedStatement ps = cn.prepareStatement(sql)) {

            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                c = new Cliente();
                c.setId_cliente(rs.getInt("id_cliente"));
                c.setNombre(rs.getString("nombre"));
                c.setDni(rs.getString("dni"));
                c.setTelefono(rs.getString("telefono"));
                c.setEstado(rs.getInt("estado"));
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return c;
    }
    public void actualizarProducto(Producto p) {
        String sql = "UPDATE producto SET nombre=?, precio=?, stock=? WHERE id_producto=?";

        try (Connection cn = basedatos.Conectar();
             PreparedStatement ps = cn.prepareStatement(sql)) {

            ps.setString(1, p.getNombre());
            ps.setDouble(2, p.getPrecio());
            ps.setInt(3, p.getStock());
            ps.setInt(4, p.getId_producto());

            ps.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }
       
    
    }
    public void actualizarCliente(Cliente c) {
        String sql = "UPDATE cliente SET nombre=?, dni=?, telefono=? WHERE id_cliente=?";

        try (Connection cn = basedatos.Conectar();
             PreparedStatement ps = cn.prepareStatement(sql)) {

            ps.setString(1, c.getNombre());
            ps.setString(2, c.getDni());
            ps.setString(3, c.getTelefono());
            ps.setInt(4, c.getId_cliente());

            ps.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
    public void actualizarProveedor(Proveedor p) {
        String sql = "UPDATE proveedor SET nombre=?, ruc=?, telefono=? WHERE id_proveedor=?";

        try (Connection cn = basedatos.Conectar();
             PreparedStatement ps = cn.prepareStatement(sql)) {

            ps.setString(1, p.getNombre());
            ps.setString(2, p.getRuc());
            ps.setString(3, p.getTelefono());
            ps.setInt(4, p.getId_proveedor());

            ps.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
    public double obtenerTotalGeneralVentas() {
        double total = 0;
        String sql = "SELECT SUM(total) FROM venta WHERE estado = 1";

        try (Connection cn = basedatos.Conectar();
	             PreparedStatement ps = cn.prepareStatement(sql)){
        	ResultSet rs = ps.executeQuery();
        	
            if (rs.next()) {
                total = rs.getDouble(1);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return total;
    }
    public ArrayList<Usuario> listarUsuarioPorEstado(int estado) {
        ArrayList<Usuario> lista = new ArrayList<>();
        String sql = "SELECT id_usuario, username, rol, estado FROM usuario WHERE estado = ?";

        try (Connection cn = basedatos.Conectar();
             PreparedStatement ps = cn.prepareStatement(sql)) {

            ps.setInt(1, estado);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Usuario u = new Usuario();
                u.setId_usuario(rs.getInt("id_usuario"));
                u.setUsername(rs.getString("username"));
                u.setRol(rs.getString("rol"));
                u.setEstado(rs.getInt("estado"));
                lista.add(u);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return lista;
    }
    public ArrayList<Usuario> buscarUsuario(String texto) {
        ArrayList<Usuario> lista = new ArrayList<>();
        String sql = """
            SELECT id_usuario, username, rol, estado
            FROM usuario
            WHERE estado = 1
              AND username LIKE ?
        """;

        try (Connection cn = basedatos.Conectar();
             PreparedStatement ps = cn.prepareStatement(sql)) {

            ps.setString(1, "%" + texto + "%");
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Usuario u = new Usuario();
                u.setId_usuario(rs.getInt("id_usuario"));
                u.setUsername(rs.getString("username"));
                u.setRol(rs.getString("rol"));
                u.setEstado(rs.getInt("estado"));
                lista.add(u);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return lista;
    }

    public ArrayList<Producto> buscarProductoPorNombre(String nombre) {
        ArrayList<Producto> lista = new ArrayList<>();
        String sql = "SELECT * FROM producto WHERE nombre LIKE ? AND estado = 1";

        try (Connection cn = basedatos.Conectar();
             PreparedStatement ps = cn.prepareStatement(sql)) {

            ps.setString(1, "%" + nombre + "%");
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Producto p = new Producto();
                p.setId_producto(rs.getInt("id_producto"));
                p.setNombre(rs.getString("nombre"));
                p.setPrecio(rs.getDouble("precio"));
                p.setCategoria(rs.getString("categoria"));
                p.setStock(rs.getInt("stock"));
                p.setEstado(rs.getInt("estado"));
                lista.add(p);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return lista;
    }
    public ArrayList<Cliente> buscarCliente(String nombre) {
        ArrayList<Cliente> lista = new ArrayList<>();
        String sql = "SELECT * FROM cliente WHERE dni LIKE ? AND estado = 1";

        try (Connection cn = basedatos.Conectar();
             PreparedStatement ps = cn.prepareStatement(sql)) {

            ps.setString(1, "%" + nombre + "%");
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Cliente c = new Cliente();
                c.setId_cliente(rs.getInt("id_cliente"));
                c.setNombre(rs.getString("nombre"));
                c.setDni(rs.getString("dni"));
                c.setTelefono(rs.getString("telefono"));
                c.setEstado(rs.getInt("estado"));
                lista.add(c);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return lista;
    }
    public ArrayList<Proveedor> buscarProveedor(String nombre) {
        ArrayList<Proveedor> lista = new ArrayList<>();
        String sql = "SELECT * FROM proveedor WHERE ruc LIKE ? AND estado = 1";

        try (Connection cn = basedatos.Conectar();
             PreparedStatement ps = cn.prepareStatement(sql)) {

            ps.setString(1, "%" + nombre + "%");
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Proveedor p = new Proveedor();
                p.setId_proveedor(rs.getInt("id_proveedor"));
                p.setNombre(rs.getString("nombre"));
                p.setRuc(rs.getString("ruc"));
                p.setTelefono(rs.getString("telefono"));
                p.setEstado(rs.getInt("estado"));
                lista.add(p);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return lista;
    }
    public ArrayList<Venta> buscarVentaPorId(int idVenta) {
        ArrayList<Venta> lista = new ArrayList<>();
        String sql = """
            SELECT id_venta, fecha, total, id_cliente, estado
            FROM venta
            WHERE estado = 1
              AND id_venta = ?
        """;

        try (Connection cn = basedatos.Conectar();
             PreparedStatement ps = cn.prepareStatement(sql)) {

            ps.setInt(1, idVenta);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Venta v = new Venta();
                v.setId_venta(rs.getInt("id_venta"));
                v.setFecha(rs.getTimestamp("fecha"));
                v.setTotal(rs.getDouble("total"));
                v.setId_cliente(rs.getInt("id_cliente"));
                v.setEstado(rs.getInt("estado"));
                lista.add(v);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return lista;
    }
    public Usuario buscarUsuarioPorId(int id) {
        Usuario u = null;
        String sql = "SELECT id_usuario, username, rol, estado FROM usuario WHERE id_usuario = ?";

        try (Connection cn = basedatos.Conectar();
             PreparedStatement ps = cn.prepareStatement(sql)) {

            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                u = new Usuario();
                u.setId_usuario(rs.getInt("id_usuario"));
                u.setUsername(rs.getString("username"));
                u.setRol(rs.getString("rol"));
                u.setEstado(rs.getInt("estado"));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return u;
    }
    public void actualizarUsuario(Usuario u) {
        String sql = "UPDATE usuario SET username=?, rol=? WHERE id_usuario=?";

        try (Connection cn = basedatos.Conectar();
             PreparedStatement ps = cn.prepareStatement(sql)) {

            ps.setString(1, u.getUsername());
            ps.setString(2, u.getRol());
            ps.setInt(3, u.getId_usuario());

            ps.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }


}
