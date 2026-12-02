
**Problema 1: Diagnóstico Médico y Farmacológico**
---

```prolog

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
```
Consultas y Respuestas
1) ¿Podemos conocer qué dolencia tiene Pedro? ¿Y María?
```prolog
?- padece(pedro, Dolencia).
% Dolencia = gripe ;
% Dolencia = hepatitis.

?- padece(maria, Dolencia).
% Dolencia = gripe.
```
2) ¿Quién padece gripe?
```prolog
?- padece(Persona, gripe).
% Persona = pedro ;
% Persona = maria.
```
3) ¿Qué síntomas tiene Pedro?
```prolog
?- tiene_sintoma(pedro, Sintoma).
% Sintoma = fiebre ;
% Sintoma = cansancio ;
% Sintoma = cansancio. (Aparece dos veces porque lo causan gripe y hepatitis)

% Para obtenerlos sin repetir:
?- setof(S, tiene_sintoma(pedro, S), Sintomas).
% Sintomas = [cansancio, fiebre].
```
4) ¿Quién padece diarrea?
```prolog
?- tiene_sintoma(Persona, diarrea).
% Persona = carlos.
```
5) ¿Y quién está cansado?
```prolog
?- tiene_sintoma(Persona, cansancio).
% Persona = pedro ;
% Persona = juan ;
% Persona = maria.
```
6) ¿Hay algún fármaco que alivie a Pedro?
```prolog
?- debe_tomar(pedro, Farmaco).
% Farmaco = aspirina.
```
7) ¿Hay algún síntoma que compartan Juan y María?
```prolog
?- tiene_sintoma(juan, Sintoma), tiene_sintoma(maria, Sintoma).
% Sintoma = cansancio.
```
---

### **Problema 2: Nobles, Plebeyos, Damas y Rufianes**

```prolog

rufian(bertoldo).
rufian(bartolo).

noble(romeo).
noble(bertoldo).

plebeyo(bartolo).

dama(gertrudis).
dama(julieta).

hermosa(julieta).

% Los plebeyos desean a cualquier dama
desea(Quien, Dama) :-
    plebeyo(Quien),
    dama(Dama).

% Los nobles sólo desean a las damas que son hermosas
desea(Quien, Dama) :-
    noble(Quien),
    dama(Dama),
    hermosa(Dama).

% Los rufianes raptan a las personas a las que desean
rapta(Rufian, Persona) :-
    rufian(Rufian),
    desea(Rufian, Persona).
```
Consultas y Respuestas
1) ¿Qué noble es un rufián?
```prolog
?- noble(X), rufian(X).
% X = bertoldo.
```
2) ¿Quién es susceptible de ser raptada por Romeo?
```prolog
?- rapta(romeo, Quien).
% false. (Romeo desea a Julieta, pero no es un rufián, por lo que no rapta a nadie).
```
3) ¿Quién puede raptar a Julieta?
```prolog
?- rapta(Quien, julieta).
% Quien = bertoldo ;
% Quien = bartolo.
```
4) ¿Quién rapta a quién?
```prolog
?- rapta(Raptor, Victima).
% Raptor = bertoldo, Victima = julieta ;
% Raptor = bartolo,  Victima = gertrudis ;
% Raptor = bartolo,  Victima = julieta.
```
5) ¿A quién desea Bartolo?
```prolog
?- desea(bartolo, Quien).
% Quien = gertrudis ;
% Quien = julieta.
```
6) ¿Y Romeo?
```prolog
?- desea(romeo, Quien).
% Quien = julieta.
```
7) ¿Cuál hermosa dama es deseada por Bartolo?
```prolog
?- dama(Dama), hermosa(Dama), desea(bartolo, Dama).
% Dama = julieta.
```