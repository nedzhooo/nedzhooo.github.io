// W211 AMG-inspired STATIC COLLECTOR MODEL — 240 mm
// Designed as one printable fused mesh for Bambu Lab X1C (256x256x256 mm).
// Front is X-, rear is X+. Approximation from user-provided renders; not OEM CAD.
$fn=64;
module ell(x,y,z,sx,sy,sz){ translate([x,y,z]) scale([sx,sy,sz]) sphere(r=1); }
module main_shell(){
  hull(){ ell(-112,0,22,18,42,15); ell(-82,0,25,36,47,18); ell(-35,0,26,54,49,19); ell(45,0,26,58,49,19); ell(94,0,24,34,45,17); ell(112,0,22,15,39,14); }
}
module cabin(){
  hull(){ ell(-69,0,39,22,38,7); ell(-43,0,65,20,36,5); ell(36,0,65,20,36,5); ell(72,0,40,19,38,7); }
}
module wheel_arch_cuts(){ for(x=[-70,70]) translate([x,0,19]) rotate([90,0,0]) cylinder(h=130,r=18.5,center=true); }
module window_recesses(){
  for(s=[-1,1]){
    translate([0,s*43.2,0]) rotate([90,0,0]) linear_extrude(height=2.2,center=true) polygon([[-61,43],[-43,61],[-30,63],[-30,47],[-51,42]]);
    translate([0,s*43.2,0]) rotate([90,0,0]) linear_extrude(height=2.2,center=true) polygon([[-24,47],[-24,63],[31,63],[53,44],[38,42]]);
  }
}
module body(){
  difference(){
    union(){
      main_shell(); cabin();
      hull(){ell(-116,0,16,10,42,7); ell(-103,0,18,15,46,8);}
      hull(){ell(116,0,16,10,40,7); ell(103,0,18,15,45,8);}
      for(s=[-1,1]) translate([0,s*43,12]) cube([145,5,7],center=true);
    }
    wheel_arch_cuts(); window_recesses();
    translate([-88,0,39]) cube([0.8,66,0.8],center=true);
    translate([99,0,35]) cube([0.8,68,0.8],center=true);
    translate([-120,0,28]) cube([3,40,12],center=true);
    translate([-119,0,15]) cube([3,58,5],center=true);
    translate([119,0,28]) cube([2.5,34,12],center=true);
  }
}
module wheels(){
  for(x=[-70,70]) for(s=[-1,1]){
    y=s*47;
    translate([x,y,19]) rotate([90,0,0]){
      cylinder(h=13,r=16,center=true);
      translate([0,0,s*6.2]) cylinder(h=1.8,r=11.2,center=true);
      translate([0,0,s*7.2]) cylinder(h=1.8,r=3,center=true);
      for(a=[0:72:288]) rotate([0,0,a]) translate([0,5.9,s*7.1]) cube([2.5,10.5,1.8],center=true);
    }
    translate([x,s*40,19]) rotate([90,0,0]) cylinder(h=18,r=3.2,center=true);
  }
}
module exterior_details(){
  translate([-121,0,28]) rotate([0,90,0]){
    cube([15,44,1.8],center=true);
    for(z=[-5:5:5]) translate([z,0,1.5]) cube([1.3,42,1.3],center=true);
    cube([1.5,44,2],center=true);
  }
  for(s=[-1,1]) for(k=[0:1]) translate([-116,s*(k==0?31:18),31]) rotate([0,90,0]) scale([1,1.18,.72]) sphere(r=6.2);
  for(s=[-1,1]) translate([-116,s*34,14]) rotate([0,90,0]) cylinder(h=2,r=3.3,center=true);
  for(s=[-1,1]) translate([116,s*33,31]) rotate([0,90,0]) scale([1,1.3,.7]) sphere(r=7);
  for(s=[-1,1]){
    translate([0,s*47,25]) cube([155,1.5,1.8],center=true);
    for(x=[-33,28]) translate([x,s*47,35]) cube([1.2,1.2,19],center=true);
    for(x=[-37,34]){
      translate([x,s*47.7,42.5]) cube([9,2.4,2.2],center=true);
      translate([x,s*48.5,43]) cube([9,1.6,1.8],center=true);
    }
    hull(){ translate([-45,s*46.5,47]) sphere(r=2.2); translate([-45,s*49,52]) scale([1.2,.8,.7]) sphere(r=4.5); }
  }
  for(s=[-1,1]) for(y=[-31,-24,24,31]) translate([117,y,11]) rotate([0,90,0]) cylinder(h=7,r=2.4,center=true);
  for(s=[-1,1]) translate([-91,s*17,39]) cube([42,1.2,1],center=true);
}
module complete(){ union(){ body(); wheels(); exterior_details(); } }
scale([0.93,0.93,0.93]) complete();