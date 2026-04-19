carrera(ingenieria_sistemas).

%  SECCIÓN 2: CICLOS
%  ciclo(ID)

ciclo(1).
ciclo(2).
ciclo(3).
ciclo(4).
ciclo(5).

%  SECCIÓN 3: CURSOS
%  curso(ID, Nombre, Ciclo)

curso(mat1,   matematica_1,          1).
curso(prog1,  programacion_1,        1).
curso(mat2,   matematica_2,          2).
curso(ed,     estructuras_de_datos,  2).
curso(mat3,   matematica_3,          3).
curso(alg,    algoritmos,            3).
curso(bd1,    bases_de_datos_1,      3).
curso(so,     sistemas_operativos,   4).
curso(redes1, redes_1,               4).
curso(bd2,    bases_de_datos_2,      5).

%  SECCIÓN 4: HORARIOS
%  horario(CursoID, Dia, Hora)

horario(mat1,   lunes,     '07:00').
horario(prog1,  martes,    '09:00').
horario(mat2,   miercoles, '07:00').
horario(ed,     jueves,    '11:00').
horario(mat3,   lunes,     '13:00').
horario(alg,    miercoles, '15:00').
horario(bd1,    jueves,    '09:00').
horario(so,     viernes,   '07:00').
horario(redes1, martes,    '13:00').
horario(bd2,    viernes,   '11:00').


%  SECCIÓN 5: PRERREQUISITOS
%  prerrequisito(CursoID, RequisitoCursoID)

prerrequisito(mat2,   mat1).
prerrequisito(prog1,  mat1).
prerrequisito(ed,     prog1).
prerrequisito(mat3,   mat2).
prerrequisito(alg,    ed).
prerrequisito(bd1,    prog1).
prerrequisito(so,     ed).
prerrequisito(redes1, so).
prerrequisito(bd2,    bd1).


%  SECCIÓN 6: ESTUDIANTES
%  estudiante(ID, Nombre)

estudiante(e1, javier).
estudiante(e2, maria).
estudiante(e3, carlos).
estudiante(e4, lucia).
estudiante(e5, pedro).


%  SECCIÓN 7: INSCRIPCIÓN EN CARRERA
%  inscrito_carrera(EstudianteID, CarreraID)

inscrito_carrera(e1, ingenieria_sistemas).
inscrito_carrera(e2, ingenieria_sistemas).
inscrito_carrera(e3, ingenieria_sistemas).
inscrito_carrera(e4, ingenieria_sistemas).
inscrito_carrera(e5, ingenieria_sistemas).

%  SECCIÓN 8: CURSOS APROBADOS
%  aprobado(EstudianteID, CursoID)

aprobado(e1, mat1).
aprobado(e1, prog1).
aprobado(e1, mat2).
aprobado(e1, ed).

aprobado(e2, mat1).
aprobado(e2, prog1).
aprobado(e2, mat2).

aprobado(e3, mat1).

aprobado(e4, mat1).
aprobado(e4, prog1).
aprobado(e4, mat2).
aprobado(e4, ed).
aprobado(e4, alg).
aprobado(e4, bd1).

aprobado(e5, mat1).
aprobado(e5, prog1).
aprobado(e5, ed).
aprobado(e5, bd1).

%  SECCIÓN 9: CURSOS ASIGNADOS (cursando actualmente)
%  asignado(EstudianteID, CursoID)

asignado(e1, alg).
asignado(e1, bd1).

asignado(e2, ed).
asignado(e2, mat3).

asignado(e3, prog1).

asignado(e4, so).
asignado(e4, mat3).

asignado(e5, so).
asignado(e5, redes1).


%  SECCIÓN 10: SOLVENCIA DE CURSOS (pagados)
%  solvente_curso(EstudianteID, CursoID)

solvente_curso(e1, alg).
solvente_curso(e1, bd1).

solvente_curso(e2, ed).

solvente_curso(e3, prog1).

solvente_curso(e4, so).
solvente_curso(e4, mat3).

solvente_curso(e5, so).

%  SECCIÓN 11: REGLAS DERIVADAS

aprobó_prerrequisito(Estudiante, Curso) :-
    prerrequisito(Curso, Req),
    aprobado(Estudiante, Req).
 
puede_asignarse(Estudiante, Curso) :-
    curso(Curso, _, _),
    estudiante(Estudiante, _),
    forall(
        prerrequisito(Curso, Req),
        aprobado(Estudiante, Req)
    ).
 
curso_pendiente(Estudiante, Curso) :-
    asignado(Estudiante, Curso),
    \+ aprobado(Estudiante, Curso).
 
estudiante_solvente(Estudiante) :-
    estudiante(Estudiante, _),
    forall(
        asignado(Estudiante, Curso),
        solvente_curso(Estudiante, Curso)
    ).
 
cursos_en_ciclo(Estudiante, Ciclo, Curso) :-
    asignado(Estudiante, Curso),
    curso(Curso, _, Ciclo).
 
comparte_horario(Curso1, Curso2) :-
    horario(Curso1, Dia, Hora),
    horario(Curso2, Dia, Hora),
    Curso1 \= Curso2.
 
cursos_aprobados_ciclo(Estudiante, Ciclo, Curso) :-
    aprobado(Estudiante, Curso),
    curso(Curso, _, Ciclo).


