// Mercedes-Benz E-Class W211 AMG-inspired scale model
// Overall target length: 300 mm. Parametric OpenSCAD source.
// This is an original approximation from supplied multi-view renders, not OEM CAD.
$fn=48;
L=300; W=116; wheelR=18; wheelW=10;
PART="all"; // all, body, wheels, details
module ellipsoid(x,y,z, sx,sy,sz){ translate([x,y,z]) scale([sx,sy,sz]) sphere(r=1); }
module wheel(x,y,z){
  translate([x,y,z]) rotate([90,0,0]){
    color("black") cylinder(h=wheelW,r=wheelR,center=true);
    color("silver") cylinder(h=wheelW+0.8,r=wheelR*0.62,center=true);
    for(a=[0:72:359]) rotate([0,0,a])
      linear_extrude(height=wheelW+1,center=true)
        polygon([[0,0],[2.5,3],[2.0,10],[0,11],[-1.8,9],[-2,3]]);
    cylinder(h=wheelW+1.5,r=3.1,center=true);
  }
}
module wheelset(){ for(x=[-92,92]) for(y=[-58,58]) wheel(x,y,20); }
module lower_body(){
  hull(){
    translate([-140,0,26]) scale([1,0.49,0.55]) sphere(r=25);
    translate([-90,0,27]) scale([1.7,0.57,0.60]) sphere(r=25);
    translate([45,0,27]) scale([2.0,0.58,0.63]) sphere(r=25);
    translate([130,0,25]) scale([1.0,0.49,0.56]) sphere(r=25);
  }
}
module cabin(){
  rotate([90,0,90]) linear_extrude(height=78,center=true,convexity=10)
    polygon(points=[[-93,43],[-82,58],[-50,82],[-30,86],[49,85],[70,72],[99,45],[86,43],[65,48],[48,67],[-28,69],[-48,62],[-70,44]]);
}
module glass_panels(){
  for(s=[-1,1]){
    translate([0,s*40,0]) rotate([90,0,0]) linear_extrude(height=1.2)
      polygon(points=[[-72,53],[-47,76],[-28,79],[-28,72],[-46,67],[-61,52]]);
    translate([0,s*40,0]) rotate([90,0,0]) linear_extrude(height=1.2)
      polygon(points=[[-22,72],[43,73],[62,55],[48,53],[-22,64]]);
    translate([7,s*43,65]) cube([3,1.8,21],center=true);
  }
  hull(){ translate([-49,-0,70]) cube([2,76,2],center=true); translate([-74,0,51]) cube([2,80,2],center=true); }
  hull(){ translate([55,0,70]) cube([2,76,2],center=true); translate([82,0,49]) cube([2,78,2],center=true); }
}
module arches_cut(){ for(x=[-92,92]) translate([x,0,19]) rotate([90,0,0]) cylinder(h=150,r=20.5,center=true); }
module body(){
  difference(){
    union(){
      lower_body(); cabin();
      hull(){translate([-143,0,18]) scale([1,0.52,0.22]) sphere(r=16); translate([-125,0,17]) scale([1,0.6,0.24]) sphere(r=16);}
      hull(){translate([139,0,18]) scale([1,0.5,0.23]) sphere(r=16); translate([121,0,17]) scale([1,0.6,0.24]) sphere(r=16);}
    }
    arches_cut();
  }
}
module details(){
  translate([-145,0,36]) rotate([0,90,0]){
    cube([19,56,2],center=true);
    for(z=[-7:7:7]) translate([z,0,1.5]) cube([1.2,54,1.2],center=true);
    cube([1.5,56,2],center=true);
  }
  for(s=[-1,1]) for(x=[-1,1]) translate([-139,s*39,37]) rotate([0,90,0]) scale([1,1.25,1]) sphere(r=7.1);
  for(s=[-1,1]) translate([-139,s*43,17]) rotate([0,90,0]) cylinder(h=2,r=4,center=true);
  for(s=[-1,1]) translate([140,s*40,38]) rotate([0,90,0]) scale([1,1.3,1]) sphere(r=8);
  for(s=[-1,1]){
    translate([0,s*57,29]) cube([205,1.8,2],center=true);
    for(x=[-42,38]) translate([x,s*57,39]) cube([1.8,1.6,18],center=true);
    for(x=[-52,42]) translate([x,s*58,48]) cube([13,2,2],center=true);
    translate([-52,s*62,60]) scale([1.2,0.75,0.65]) sphere(r=5);
  }
  for(s=[-1,1]) translate([-104,s*22,48]) cube([50,1,1.2],center=true);
  for(s=[-1,1]) for(y=[-35,-27,27,35]) translate([142,y,12]) rotate([0,90,0]) cylinder(h=10,r=3.2,center=true);
  for(s=[-1,1]) for(x=[-48,42]) translate([x,s*58,49]) cube([11,1.5,2],center=true);
}
module all_model(){ color("#101c35") body(); color("#111820") glass_panels(); color("#aab0b5") details(); wheelset(); }
if(PART=="body") body();
else if(PART=="wheels") wheelset();
else if(PART=="details") details();
else all_model();