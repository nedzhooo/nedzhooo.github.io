// Mercedes-Benz W211 AMG-inspired model, scaled for Bambu Lab X1C
// Overall envelope from source mesh scaled uniformly to 80%: approx. 240.1 x 98.7 x 63.0 mm.
// PART options: all, body, wheels, details
$fn=48;
PART="all";
module wheel(x,y,z){
  translate([x,y,z]) rotate([90,0,0]){
    color("black") cylinder(h=8,r=14.4,center=true);
    color("silver") cylinder(h=8.8,r=8.93,center=true);
    for(a=[0:72:359]) rotate([0,0,a]) linear_extrude(height=9,center=true)
      polygon([[0,0],[2,2.4],[1.6,8],[0,8.8],[-1.4,7.2],[-1.6,2.4]]);
    cylinder(h=9.2,r=2.48,center=true);
  }
}
module wheelset(){ for(x=[-73.6,73.6]) for(y=[-46.4,46.4]) wheel(x,y,16); }
module lower_body(){
  hull(){
    translate([-112,0,20.8]) scale([1,0.49,0.55]) sphere(r=20);
    translate([-72,0,21.6]) scale([1.7,0.57,0.60]) sphere(r=20);
    translate([36,0,21.6]) scale([2,0.58,0.63]) sphere(r=20);
    translate([104,0,20]) scale([1,0.49,0.56]) sphere(r=20);
  }
}
module cabin(){
  rotate([90,0,90]) linear_extrude(height=62.4,center=true,convexity=10)
    polygon(points=[[-74.4,34.4],[-65.6,46.4],[-40,65.6],[-24,68.8],[39.2,68],[56,57.6],[79.2,36],[68.8,34.4],[52,38.4],[38.4,53.6],[-22.4,55.2],[-38.4,49.6],[-56,35.2]]);
}
module glazing(){
  for(s=[-1,1]){
    translate([0,s*32,0]) rotate([90,0,0]) linear_extrude(height=1)
      polygon([[-57.6,42.4],[-37.6,60.8],[-22.4,63.2],[-22.4,57.6],[-36.8,53.6],[-48.8,41.6]]);
    translate([0,s*32,0]) rotate([90,0,0]) linear_extrude(height=1)
      polygon([[-17.6,57.6],[34.4,58.4],[49.6,44],[38.4,42.4],[-17.6,51.2]]);
  }
}
module body(){
  difference(){
    union(){
      lower_body(); cabin();
      hull(){translate([-114.4,0,14.4]) scale([1,.52,.22]) sphere(r=12.8); translate([-100,0,13.6]) scale([1,.6,.24]) sphere(r=12.8);}
      hull(){translate([111.2,0,14.4]) scale([1,.5,.23]) sphere(r=12.8); translate([96.8,0,13.6]) scale([1,.6,.24]) sphere(r=12.8);}
    }
    for(x=[-73.6,73.6]) translate([x,0,15.2]) rotate([90,0,0]) cylinder(h=120,r=16.4,center=true);
  }
}
module details(){
  translate([-116,0,28.8]) rotate([0,90,0]){
    cube([15.2,44.8,1.6],center=true);
    for(z=[-5.6:5.6:5.6]) translate([z,0,1.2]) cube([1,43.2,1],center=true);
  }
  for(s=[-1,1]) for(x=[-1,1]) translate([-111.2,s*31.2,29.6]) rotate([0,90,0]) scale([1,1.25,1]) sphere(r=5.68);
  for(s=[-1,1]) translate([-111.2,s*34.4,13.6]) rotate([0,90,0]) cylinder(h=1.6,r=3.2,center=true);
  for(s=[-1,1]) translate([112,s*32,30.4]) rotate([0,90,0]) scale([1,1.3,1]) sphere(r=6.4);
  for(s=[-1,1]){
    translate([0,s*45.6,23.2]) cube([164,1.44,1.6],center=true);
    for(x=[-33.6,30.4]) translate([x,s*45.6,31.2]) cube([1.44,1.28,14.4],center=true);
    for(x=[-41.6,33.6]) translate([x,s*46.4,38.4]) cube([10.4,1.6,1.6],center=true);
    translate([-41.6,s*49.6,48]) scale([1.2,.75,.65]) sphere(r=4);
  }
  for(s=[-1,1]) translate([-83.2,s*17.6,38.4]) cube([40,0.8,1],center=true);
  for(s=[-1,1]) for(y=[-28,-21.6,21.6,28]) translate([113.6,y,9.6]) rotate([0,90,0]) cylinder(h=8,r=2.56,center=true);
  for(s=[-1,1]) for(x=[-38.4,33.6]) translate([x,s*46.4,39.2]) cube([8.8,1.2,1.6],center=true);
}
module assembled(){ body(); glazing(); details(); wheelset(); }
if(PART=="body") body();
else if(PART=="wheels") wheelset();
else if(PART=="details") details();
else assembled();