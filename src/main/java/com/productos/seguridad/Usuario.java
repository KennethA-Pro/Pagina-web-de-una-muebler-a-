package com.productos.seguridad;

import java.sql.ResultSet;
import java.sql.SQLException;
import com.productos.datos.Conexion;

public class Usuario {

    int id;
    int perfil;
    int estadoCivil;
    String cedula;
    String nombre;
    String correo;
    String clave;

    public Usuario() {}

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public int getPerfil() {
        return perfil;
    }

    public void setPerfil(int perfil) {
        this.perfil = perfil;
    }

    public int getEstadoCivil() {
        return estadoCivil;
    }

    public void setEstadoCivil(int estadoCivil) {
        this.estadoCivil = estadoCivil;
    }

    public String getCedula() {
        return cedula;
    }

    public void setCedula(String cedula) {
        this.cedula = cedula;
    }

    public String getNombre() {
        return nombre;
    }

    public void setNombre(String nombre) {
        this.nombre = nombre;
    }

    public String getCorreo() {
        return correo;
    }

    public void setCorreo(String correo) {
        this.correo = correo;
    }

    public String getClave() {
        return clave;
    }

    public void setClave(String clave) {
        this.clave = clave;
    }

    
    public boolean verificarUsuario(String ncorreo, String nclave) {
        boolean respuesta = false;
        String sentencia = "SELECT * FROM tb_usuario WHERE correo_us='" + ncorreo + "' AND clave_us='" + nclave + "';";

        try {
            Conexion clsCon = new Conexion();
            ResultSet rs = clsCon.Consulta(sentencia);

            if (rs.next()) {
                respuesta = true;
                this.id = rs.getInt("id_us");
                this.correo = ncorreo;
                this.clave = nclave;
                this.perfil = rs.getInt("id_per");
                this.nombre = rs.getString("nombre_us");

                String tipoUsuario;
                switch (this.perfil) {
                    case 1: tipoUsuario = "Administrador"; break;
                    case 2: tipoUsuario = "Cliente"; break;
                    case 3: tipoUsuario = "Vendedor"; break;
                    default: tipoUsuario = "Perfil desconocido";
                }
                System.out.println("✅ Usuario encontrado: " + this.nombre + " | Perfil: " + tipoUsuario);
            }
            rs.close();
        } catch (Exception ex) {
            System.out.println("❌ Error en verificarUsuario: " + ex.getMessage());
        }

        return respuesta;
    }


    public boolean guardarUsuario() {
        boolean guardado = false;
        String sql = "INSERT INTO tb_usuario (nombre_us, correo_us, clave_us, id_per, cedula_us, id_est) "
                   + "VALUES ('" + this.nombre + "', '" + this.correo + "', '" + this.clave + "', "
                   + this.perfil + ", '" + this.cedula + "', " + this.estadoCivil + ");";

        try {
            Conexion clsCon = new Conexion();
            int filas = clsCon.Ejecutar(sql);
            if (filas > 0) {
                guardado = true;
                System.out.println("✅ Usuario guardado correctamente: " + this.nombre);
            } else {
                System.out.println("⚠ No se insertó ningún registro.");
            }
        } catch (Exception e) {
            System.out.println("❌ Error al guardar usuario: " + e.getMessage());
        }

        return guardado;
    }


    public ResultSet listarUsuarios() {
        ResultSet rs = null;
        try {
            Conexion clsCon = new Conexion();
            String sql = "SELECT * FROM tb_usuario where id_per!=2 ORDER BY id_us ASC;";
            rs = clsCon.Consulta(sql);
        } catch (Exception e) {
            System.out.println("❌ Error al listar usuarios: " + e.getMessage());
        }
        return rs;
    }

    public ResultSet obtenerUsuarioPorId(int id) {
        ResultSet rs = null;
        try {
            Conexion clsCon = new Conexion();
            String sql = "SELECT * FROM tb_usuario WHERE id_us = " + id;
            rs = clsCon.Consulta(sql);
        } catch (Exception e) {
            System.out.println("❌ Error al obtener usuario: " + e.getMessage());
        }
        return rs;
    }

    public boolean actualizarUsuario(int id, String nombre, String correo, String clave, int idEst, int idPer) {
        boolean actualizado = false;
        try {
            Conexion clsCon = new Conexion();
            String sql = "UPDATE tb_usuario SET "
                       + "nombre_us = '" + nombre + "', "
                       + "correo_us = '" + correo + "', "
                       + "clave_us = '" + clave + "', "
                       + "id_est = " + idEst + ", "
                       + "id_per = " + idPer
                       + " WHERE id_us = " + id;

            int filas = clsCon.Ejecutar(sql);
            if (filas > 0) {
                actualizado = true;
                System.out.println("✅ Usuario actualizado correctamente (ID=" + id + ")");
            }
        } catch (Exception e) {
            System.out.println("❌ Error al actualizar usuario: " + e.getMessage());
        }
        return actualizado;
    }


    public boolean eliminarUsuario(int id) {
        boolean eliminado = false;
        try {
            Conexion clsCon = new Conexion();
            String sql = "DELETE FROM tb_usuario WHERE id_us = " + id;
            int filas = clsCon.Ejecutar(sql);
            if (filas > 0) {
                eliminado = true;
                System.out.println("🗑️ Usuario eliminado correctamente (ID=" + id + ")");
            }
        } catch (Exception e) {
            System.out.println("❌ Error al eliminar usuario: " + e.getMessage());
        }
        return eliminado;
    }
    
    
}
