// Script para generar las imágenes de ejemplo
// Ejecutar este sketch para crear fondo.jpg e imagen.png

void setup() {
  size(1000, 700);
  
  // Crear fondo.jpg
  background(20, 30, 50);
  
  // Agregar gradiente
  for (int i = 0; i < height; i++) {
    float inter = map(i, 0, height, 0, 1);
    color c = lerpColor(color(20, 30, 50), color(40, 60, 80), inter);
    stroke(c);
    line(0, i, width, i);
  }
  
  // Agregar estrellas
  for (int i = 0; i < 100; i++) {
    float x = random(width);
    float y = random(height);
    float size = random(1, 3);
    
    fill(255, 255, 255, random(100, 255));
    noStroke();
    ellipse(x, y, size, size);
  }
  
  // Agregar formas geométricas
  fill(255, 255, 255, 30);
  noStroke();
  for (int i = 0; i < 20; i++) {
    float x = random(width);
    float y = random(height);
    float size = random(50, 150);
    
    if (random(1) < 0.5) {
      ellipse(x, y, size, size);
    } else {
      rect(x, y, size, size);
    }
  }
  
  save("fondo.jpg");
  println("fondo.jpg creado!");
  
  // Crear imagen.png (logo)
  background(0, 0, 0, 0); // Fondo transparente
  
  // Dibujar logo simple
  fill(255, 100, 100);
  noStroke();
  ellipse(50, 50, 80, 80);
  
  fill(255);
  textSize(20);
  textAlign(CENTER, CENTER);
  text("FNFD", 50, 50);
  
  // Agregar borde
  stroke(255, 255, 255);
  strokeWeight(3);
  noFill();
  rect(10, 10, 80, 80);
  
  save("imagen.png");
  println("imagen.png creado!");
  
  println("¡Imágenes generadas exitosamente!");
  exit();
}
