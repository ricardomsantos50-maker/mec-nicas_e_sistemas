var teclado_cima     = keyboard_check(ord("W"));
var teclado_baixo    = keyboard_check(ord("S"));
var teclado_direita  = keyboard_check(ord("D"));
var teclado_esquerda = keyboard_check(ord("A"));

var tecla = teclado_direita - teclado_esquerda != 0 || teclado_baixo - teclado_cima != 0

dir = point_direction(0,0,teclado_direita - teclado_esquerda,teclado_baixo - teclado_cima);

velh = lengthdir_x(velc * tecla,dir)
velv = lengthdir_y(velc * tecla,dir)

x += velh;
y += velv;