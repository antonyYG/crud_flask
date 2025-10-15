from conexionBD import *
from werkzeug.security import check_password_hash ,generate_password_hash


def registrarUsuario(nombre='', email='', password=''):
    conexion_MySQLdb = connectionBD()
    cursor = conexion_MySQLdb.cursor(dictionary=True)

    try:
        # Hashear la contraseña antes de guardarla
        password_hash = generate_password_hash(password)
        
        sql = "INSERT INTO usuarios(nombre, email, password) VALUES (%s, %s, %s)"
        valores = (nombre, email, password_hash)  # Guardamos la contraseña hasheada

        cursor.execute(sql, valores)
        conexion_MySQLdb.commit()

        resultado_insert = cursor.rowcount  # 1 si se insertó correctamente, 0 si no
        ultimo_id = cursor.lastrowid  # id del usuario recién insertado

        return resultado_insert, ultimo_id

    except Exception as e:
        print(f"Ocurrió un error al registrar usuario: {e}")
        return 0, None

    finally:
        cursor.close()
        conexion_MySQLdb.close()

def validarUsuario(email, password):
    conexion_MySQLdb = connectionBD()
    cursor = conexion_MySQLdb.cursor(dictionary=True)
    
    try:
        sql = "SELECT * FROM usuarios WHERE email = %s"
        cursor.execute(sql, (email,))
        usuario = cursor.fetchone()
        
        if usuario:
            # Verificar password (suponiendo que está hasheado)
            if check_password_hash(usuario['password'], password):
                return usuario  # Retorna info usuario si es correcto
            else:
                return None
        else:
            return None
    except Exception as e:
        print(f"Error en validarUsuario: {e}")
        return None
    finally:
        cursor.close()
        conexion_MySQLdb.close()