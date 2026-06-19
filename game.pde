void game() {
  background(whitechocolatefill);
  
  fill(white);
  noStroke();
  rect(width/2, height/2, 450, 450, 50);
  stroke(silverspoon);
  strokeWeight(5);
  
  line(50, height/2 - 75, 450, height/2 - 75);
  line(50, height/2 + 75, 450, height/2 + 75);
  
  line(width/2 - 75, 125, width/2 - 75, 525);
  line(width/2 + 75, 125, width/2 + 75, 525);
  
  textFont(box, 100);

  for (int r = 0; r < 3; r++) {
    for (int c = 0; c < 3; c++) {

      
      if (board[r][c] == 'X') {
        fill(lightlysalted);
        text("X", c*150+100, r*150+175);
      }

      if (board[r][c] == 'O') {
        fill(cherrychiffon);
        text("O", c*150+100, r*150+175);
      }
    }
  }
  
  fill(reallyrichcocoa);
  textFont(box, 30);
  text(winner, width/2, 50);
  
   if (gameOver) {
     textFont(box, 30);
     text("r is to restart!", width/2, 600);
   }
}

void mousePressed() {

  if (gameOver) {
    return;
  }

  int col = (mouseX-25) / 150;
  int row = (mouseY-100) / 150;
  
  if (mouseX < 25 || mouseX > 475 || mouseY < 100 || mouseY > 550) {
  return;
  }

  if (board[row][col] == ' ') {

    if (player == 1) {
      board[row][col] = 'X';
      player = 2;
    } 
    else {
      board[row][col] = 'O';
      player = 1;
    }

    checkWinner();
  }
  
}


void checkWinner() {

  for (int r = 0; r < 3; r++) {
    if (board[r][0] != ' ' &&
        board[r][0] == board[r][1] &&
        board[r][1] == board[r][2]) {

      endGame(board[r][0]);
    }
  }


  for (int c = 0; c < 3; c++) {
    if (board[0][c] != ' ' &&
        board[0][c] == board[1][c] &&
        board[1][c] == board[2][c]) {

      endGame(board[0][c]);
    }
  }


  if (board[0][0] != ' ' &&
      board[0][0] == board[1][1] &&
      board[1][1] == board[2][2]) {

    endGame(board[0][0]);
  }

  if (board[0][2] != ' ' &&
      board[0][2] == board[1][1] &&
      board[1][1] == board[2][0]) {

    endGame(board[0][2]);
  }


  boolean full = true;

  for (int r = 0; r < 3; r++) {
    for (int c = 0; c < 3; c++) {

      if (board[r][c] == ' ') {
        full = false;
      }
    }
  }

  if (full && !gameOver) {
    gameOver = true;
    winner = "Draw!";
  }
}


void endGame(char winningPlayer) {

  gameOver = true;

  if (winningPlayer == 'X') {
    winner = "Player 1 Wins!";
  } else {
    winner = "Player 2 Wins!";
  }
}

void resetGame() {
  
  for (int r = 0; r < 3; r++) {
    for (int c = 0; c < 3; c++) {
      board[r][c] = ' ';
    }
  }
  
  player = 1;
  gameOver = false;
  winner = "";
}
  

void gameclick(){
  
  
}
