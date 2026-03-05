# 🎮 GUÍA DE INSTALACIÓN - RaidPlugin

## ⚠️ IMPORTANTE: El plugin necesita ser compilado

Este ZIP contiene el **código fuente** del plugin, no el archivo .jar final.
Necesitas compilarlo con Maven para obtener el archivo ejecutable.

---

## 📋 OPCIÓN 1: Compilación Automática (Recomendada)

### Windows:
1. Instala Maven desde: https://maven.apache.org/download.cgi
2. Extrae el ZIP y abre la carpeta en terminal
3. Ejecuta: `build.bat`
4. El .jar estará en `target/RaidPlugin-1.0.0.jar`

### Linux/Mac:
1. Instala Maven: `sudo apt install maven` (Ubuntu) o `brew install maven` (Mac)
2. Extrae el ZIP y abre la carpeta en terminal
3. Ejecuta: `chmod +x build.sh && ./build.sh`
4. El .jar estará en `target/RaidPlugin-1.0.0.jar`

---

## 📋 OPCIÓN 2: Compilación Manual

### 1. Instalar Java 21 (si no lo tienes)
- Windows: https://adoptium.net/
- Linux: `sudo apt install openjdk-21-jdk`
- Mac: `brew install openjdk@21`

### 2. Instalar Maven
- Windows: 
  1. Descarga desde https://maven.apache.org/download.cgi
  2. Extrae a `C:\Program Files\Apache\maven`
  3. Agrega a PATH: `C:\Program Files\Apache\maven\bin`
  
- Linux: `sudo apt install maven`
- Mac: `brew install maven`

### 3. Compilar el plugin
```bash
cd RaidPlugin
mvn clean package
```

### 4. Obtener el .jar
El archivo compilado estará en: `target/RaidPlugin-1.0.0.jar`

---

## 🚀 Instalación en el servidor

1. Copia `RaidPlugin-1.0.0.jar` a la carpeta `plugins/` de tu servidor
2. Reinicia el servidor
3. Se generará automáticamente `plugins/RaidPlugin/config.yml`
4. Edita el config.yml según tus preferencias
5. Ejecuta `/raid reload` en el servidor

---

## ❓ ¿Por qué no viene el .jar directamente?

Los plugins de Minecraft requieren dependencias (Paper API) que se descargan
durante la compilación. El código fuente es más pequeño y personalizable.

---

## 🆘 ¿Problemas?

**"mvn no se reconoce como comando"**
→ Maven no está instalado o no está en PATH

**"Failed to execute goal"**
→ Verifica que tienes Java 21 o superior

**"Cannot find symbol"**
→ Las dependencias no se descargaron. Verifica tu conexión a internet

---

## ✨ Alternativa: Usar un IDE

Si tienes IntelliJ IDEA o Eclipse:
1. Abre el proyecto RaidPlugin
2. Espera a que Maven descargue dependencias
3. Ejecuta: Maven → Lifecycle → package
4. El .jar estará en `target/`

---

## 📞 Soporte

Si sigues teniendo problemas, asegúrate de:
- Tener Java 21+ instalado
- Tener Maven instalado y en PATH
- Tener conexión a internet (para descargar dependencias)
