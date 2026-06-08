JSONObject jsn;
JSONArray pkmn;
String jason;
String jason2;
PImage img;
PImage img2;

void setup() {
  size(500,500);
  jsn = loadJSONObject("PokeDex.JSON");
  pkmn = jsn.getJSONArray("pokemon");
  jason = pkmn.getJSONObject(24).getString("img");
  jason2 = pkmn.getJSONObject(150).getString("img");
  img = loadImage(jason);
  img2 = loadImage(jason2);
}

void draw() {
  background(#08D8FF);
  fill(#036A0E);
  strokeWeight(2);
  stroke(0,50,0);
  rect(-5,350,width+5,350);
  fill(#EAD002);
  noStroke();
  ellipse(width-50,50,125,125);
  
  pushMatrix();
  translate(350,275);
  image(img,0,0);
  popMatrix();
  
  pushMatrix();
  translate(200,150);
  scale(-1,1);
  image(img2,0,0);
  popMatrix();

  
}
