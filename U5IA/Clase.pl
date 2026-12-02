:- use_module(library(clpfd)).

horarios(A, B, C, D) :-
    Profesores = [A, B, C, D],
    Profesores ins 1..3,
    A #\= B,
    A #\= C,
    B #\= D,
    C #\= D,
    labeling([], Profesores).

conexion(entrada, laboratorio).
conexion(entrada, almacen).
conexion(entrada, pasillo).
conexion(laboratorio, oficina).
conexion(almacen, oficina).
conexion(pasillo, oficina).

camino(X, X, [X]).
camino(X, Y, [X|Resto]) :-
    conexion(X, Z),
    camino(Z, Y, Resto).