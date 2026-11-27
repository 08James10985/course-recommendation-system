:- use_module(library(http/json)).
:- use_module(library(lists)).
:- use_module(library(pairs)).
:- consult('knowledge_base.pl').

% Dynamic subject lists are determined by the configurable knowledge base.
subjects_for(Strand, Subjects) :-
    findall(_{id:Id, name:Name},
        (subject(Id, Name, Strands), memberchk(Strand, Strands)), Subjects).

all_strands(Strands) :-
    findall(_{id:Id, code:Code, name:Name}, strand(Id, Code, Name), Strands).

all_courses(Courses) :-
    findall(_{id:Id, name:Name, abbreviation:Abbr, category:Category,
              description:Description, careers:Careers},
        course(Id, Name, Abbr, Category, Description, Careers), Courses).

% A subject contribution is used only when the student supplied that grade.
grade_for_competency(Competency, Grades, Grade) :-
    ( get_dict(Competency, Grades, Grade) -> true
    ; subject_competency(Subject, Competency), get_dict(Subject, Grades, Grade)
    ).

available_contributions(Course, Grades, Contributions, WeightTotal) :-
    findall(_{subject:Subject, weight:Weight, grade:Grade, contribution:Part},
        ( subject_weight(Course, Subject, Weight),
          grade_for_competency(Subject, Grades, Grade),
          Part is Weight * Grade
        ), Contributions),
    findall(W, (member(C, Contributions), get_dict(weight, C, W)), Weights),
    sum_list(Weights, WeightTotal).

course_score(Course, Grades, AcademicScore, Contributions) :-
    available_contributions(Course, Grades, Contributions, WeightTotal),
    minimum_evidence(Minimum),
    WeightTotal >= Minimum,
    findall(P, (member(C, Contributions), get_dict(contribution, C, P)), Parts),
    sum_list(Parts, WeightedTotal),
    AcademicScore is WeightedTotal / WeightTotal.

alignment_score(Strand, Course, Class, Score) :-
    ( aligned(Strand, Course, Class, Score) -> true
    ; Class = cross_strand, Score = 60
    ).

suitability_score(Strand, Course, Grades, Score, Academic, Class, Align, Contributions, Evidence) :-
    course_score(Course, Grades, Academic, Contributions),
    alignment_score(Strand, Course, Class, Align),
    system_weight(academic, AcademicWeight),
    system_weight(alignment, AlignmentWeight),
    Score is Academic * AcademicWeight + Align * AlignmentWeight,
    available_contributions(Course, Grades, Contributions, Evidence).

% Compact classroom-facing predicate requested in the project specification.
suitability_score(Strand, Course, Grades, Score) :-
    suitability_score(Strand, Course, Grades, Score, _, _, _, _, _).

recommendation(Strand, Grades, Rec) :-
    course(Id, Name, Abbr, Category, Description, Careers),
    suitability_score(Strand, Id, Grades, Score, Academic, Class, Align, Contributions, Evidence),
    ( Class = direct -> AlignmentText = 'Directly aligned'
    ; Class = partial -> AlignmentText = 'Partially aligned'
    ; AlignmentText = 'Cross-strand'
    ),
    findall(_{id:SId, name:SName, weight:Weight, grade:Grade, contribution:Part},
        (member(C, Contributions), get_dict(subject, C, SId),
         (subject(SId, SName, _) -> true ; competency_name(SId, SName)), get_dict(weight, C, Weight),
         get_dict(grade, C, Grade), get_dict(contribution, C, Part)), Breakdown),
    findall(SName, (member(C, Contributions), get_dict(subject, C, SId),
                   subject(SId, SName, _), get_dict(grade, C, G), G >= 85), Strengths),
    preparation_need(Id, Prep),
    ( Evidence < 0.50 -> EvidenceLevel = limited ; EvidenceLevel = good ),
    format(string(Explanation), '~2f academic score from ~2f available subject-weight; ~w strand alignment (~w points).',
           [Academic, Evidence, AlignmentText, Align]),
    format(string(CourseFact), 'course(~w, ~q, ~w).', [Id, Name, Abbr]),
    format(string(AlignmentFact), 'alignment_score(~w, ~w, ~w).', [Strand, Id, Align]),
    findall(Fact,
        (member(C, Contributions), get_dict(subject, C, SubjectId),
         get_dict(weight, C, Weight), format(string(Fact), 'subject_weight(~w, ~w, ~w).', [Id, SubjectId, Weight])),
        WeightFacts),
    append([CourseFact, AlignmentFact], WeightFacts, PrologEvidence),
    Rec = _{id:Id, name:Name, abbreviation:Abbr, category:Category,
            description:Description, careers:Careers, score:Score,
            academic_score:Academic, alignment_score:Align,
            alignment_class:Class, alignment:AlignmentText,
            evidence_weight:Evidence, evidence_level:EvidenceLevel,
            subject_breakdown:Breakdown, strengths:Strengths,
            prolog_evidence:PrologEvidence,
            explanation:Explanation, preparation_needs:Prep}.

compare_recommendations(Order, A, B) :-
    get_dict(score, A, SA), get_dict(score, B, SB),
    ( SA > SB -> Order = (<)
    ; SA < SB -> Order = (>)
    ; get_dict(id, A, IA), get_dict(id, B, IB), compare(Order, IA, IB)
    ).

rank_all_courses(Strand, Grades, Ranked) :-
    findall(Rec, recommendation(Strand, Grades, Rec), Recs),
    predsort(compare_recommendations, Recs, Ranked).

recommend_courses(Strand, Grades, Top) :-
    rank_all_courses(Strand, Grades, Ranked),
    length(Ranked, Count),
    ( Count > 5 -> length(Top, 5), append(Top, _, Ranked) ; Top = Ranked ).

with_ranks([], _, []).
with_ranks([R|Rs], N, [Ranked|Rest]) :-
    put_dict(rank, R, N, Ranked), N1 is N + 1,
    with_ranks(Rs, N1, Rest).

dispatch(Request, Response) :-
    get_dict(action, Request, ActionValue), as_atom(ActionValue, Action),
    ( Action == strands -> all_strands(Strands), Response = _{strands:Strands}
    ; Action == subjects ->
        get_dict(strand, Request, StrandValue), as_atom(StrandValue, Strand), subjects_for(Strand, Subjects),
        ( Strand == tvl -> append(Subjects, [_{id:ict_specialization, name:'TVL Specialization'}], Result)
        ; Result = Subjects
        ), Response = _{subjects:Result}
    ; Action == courses -> all_courses(Courses), Response = _{courses:Courses}
    ; Action == recommend ->
        get_dict(strand, Request, StrandValue), as_atom(StrandValue, Strand), get_dict(grades, Request, Grades),
        rank_all_courses(Strand, Grades, AllRanked), with_ranks(AllRanked, 1, AllNumbered),
        recommend_courses(Strand, Grades, Top), with_ranks(Top, 1, Numbered),
        get_dict(name, Request, Name), get_dict(grade_level, Request, GradeLevel),
        Response = _{student:_{name:Name, grade_level:GradeLevel, strand:Strand,
                               grades:Grades}, recommendations:Numbered,
                    all_recommendations:AllNumbered, total_courses:Count},
        length(AllNumbered, Count)
    ; Response = _{error:'Unsupported action'}
    ).

main :-
    catch((json_read_dict(user_input, Request), dispatch(Request, Response),
           json_write_dict(current_output, Response), nl),
          Error, (print_message(error, Error), json_write_dict(current_output,
                _{error:'Recommendation engine failed'}), nl)),
    halt.

competency_name(creativity, 'Creative Writing').
competency_name(technical, 'Technical Specialization').
competency_name(agriculture, 'Agriculture Specialization').

as_atom(Value, Value) :- atom(Value), !.
as_atom(Value, Atom) :- string(Value), atom_string(Atom, Value).
