/*
Author: qqsy
Date: 2026-03-08
Description: tiny_heart(t) draws a simple heart symbol in 1 period
Usage: polygon([for(draw=[0:360]) tiny_heart(draw)]);
Description: heart(t) draws more realistic heart symbol in 1 period
Usage: polygon([for(draw=[0:360]) heart(draw)]);
*/

 /* Küçük Kalp*/
function tiny_heart(t) = [sqrt(2)*pow(sin(t),3),2*cos(t)-pow(cos(t),3)-pow(cos(t),2)];

/* Daha Tutarlı Kalp */
function heart(t) = [16*pow( sin(t),3), 13*cos(t)-5*cos(2*t)-2*cos(3*t)-cos(4*t)];


/*
Author: qqsy
Date: 2026-03-09
Description: bezier() draws curves which may useful for rounded corners. You need at least three or at most four points
Usage: polygon([for(t=[0:0.1:1]) bezier(t,[[0,0],[10,10],[20,10],[30,0]])]);
Description: piriform() draws a water drop shape. Note: a=3b ratio makes most realistic drops
Usage: polygon(piriform(30,10));
*/

function bezier(t,p) = len(p)==3?[
(1-t)*((1-t)*p[0].x+t*p[1].x)+t*((1-t)*p[1].x+t*p[2].x),
 (1-t)*((1-t)*p[0].y+t*p[1].y)+t*((1-t)*p[1].y+t*p[2].y)
 ]:len(p)==4?[
 (1-t)*((1-t)*((1-t)*p[0].x+t*p[1].x)+t*((1-t)*p[1].x+t*p[2].x))+
     t*((1-t)*((1-t)*p[1].x+t*p[2].x)+t*((1-t)*p[2].x+t*p[3].x)),
 (1-t)*((1-t)*((1-t)*p[0].y+t*p[1].y)+t*((1-t)*p[1].y+t*p[2].y))+
     t*((1-t)*((1-t)*p[1].y+t*p[2].y)+t*((1-t)*p[2].y+t*p[3].y)) 
 ]:p ;

 function piriform(a=3,b=1) = [for(t=[0:360]) [a*(1+sin(t)),b*cos(t)*(1+sin(t))]];

