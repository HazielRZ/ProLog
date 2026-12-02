

## 1. Aplanar una lista de listas anidadas

```prolog
% Caso base: lista vacía
aplanar([], []).

% Caso recursivo 1: la cabeza es una lista
aplanar([H|T], R) :-
    is_list(H), !,
    aplanar(H, H_plana),
    aplanar(T, T_plana),
    append(H_plana, T_plana, R).

% Caso recursivo 2: la cabeza es un elemento atómico
aplanar([H|T], [H|T_plana]) :-
    aplanar(T, T_plana).
```
**Consulta:**
```prolog
?- aplanar([1, [2, [3, 4], 5], [6]], R).
% R = [1, 2, 3, 4, 5, 6].

% Usando el predicado nativo de SWI-Prolog:
?- flatten([1, [2, [3, 4], 5], [6]], R).
% R = [1, 2, 3, 4, 5, 6].
```

---

## 2. Encontrar todas las permutaciones de una lista
Implementación de `permutacion/2` utilizando `select/3` para extraer elementos en cualquier posición.

```prolog
permutacion([], []).
permutacion(L, [X|P]) :-
    select(X, L, Resto),
    permutacion(Resto, P).
```
**Consulta:**
```prolog
?- findall(P, permutacion([a, b, c], P), Todas).
% Todas = [[a, b, c], [a, c, b], [b, a, c], [b, c, a], [c, a, b], [c, b, a]].
```

---

## 3. Generar subconjuntos de una lista
Implementación de `subconjunto/2` tomando decisiones binarias (incluir o excluir la cabeza de la lista).

```prolog
subconjunto([], []).
subconjunto([H|T], [H|Sub]) :-
    subconjunto(T, Sub).
subconjunto([_|T], Sub) :-
    subconjunto(T, Sub).
```
**Consulta:**
```prolog
?- findall(S, subconjunto([1, 2, 3], S), Subconjuntos).
% Subconjuntos = [[1, 2, 3], [1, 2], [1, 3], [1], [2, 3], [2], [3], []].
```

---

## 4. Encontrar todos los números en un rango que cumplen una condición
Uso de `between/3`, un predicado auxiliar `es_primo/1` y `findall/3`.

```prolog
% Determina si un número N es primo
es_primo(2) :- !.
es_primo(N) :-
    N > 2,
    N mod 2 =\= 0,
    \+ tiene_divisor(N, 3).

tiene_divisor(N, D) :-
    D * D =< N,
    (N mod D =:= 0 ; (D2 is D + 2, tiene_divisor(N, D2))).

% Encuentra primos en el rango [Min, Max]
primos_en_rango(Min, Max, Primos) :-
    findall(N, (between(Min, Max, N), es_primo(N)), Primos).
```
**Consulta:**
```prolog
?- primos_en_rango(1, 20, Primos).
% Primos = [2, 3, 5, 7, 11, 13, 17, 19].
```

---

## 5. Concatenar dos listas
Implementación clásica de `concatenar/3` (equivalente al predicado nativo `append/3`).

```prolog
concatenar([], L, L).
concatenar([H|T], L2, [H|R]) :-
    concatenar(T, L2, R).
```
**Consulta:**
```prolog
?- concatenar([1, 2], [3, 4], R).
% R = [1, 2, 3, 4].

% Usando el predicado nativo:
?- append([1, 2], [3, 4], R).
% R = [1, 2, 3, 4].
```

---

## 6. Encontrar elementos únicos en una lista
Uso de `findall/3` y `member/2` (o `nth1/3` para conservar el orden de primera aparición).

```prolog
% Conservando el orden de aparición usando nth1/3 y member/2
unicos(Lista, Unicos) :-
    findall(X, (
        nth1(Pos, Lista, X),
        \+ (nth1(PosAnterior, Lista, X), PosAnterior < Pos)
    ), Unicos).

% Alternativa directa con findall y member (usando sort para ordenar y deduplicar)
unicos_ordenados(Lista, Unicos) :-
    findall(X, member(X, Lista), Temp),
    sort(Temp, Unicos).
```
**Consulta:**
```prolog
?- unicos([1, 2, 2, 3, 3, 3, 4], R).
% R = [1, 2, 3, 4].
```

---

## 7. Calcular la potencia de un número
Predicado recursivo `potencia/3` combinado con `between/3` y `findall/3`.

```prolog
% Caso base: cualquier número elevado a 0 es 1
potencia(_, 0, 1) :- !.

% Caso recursivo: Base^Exp = Base * Base^(Exp-1)
potencia(Base, Exp, Resultado) :-
    Exp > 0,
    Exp1 is Exp - 1,
    potencia(Base, Exp1, Res1),
    Resultado is Base * Res1.

% Lista todas las potencias desde el exponente 0 hasta LimiteExp
lista_potencias(Base, LimiteExp, Lista) :-
    findall(P, (between(0, LimiteExp, E), potencia(Base, E, P)), Lista).
```
**Consulta:**
```prolog
?- lista_potencias(2, 5, R).
% R = [1, 2, 4, 8, 16, 32].
```

---

## 8. Alinear equipos en un torneo
Reutilización del predicado `permutacion/2` para obtener todos los órdenes de enfrentamiento posibles.

```prolog
% Reutiliza permutacion/2 definido en el ejercicio 2
alineaciones_torneo(Equipos, Alineaciones) :-
    findall(Alineacion, permutacion(Equipos, Alineacion), Alineaciones).
```
**Consulta:**
```prolog
?- alineaciones_torneo(['A', 'B', 'C'], R).
% R = [['A','B','C'], ['A','C','B'], ['B','A','C'], ['B','C','A'], ['C','A','B'], ['C','B','A']].
```

---

## 9. Resolver problemas de caminos
Búsqueda en profundidad (DFS) sobre un grafo dirigido, llevando un registro de nodos visitados para evitar ciclos infinitos.

```prolog
% Base de conocimiento del grafo
arco(a, b).
arco(b, c).
arco(c, d).
arco(a, d).

% Predicado principal para obtener todas las rutas
todas_las_rutas(Inicio, Fin, Rutas) :-
    findall(Ruta, camino(Inicio, Fin, [Inicio], Ruta), Rutas).

% Caso base: llegamos al destino
camino(Fin, Fin, Visitados, Ruta) :-
    reverse(Visitados, Ruta).

% Caso recursivo: avanzar a un nodo adyacente no visitado
camino(Actual, Fin, Visitados, Ruta) :-
    arco(Actual, Siguiente),
    \+ member(Siguiente, Visitados),
    camino(Siguiente, Fin, [Siguiente|Visitados], Ruta).
```
**Consulta:**
```prolog
?- todas_las_rutas(a, d, Rutas).
% Rutas = [[a, b, c, d], [a, d]].
```

---

## 10. Generar combinaciones con repetición
Generación recursiva de secuencias de longitud `N` tomando elementos con reemplazo mediante `member/2` y `findall/3`.

```prolog
% Caso base: secuencia de longitud 0 es la lista vacía
comb_repeticion(_, 0, []) :- !.

% Caso recursivo: elegir cualquier elemento (con repetición) y reducir N
comb_repeticion(Lista, N, [X|Resto]) :-
    N > 0,
    member(X, Lista),
    N1 is N - 1,
    comb_repeticion(Lista, N1, Resto).

% Recolectar todas las combinaciones en una lista
todas_comb_repeticion(Lista, N, Resultado) :-
    findall(C, comb_repeticion(Lista, N, C), Resultado).
```
**Consulta:**
```prolog
?- todas_comb_repeticion([a, b], 2, R).
% R = [[a, a], [a, b], [b, a], [b, b]].
```