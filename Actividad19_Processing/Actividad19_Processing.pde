// 🌟 ACTIVIDAD 19: GRÁFICOS, ANIMACIONES E INTERACTIVIDAD
// 👤 Autor: Franco Nicolás Fernández Devicenzi
// 📅 Fecha: 2025
// 🎯 Objetivo: Crear iniciales con figuras geométricas, animación rebotante e interactividad

// 🔴 Variables para el movimiento de la elipse
float x, y; // Coordenadas de la elipse
float xSpeed = 4; // Velocidad en X
float ySpeed = 3; // Velocidad en Y
float diametro = 60; // Tamaño de la elipse

// 🎨 Variables para colores y efectos
color colorElipse = color(255, 0, 0); // Color inicial rojo
color colorFondo = color(20, 30, 50); // Color de fondo oscuro
int contadorClicks = 0; // Contador de clicks
boolean mostrarEfectos = false; // Para efectos especiales

// 📷 Variables para las imágenes
PImage fondo;
PImage imagen;

// 🌟 Variables para múltiples elipses
ArrayList<ElipseRebotante> elipses = new ArrayList<ElipseRebotante>();

// 🎨 Variables para las iniciales
float tiempo = 0; // Para animaciones de las iniciales

void setup() {
  size(1000, 700);
  
  // 🔹 Cargar imágenes (asegurate que estén en la carpeta del proyecto)
  try {
    fondo = loadImage("fondo.jpg");
    if (fondo != null) {
      fondo.resize(width, height);
    }
  } catch (Exception e) {
    println("No se pudo cargar fondo.jpg, usando color sólido");
  }
  
  try {
    imagen = loadImage("imagen.png");
  } catch (Exception e) {
    println("No se pudo cargar imagen.png");
  }

  // 🚀 Posición inicial de la elipse principal
  x = width / 2;
  y = height / 2;
  
  // 🎯 Crear elipses adicionales
  for (int i = 0; i < 3; i++) {
    elipses.add(new ElipseRebotante(random(50, width-50), random(50, height-50), 
                                   random(2, 5), random(2, 5), random(30, 80)));
  }
}

void draw() {
  // 🖼️ Dibujar el fondo
  if (fondo != null) {
    background(fondo);
  } else {
    background(colorFondo);
  }

  // 📷 Mostrar imagen adicional (logo en esquina superior derecha)
  if (imagen != null) {
    image(imagen, width - 120, 20, 100, 100);
  }

  // 🌟 Efectos de fondo animados
  drawBackgroundEffects();

  // 🔴 Dibujar la elipse principal que se mueve
  fill(colorElipse);
  noStroke();
  ellipse(x, y, diametro, diametro);
  
  // ✨ Efecto de brillo en la elipse principal
  if (mostrarEfectos) {
    fill(255, 255, 0, 100);
    ellipse(x, y, diametro + 20, diametro + 20);
  }

  // 🚀 Actualizar posición de la elipse principal
  x += xSpeed;
  y += ySpeed;

  // ↔️ Rebote contra bordes para la elipse principal
  if (x > width - diametro/2 || x < diametro/2) {
    xSpeed *= -1;
    // 🎵 Efecto visual al rebotar
    mostrarEfectos = true;
  }
  if (y > height - diametro/2 || y < diametro/2) {
    ySpeed *= -1;
    mostrarEfectos = true;
  }

  // 🎯 Actualizar y dibujar elipses adicionales
  for (ElipseRebotante elipse : elipses) {
    elipse.update();
    elipse.display();
  }

  // 🔤 Dibujar iniciales con animación
  drawInitials();
  
  // 📊 Mostrar información en pantalla
  drawInfo();
  
  // 🎨 Resetear efectos
  if (mostrarEfectos) {
    mostrarEfectos = false;
  }
  
  tiempo += 0.05; // Incrementar tiempo para animaciones
}

// ✍️ Función para dibujar las iniciales F.N.F.D.
void drawInitials() {
  pushMatrix();
  translate(50, height - 100);
  
  stroke(255, 255, 255);
  strokeWeight(6);
  noFill();
  
  // 🌟 Efecto de pulso en las iniciales
  float pulso = sin(tiempo * 2) * 0.1 + 1;
  
  // 🔤 Letra F
  pushMatrix();
  scale(pulso);
  line(0, 0, 0, 50); // Línea vertical
  line(0, 0, 25, 0); // Línea horizontal superior
  line(0, 25, 20, 25); // Línea horizontal media
  popMatrix();
  
  // 🔤 Punto después de F
  pushMatrix();
  translate(30, 0);
  scale(pulso);
  ellipse(5, 5, 8, 8);
  popMatrix();
  
  // 🔤 Letra N
  pushMatrix();
  translate(50, 0);
  scale(pulso);
  line(0, 0, 0, 50); // Línea vertical izquierda
  line(0, 0, 25, 50); // Línea diagonal
  line(25, 0, 25, 50); // Línea vertical derecha
  popMatrix();
  
  // 🔤 Punto después de N
  pushMatrix();
  translate(80, 0);
  scale(pulso);
  ellipse(5, 5, 8, 8);
  popMatrix();
  
  // 🔤 Letra F (segunda)
  pushMatrix();
  translate(100, 0);
  scale(pulso);
  line(0, 0, 0, 50); // Línea vertical
  line(0, 0, 25, 0); // Línea horizontal superior
  line(0, 25, 20, 25); // Línea horizontal media
  popMatrix();
  
  // 🔤 Punto después de F
  pushMatrix();
  translate(130, 0);
  scale(pulso);
  ellipse(5, 5, 8, 8);
  popMatrix();
  
  // 🔤 Letra D
  pushMatrix();
  translate(150, 0);
  scale(pulso);
  line(0, 0, 0, 50); // Línea vertical
  arc(12.5, 25, 25, 50, -PI/2, PI/2); // Semicírculo
  popMatrix();
  
  popMatrix();
}

// 🌟 Función para efectos de fondo
void drawBackgroundEffects() {
  // ✨ Partículas flotantes
  for (int i = 0; i < 20; i++) {
    float x = noise(i, tiempo) * width;
    float y = noise(i + 100, tiempo) * height;
    float alpha = sin(tiempo + i) * 100 + 155;
    
    fill(255, 255, 255, alpha);
    noStroke();
    ellipse(x, y, 3, 3);
  }
}

// 📊 Función para mostrar información
void drawInfo() {
  fill(255, 255, 255, 200);
  rect(10, 10, 300, 80);
  
  fill(0);
  textSize(14);
  text("🎨 Actividad 19 - Processing", 20, 30);
  text("👤 Franco Nicolás Fernández Devicenzi", 20, 50);
  text("🖱️ Clicks: " + contadorClicks, 20, 70);
}

// 🖱️ Interactividad: click para cambiar color y crear efectos
void mousePressed() {
  contadorClicks++;
  
  // 🎨 Cambiar color de la elipse principal
  colorElipse = color(random(255), random(255), random(255));
  
  // ✨ Crear nueva elipse en la posición del click
  elipses.add(new ElipseRebotante(mouseX, mouseY, random(-5, 5), random(-5, 5), random(20, 60)));
  
  // 🌟 Efecto visual
  mostrarEfectos = true;
  
  // 🎵 Cambiar velocidad de la elipse principal
  xSpeed = random(-6, 6);
  ySpeed = random(-6, 6);
  
  // 🎨 Cambiar color de fondo
  colorFondo = color(random(50), random(50), random(100));
}

// 🎯 Clase para elipses rebotantes adicionales
class ElipseRebotante {
  float x, y, xSpeed, ySpeed, diametro;
  color col;
  
  ElipseRebotante(float x, float y, float xSpeed, float ySpeed, float diametro) {
    this.x = x;
    this.y = y;
    this.xSpeed = xSpeed;
    this.ySpeed = ySpeed;
    this.diametro = diametro;
    this.col = color(random(255), random(255), random(255));
  }
  
  void update() {
    x += xSpeed;
    y += ySpeed;
    
    // Rebote contra bordes
    if (x > width - diametro/2 || x < diametro/2) {
      xSpeed *= -1;
    }
    if (y > height - diametro/2 || y < diametro/2) {
      ySpeed *= -1;
    }
  }
  
  void display() {
    fill(col);
    noStroke();
    ellipse(x, y, diametro, diametro);
    
    // Efecto de brillo
    fill(255, 255, 255, 50);
    ellipse(x, y, diametro + 10, diametro + 10);
  }
}

// ⌨️ Interactividad con teclado
void keyPressed() {
  if (key == 'r' || key == 'R') {
    // Resetear todo
    x = width / 2;
    y = height / 2;
    xSpeed = 4;
    ySpeed = 3;
    colorElipse = color(255, 0, 0);
    elipses.clear();
    for (int i = 0; i < 3; i++) {
      elipses.add(new ElipseRebotante(random(50, width-50), random(50, height-50), 
                                     random(2, 5), random(2, 5), random(30, 80)));
    }
    contadorClicks = 0;
  }
  
  if (key == 'c' || key == 'C') {
    // Cambiar color de todas las elipses
    colorElipse = color(random(255), random(255), random(255));
    for (ElipseRebotante elipse : elipses) {
      elipse.col = color(random(255), random(255), random(255));
    }
  }
  
  if (key == 's' || key == 'S') {
    // Guardar captura de pantalla
    save("captura_" + year() + month() + day() + "_" + hour() + minute() + second() + ".png");
    println("Captura guardada!");
  }
}
