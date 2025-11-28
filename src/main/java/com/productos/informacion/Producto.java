package com.productos.informacion;

import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;
import com.productos.datos.Conexion;

public class Producto {

    // ===== ATRIBUTOS =====
    private int id;
    private int idCategoria;
    private String nombre;
    private int cantidad;
    private double precio;
    private String foto; // solo guardamos el nombre o ruta del archivo

    // ===== CONSTRUCTORES =====
    public Producto() {
    	
    }

    public Producto(int id, int idCategoria, String nombre, int cantidad, double precio, String foto) {
        this.id = id;
        this.idCategoria = idCategoria;
        this.nombre = nombre;
        this.cantidad = cantidad;
        this.precio = precio;
        this.foto = foto;
    }

    // ===== GETTERS Y SETTERS =====
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public int getIdCategoria() { return idCategoria; }
    public void setIdCategoria(int idCategoria) { this.idCategoria = idCategoria; }

    public String getNombre() { return nombre; }
    public void setNombre(String nombre) { this.nombre = nombre; }

    public int getCantidad() { return cantidad; }
    public void setCantidad(int cantidad) { this.cantidad = cantidad; }

    public double getPrecio() { return precio; }
    public void setPrecio(double precio) { this.precio = precio; }

    public String getFoto() { return foto; }
    public void setFoto(String foto) { this.foto = foto; }

    // ===== CRUD =====

    // ✅ Crear producto
    public boolean guardarProducto() {
        boolean guardado = false;
        String sql = "INSERT INTO tb_producto (id_cat, nombre_pr, cantidad_pr, precio_pr, foto_pr) VALUES (" +
                     this.idCategoria + ", '" + this.nombre + "', " + this.cantidad + ", " +
                     this.precio + ", '" + this.foto + "')";
        try {
            Conexion con = new Conexion();
            int filas = con.Ejecutar(sql);
            if (filas > 0) {
                guardado = true;
                System.out.println("✅ Producto guardado correctamente: " + this.nombre);
            }
        } catch (Exception e) {
            System.out.println("❌ Error al guardar producto: " + e.getMessage());
        }
        return guardado;
    }

    // ✅ Listar productos (con categoría)
    public List<Producto> listarProductos() {
        List<Producto> lista = new ArrayList<>();
        String sql = "SELECT p.id_pr, p.id_cat, c.descripcion_cat, p.nombre_pr, p.cantidad_pr, p.precio_pr, p.foto_pr " +
                     "FROM tb_producto p JOIN tb_categoria c ON p.id_cat = c.id_cat ORDER BY p.id_pr";
        try {
            Conexion con = new Conexion();
            ResultSet rs = con.Consulta(sql);
            while (rs.next()) {
                Producto p = new Producto();
                p.setId(rs.getInt("id_pr"));
                p.setIdCategoria(rs.getInt("id_cat"));
                p.setNombre(rs.getString("nombre_pr") + " (" + rs.getString("descripcion_cat") + ")");
                p.setCantidad(rs.getInt("cantidad_pr"));
                p.setPrecio(rs.getDouble("precio_pr"));
                p.setFoto(rs.getString("foto_pr"));
                lista.add(p);
            }
            rs.close();
        } catch (Exception e) {
            System.out.println("❌ Error al listar productos: " + e.getMessage());
        }
        return lista;
    }

    // ✅ Actualizar producto
    public boolean actualizarProducto() {
        boolean actualizado = false;
        String sql = "UPDATE tb_producto SET id_cat=" + this.idCategoria +
                     ", nombre_pr='" + this.nombre + "', cantidad_pr=" + this.cantidad +
                     ", precio_pr=" + this.precio + ", foto_pr='" + this.foto +
                     "' WHERE id_pr=" + this.id;
        try {
            Conexion con = new Conexion();
            int filas = con.Ejecutar(sql);
            if (filas > 0) {
                actualizado = true;
                System.out.println("✏️ Producto actualizado: " + this.nombre);
            }
        } catch (Exception e) {
            System.out.println("❌ Error al actualizar producto: " + e.getMessage());
        }
        return actualizado;
    }

    // ✅ Eliminar producto
    public boolean eliminarProducto(int id) {
        boolean eliminado = false;
        String sql = "DELETE FROM tb_producto WHERE id_pr=" + id;
        try {
            Conexion con = new Conexion();
            int filas = con.Ejecutar(sql);
            if (filas > 0) {
                eliminado = true;
                System.out.println("🗑 Producto eliminado (ID: " + id + ")");
            }
        } catch (Exception e) {
            System.out.println("❌ Error al eliminar producto: " + e.getMessage());
        }
        return eliminado;
    }
    
 // ✅ Obtener un producto desde la base por ID
    public Producto obtenerProducto(int id) {
        Producto p = null;
        String sql = "SELECT * FROM tb_producto WHERE id_pr=" + id;

        try {
            Conexion con = new Conexion();
            ResultSet rs = con.Consulta(sql);

            if (rs.next()) {
                p = new Producto();
                p.setId(rs.getInt("id_pr"));
                p.setIdCategoria(rs.getInt("id_cat"));
                p.setNombre(rs.getString("nombre_pr"));
                p.setCantidad(rs.getInt("cantidad_pr"));
                p.setPrecio(rs.getDouble("precio_pr"));
                p.setFoto(rs.getString("foto_pr"));  // si está null no causa error
            }
            rs.close();

        } catch (Exception e) {
            System.out.println("❌ Error obtenerProducto(): " + e.getMessage());
        }

        return p;
    }


    
}
