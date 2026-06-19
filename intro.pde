void intro() {
  background(pinksnow);
  
  resetGame();
  
  image(gif[f], 50, 50, 400, 500); 
  println(frameCount);
  if (frameCount % 3 == 0) f = f + 1;
  if (f == numberofframes) f = 0;
  
  fill(white);
  textFont(box, 100);
  text("Tik", width/2, height/2 - 100);
  text("Tak", width/2, height/2);
  text("Toe", width/2, height/2 + 100);
  
  fill(downtobusiness);
  textFont(box, 30);
  text("green is player 1!", width/2, 580);
  fill(sweetiepink);
  text("pink is player 2!", width/2, 620);
  
  
}

void introclick(){
  if (mouseX > 0 && mouseX < 500 && mouseY > 0 && mouseY < 650) {
    mode = game;
  }
  
}
