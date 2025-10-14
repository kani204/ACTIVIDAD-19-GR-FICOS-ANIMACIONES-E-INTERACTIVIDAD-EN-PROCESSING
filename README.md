# 🎨 Actividad 19: Gráficos, Animaciones e Interactividad en Processing

## 👤 Autor
**Franco Nicolás Fernández Devicenzi**

## 📅 Información del Proyecto
- **Materia:** Proyecto de Implementación de Sitios web Dinámicos
- **Institución:** EEST N.º 1 - "Eduardo Ader" Vicente López
- **Curso:** 7° año 2° martes de 12:55 a 17:35 Hs
- **Año:** 2025

## 🎯 Descripción
Este proyecto combina programación gráfica, animaciones e interactividad usando Processing. Incluye:

- ✨ **Iniciales geométricas:** Las iniciales F.N.F.D. dibujadas con figuras geométricas
- 🔴 **Animación rebotante:** Elipse principal que se mueve y rebota por la pantalla
- 🎨 **Múltiples elipses:** Sistema de elipses adicionales con movimiento independiente
- 🖼️ **Soporte para imágenes:** Carga de fondo (fondo.jpg) e imagen adicional (imagen.png)
- 🖱️ **Interactividad completa:** Clicks del mouse para crear efectos y cambiar colores
- ⌨️ **Controles de teclado:** Reset, cambio de colores y captura de pantalla

## 🚀 Características Técnicas

### Funcionalidades Principales
1. **Dibujo de Iniciales:** Implementación de las letras F.N.F.D. usando `line()`, `ellipse()`, `arc()` y `rect()`
2. **Sistema de Animación:** Elipse principal con rebote contra bordes de pantalla
3. **Múltiples Objetos:** Clase `ElipseRebotante` para manejar varias elipses simultáneamente
4. **Efectos Visuales:** Partículas flotantes, efectos de brillo y animaciones de pulso
5. **Interactividad Avanzada:** 
   - Click del mouse: Cambia colores y crea nuevas elipses
   - Tecla 'R': Reset completo del sistema
   - Tecla 'C': Cambio de colores aleatorios
   - Tecla 'S': Captura de pantalla

### Elementos Gráficos
- **Iniciales animadas** con efecto de pulso
- **Elipse principal** con efectos de brillo
- **Elipses secundarias** con colores aleatorios
- **Partículas de fondo** para ambiente dinámico
- **Panel informativo** con estadísticas en tiempo real

## 📁 Archivos del Proyecto

```
Actividad19_Processing/
├── Actividad19_Processing.pde    # Archivo principal de Processing
├── fondo.jpg                     # Imagen de fondo (opcional)
├── imagen.png                    # Imagen adicional (opcional)
└──README.md                     # Este archivo
```

## 🛠️ Instalación y Uso

### Requisitos
- Processing 3.0 o superior
- Java 8 o superior

### Instrucciones
1. Descargar o clonar este repositorio
2. Abrir Processing IDE
3. Cargar el archivo `Actividad19_Processing.pde`
4. (Opcional) Agregar `fondo.jpg` e `imagen.png` en la misma carpeta
5. Ejecutar el sketch (Ctrl+R)

### Controles
- **Mouse Click:** Crear nueva elipse y cambiar colores
- **Tecla 'R':** Resetear todo el sistema
- **Tecla 'C':** Cambiar colores aleatorios
- **Tecla 'S':** Guardar captura de pantalla

## 🎨 Características Visuales

### Iniciales F.N.F.D.
- **F:** Líneas verticales y horizontales con efecto de pulso
- **N:** Líneas verticales y diagonal con animación
- **F:** Segunda F con el mismo estilo
- **D:** Línea vertical y semicírculo animado

### Sistema de Colores
- Colores aleatorios para elipses
- Efectos de transparencia
- Animaciones de brillo
- Partículas de fondo dinámicas

## 📊 Funcionalidades Técnicas

### Clases y Objetos
- `ElipseRebotante`: Clase para manejar elipses individuales
- Sistema de ArrayList para múltiples objetos
- Gestión de colores y efectos visuales

### Animaciones
- Movimiento suave con `xSpeed` y `ySpeed`
- Detección de colisiones con bordes
- Efectos de rebote con cambio de dirección
- Animaciones basadas en tiempo con `tiempo++`

### Interactividad
- Detección de clicks del mouse
- Respuesta a teclas del teclado
- Creación dinámica de objetos
- Cambio de propiedades en tiempo real

## 🎯 Objetivos Cumplidos

✅ **Iniciales geométricas:** F.N.F.D. dibujadas con figuras básicas  
✅ **Animación rebotante:** Elipse principal con movimiento y rebote  
✅ **Carga de imágenes:** Soporte para fondo e imagen adicional  
✅ **Interactividad:** Clicks y teclas para efectos dinámicos  
✅ **Personalización:** Colores, velocidades y efectos únicos  
✅ **Creatividad:** Efectos visuales avanzados y múltiples objetos  

## 📝 Notas Técnicas

- El código está optimizado para pantallas de 1000x700 píxeles
- Las imágenes son opcionales; el programa funciona sin ellas
- Se incluye manejo de errores para archivos faltantes
- El sistema es escalable para agregar más elipses
- Compatible con Processing 3.0+ y Java 8+

## 🔗 Enlaces

- **Processing IDE:** https://processing.org/
- **Documentación Processing:** https://processing.org/reference/

---
*Proyecto desarrollado para la materia Proyecto de Implementación de Sitios web Dinámicos - EEST N.º 1 "Eduardo Ader" Vicente López*
