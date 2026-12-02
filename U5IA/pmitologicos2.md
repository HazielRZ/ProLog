
1. Tenemos el siguiente conocimiento directo:
   • Pedro padece gripe.
   • Pedro padece hepatitis
   • Juan padece hepatitis
   • María padece gripe
   • Carlos padece intoxicación
   • La fiebre es síntoma de gripe
   • El cansancio es síntoma de hepatitis
   • La diarrea es síntoma de intoxicación
   • El cansancio es síntoma de gripe
   • La aspirina suprime la fiebre
   • El Lomotil suprime la diarrea

Además podemos aportar el siguiente conocimiento inferido
• Un fármaco alivia una enfermedad si la enfermedad tiene un síntoma que
  sea suprimido por el fármaco.
• Una persona debería tomar un fármaco si padece una enfermedad que sea
  aliviada por el fármaco.

Construir un programa que refleje dicho conocimiento y permita resolver
las siguientes cuestiones:
1) ¿Podemos conocer qué dolencia tiene Pedro? ¿Y María?
2) ¿Quién padece gripe?
3) ¿Qué síntomas tiene Pedro?
4) ¿Quién padece diarrea?
5) ¿Y quién está cansado?
6) ¿Hay algún fármaco que alivie a Pedro?
7) ¿Hay algún síntoma que compartan Juan y María?

8. Tenemos el siguiente conocimiento directo:
   • Bertoldo y Bartolo son rufianes.
   • Romeo y Bertoldo, como su nombre indica, son nobles.
   • Bartolo es un plebeyo.
   • Gertrudis y Julieta son damas.
   • Julieta es hermosa.
También disponemos del siguiente conocimiento indirecto:
• Los plebeyos desean a cualquier dama, mientras que los nobles sólo a
  aquellas que son hermosas.
• Los rufianes, para satisfacer sus instintos, raptan a las personas a
  las que desean.

Construir un programa que refleje dicho conocimiento y permita resolver
las siguientes cuestiones:

1) ¿Qué noble es un rufián?
2) ¿Quién es susceptible de ser raptada por Romeo?
3) ¿Quién puede raptar a Julieta?
4) ¿Quién rapta a quién?
5) ¿A quién desea Bartolo?
6) ¿Y Romeo?
7) ¿Cuál hermosa dama es deseada por Bartolo?.

Generar los hechos en prolog que puedan contestar las preguntas

% padece(Persona, Enfermedad)
padece(pedro, gripe).
padece(pedro, hepatitis).
padece(juan, hepatitis).
padece(maria, gripe).
padece(carlos, intoxicacion).

% sintoma(Sintoma, Enfermedad)
sintoma(fiebre, gripe).
sintoma(cansancio, hepatitis).
sintoma(diarrea, intoxicacion).
sintoma(cansancio, gripe).

% suprime(Farmaco, Sintoma)
suprime(aspirina, fiebre).
suprime(lomotil, diarrea).

% Un fármaco alivia una enfermedad si la enfermedad tiene un síntoma suprimido por el fármaco
alivia(Farmaco, Enfermedad) :-
sintoma(Sintoma, Enfermedad),
suprime(Farmaco, Sintoma).

% Una persona debería tomar un fármaco si padece una enfermedad aliviada por el fármaco
debe_tomar(Persona, Farmaco) :-
padece(Persona, Enfermedad),
alivia(Farmaco, Enfermedad).

% Regla para conocer los síntomas que presenta una persona
tiene_sintoma(Persona, Sintoma) :-
padece(Persona, Enfermedad),
sintoma(Sintoma, Enfermedad).
------------------------------------
?- padece(pedro, Dolencia).
% Dolencia = gripe ;
% Dolencia = hepatitis.

?- padece(maria, Dolencia).
% Dolencia = gripe.

?- padece(Persona, gripe).
% Persona = pedro ;
% Persona = maria.

?- tiene_sintoma(pedro, Sintoma).
% Sintoma = fiebre ;
% Sintoma = cansancio ;
% Sintoma = cansancio. (Aparece dos veces porque lo causan gripe y hepatitis)

?- setof(S, tiene_sintoma(pedro, S), Sintomas).
% Sintomas = [cansancio, fiebre].

?- tiene_sintoma(Persona, diarrea).
% Persona = carlos.

?- tiene_sintoma(Persona, cansancio).
% Persona = pedro ;
% Persona = juan ;
% Persona = maria.

?- debe_tomar(pedro, Farmaco).
% Farmaco = aspirina.

?- tiene_sintoma(juan, Sintoma), tiene_sintoma(maria, Sintoma).
% Sintoma = cansancio.
-------------------------------------------------------------------------