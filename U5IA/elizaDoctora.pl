:- discontiguous hombre/1.
:- discontiguous mujer/1.
:- discontiguous progenitor/2.
:- discontiguous pareja/2.

eliza :-
	writeln('================================================================='),
	writeln('Hola, mi nombre es Eliza Doctora, tu chatbot Medico y Familiar.'),
	writeln('Puedes consultar: sintomas, especialistas, medicamentos, diagnostico o arbol familiar.'),
	writeln('Por favor ingresa tu consulta (solo minusculas sin . al final):'),
	    write('  ______ _      _____ ______          '), nl,
        write(' |  ____| |    |_   _|___  /   /\\     '), nl,
        write(' | |__  | |      | |    / /   /  \\    '), nl,
        write(' |  __| | |      | |   / /   / /\\ \\   '), nl,
        write(' | |____| |____ _| |_ / /__ / ____ \\  '), nl,
        write(' |______|______|_____/_____/_/    \\_\\ '), nl,
        write('                .-------.                '), nl,
        write('                !_______!                '), nl,
        write('               (((`\\\\\\ )))               '), nl,
        write('              (((_o_u_o_)))              '), nl,
        write('              ((!       !)''              '), nl,
        write('                !_______!                '), nl,
        write('                  l   l                  '), nl,
	writeln('================================================================='),
	readln(Input),
	eliza(Input), !.

% Condiciones de salida
eliza(Input) :- Input == ['Adios'],
	writeln('Adios. Espero haberte ayudado con tu consulta medica o familiar.'), !.
eliza(Input) :- Input == ['Adios', '.'],
	writeln('Adios. Espero haberte ayudado con tu consulta medica o familiar.'), !.
eliza(Input) :- Input == [adios],
	writeln('Adios. Espero haberte ayudado con tu consulta medica o familiar.'), !.
eliza(Input) :- Input == [adios, '.'],
	writeln('Adios. Espero haberte ayudado con tu consulta medica o familiar.'), !.


eliza(Input) :-
	template(Stim, Resp, IndStim),
	match(Stim, Input),
	replace0(IndStim, Input, 0, Resp, R),
	writeln(R),
	readln(Input1),
	eliza(Input1), !.


% =========================================================================
% 1. BASE DE CONOCIMIENTOS DEL SISTEMA EXPERTO MEDICO
% =========================================================================

% --- Declaraciones de enfermedades ---
enfermedad(diabetes).
enfermedad(meniere).
% Enfermedades adicionales base:
enfermedad(gripe).
enfermedad(rubeola).
enfermedad(malaria).
enfermedad(hepatitis).
enfermedad(tuberculosis).
enfermedad(anemia).
enfermedad(depresion).

% --- Alias de nombres de enfermedades para lenguaje natural ---
normalizar_enfermedad(diabetes, diabetes) :- !.
normalizar_enfermedad(meniere, meniere) :- !.
normalizar_enfermedad(enfermedad_de_meniere, meniere) :- !.
normalizar_enfermedad(sindrome_de_meniere, meniere) :- !.
normalizar_enfermedad(rubeola, rubeola) :- !.
normalizar_enfermedad(tubercolosis, tuberculosis) :- !.
normalizar_enfermedad(E, E).

% --- Declaraciones de sintomas segun enfermedad: sintomade(Sintoma, Enfermedad) ---

% Sintomas de Diabetes:
sintomade(polidipsia, diabetes).          % sed excesiva
sintomade(sed_excesiva, diabetes).        % sed excesiva (termino comun)
sintomade(sed, diabetes).                 % sed constante
sintomade(orinar, diabetes).              % orina constante
sintomade(poliuria, diabetes).            % miccion frecuente
sintomade(miccion_frecuente, diabetes).   % ganas frecuentes de orinar
sintomade(polifagia, diabetes).           % hambre excesiva
sintomade(hambre_excesiva, diabetes).     % aumento del apetito
sintomade(fatiga, diabetes).              % fatiga extrema
sintomade(cansancio, diabetes).           % cansancio constante
sintomade(vision_borrosa, diabetes).      % vista borrosa
sintomade(perdida_peso, diabetes).        % perdida de peso inexplicable
sintomade(hormigueo, diabetes).           % neuropatia / hormigueo en manos o pies
sintomade(heridas_lentas, diabetes).      % llagas o heridas de lenta cicatrizacion

% Sintomas de la Enfermedad de Meniere:
sintomade(vertigo, meniere).              % episodios de vertigo rotatorio
sintomade(mareo, meniere).                % mareos intensos
sintomade(tinnitus, meniere).             % zumbido en el oido
sintomade(zumbido, meniere).              % acufenos / timbre en el oido
sintomade(hipoacusia, meniere).           % perdida de audicion fluctuante
sintomade(perdida_auditiva, meniere).     % disminucion auditiva
sintomade(sordera, meniere).              % perdida auditiva progresiva
sintomade(presion_oido, meniere).         % sensacion de plenitud o taponamiento aural
sintomade(oido_tapado, meniere).          % sensacion de oido lleno
sintomade(perdida_equilibrio, meniere).   % inestabilidad postural
sintomade(nauseas, meniere).              % nauseas asociadas al vertigo
sintomade(vomito, meniere).               % vomitos durante crisis vertiginosa

% Sintomas de la guia base:
sintomade(tos, gripe).
sintomade(cansancio, gripe).
sintomade(fiebre, gripe).
sintomade(dolorcabeza, gripe).
sintomade(nauseas, hepatitis).
sintomade(diarrea, hepatitis).
sintomade(ictericia, hepatitis).
sintomade(cansancio, anemia).
sintomade(apatia, anemia).
sintomade(nausea, anemia).
sintomade(tos, tuberculosis).
sintomade(cansancio, tuberculosis).
sintomade(fiebre, tuberculosis).
sintomade(escalofrios, tuberculosis).
sintomade(escalofrios, malaria).
sintomade(fiebre, malaria).
sintomade(diarrea, malaria).
sintomade(ictericia, malaria).
sintomade(fiebre, rubeola).
sintomade(jaqueca, rubeola).
sintomade(secrecion, rubeola).
sintomade(tristeza, depresion).
sintomade(deprimido, depresion).

% --- Declaraciones de medicamentos posibles: medicinade(Medicamento, Enfermedad) ---

% Medicamentos para Diabetes:
medicinade(metformina, diabetes).         % antidiabetico oral de primera linea (biguanida)
medicinade(insulina, diabetes).           % terapia hormonal sustitutiva
medicinade(glibenclamida, diabetes).      % sulfonilurea estimulante de insulina
medicinade(glimepirida, diabetes).        % sulfonilurea de segunda generacion
medicinade(sitagliptina, diabetes).       % inhibidor de DPP-4
medicinade(empagliflozina, diabetes).     % inhibidor de SGLT2
medicinade(semaglutida, diabetes).        % agonista del receptor GLP-1

% Medicamentos para la Enfermedad de Meniere:
medicinade(betahistina, meniere).         % vasodilatador laberintico para reducir el vertigo
medicinade(meclizina, meniere).           % antivertiginoso y antiemetico para crisis agudas
medicinade(diazepam, meniere).            % supresor vestibular para ataques severos
medicinade(prometazina, meniere).         % control de nauseas y vomitos
medicinade(hidroclorotiazida, meniere).   % diuretico para disminuir la presion endolinfatica
medicinade(diureticos, meniere).          % control de retencion de liquido en oido interno
medicinade(dexametasona, meniere).        % corticosteroide intratimpanico
medicinade(gentamicina, meniere).         % antibiotico intratimpanico para casos refractarios

% Medicamentos de la guia base :
medicinade(contrex, gripe).
medicinade(jarabe, gripe).
medicinade(pastillas, tuberculosis).
medicinade(vacuna, malaria).
medicinade(vacuna, rubeola).
medicinade(vitaminas, anemia).
medicinade(pastillas, hepatitis).
medicinade(ya_no_estes_triste, depresion).
medicinade(clonazepam, depresion).

% --- Declaraciones de especialistas recomendados: especialistade(Especialista, Enfermedad) ---

% Especialistas para Diabetes:
especialistade(endocrinologo, diabetes).
especialistade(nutricionista, diabetes).
especialistade(medico_internista, diabetes).
especialistade(oftalmologo, diabetes).
especialistade(nefrologo, diabetes).

% Especialistas para la Enfermedad de Meniere:
especialistade(otorrinolaringologo, meniere).
especialistade(otorrino, meniere).
especialistade(otoneurologo, meniere).
especialistade(audiologo, meniere).
especialistade(neurologo, meniere).

% Especialistas de la guia base (prolog.pdf):
especialistade(otorrino, gripe).
especialistade(nutricionista, anemia).
especialistade(endocrinologia, hepatitis).
especialistade(medicinageneral, rubeola).
especialistade(nutricionista, tuberculosis).
especialistade(medicinageneral, malaria).
especialistade(psiquiatra, depresion).


% =========================================================================
% 2. REGLAS DEL SISTEMA EXPERTO (SEGUN GUIA PROLOG.PDF)
% =========================================================================

% Buscar coincidencias de sintomas para una enfermedad E:
buscar([], _, 0) :- !.
buscar(X, E, 1) :- atom(X), sintomade(X, E), !.
buscar(X, E, 0) :- atom(X), \+ sintomade(X, E), !.
buscar([X|Xs], E, P) :-
	enfermedad(E),
	buscar(X, E, S1),
	buscar(Xs, E, S2),
	P is S1 + S2.

% Cantidad total de sintomas registrados para la enfermedad E:
cantSint(E, C) :-
	findall(X, sintomade(X, E), L),
	length(L, R),
	C is R.

% Porcentaje de probabilidad de la enfermedad E dada una lista de sintomas [X|Xs]:
diagnostico([X|Xs], E, K) :-
	enfermedad(E),
	buscar([X|Xs], E, P),
	cantSint(E, T),
	T > 0,
	K is P * 100 / T.

% Receta medica segun sintoma:
recetade(M, S) :-
	sintomade(S, Z),
	medicinade(M, Z).

% Especialista que atiende segun sintoma :
atiende_especialista(E, S) :-
	sintomade(S, Z),
	especialistade(E, Z).

atiendeespecialista(E, S) :-
	atiende_especialista(E, S).

% Especialista y medicina recomendados para una enfermedad E:
mereceta(Es, M, E) :-
	medicinade(M, E),
	sintomade(S, E),
	atiendeespecialista(Es, S).


% =========================================================================
% 2B. BASE DE CONOCIMIENTOS Y REGLAS DEL ARBOL FAMILIAR
% =========================================================================

% ------------------------------------------------------------------------------
% GENERACION CENTRAL (Haziel, hermanos y pareja)
% ------------------------------------------------------------------------------
hombre(haziel_ruiz_zuniga).
hombre(marco_antonio_ruiz_zuniga).
hombre(jose_miguel_ruiz_zuniga).
mujer(andrea_rodriguez_ochoa).

% ------------------------------------------------------------------------------
% PADRES DE HAZIEL (1a Generacion Ascendente)
% ------------------------------------------------------------------------------
hombre(juvenal_ruiz_maldonado).
mujer(beyruth_zuniga_santamaria).

pareja(juvenal_ruiz_maldonado, beyruth_zuniga_santamaria).

progenitor(juvenal_ruiz_maldonado, haziel_ruiz_zuniga).
progenitor(beyruth_zuniga_santamaria, haziel_ruiz_zuniga).

progenitor(juvenal_ruiz_maldonado, marco_antonio_ruiz_zuniga).
progenitor(beyruth_zuniga_santamaria, marco_antonio_ruiz_zuniga).

progenitor(juvenal_ruiz_maldonado, jose_miguel_ruiz_zuniga).
progenitor(beyruth_zuniga_santamaria, jose_miguel_ruiz_zuniga).

% ------------------------------------------------------------------------------
% RAMA 1: LINEA PATERNA-PATERNA (RUIZ - DUARTE - INFANTE - CARRANZA)
% ------------------------------------------------------------------------------

% --- Abuelos Paternos y Tios Abuelos (Hijos de Pedro Ruiz Duarte y Altagracia Infante) ---
hombre(juvenal_ruiz_infante).
mujer(ma_guadalupe_maldonado).
pareja(juvenal_ruiz_infante, ma_guadalupe_maldonado).

progenitor(juvenal_ruiz_infante, juvenal_ruiz_maldonado).
progenitor(ma_guadalupe_maldonado, juvenal_ruiz_maldonado).

mujer(petra_ruiz_infante).
mujer(clementina_ruiz_infante).
hombre(graciano_magana).
mujer(amalia_ruiz_infante).
hombre(severiano_camarillo).
mujer(carmen_ruiz_infante).
hombre(antonio_ruiz_infante).
mujer(rita_ruiz_infante).
hombre(guadalupe_mora).
mujer(virginia_ruiz_infante).
hombre(santos_mora).

pareja(graciano_magana, clementina_ruiz_infante).
pareja(severiano_camarillo, amalia_ruiz_infante).
pareja(guadalupe_mora, rita_ruiz_infante).
pareja(santos_mora, virginia_ruiz_infante).

% --- Bisabuelos Paternos (Rama Ruiz-Infante) ---
hombre(pedro_ruiz_duarte).
mujer(altagracia_infante).
pareja(pedro_ruiz_duarte, altagracia_infante).

progenitor(pedro_ruiz_duarte, petra_ruiz_infante).
progenitor(altagracia_infante, petra_ruiz_infante).
progenitor(pedro_ruiz_duarte, clementina_ruiz_infante).
progenitor(altagracia_infante, clementina_ruiz_infante).
progenitor(pedro_ruiz_duarte, amalia_ruiz_infante).
progenitor(altagracia_infante, amalia_ruiz_infante).
progenitor(pedro_ruiz_duarte, carmen_ruiz_infante).
progenitor(altagracia_infante, carmen_ruiz_infante).
progenitor(pedro_ruiz_duarte, antonio_ruiz_infante).
progenitor(altagracia_infante, antonio_ruiz_infante).
progenitor(pedro_ruiz_duarte, rita_ruiz_infante).
progenitor(altagracia_infante, rita_ruiz_infante).
progenitor(pedro_ruiz_duarte, virginia_ruiz_infante).
progenitor(altagracia_infante, virginia_ruiz_infante).
progenitor(pedro_ruiz_duarte, juvenal_ruiz_infante).
progenitor(altagracia_infante, juvenal_ruiz_infante).

% Hermanos de Pedro Ruiz Duarte (Hijos de Felix Ruiz Carranza y Gregoria Duarte)
mujer(maria_p_ruiz).
hombre(gonzalo_ruiz).
hombre(crispin_ruiz_duarte).
mujer(dolores_barajas).
hombre(luis_ruiz).
mujer(maria_maldonado_ruiz).

pareja(crispin_ruiz_duarte, dolores_barajas).
pareja(luis_ruiz, maria_maldonado_ruiz).

% --- Tatarabuelos Paternos (Felix Ruiz Carranza y Gregoria Duarte / Jose Maria Infante y Maria Micaela Gallardo) ---
hombre(felix_ruiz_carranza).
mujer(gregoria_duarte).
pareja(felix_ruiz_carranza, gregoria_duarte).

progenitor(felix_ruiz_carranza, maria_p_ruiz).
progenitor(gregoria_duarte, maria_p_ruiz).
progenitor(felix_ruiz_carranza, gonzalo_ruiz).
progenitor(gregoria_duarte, gonzalo_ruiz).
progenitor(felix_ruiz_carranza, crispin_ruiz_duarte).
progenitor(gregoria_duarte, crispin_ruiz_duarte).
progenitor(felix_ruiz_carranza, luis_ruiz).
progenitor(gregoria_duarte, luis_ruiz).
progenitor(felix_ruiz_carranza, pedro_ruiz_duarte).
progenitor(gregoria_duarte, pedro_ruiz_duarte).

hombre(jose_maria_infante).
mujer(maria_micaela_gallardo).
pareja(jose_maria_infante, maria_micaela_gallardo).

progenitor(jose_maria_infante, altagracia_infante).
progenitor(maria_micaela_gallardo, altagracia_infante).

% Hermanos de Felix Ruiz Carranza (Hijos de Clemente Ruiz y Dionica Carranza)
mujer(maria_cl_ruiz).
hombre(juan_bautista_ruiz_carranza).
mujer(maria_t_ruiz).
hombre(leonardo_villagomez_1).
mujer(victoria_zamores).
hombre(santiago_tavares).
hombre(victor_ruiz_carranza).
mujer(juana_guillen).
mujer(una_infanta_ruiz_carranza).
mujer(luisa_ruiz).
mujer(tomaza_ruiz_carranza).
hombre(jesus_duarte).
mujer(maria_l_ruiz_carranza).
hombre(leonardo_villagomez_2).

pareja(leonardo_villagomez_1, maria_t_ruiz).
pareja(santiago_tavares, victoria_zamores).
pareja(victor_ruiz_carranza, juana_guillen).
pareja(jesus_duarte, tomaza_ruiz_carranza).
pareja(leonardo_villagomez_2, maria_l_ruiz_carranza).

% --- Trastatarabuelos Paternos (Clemente Ruiz y Dionica Carranza / Antonio Duarte y Ma. Rosa Cerda) ---
hombre(clemente_ruiz).
mujer(dionica_carranza).
pareja(clemente_ruiz, dionica_carranza).

progenitor(clemente_ruiz, maria_cl_ruiz).
progenitor(dionica_carranza, maria_cl_ruiz).
progenitor(clemente_ruiz, juan_bautista_ruiz_carranza).
progenitor(dionica_carranza, juan_bautista_ruiz_carranza).
progenitor(clemente_ruiz, maria_t_ruiz).
progenitor(dionica_carranza, maria_t_ruiz).
progenitor(clemente_ruiz, victoria_zamores).
progenitor(dionica_carranza, victoria_zamores).
progenitor(clemente_ruiz, victor_ruiz_carranza).
progenitor(dionica_carranza, victor_ruiz_carranza).
progenitor(clemente_ruiz, una_infanta_ruiz_carranza).
progenitor(dionica_carranza, una_infanta_ruiz_carranza).
progenitor(clemente_ruiz, luisa_ruiz).
progenitor(dionica_carranza, luisa_ruiz).
progenitor(clemente_ruiz, tomaza_ruiz_carranza).
progenitor(dionica_carranza, tomaza_ruiz_carranza).
progenitor(clemente_ruiz, maria_l_ruiz_carranza).
progenitor(dionica_carranza, maria_l_ruiz_carranza).
progenitor(clemente_ruiz, felix_ruiz_carranza).
progenitor(dionica_carranza, felix_ruiz_carranza).

hombre(antonio_duarte).
mujer(ma_rosa_cerda).
pareja(antonio_duarte, ma_rosa_cerda).

progenitor(antonio_duarte, gregoria_duarte).
progenitor(ma_rosa_cerda, gregoria_duarte).

% ------------------------------------------------------------------------------
% RAMA 2: LINEA PATERNA-MATERNA (MALDONADO - CUEVAS)
% ------------------------------------------------------------------------------

% --- Bisabuelos y Tatarabuelos (Rama Maldonado-Cuevas) ---
hombre(eulogio_maldonado).
mujer(juana_cuevas).
pareja(eulogio_maldonado, juana_cuevas).

hombre(rosendo_maldonado).
mujer(rafaela_cuevas).
pareja(rosendo_maldonado, rafaela_cuevas).

progenitor(eulogio_maldonado, rafaela_cuevas).
progenitor(juana_cuevas, rafaela_cuevas).

% Hijos de Rosendo Maldonado y Rafaela Cuevas (Abuela paterna Ma. Guadalupe y sus hermanos)
hombre(jose_maldonado).
hombre(daniel_maldonado).
mujer(ana_maria_maldonado).
mujer(angelina_maldonado).
mujer(beatriz_maldonado).
mujer(dolores_maldonado).
hombre(enrique_maldonado).
hombre(francisco_maldonado).
mujer(maximiliana_maldonado).
hombre(roberto_maldonado).

progenitor(rosendo_maldonado, ma_guadalupe_maldonado).
progenitor(rafaela_cuevas, ma_guadalupe_maldonado).
progenitor(rosendo_maldonado, jose_maldonado).
progenitor(rafaela_cuevas, jose_maldonado).
progenitor(rosendo_maldonado, daniel_maldonado).
progenitor(rafaela_cuevas, daniel_maldonado).
progenitor(rosendo_maldonado, ana_maria_maldonado).
progenitor(rafaela_cuevas, ana_maria_maldonado).
progenitor(rosendo_maldonado, angelina_maldonado).
progenitor(rafaela_cuevas, angelina_maldonado).
progenitor(rosendo_maldonado, beatriz_maldonado).
progenitor(rafaela_cuevas, beatriz_maldonado).
progenitor(rosendo_maldonado, dolores_maldonado).
progenitor(rafaela_cuevas, dolores_maldonado).
progenitor(rosendo_maldonado, enrique_maldonado).
progenitor(rafaela_cuevas, enrique_maldonado).
progenitor(rosendo_maldonado, francisco_maldonado).
progenitor(rafaela_cuevas, francisco_maldonado).
progenitor(rosendo_maldonado, maximiliana_maldonado).
progenitor(rafaela_cuevas, maximiliana_maldonado).
progenitor(rosendo_maldonado, roberto_maldonado).
progenitor(rafaela_cuevas, roberto_maldonado).

% ------------------------------------------------------------------------------
% RAMA 3: LINEA MATERNA-PATERNA (ZUNIGA - ALBARRAN - ALFARO - PEREZ)
% ------------------------------------------------------------------------------

% --- Abuelos Maternos y Tios Maternos (Hijos de Tirso Zuniga Alfaro y Beyrut Santamaria) ---
hombre(tirso_zuniga_alfaro).
mujer(beyrut_santamaria_jimenez).
pareja(tirso_zuniga_alfaro, beyrut_santamaria_jimenez).

hombre(tirso_zuniga_santamaria).
hombre(odiseo_zuniga_santamaria).

progenitor(tirso_zuniga_alfaro, tirso_zuniga_santamaria).
progenitor(beyrut_santamaria_jimenez, tirso_zuniga_santamaria).
progenitor(tirso_zuniga_alfaro, odiseo_zuniga_santamaria).
progenitor(beyrut_santamaria_jimenez, odiseo_zuniga_santamaria).
progenitor(tirso_zuniga_alfaro, beyruth_zuniga_santamaria).
progenitor(beyrut_santamaria_jimenez, beyruth_zuniga_santamaria).

% --- Bisabuelos Maternos (Jose Zuniga Albarran y Juana Alfaro Perez) ---
hombre(jose_zuniga_albarran).
mujer(juana_alfaro_perez).
pareja(jose_zuniga_albarran, juana_alfaro_perez).

hombre(nestor_zuniga_alfaro).
hombre(heberto_zuniga_alfaro).
hombre(enrique_zuniga_alfaro).

progenitor(jose_zuniga_albarran, nestor_zuniga_alfaro).
progenitor(juana_alfaro_perez, nestor_zuniga_alfaro).
progenitor(jose_zuniga_albarran, heberto_zuniga_alfaro).
progenitor(juana_alfaro_perez, heberto_zuniga_alfaro).
progenitor(jose_zuniga_albarran, enrique_zuniga_alfaro).
progenitor(juana_alfaro_perez, enrique_zuniga_alfaro).
progenitor(jose_zuniga_albarran, tirso_zuniga_alfaro).
progenitor(juana_alfaro_perez, tirso_zuniga_alfaro).

% --- Tatarabuelos Maternos (Evaristo Zuniga y Bernardina Albarran / Miguel Alfaro y Engracia Perez) ---
hombre(evaristo_zuniga).
mujer(bernardina_albarran).
pareja(evaristo_zuniga, bernardina_albarran).

hombre(daniel_zuniga_albarran).
mujer(maria_zuniga_albarran).
mujer(maria_lacion_zuniga_albarran).
mujer(consuelo_zuniga_albarran).
mujer(francisca_zuniga_albarran).
hombre(isauro_hernandez).
pareja(isauro_hernandez, francisca_zuniga_albarran).

progenitor(evaristo_zuniga, daniel_zuniga_albarran).
progenitor(bernardina_albarran, daniel_zuniga_albarran).
progenitor(evaristo_zuniga, maria_zuniga_albarran).
progenitor(bernardina_albarran, maria_zuniga_albarran).
progenitor(evaristo_zuniga, maria_lacion_zuniga_albarran).
progenitor(bernardina_albarran, maria_lacion_zuniga_albarran).
progenitor(evaristo_zuniga, consuelo_zuniga_albarran).
progenitor(bernardina_albarran, consuelo_zuniga_albarran).
progenitor(evaristo_zuniga, francisca_zuniga_albarran).
progenitor(bernardina_albarran, francisca_zuniga_albarran).
progenitor(evaristo_zuniga, jose_zuniga_albarran).
progenitor(bernardina_albarran, jose_zuniga_albarran).

hombre(miguel_alfaro).
mujer(engracia_perez).
pareja(miguel_alfaro, engracia_perez).

progenitor(miguel_alfaro, juana_alfaro_perez).
progenitor(engracia_perez, juana_alfaro_perez).

% --- Trastatarabuelos Maternos (Alejandro Zuniga y Cleofas Hilario / Francisco Albarran e Ines Osorio) ---
hombre(alejandro_zuniga).
mujer(cleofas_hilario).
pareja(alejandro_zuniga, cleofas_hilario).

progenitor(alejandro_zuniga, evaristo_zuniga).
progenitor(cleofas_hilario, evaristo_zuniga).

hombre(francisco_albarran).
mujer(ines_osorio).
pareja(francisco_albarran, ines_osorio).

progenitor(francisco_albarran, bernardina_albarran).
progenitor(ines_osorio, bernardina_albarran).

% ------------------------------------------------------------------------------
% RAMA 4: LINEA MATERNA-MATERNA (SANTAMARIA - GUTIERREZ - JIMENEZ)
% ------------------------------------------------------------------------------

% --- Bisabuelos Maternos (Rogelio Santamaria Gutierrez y Maria Asuncion Jimenez) ---
hombre(rogelio_santamaria_gutierrez).
mujer(maria_asuncion_jimenez).
pareja(rogelio_santamaria_gutierrez, maria_asuncion_jimenez).

mujer(america_santamaria_jimenez).
hombre(jaime_iglesias).
hombre(rogelio_santamaria_jimenez).
pareja(jaime_iglesias, america_santamaria_jimenez).

progenitor(rogelio_santamaria_gutierrez, america_santamaria_jimenez).
progenitor(maria_asuncion_jimenez, america_santamaria_jimenez).
progenitor(rogelio_santamaria_gutierrez, beyrut_santamaria_jimenez).
progenitor(maria_asuncion_jimenez, beyrut_santamaria_jimenez).
progenitor(rogelio_santamaria_gutierrez, rogelio_santamaria_jimenez).
progenitor(maria_asuncion_jimenez, rogelio_santamaria_jimenez).

% --- Tatarabuelos Maternos (Moises Santamaria y Tomasa Gutierrez) ---
hombre(moises_santamaria).
mujer(tomasa_gutierrez).
pareja(moises_santamaria, tomasa_gutierrez).

hombre(homero_santamaria_gutierrez).
mujer(maria_de_lourdes_santamaria_gutierrez).
hombre(porfirio_santamaria_gutierrez).
mujer(maria_clotilde_santamaria_gutierrez).
hombre(federico_moctezuma).
pareja(federico_moctezuma, maria_clotilde_santamaria_gutierrez).

progenitor(moises_santamaria, rogelio_santamaria_gutierrez).
progenitor(tomasa_gutierrez, rogelio_santamaria_gutierrez).
progenitor(moises_santamaria, homero_santamaria_gutierrez).
progenitor(tomasa_gutierrez, homero_santamaria_gutierrez).
progenitor(moises_santamaria, maria_de_lourdes_santamaria_gutierrez).
progenitor(tomasa_gutierrez, maria_de_lourdes_santamaria_gutierrez).
progenitor(moises_santamaria, porfirio_santamaria_gutierrez).
progenitor(tomasa_gutierrez, porfirio_santamaria_gutierrez).
progenitor(moises_santamaria, maria_clotilde_santamaria_gutierrez).
progenitor(tomasa_gutierrez, maria_clotilde_santamaria_gutierrez).

% --- Trastatarabuelo Materno (Don Manuel Santamaria y sus hijos) ---
hombre(manuel_santamaria).

hombre(jose_juan_santamaria).
mujer(maria_clotilde_santamaria_1).
hombre(alejandro_santamaria).
mujer(ana_maria_cervantes).
hombre(porfirio_santamaria_1).
hombre(francisco_santamaria).
hombre(vicente_santamaria).
mujer(maria_jesus_rodriguez).
mujer(alquilina_santamaria).
mujer(clotilde_santamaria).
mujer(maria_de_la_luz_santamaria).

pareja(alejandro_santamaria, ana_maria_cervantes).
pareja(vicente_santamaria, maria_jesus_rodriguez).

progenitor(manuel_santamaria, jose_juan_santamaria).
progenitor(manuel_santamaria, maria_clotilde_santamaria_1).
progenitor(manuel_santamaria, alejandro_santamaria).
progenitor(manuel_santamaria, porfirio_santamaria_1).
progenitor(manuel_santamaria, moises_santamaria).
progenitor(manuel_santamaria, francisco_santamaria).
progenitor(manuel_santamaria, vicente_santamaria).
progenitor(manuel_santamaria, alquilina_santamaria).
progenitor(manuel_santamaria, clotilde_santamaria).
progenitor(manuel_santamaria, maria_de_la_luz_santamaria).

% ------------------------------------------------------------------------------
% REGLAS DE INFERENCIA LOGICA DEL ARBOL FAMILIAR
% ------------------------------------------------------------------------------

persona(X) :- hombre(X).
persona(X) :- mujer(X).

casados(X, Y) :- pareja(X, Y).
casados(X, Y) :- pareja(Y, X).

padre(P, H) :-
	progenitor(P, H),
	hombre(P).

madre(M, H) :-
	progenitor(M, H),
	mujer(M).

padres(P, M, H) :-
	padre(P, H),
	madre(M, H).

hijo(H, P) :-
	progenitor(P, H),
	hombre(H).

hija(H, P) :-
	progenitor(P, H),
	mujer(H).

abuelos(A, N) :-
	progenitor(A, P),
	progenitor(P, N).

abuelo(A, N) :-
	abuelos(A, N),
	hombre(A).

abuela(A, N) :-
	abuelos(A, N),
	mujer(A).

nieto(N, A) :-
	abuelos(A, N),
	hombre(N).

nieta(N, A) :-
	abuelos(A, N),
	mujer(N).

bisabuelos(B, N) :-
	progenitor(B, A),
	abuelos(A, N).

bisabuelo(B, N) :-
	bisabuelos(B, N),
	hombre(B).

bisabuela(B, N) :-
	bisabuelos(B, N),
	mujer(B).

tatarabuelos(T, N) :-
	progenitor(T, B),
	bisabuelos(B, N).

tatarabuelo(T, N) :-
	tatarabuelos(T, N),
	hombre(T).

tatarabuela(T, N) :-
	tatarabuelos(T, N),
	mujer(T).

trastatarabuelos(Tr, N) :-
	progenitor(Tr, T),
	tatarabuelos(T, N).

trastatarabuelo(Tr, N) :-
	trastatarabuelos(Tr, N),
	hombre(Tr).

trastatarabuela(Tr, N) :-
	trastatarabuelos(Tr, N),
	mujer(Tr).

ancestro(A, D) :-
	progenitor(A, D).
ancestro(A, D) :-
	progenitor(A, X),
	ancestro(X, D).

descendiente(D, A) :-
	ancestro(A, D).

hermanos(X, Y) :-
	padre(P, X),
	padre(P, Y),
	X \= Y.

hermanos(X, Y) :-
	madre(M, X),
	madre(M, Y),
	\+ (padre(P, X), padre(P, Y)),
	X \= Y.

hermano(X, Y) :-
	hermanos(X, Y),
	hombre(X).

hermana(X, Y) :-
	hermanos(X, Y),
	mujer(X).

tio_consanguineo(T, S) :-
	progenitor(P, S),
	hermanos(T, P).

tio_politico(T, S) :-
	progenitor(P, S),
	hermanos(H, P),
	casados(T, H).

tios(T, S) :-
	tio_consanguineo(T, S) ; tio_politico(T, S).

tio(T, S) :-
	tios(T, S),
	hombre(T).

tia(T, S) :-
	tios(T, S),
	mujer(T).

tios_abuelos(T, S) :-
	abuelos(A, S),
	hermanos(T, A).

tio_abuelo(T, S) :-
	tios_abuelos(T, S),
	hombre(T).

tia_abuela(T, S) :-
	tios_abuelos(T, S),
	mujer(T).

sobrinos(S, T) :-
	tios(T, S).

sobrino(S, T) :-
	tios(T, S),
	hombre(S).

sobrina(S, T) :-
	tios(T, S),
	mujer(S).

primos(X, Y) :-
	progenitor(P1, X),
	progenitor(P2, Y),
	hermanos(P1, P2).

primo(X, Y) :-
	primos(X, Y),
	hombre(X).

prima(X, Y) :-
	primos(X, Y),
	mujer(X).

% --- Alias cortos no ambiguos de personas en el arbol familiar ---
normalizar_persona(haziel, haziel_ruiz_zuniga) :- !.
normalizar_persona(marco, marco_antonio_ruiz_zuniga) :- !.
normalizar_persona(marco_antonio, marco_antonio_ruiz_zuniga) :- !.
normalizar_persona(jose_miguel, jose_miguel_ruiz_zuniga) :- !.
normalizar_persona(andrea, andrea_rodriguez_ochoa) :- !.
normalizar_persona(beyruth, beyruth_zuniga_santamaria) :- !.
normalizar_persona(beyrut, beyrut_santamaria_jimenez) :- !.
normalizar_persona(odiseo, odiseo_zuniga_santamaria) :- !.
normalizar_persona(pedro, pedro_ruiz_duarte) :- !.
normalizar_persona(altagracia, altagracia_infante) :- !.
normalizar_persona(felix, felix_ruiz_carranza) :- !.
normalizar_persona(gregoria, gregoria_duarte) :- !.
normalizar_persona(clemente, clemente_ruiz) :- !.
normalizar_persona(dionica, dionica_carranza) :- !.
normalizar_persona(rosendo, rosendo_maldonado) :- !.
normalizar_persona(rafaela, rafaela_cuevas) :- !.
normalizar_persona(eulogio, eulogio_maldonado) :- !.
normalizar_persona(evaristo, evaristo_zuniga) :- !.
normalizar_persona(bernardina, bernardina_albarran) :- !.
normalizar_persona(moises, moises_santamaria) :- !.
normalizar_persona(tomasa, tomasa_gutierrez) :- !.
normalizar_persona(manuel, manuel_santamaria) :- !.
normalizar_persona(P, P).

% --- Mapeo de relaciones familiares en lenguaje natural: X es Relacion de P ---
relacion_familiar(padre, X, P) :- padre(X, P).
relacion_familiar(papa, X, P) :- padre(X, P).
relacion_familiar(madre, X, P) :- madre(X, P).
relacion_familiar(mama, X, P) :- madre(X, P).
relacion_familiar(padres, X, P) :- progenitor(X, P).
relacion_familiar(papas, X, P) :- progenitor(X, P).
relacion_familiar(progenitor, X, P) :- progenitor(X, P).
relacion_familiar(progenitores, X, P) :- progenitor(X, P).
relacion_familiar(hijo, X, P) :- hijo(X, P).
relacion_familiar(hija, X, P) :- hija(X, P).
relacion_familiar(hijas, X, P) :- hija(X, P).
relacion_familiar(hijos, X, P) :- progenitor(P, X).
relacion_familiar(abuelo, X, P) :- abuelo(X, P).
relacion_familiar(abuela, X, P) :- abuela(X, P).
relacion_familiar(abuelas, X, P) :- abuela(X, P).
relacion_familiar(abuelos, X, P) :- abuelos(X, P).
relacion_familiar(nieto, X, P) :- nieto(X, P).
relacion_familiar(nieta, X, P) :- nieta(X, P).
relacion_familiar(nietas, X, P) :- nieta(X, P).
relacion_familiar(nietos, X, P) :- abuelos(P, X).
relacion_familiar(bisabuelo, X, P) :- bisabuelo(X, P).
relacion_familiar(bisabuela, X, P) :- bisabuela(X, P).
relacion_familiar(bisabuelas, X, P) :- bisabuela(X, P).
relacion_familiar(bisabuelos, X, P) :- bisabuelos(X, P).
relacion_familiar(tatarabuelo, X, P) :- tatarabuelo(X, P).
relacion_familiar(tatarabuela, X, P) :- tatarabuela(X, P).
relacion_familiar(tatarabuelas, X, P) :- tatarabuela(X, P).
relacion_familiar(tatarabuelos, X, P) :- tatarabuelos(X, P).
relacion_familiar(trastatarabuelo, X, P) :- trastatarabuelo(X, P).
relacion_familiar(trastatarabuela, X, P) :- trastatarabuela(X, P).
relacion_familiar(trastatarabuelas, X, P) :- trastatarabuela(X, P).
relacion_familiar(trastatarabuelos, X, P) :- trastatarabuelos(X, P).
relacion_familiar(ancestro, X, P) :- ancestro(X, P).
relacion_familiar(ancestros, X, P) :- ancestro(X, P).
relacion_familiar(antepasado, X, P) :- ancestro(X, P).
relacion_familiar(antepasados, X, P) :- ancestro(X, P).
relacion_familiar(descendiente, X, P) :- descendiente(X, P).
relacion_familiar(descendientes, X, P) :- descendiente(X, P).
relacion_familiar(hermano, X, P) :- hermano(X, P).
relacion_familiar(hermana, X, P) :- hermana(X, P).
relacion_familiar(hermanas, X, P) :- hermana(X, P).
relacion_familiar(hermanos, X, P) :- hermanos(X, P).
relacion_familiar(tio, X, P) :- tio(X, P).
relacion_familiar(tia, X, P) :- tia(X, P).
relacion_familiar(tias, X, P) :- tia(X, P).
relacion_familiar(tios, X, P) :- tios(X, P).
relacion_familiar(tio_consanguineo, X, P) :- tio_consanguineo(X, P).
relacion_familiar(tios_consanguineos, X, P) :- tio_consanguineo(X, P).
relacion_familiar(tio_politico, X, P) :- tio_politico(X, P).
relacion_familiar(tios_politicos, X, P) :- tio_politico(X, P).
relacion_familiar(tio_abuelo, X, P) :- tio_abuelo(X, P).
relacion_familiar(tia_abuela, X, P) :- tia_abuela(X, P).
relacion_familiar(tias_abuelas, X, P) :- tia_abuela(X, P).
relacion_familiar(tios_abuelos, X, P) :- tios_abuelos(X, P).
relacion_familiar(sobrino, X, P) :- sobrino(X, P).
relacion_familiar(sobrina, X, P) :- sobrina(X, P).
relacion_familiar(sobrinas, X, P) :- sobrina(X, P).
relacion_familiar(sobrinos, X, P) :- sobrinos(X, P).
relacion_familiar(primo, X, P) :- primo(X, P).
relacion_familiar(prima, X, P) :- prima(X, P).
relacion_familiar(primas, X, P) :- prima(X, P).
relacion_familiar(primos, X, P) :- primos(X, P).
relacion_familiar(pareja, X, P) :- casados(X, P).
relacion_familiar(conyuge, X, P) :- casados(X, P).
relacion_familiar(casados, X, P) :- casados(X, P).
relacion_familiar(esposos, X, P) :- casados(X, P).
relacion_familiar(esposo, X, P) :- casados(X, P), hombre(X).
relacion_familiar(esposa, X, P) :- casados(X, P), mujer(X).

relacion_valida(Rel) :-
	member(Rel, [
		padre, papa, madre, mama, padres, papas, progenitor, progenitores,
		hijo, hija, hijas, hijos,
		abuelo, abuela, abuelas, abuelos,
		nieto, nieta, nietas, nietos,
		bisabuelo, bisabuela, bisabuelas, bisabuelos,
		tatarabuelo, tatarabuela, tatarabuelas, tatarabuelos,
		trastatarabuelo, trastatarabuela, trastatarabuelas, trastatarabuelos,
		ancestro, ancestros, antepasado, antepasados,
		descendiente, descendientes,
		hermano, hermana, hermanas, hermanos,
		tio, tia, tias, tios,
		tio_consanguineo, tios_consanguineos,
		tio_politico, tios_politicos,
		tio_abuelo, tia_abuela, tias_abuelas, tios_abuelos,
		sobrino, sobrina, sobrinas, sobrinos,
		primo, prima, primas, primos,
		pareja, conyuge, casados, esposos, esposo, esposa
	]).

% --- Identificacion de parentesco especifico de X respecto a Y ---
parentesco_especifico(X, Y, padre) :- padre(X, Y).
parentesco_especifico(X, Y, madre) :- madre(X, Y).
parentesco_especifico(X, Y, hijo) :- hijo(X, Y).
parentesco_especifico(X, Y, hija) :- hija(X, Y).
parentesco_especifico(X, Y, esposo) :- casados(X, Y), hombre(X).
parentesco_especifico(X, Y, esposa) :- casados(X, Y), mujer(X).
parentesco_especifico(X, Y, hermano) :- hermano(X, Y).
parentesco_especifico(X, Y, hermana) :- hermana(X, Y).
parentesco_especifico(X, Y, abuelo) :- abuelo(X, Y).
parentesco_especifico(X, Y, abuela) :- abuela(X, Y).
parentesco_especifico(X, Y, nieto) :- nieto(X, Y).
parentesco_especifico(X, Y, nieta) :- nieta(X, Y).
parentesco_especifico(X, Y, bisabuelo) :- bisabuelo(X, Y).
parentesco_especifico(X, Y, bisabuela) :- bisabuela(X, Y).
parentesco_especifico(X, Y, tatarabuelo) :- tatarabuelo(X, Y).
parentesco_especifico(X, Y, tatarabuela) :- tatarabuela(X, Y).
parentesco_especifico(X, Y, trastatarabuelo) :- trastatarabuelo(X, Y).
parentesco_especifico(X, Y, trastatarabuela) :- trastatarabuela(X, Y).
parentesco_especifico(X, Y, tio) :- tio(X, Y).
parentesco_especifico(X, Y, tia) :- tia(X, Y).
parentesco_especifico(X, Y, tio_abuelo) :- tio_abuelo(X, Y).
parentesco_especifico(X, Y, tia_abuela) :- tia_abuela(X, Y).
parentesco_especifico(X, Y, sobrino) :- sobrino(X, Y).
parentesco_especifico(X, Y, sobrina) :- sobrina(X, Y).
parentesco_especifico(X, Y, primo) :- primo(X, Y).
parentesco_especifico(X, Y, prima) :- prima(X, Y).


% =========================================================================
% 3. TEMPLATES CONVERSACIONALES DE ELIZA (MEDICOS + GENERALES)
% =========================================================================

% --- Saludos y presentacion ---
template([hola, mi, nombre, es, s(_), '.'], ['Hola', 0, 'como', estas, tu, '?', 'En', que, puedo, ayudarte, hoy, '?'], [4]).
template([buendia, mi, nombre, es, s(_), '.'], ['Buen', dia, 0, 'como', estas, tu, '?'], [4]).
template([hola, ',', mi, nombre, es, s(_), '.'], ['Hola', 0, 'como', estas, tu, '?'], [5]).
template([buendia, ',', mi, nombre, es, s(_), '.'], ['Buendia', 'como', estas, tu, 0, '?'], [5]).
template([hola, mi, nombre, es, s(_)], ['Hola', 0, 'como', estas, tu, '?', 'En', que, puedo, ayudarte, '?'], [4]).
template([hola, _], ['Hola', 'como', estas, tu, '?', 'Preguntame', sobre, tus, dolencias,  '.'], []).
template([hola], ['Hola', 'como', estas, tu, '?', 'Preguntame', sobre, diabetes, o, enfermedades, '.'], []).
template([buendia, _], ['Buendia', 'Como', estas, tu, '?'], []).
template([buendia], ['Buendia', 'Como', estas, tu, '?'], []).
template([como, estas, tu, '?'], [yo, estoy, bien, ',', gracias, por, preguntar, '.'], []).
template([como, estas], [yo, estoy, bien, ',', lista, para, orientarte, sobre, sintomas, y, enfermedades,  '.'], []).

% --- Consultas combinadas (Especialista + Medicamento, Consulta 5 de la guia) ---
template([si, _, tiene, enfermedad, de, la, s(_), que, especialista, lo, atiende, y, que, medicina, le, recetan], [flagMereceta], [6]).
template([si, _, tiene, enfermedad, de, s(_), que, especialista, lo, atiende, y, que, medicina, le, recetan], [flagMereceta], [5]).
template([si, _, tiene, la, enfermedad, de, s(_), que, especialista, lo, atiende, y, que, medicina, le, recetan], [flagMereceta], [6]).
template([si, _, tiene, s(_), que, especialista, lo, atiende, y, que, medicina, le, recetan], [flagMereceta], [3]).
template([que, especialista, y, que, medicina, me, recetan, para, la, enfermedad, de, s(_)], [flagMereceta], [11]).
template([que, especialista, y, que, medicina, me, recetan, para, la, s(_)], [flagMereceta], [9]).
template([que, especialista, y, que, medicina, me, recetan, para, s(_)], [flagMereceta], [8]).
template([tratamiento, completo, para, la, enfermedad, de, s(_)], [flagMereceta], [6]).
template([tratamiento, completo, para, la, s(_)], [flagMereceta], [4]).
template([tratamiento, completo, para, s(_)], [flagMereceta], [3]).

% --- Consultas de Sintomas de una Enfermedad ---
template([cuales, son, los, sintomas, de, la, enfermedad, de, s(_)], [flagSintomas], [8]).
template([cuales, son, los, sintomas, del, sindrome, de, s(_)], [flagSintomas], [7]).
template([cuales, son, los, sintomas, de, la, s(_)], [flagSintomas], [6]).
template([cuales, son, los, sintomas, del, s(_)], [flagSintomas], [5]).
template([cuales, son, los, sintomas, de, s(_)], [flagSintomas], [5]).
template([que, sintomas, tiene, la, enfermedad, de, s(_)], [flagSintomas], [6]).
template([que, sintomas, tiene, la, s(_)], [flagSintomas], [4]).
template([que, sintomas, tiene, el, s(_)], [flagSintomas], [4]).
template([que, sintomas, tiene, s(_)], [flagSintomas], [3]).
template([que, sintomas, presenta, la, enfermedad, de, s(_)], [flagSintomas], [6]).
template([que, sintomas, presenta, la, s(_)], [flagSintomas], [4]).
template([que, sintomas, presenta, s(_)], [flagSintomas], [3]).
template([dime, los, sintomas, de, la, enfermedad, de, s(_)], [flagSintomas], [7]).
template([dime, los, sintomas, de, la, s(_)], [flagSintomas], [5]).
template([dime, los, sintomas, de, s(_)], [flagSintomas], [4]).
template([sintomas, de, la, enfermedad, de, s(_)], [flagSintomas], [5]).
template([sintomas, de, la, s(_)], [flagSintomas], [3]).
template([sintomas, de, s(_)], [flagSintomas], [2]).

% --- Consultas de Especialistas Recomendados ---
template([si, _, tiene, la, enfermedad, de, s(_), que, especialista, lo, atiende], [flagEspecialista], [6]).
template([si, _, tiene, enfermedad, de, s(_), que, especialista, lo, atiende], [flagEspecialista], [5]).
template([si, _, tiene, s(_), que, especialista, lo, atiende], [flagEspecialista], [3]).
template([que, especialista, atiende, la, enfermedad, de, s(_)], [flagEspecialista], [6]).
template([que, especialista, atiende, la, s(_)], [flagEspecialista], [4]).
template([que, especialista, atiende, el, s(_)], [flagEspecialista], [4]).
template([que, especialista, atiende, s(_)], [flagEspecialista], [3]).
template([que, especialista, trata, la, enfermedad, de, s(_)], [flagEspecialista], [6]).
template([que, especialista, trata, la, s(_)], [flagEspecialista], [4]).
template([que, especialista, trata, s(_)], [flagEspecialista], [3]).
template([que, especialistas, recomiendas, para, la, enfermedad, de, s(_)], [flagEspecialista], [7]).
template([que, especialistas, recomiendas, para, la, s(_)], [flagEspecialista], [5]).
template([que, especialistas, recomiendas, para, s(_)], [flagEspecialista], [4]).
template([que, medico, atiende, la, enfermedad, de, s(_)], [flagEspecialista], [6]).
template([que, medico, atiende, la, s(_)], [flagEspecialista], [4]).
template([que, medico, atiende, s(_)], [flagEspecialista], [3]).
template([a, que, especialista, debo, ir, por, s(_)], [flagEspecialista], [6]).
template([a, que, especialista, voy, si, tengo, s(_)], [flagEspecialista], [6]).
template([especialista, para, la, enfermedad, de, s(_)], [flagEspecialista], [5]).
template([especialista, para, la, s(_)], [flagEspecialista], [3]).
template([especialista, para, s(_)], [flagEspecialista], [2]).
template([especialistas, de, s(_)], [flagEspecialista], [2]).

% --- Consultas de Medicamentos por Enfermedad  ---
template([si, tengo, la, enfermedad, de, s(_), que, medicamento, debo, tomar], [flagMedicina], [5]).
template([si, tengo, enfermedad, de, la, s(_), que, medicamento, debo, tomar], [flagMedicina], [5]).
template([si, tengo, enfermedad, de, s(_), que, medicamento, debo, tomar], [flagMedicina], [4]).
template([si, tengo, la, s(_), que, medicamento, debo, tomar], [flagMedicina], [3]).
template([si, tengo, s(_), que, medicamento, debo, tomar], [flagMedicina], [2]).
template([que, medicamento, debo, tomar, para, la, enfermedad, de, s(_)], [flagMedicina], [8]).
template([que, medicamento, debo, tomar, para, la, s(_)], [flagMedicina], [6]).
template([que, medicamento, debo, tomar, para, s(_)], [flagMedicina], [5]).
template([que, medicamentos, se, usan, para, la, enfermedad, de, s(_)], [flagMedicina], [8]).
template([que, medicamentos, se, usan, para, la, s(_)], [flagMedicina], [6]).
template([que, medicamentos, se, usan, para, s(_)], [flagMedicina], [5]).
template([que, medicamentos, hay, para, la, enfermedad, de, s(_)], [flagMedicina], [7]).
template([que, medicamentos, hay, para, la, s(_)], [flagMedicina], [5]).
template([que, medicamentos, hay, para, s(_)], [flagMedicina], [4]).
template([que, medicina, debo, tomar, para, la, enfermedad, de, s(_)], [flagMedicina], [8]).
template([que, medicina, debo, tomar, para, la, s(_)], [flagMedicina], [6]).
template([que, medicina, debo, tomar, para, s(_)], [flagMedicina], [5]).
template([que, medicamentos, recomiendas, para, la, enfermedad, de, s(_)], [flagMedicina], [7]).
template([que, medicamentos, recomiendas, para, la, s(_)], [flagMedicina], [5]).
template([que, medicamentos, recomiendas, para, s(_)], [flagMedicina], [4]).
template([medicamentos, para, la, enfermedad, de, s(_)], [flagMedicina], [5]).
template([medicamentos, para, la, s(_)], [flagMedicina], [3]).
template([medicamentos, para, s(_)], [flagMedicina], [2]).
template([medicina, para, s(_)], [flagMedicina], [2]).

% --- Consultas de Receta Medica por Sintoma ---
template([si, tengo, sintoma, de, s(_), que, medicina, debo, tomar], [flagReceta], [4]).
template([si, tengo, el, sintoma, de, s(_), que, medicina, debo, tomar], [flagReceta], [5]).
template([si, tengo, sintoma, de, s(_), que, medicamento, debo, tomar], [flagReceta], [4]).
template([que, medicina, debo, tomar, si, tengo, s(_)], [flagReceta], [6]).
template([que, me, recetan, para, el, sintoma, s(_)], [flagReceta], [6]).
template([que, me, recetan, para, s(_)], [flagReceta], [4]).
template([receta, para, el, sintoma, s(_)], [flagReceta], [4]).
template([receta, para, s(_)], [flagReceta], [2]).

% --- Consultas de Diagnostico por Sintomas del Paciente ---
template([tengo, los, sintomas, s(_), ',', s(_), y, s(_)], [flagDiagnostico3], [3, 5, 7]).
template([tengo, los, sintomas, s(_), s(_), y, s(_)], [flagDiagnostico3], [3, 4, 6]).
template([tengo, s(_), ',', s(_), y, s(_)], [flagDiagnostico3], [1, 3, 5]).
template([tengo, s(_), s(_), y, s(_)], [flagDiagnostico3], [1, 2, 4]).
template([presento, s(_), ',', s(_), y, s(_)], [flagDiagnostico3], [1, 3, 5]).
template([presento, s(_), s(_), y, s(_)], [flagDiagnostico3], [1, 2, 4]).
template([siento, s(_), ',', s(_), y, s(_)], [flagDiagnostico3], [1, 3, 5]).
template([siento, s(_), s(_), y, s(_)], [flagDiagnostico3], [1, 2, 4]).

template([tengo, los, sintomas, s(_), y, s(_)], [flagDiagnostico2], [3, 5]).
template([tengo, s(_), y, s(_)], [flagDiagnostico2], [1, 3]).
template([presento, s(_), y, s(_)], [flagDiagnostico2], [1, 3]).
template([siento, s(_), y, s(_)], [flagDiagnostico2], [1, 3]).
template([padezco, s(_), y, s(_)], [flagDiagnostico2], [1, 3]).

template([tengo, la, enfermedad, de, s(_)], [flagMereceta], [4]).
template([tengo, enfermedad, de, s(_)], [flagMereceta], [3]).
template([tengo, el, sintoma, de, s(_)], [flagDiagnostico1], [4]).
template([tengo, sintoma, de, s(_)], [flagDiagnostico1], [3]).
template([tengo, s(_)], [flagDiagnostico1], [1]).
template([siento, s(_)], [flagDiagnostico1], [1]).
template([presento, s(_)], [flagDiagnostico1], [1]).
template([padezco, de, la, enfermedad, de, s(_)], [flagMereceta], [5]).
template([padezco, de, s(_)], [flagDiagnostico1], [2]).
template([padezco, s(_)], [flagDiagnostico1], [1]).
template([que, enfermedad, produce, s(_)], [flagDiagnostico1], [3]).
template([a, que, enfermedad, pertenece, el, sintoma, s(_)], [flagDiagnostico1], [6]).
template([a, que, enfermedad, pertenece, s(_)], [flagDiagnostico1], [4]).

% --- Verificar si un sintoma pertenece a una enfermedad especifica ---
template([es, s(_), un, sintoma, de, la, enfermedad, de, s(_)], [flagVerificarSintoma], [1, 8]).
template([es, s(_), un, sintoma, de, la, s(_)], [flagVerificarSintoma], [1, 6]).
template([es, s(_), un, sintoma, de, s(_)], [flagVerificarSintoma], [1, 5]).
template([el, sintoma, s(_), es, de, s(_)], [flagVerificarSintoma], [2, 5]).

% --- Informacion general de una enfermedad ---
template([que, es, la, enfermedad, de, s(_)], [flagInfoEnfermedad], [5]).
template([que, es, la, s(_)], [flagInfoEnfermedad], [3]).
template([que, es, el, s(_)], [flagInfoEnfermedad], [3]).
template([hablame, de, la, enfermedad, de, s(_)], [flagInfoEnfermedad], [5]).
template([hablame, de, la, s(_)], [flagInfoEnfermedad], [3]).
template([hablame, de, s(_)], [flagInfoEnfermedad], [2]).
template([informacion, de, la, enfermedad, de, s(_)], [flagInfoEnfermedad], [5]).
template([informacion, de, s(_)], [flagInfoEnfermedad], [2]).


% =========================================================================
% 3B. TEMPLATES CONVERSACIONALES DEL ARBOL FAMILIAR
% =========================================================================

% --- Informacion familiar especifica (prefijos largos antes de [arbol, familiar]) ---
template([arbol, familiar, de, s(_)], [flagInfoFamiliar], [3]).
template([datos, familiares, de, s(_)], [flagInfoFamiliar], [3]).
template([familia, de, s(_)], [flagInfoFamiliar], [2]).

% --- Informacion y ayuda del arbol familiar ---
template([arbol, familiar], [flagListaFamilia], []).
template([mostrar, arbol, familiar], [flagListaFamilia], []).
template([integrantes, de, la, familia], [flagListaFamilia], []).
template([quienes, estan, en, el, arbol, familiar], [flagListaFamilia], []).
template([lista, de, familiares], [flagListaFamilia], []).
template([ayuda, familiar], [flagListaFamilia], []).
template([consultas, familiares], [flagListaFamilia], []).

% --- Descubrir parentesco entre dos personas ---
template([que, parentesco, tienen, s(_), y, s(_)], [flagParentesco], [3, 5]).
template([que, parentesco, hay, entre, s(_), y, s(_)], [flagParentesco], [4, 6]).
template([cual, es, el, parentesco, entre, s(_), y, s(_)], [flagParentesco], [5, 7]).
template([parentesco, entre, s(_), y, s(_)], [flagParentesco], [2, 4]).
template([que, relacion, tienen, s(_), y, s(_)], [flagParentesco], [3, 5]).
template([como, se, relaciona, s(_), con, s(_)], [flagParentesco], [3, 5]).
template([que, es, s(_), de, s(_)], [flagParentesco], [2, 4]).

% --- Verificacion si/no con relaciones compuestas de 2 palabras ---
template([es, s(_), el, tio, abuelo, de, s(_)], [flagVerificarFamiliarFijo, tio_abuelo], [1, 6]).
template([es, s(_), la, tia, abuela, de, s(_)], [flagVerificarFamiliarFijo, tia_abuela], [1, 6]).
template([es, s(_), tio, abuelo, de, s(_)], [flagVerificarFamiliarFijo, tio_abuelo], [1, 5]).
template([es, s(_), tia, abuela, de, s(_)], [flagVerificarFamiliarFijo, tia_abuela], [1, 5]).
template([es, s(_), tio, politico, de, s(_)], [flagVerificarFamiliarFijo, tio_politico], [1, 5]).
template([es, s(_), tio, consanguineo, de, s(_)], [flagVerificarFamiliarFijo, tio_consanguineo], [1, 5]).
template([estan, casados, s(_), y, s(_)], [flagVerificarFamiliarFijo, pareja], [2, 4]).
template([estan, s(_), y, s(_), casados], [flagVerificarFamiliarFijo, pareja], [1, 3]).

% --- Verificacion si/no general ---
template([es, s(_), el, s(_), de, s(_)], [flagVerificarFamiliar], [1, 3, 5]).
template([es, s(_), la, s(_), de, s(_)], [flagVerificarFamiliar], [1, 3, 5]).
template([es, s(_), un, s(_), de, s(_)], [flagVerificarFamiliar], [1, 3, 5]).
template([es, s(_), una, s(_), de, s(_)], [flagVerificarFamiliar], [1, 3, 5]).
template([es, s(_), s(_), de, s(_)], [flagVerificarFamiliar], [1, 2, 4]).
template([son, s(_), y, s(_), s(_)], [flagVerificarFamiliar], [1, 4, 3]).

% --- Consultas de familiares con relaciones compuestas de 2 palabras ---
template([quien, es, el, tio, abuelo, de, s(_)], [flagFamiliarFijo, tio_abuelo], [6]).
template([quien, es, la, tia, abuela, de, s(_)], [flagFamiliarFijo, tia_abuela], [6]).
template([quienes, son, los, tios, abuelos, de, s(_)], [flagFamiliarFijo, tios_abuelos], [6]).
template([quienes, son, las, tias, abuelas, de, s(_)], [flagFamiliarFijo, tia_abuela], [6]).
template([quienes, son, los, tios, politicos, de, s(_)], [flagFamiliarFijo, tio_politico], [6]).
template([quienes, son, los, tios, consanguineos, de, s(_)], [flagFamiliarFijo, tio_consanguineo], [6]).
template([dime, los, tios, abuelos, de, s(_)], [flagFamiliarFijo, tios_abuelos], [5]).
template([dime, las, tias, abuelas, de, s(_)], [flagFamiliarFijo, tia_abuela], [5]).
template([tios, abuelos, de, s(_)], [flagFamiliarFijo, tios_abuelos], [3]).
template([tias, abuelas, de, s(_)], [flagFamiliarFijo, tia_abuela], [3]).

% --- Consultas de familiares por relacion ---
template([quien, es, el, s(_), de, s(_)], [flagFamiliar], [3, 5]).
template([quien, es, la, s(_), de, s(_)], [flagFamiliar], [3, 5]).
template([quienes, son, los, s(_), de, s(_)], [flagFamiliar], [3, 5]).
template([quienes, son, las, s(_), de, s(_)], [flagFamiliar], [3, 5]).
template([cuales, son, los, s(_), de, s(_)], [flagFamiliar], [3, 5]).
template([cuales, son, las, s(_), de, s(_)], [flagFamiliar], [3, 5]).
template([dime, el, s(_), de, s(_)], [flagFamiliar], [2, 4]).
template([dime, la, s(_), de, s(_)], [flagFamiliar], [2, 4]).
template([dime, los, s(_), de, s(_)], [flagFamiliar], [2, 4]).
template([dime, las, s(_), de, s(_)], [flagFamiliar], [2, 4]).
template([con, quien, esta, casado, s(_)], [flagFamiliarFijo, pareja], [4]).
template([con, quien, esta, casada, s(_)], [flagFamiliarFijo, pareja], [4]).

% Formas cortas directas (relacion fija)
template([padre, de, s(_)], [flagFamiliar], [0, 2]).
template([madre, de, s(_)], [flagFamiliar], [0, 2]).
template([padres, de, s(_)], [flagFamiliar], [0, 2]).
template([hijos, de, s(_)], [flagFamiliar], [0, 2]).
template([hermanos, de, s(_)], [flagFamiliar], [0, 2]).
template([hermano, de, s(_)], [flagFamiliar], [0, 2]).
template([hermana, de, s(_)], [flagFamiliar], [0, 2]).
template([abuelos, de, s(_)], [flagFamiliar], [0, 2]).
template([abuelo, de, s(_)], [flagFamiliar], [0, 2]).
template([abuela, de, s(_)], [flagFamiliar], [0, 2]).
template([bisabuelos, de, s(_)], [flagFamiliar], [0, 2]).
template([tatarabuelos, de, s(_)], [flagFamiliar], [0, 2]).
template([trastatarabuelos, de, s(_)], [flagFamiliar], [0, 2]).
template([ancestros, de, s(_)], [flagFamiliar], [0, 2]).
template([descendientes, de, s(_)], [flagFamiliar], [0, 2]).
template([tios, de, s(_)], [flagFamiliar], [0, 2]).
template([tio, de, s(_)], [flagFamiliar], [0, 2]).
template([tia, de, s(_)], [flagFamiliar], [0, 2]).
template([primos, de, s(_)], [flagFamiliar], [0, 2]).
template([sobrinos, de, s(_)], [flagFamiliar], [0, 2]).
template([nietos, de, s(_)], [flagFamiliar], [0, 2]).
template([pareja, de, s(_)], [flagFamiliar], [0, 2]).
template([esposo, de, s(_)], [flagFamiliar], [0, 2]).
template([esposa, de, s(_)], [flagFamiliar], [0, 2]).

% --- Resumen general de una persona (al final de los templates de "quien es ...") ---
template([quien, es, s(_)], [flagInfoFamiliar], [2]).


template([yo, s(_), yo, soy, s(_), '.'], [por, que, 0, eres, 1, '?'], [1, 4]).
template([yo, s(_), tu, '.'], [why, do, you, 0, me, '?'], [1]).
template([yo, soy, s(_), '.'], [porque, eres, tu, 0, '?'], [2]).

% Pregunta algo que le gusta a Eliza
template([te, gustan, las, s(_), _], [flagLike], [3]).
template([te, gustan, los, s(_), _], [flagLike], [3]).

% Pregunta algo que hace Eliza
template([tu, eres, s(_), _], [flagDo], [2]).

% Pregunta algo que es Eliza
template([que, eres, tu, s(_)], [flagIs], [2]).
template([eres, s(_), '?'], [flagIs], [2]).

template([yo, pienso, que, _], [bueno, esa, es, tu, opinion], []).
template([porque, _], [esa, no, es, una, buena, razon, '.'], []).
template([i, have, s(_), with, s(_), '.'], ['You', have, to, deal, with, your, 0, and, your, 1, in, a, mature, way, '.'], [2, 4]).
template([i, s(_), _], [i, can, recommend, you, a, book, about, that, issue], []).
template([please, s(_), _], ['No', i, can, not, help, ',', i, am, just, a, machine], []).
template([tell, me, a, s(_), _], ['No', i, can, not, ',', i, am, bad, at, that], []).

% Template por defecto
template(_, ['Por', favor, explica, un, poco, mas, tu, consulta, '(puedes', preguntar, por, sintomas, ',', especialistas, ',', medicamentos, de, diabetes, o, meniere, ',', o, sobre, el, arbol, familiar, ').'], []).


% =========================================================================
% 4. RESPUESTAS DE FLAGS DEL SISTEMA EXPERTO Y DE ELIZA
% =========================================================================

% --- Flag: Sintomas de una enfermedad ---
elizaSintomas(EnfRaw, R) :-
	normalizar_enfermedad(EnfRaw, Enf),
	enfermedad(Enf),
	findall(S, sintomade(S, Enf), ListaSintomas),
	ListaSintomas \= [], !,
	append(['Los', sintomas, registrados, de, Enf, son, ':'], ListaSintomas, R).
elizaSintomas(EnfRaw, R) :-
	R = ['Lo', siento, ',', no, tengo, sintomas, registrados, para, EnfRaw, '.', 'Consulta', por, diabetes, o, meniere, '.'].

% --- Flag: Especialistas recomendados (acepta enfermedad o sintoma) ---
elizaEspecialista(TermRaw, R) :-
	normalizar_enfermedad(TermRaw, Enf),
	enfermedad(Enf),
	findall(Esp, especialistade(Esp, Enf), ListaRaw),
	sort(ListaRaw, ListaEsp),
	ListaEsp \= [], !,
	append(['Los', especialistas, recomendados, para, tratar, Enf, son, ':'], ListaEsp, R).
elizaEspecialista(Sintoma, R) :-
	findall(Esp, atiende_especialista(Esp, Sintoma), ListaRaw),
	sort(ListaRaw, ListaEsp),
	ListaEsp \= [], !,
	append(['Para', el, sintoma, Sintoma, se, recomienda, acudir, con, ':'], ListaEsp, R).
elizaEspecialista(TermRaw, R) :-
	R = ['No', encontre, especialistas, asociados, a, TermRaw, '.', 'Intenta', con, diabetes, ',', meniere, o, un, sintoma, especifico, '.'].

% --- Flag: Medicamentos posibles para una enfermedad (o sintoma) ---
elizaMedicina(TermRaw, R) :-
	normalizar_enfermedad(TermRaw, Enf),
	enfermedad(Enf),
	findall(Med, medicinade(Med, Enf), ListaRaw),
	sort(ListaRaw, ListaMed),
	ListaMed \= [], !,
	append(['Los', medicamentos, posibles, para, Enf, son, ':'], ListaMed, R).
elizaMedicina(Sintoma, R) :-
	findall(Med, recetade(Med, Sintoma), ListaRaw),
	sort(ListaRaw, ListaMed),
	ListaMed \= [], !,
	append(['Para', el, sintoma, Sintoma, los, medicamentos, posibles, son, ':'], ListaMed, R).
elizaMedicina(TermRaw, R) :-
	R = ['No', encontre, medicamentos, registrados, para, TermRaw, '.', 'Intenta', consultar, por, diabetes, o, meniere, '.'].

% --- Flag: Receta medica segun sintoma ---
elizaReceta(Sintoma, R) :-
	findall(Med, recetade(Med, Sintoma), ListaRaw),
	sort(ListaRaw, ListaMed),
	ListaMed \= [],
	findall(Enf, sintomade(Sintoma, Enf), EnfRaw),
	sort(EnfRaw, ListaEnf), !,
	append(['El', sintoma, Sintoma, se, asocia, con], ListaEnf, Parte1),
	append(Parte1, ['y', los, medicamentos, posibles, son, ':'], Parte2),
	append(Parte2, ListaMed, R).
elizaReceta(Topic, R) :-
	normalizar_enfermedad(Topic, Enf),
	enfermedad(Enf), !,
	elizaMedicina(Enf, R).
elizaReceta(Sintoma, R) :-
	R = ['No', tengo, el, sintoma, Sintoma, en, mi, base, de, conocimientos, '.'].

% --- Flag: Consulta combinada ---
elizaMereceta(TermRaw, R) :-
	normalizar_enfermedad(TermRaw, Enf),
	enfermedad(Enf),
	findall(Es, especialistade(Es, Enf), EspRaw),
	sort(EspRaw, ListaEsp),
	findall(M, medicinade(M, Enf), MedRaw),
	sort(MedRaw, ListaMed), !,
	append(['Para', Enf, '-> Especialistas recomendados:'], ListaEsp, P1),
	append(P1, ['| Medicamentos posibles:'], P2),
	append(P2, ListaMed, R).
elizaMereceta(TermRaw, R) :-
	R = ['No', tengo, informacion, combinada, de, especialista, y, receta, para, TermRaw, '.'].

% --- Flag: Diagnostico con 1 sintoma (o nombre de enfermedad) ---
elizaDiagnostico1(Sintoma, R) :-
	findall(Enf, sintomade(Sintoma, Enf), EnfRaw),
	sort(EnfRaw, ListaEnf),
	ListaEnf \= [],
	findall(Esp, atiende_especialista(Esp, Sintoma), EspRaw),
	sort(EspRaw, ListaEsp),
	findall(Med, recetade(Med, Sintoma), MedRaw),
	sort(MedRaw, ListaMed), !,
	append(['El', sintoma, Sintoma, corresponde, a, ':'], ListaEnf, P1),
	append(P1, ['| Especialistas recomendados:'], P2),
	append(P2, ListaEsp, P3),
	append(P3, ['| Medicamentos posibles:'], P4),
	append(P4, ListaMed, R).
elizaDiagnostico1(TermRaw, R) :-
	normalizar_enfermedad(TermRaw, Enf),
	enfermedad(Enf), !,
	elizaMereceta(Enf, R).
elizaDiagnostico1(Sintoma, R) :-
	R = ['No', reconozco, el, sintoma, Sintoma, '.', 'Ejemplos:', polidipsia, ',', poliuria, ',', polifagia, ',', fatiga, ',', vertigo, ',', tinnitus, ',', hipoacusia, ',', presion_oido, '.'].

% --- Auxiliar para formatear porcentaje de coincidencia en diagnostico ---
calcular_resumen_prob([], _, []).
calcular_resumen_prob([E|Es], ListaS, [E, '(', Pct, '%', ')'|Resto]) :-
	diagnostico(ListaS, E, K),
	Pct is round(K),
	calcular_resumen_prob(Es, ListaS, Resto).

% --- Flag: Diagnostico con 2 sintomas ---
elizaDiagnostico2(S1, S2, R) :-
	findall(E, (enfermedad(E), buscar([S1, S2], E, P), P > 0), EnfRaw),
	sort(EnfRaw, ListaEnf),
	ListaEnf \= [],
	calcular_resumen_prob(ListaEnf, [S1, S2], ResumenProb),
	findall(Esp, (member(E, ListaEnf), especialistade(Esp, E)), EspRaw),
	sort(EspRaw, ListaEsp),
	findall(Med, (member(E, ListaEnf), medicinade(Med, E)), MedRaw),
	sort(MedRaw, ListaMed), !,
	append(['Con', los, sintomas, S1, y, S2, '-> Posibles enfermedades y coincidencia:'], ResumenProb, P1),
	append(P1, ['| Especialistas:'], P2),
	append(P2, ListaEsp, P3),
	append(P3, ['| Medicamentos posibles:'], P4),
	append(P4, ListaMed, R).
elizaDiagnostico2(S1, S2, R) :-
	R = ['Ninguna', enfermedad, registrada, coincide, con, los, sintomas, S1, y, S2, '.'].

% --- Flag: Diagnostico con 3 sintomas ---
elizaDiagnostico3(S1, S2, S3, R) :-
	findall(E, (enfermedad(E), buscar([S1, S2, S3], E, P), P > 0), EnfRaw),
	sort(EnfRaw, ListaEnf),
	ListaEnf \= [],
	calcular_resumen_prob(ListaEnf, [S1, S2, S3], ResumenProb),
	findall(Esp, (member(E, ListaEnf), especialistade(Esp, E)), EspRaw),
	sort(EspRaw, ListaEsp),
	findall(Med, (member(E, ListaEnf), medicinade(Med, E)), MedRaw),
	sort(MedRaw, ListaMed), !,
	append(['Con', los, sintomas, S1, ',', S2, y, S3, '-> Posibles enfermedades y coincidencia:'], ResumenProb, P1),
	append(P1, ['| Especialistas:'], P2),
	append(P2, ListaEsp, P3),
	append(P3, ['| Medicamentos posibles:'], P4),
	append(P4, ListaMed, R).
elizaDiagnostico3(S1, S2, S3, R) :-
	R = ['Ninguna', enfermedad, registrada, coincide, con, los, sintomas, S1, ',', S2, y, S3, '.'].

% --- Flag: Verificar si un sintoma pertenece a una enfermedad ---
elizaVerificarSintoma(Sintoma, EnfRaw, R) :-
	normalizar_enfermedad(EnfRaw, Enf),
	sintomade(Sintoma, Enf), !,
	R = ['Si', ',', Sintoma, es, un, sintoma, caracteristico, de, Enf, '.'].
elizaVerificarSintoma(Sintoma, EnfRaw, R) :-
	normalizar_enfermedad(EnfRaw, Enf),
	R = ['No', ',', Sintoma, no, esta, registrado, como, sintoma, de, Enf, '.'].

% --- Flag: Informacion general sobre Diabetes y Enfermedad de Meniere ---
elizaInfoEnfermedad(EnfRaw, R) :-
	normalizar_enfermedad(EnfRaw, diabetes), !,
	R = ['La', diabetes, es, una, enfermedad, metabolica, cronica, caracterizada, por, niveles, elevados, de, glucosa, en, sangre, '(sintomas:', polidipsia, ',', poliuria, ',', polifagia, ',', fatiga, ',', vision_borrosa, ';', especialista, ':', endocrinologo, ').'].
elizaInfoEnfermedad(EnfRaw, R) :-
	normalizar_enfermedad(EnfRaw, meniere), !,
	R = ['La', enfermedad, de, meniere, es, un, trastorno, del, oido, interno, causado, por, acumulacion, de, liquido, endolinfatico, '(sintomas:', vertigo, ',', tinnitus, ',', hipoacusia, ',', presion_oido, ';', especialista, ':', otorrinolaringologo, ').'].
elizaInfoEnfermedad(EnfRaw, R) :-
	normalizar_enfermedad(EnfRaw, Enf),
	enfermedad(Enf), !,
	elizaMereceta(Enf, R).
elizaInfoEnfermedad(EnfRaw, R) :-
	R = ['No', cuento, con, una, descripcion, detallada, para, EnfRaw, '.', 'Pregunta', por, diabetes, o, meniere, '.'].

% --- Flags del Arbol Familiar ---
sugerir_personas(Raw, Sugerencias) :-
	atom(Raw),
	findall(N, (persona(N), sub_atom(N, 0, _, _, Raw)), RawS),
	sort(RawS, Sugerencias),
	Sugerencias \= [], !.
sugerir_personas(Raw, Sugerencias) :-
	atom(Raw),
	findall(N, (persona(N), sub_atom(N, _, _, _, Raw)), RawS),
	sort(RawS, Sugerencias).

mensaje_persona_no_encontrada(Raw, R) :-
	sugerir_personas(Raw, Sug),
	Sug \= [], !,
	append(['No', encontre, a, Raw, 'exactamente.', 'Quisiste', decir, ':'], Sug, R).
mensaje_persona_no_encontrada(Raw, R) :-
	R = ['No', encontre, a, Raw, en, el, arbol, familiar, '.', 'Ejemplos:', haziel, ',', juvenal_ruiz_maldonado, ',', beyruth, '.'].

% --- Flag: Consultar familiares segun relacion (padre, abuelos, tios, etc.) ---
elizaFamiliar(_, PersonaRaw, R) :-
	normalizar_persona(PersonaRaw, Persona),
	\+ persona(Persona), !,
	mensaje_persona_no_encontrada(PersonaRaw, R).
elizaFamiliar(Rel, _, R) :-
	\+ relacion_valida(Rel), !,
	R = ['No', reconozco, la, relacion, Rel, '.', 'Prueba', con, ':', padre, ',', madre, ',', padres, ',', hijos, ',', hermanos, ',', abuelos, ',', bisabuelos, ',', tatarabuelos, ',', trastatarabuelos, ',', tios, ',', tios_abuelos, ',', primos, ',', sobrinos, ',', nietos, ',', pareja, ',', ancestros, ',', descendientes, '.'].
elizaFamiliar(Rel, PersonaRaw, R) :-
	normalizar_persona(PersonaRaw, Persona),
	findall(X, relacion_familiar(Rel, X, Persona), LRaw),
	sort(LRaw, Lista),
	Lista \= [], !,
	append(['Resultado', '(', Rel, de, Persona, '):'], Lista, R).
elizaFamiliar(Rel, PersonaRaw, R) :-
	normalizar_persona(PersonaRaw, Persona),
	R = ['No', hay, registros, de, Rel, para, Persona, en, el, arbol, familiar, '.'].

% --- Flag: Verificar si P1 tiene relacion Rel con P2 ---
elizaVerificarFamiliar(P1Raw, _, _, R) :-
	normalizar_persona(P1Raw, P1),
	\+ persona(P1), !,
	mensaje_persona_no_encontrada(P1Raw, R).
elizaVerificarFamiliar(_, _, P2Raw, R) :-
	normalizar_persona(P2Raw, P2),
	\+ persona(P2), !,
	mensaje_persona_no_encontrada(P2Raw, R).
elizaVerificarFamiliar(_, Rel, _, R) :-
	\+ relacion_valida(Rel), !,
	R = ['No', reconozco, la, relacion, familiar, Rel, '.'].
elizaVerificarFamiliar(P1Raw, Rel, P2Raw, R) :-
	normalizar_persona(P1Raw, P1),
	normalizar_persona(P2Raw, P2),
	relacion_familiar(Rel, P1, P2), !,
	R = ['Si', ',', P1, es, Rel, de, P2, '.'].
elizaVerificarFamiliar(P1Raw, Rel, P2Raw, R) :-
	normalizar_persona(P1Raw, P1),
	normalizar_persona(P2Raw, P2),
	R = ['No', ',', P1, no, es, Rel, de, P2, '.'].

% --- Flag: Descubrir parentesco entre P1 y P2 ---
elizaParentesco(P1Raw, _, R) :-
	normalizar_persona(P1Raw, P1),
	\+ persona(P1), !,
	mensaje_persona_no_encontrada(P1Raw, R).
elizaParentesco(_, P2Raw, R) :-
	normalizar_persona(P2Raw, P2),
	\+ persona(P2), !,
	mensaje_persona_no_encontrada(P2Raw, R).
elizaParentesco(P1Raw, P2Raw, R) :-
	normalizar_persona(P1Raw, P1),
	normalizar_persona(P2Raw, P2),
	P1 == P2, !,
	R = [P1, es, la, misma, persona, '.'].
elizaParentesco(P1Raw, P2Raw, R) :-
	normalizar_persona(P1Raw, P1),
	normalizar_persona(P2Raw, P2),
	findall(Rel, parentesco_especifico(P1, P2, Rel), RRaw),
	sort(RRaw, Rels),
	Rels \= [], !,
	append([P1, es], Rels, P1List),
	append(P1List, [de, P2, '.'], R).
elizaParentesco(P1Raw, P2Raw, R) :-
	normalizar_persona(P1Raw, P1),
	normalizar_persona(P2Raw, P2),
	ancestro(P1, P2), !,
	R = [P1, es, ancestro, directo, de, P2, '.'].
elizaParentesco(P1Raw, P2Raw, R) :-
	normalizar_persona(P1Raw, P1),
	normalizar_persona(P2Raw, P2),
	descendiente(P1, P2), !,
	R = [P1, es, descendiente, directo, de, P2, '.'].
elizaParentesco(P1Raw, P2Raw, R) :-
	normalizar_persona(P1Raw, P1),
	normalizar_persona(P2Raw, P2),
	R = ['No', hay, un, parentesco, directo, registrado, entre, P1, y, P2, '.'].

% --- Auxiliar para formatear secciones de informacion familiar ---
formatear_lista_campo([], [ninguno_registrado]) :- !.
formatear_lista_campo(Lista, Lista).

% --- Flag: Resumen familiar completo de una persona ---
elizaInfoFamiliar(PersonaRaw, R) :-
	normalizar_persona(PersonaRaw, Persona),
	\+ persona(Persona), !,
	mensaje_persona_no_encontrada(PersonaRaw, R).
elizaInfoFamiliar(PersonaRaw, R) :-
	normalizar_persona(PersonaRaw, Persona),
	(hombre(Persona) -> Sexo = hombre ; Sexo = mujer),
	findall(P, progenitor(P, Persona), PadresRaw), sort(PadresRaw, Padres),
	findall(C, casados(C, Persona), ParejaRaw), sort(ParejaRaw, Pareja),
	findall(H, hermanos(H, Persona), HermRaw), sort(HermRaw, Hermanos),
	findall(Hi, progenitor(Persona, Hi), HijosRaw), sort(HijosRaw, Hijos),
	formatear_lista_campo(Padres, PadresOut),
	formatear_lista_campo(Pareja, ParejaOut),
	formatear_lista_campo(Hermanos, HermOut),
	formatear_lista_campo(Hijos, HijosOut),
	append([Persona, '(', Sexo, ')', '| Padres:'], PadresOut, P1),
	append(P1, ['| Pareja:'], P2),
	append(P2, ParejaOut, P3),
	append(P3, ['| Hermanos:'], P4),
	append(P4, HermOut, P5),
	append(P5, ['| Hijos:'], P6),
	append(P6, HijosOut, R).

% --- Flag: Guia e integrantes principales del arbol familiar ---
elizaListaFamilia(R) :-
	findall(P, persona(P), Ps),
	sort(Ps, Unicos),
	length(Unicos, Total),
	R = ['El', arbol, familiar, tiene, Total, personas, registradas, '.', 'Integrantes', clave, ':', haziel_ruiz_zuniga, ',', marco_antonio_ruiz_zuniga, ',', jose_miguel_ruiz_zuniga, ',', juvenal_ruiz_maldonado, ',', beyruth_zuniga_santamaria, ',', andrea_rodriguez_ochoa, '.', 'Ejemplos:', 'quien es el padre de haziel', '|', 'quienes son los abuelos de haziel', '|', 'que es juvenal_ruiz_maldonado de haziel', '|', 'es pedro_ruiz_duarte bisabuelo de haziel', '|', 'quien es haziel', '.'].

% --- Flags originales de la plantilla de Eliza ---
% Lo que le gusta a Eliza: flagLike
elizaLikes(X, R) :- likes(X), R = ['Yeah', i, like, X].
elizaLikes(X, R) :- \+likes(X), R = ['Nope', i, do, not, like, X].
likes(apples).
likes(ponies).
likes(zombies).
likes(manzanas).
likes(computadoras).
likes(carros).
likes(caballos).

% Lo que hace Eliza: flagDo
elizaDoes(X, R) :- does(X), R = ['Yes', i, X, and, i, love, it].
elizaDoes(X, R) :- \+does(X), R = ['No', i, do, not, X, '.', it, is, too, hard, for, me].
does(study).
does(cook).
does(work).

% Lo que es Eliza: flagIs
elizaIs(X, R) :- is0(X), R = ['Yes', yo, soy, X].
elizaIs(X, R) :- \+is0(X), R = ['No', i, am, not, X].
is0(dumb).
is0(weird).
is0(nice).
is0(fine).
is0(happy).
is0(redundant).


% =========================================================================
% 5. MOTOR DE EMPAREJAMIENTO (MATCH) Y REEMPLAZO (REPLACE0)
% =========================================================================

match([], []).
match([], _) :- true.

match([S|Stim], [I|Input]) :-
	atom(S), % Si S es un s(X) devuelve falso
	S == I,
	match(Stim, Input), !.

match([S|Stim], [_|Input]) :-
	% S es un s(X) o variable anonima, lo ignoro y continuo con el resto de la lista
	\+atom(S),
	match(Stim, Input), !.

replace0([], _, _, Resp, R) :-
	nth0(0, Resp, X),
	X == flagListaFamilia,
	elizaListaFamilia(R), !.

replace0([], _, _, Resp, R) :- append(Resp, [], R), !.

% --- Reemplazos de Flags de 3 parametros (Diagnostico de 3 sintomas y Verificacion Familiar) ---
replace0([I1, I2, I3|_], Input, _, Resp, R) :-
	nth0(0, Resp, X),
	X == flagDiagnostico3,
	nth0(I1, Input, Atom1),
	nth0(I2, Input, Atom2),
	nth0(I3, Input, Atom3),
	elizaDiagnostico3(Atom1, Atom2, Atom3, R), !.

replace0([I1, I2, I3|_], Input, _, Resp, R) :-
	nth0(0, Resp, X),
	X == flagVerificarFamiliar,
	nth0(I1, Input, Atom1),
	nth0(I2, Input, Atom2),
	nth0(I3, Input, Atom3),
	elizaVerificarFamiliar(Atom1, Atom2, Atom3, R), !.

% --- Reemplazos de Flags de 2 parametros ---
replace0([I1, I2|_], Input, _, Resp, R) :-
	nth0(0, Resp, X),
	X == flagDiagnostico2,
	nth0(I1, Input, Atom1),
	nth0(I2, Input, Atom2),
	elizaDiagnostico2(Atom1, Atom2, R), !.

replace0([I1, I2|_], Input, _, Resp, R) :-
	nth0(0, Resp, X),
	X == flagVerificarSintoma,
	nth0(I1, Input, Atom1),
	nth0(I2, Input, Atom2),
	elizaVerificarSintoma(Atom1, Atom2, R), !.

replace0([I1, I2|_], Input, _, Resp, R) :-
	nth0(0, Resp, X),
	X == flagVerificarFamiliarFijo,
	nth0(1, Resp, Rel),
	nth0(I1, Input, Atom1),
	nth0(I2, Input, Atom2),
	elizaVerificarFamiliar(Atom1, Rel, Atom2, R), !.

replace0([I1, I2|_], Input, _, Resp, R) :-
	nth0(0, Resp, X),
	X == flagFamiliar,
	nth0(I1, Input, Rel),
	nth0(I2, Input, Persona),
	elizaFamiliar(Rel, Persona, R), !.

replace0([I1, I2|_], Input, _, Resp, R) :-
	nth0(0, Resp, X),
	X == flagParentesco,
	nth0(I1, Input, P1),
	nth0(I2, Input, P2),
	elizaParentesco(P1, P2, R), !.

% --- Reemplazos de Flags de 1 parametro del Sistema Experto y Arbol Familiar ---
replace0([I|_], Input, _, Resp, R) :-
	nth0(I, Input, Atom),
	nth0(0, Resp, X),
	X == flagFamiliarFijo,
	nth0(1, Resp, Rel),
	elizaFamiliar(Rel, Atom, R), !.

replace0([I|_], Input, _, Resp, R) :-
	nth0(I, Input, Atom),
	nth0(0, Resp, X),
	X == flagInfoFamiliar,
	elizaInfoFamiliar(Atom, R), !.
replace0([I|_], Input, _, Resp, R) :-
	nth0(I, Input, Atom),
	nth0(0, Resp, X),
	X == flagSintomas,
	elizaSintomas(Atom, R), !.

replace0([I|_], Input, _, Resp, R) :-
	nth0(I, Input, Atom),
	nth0(0, Resp, X),
	X == flagEspecialista,
	elizaEspecialista(Atom, R), !.

replace0([I|_], Input, _, Resp, R) :-
	nth0(I, Input, Atom),
	nth0(0, Resp, X),
	X == flagMedicina,
	elizaMedicina(Atom, R), !.

replace0([I|_], Input, _, Resp, R) :-
	nth0(I, Input, Atom),
	nth0(0, Resp, X),
	X == flagReceta,
	elizaReceta(Atom, R), !.

replace0([I|_], Input, _, Resp, R) :-
	nth0(I, Input, Atom),
	nth0(0, Resp, X),
	X == flagMereceta,
	elizaMereceta(Atom, R), !.

replace0([I|_], Input, _, Resp, R) :-
	nth0(I, Input, Atom),
	nth0(0, Resp, X),
	X == flagDiagnostico1,
	elizaDiagnostico1(Atom, R), !.

replace0([I|_], Input, _, Resp, R) :-
	nth0(I, Input, Atom),
	nth0(0, Resp, X),
	X == flagInfoEnfermedad,
	elizaInfoEnfermedad(Atom, R), !.

% --- Reemplazos de Flags originales de Eliza ---
% Eliza likes:
replace0([I|_], Input, _, Resp, R) :-
	nth0(I, Input, Atom),
	nth0(0, Resp, X),
	X == flagLike,
	elizaLikes(Atom, R), !.

% Eliza does:
replace0([I|_], Input, _, Resp, R) :-
	nth0(I, Input, Atom),
	nth0(0, Resp, X),
	X == flagDo,
	elizaDoes(Atom, R), !.

% Eliza is:
replace0([I|_], Input, _, Resp, R) :-
	nth0(I, Input, Atom),
	nth0(0, Resp, X),
	X == flagIs,
	elizaIs(Atom, R), !.

% --- Reemplazo posicional estandar de Eliza ---
replace0([I|Index], Input, N, Resp, R) :-
	length(Index, M), M =:= 0,
	nth0(I, Input, Atom),
	select(N, Resp, Atom, R1), append(R1, [], R), !.

replace0([I|Index], Input, N, Resp, R) :-
	nth0(I, Input, Atom),
	length(Index, M), M > 0,
	select(N, Resp, Atom, R1),
	N1 is N + 1,
	replace0(Index, Input, N1, R1, R), !.
