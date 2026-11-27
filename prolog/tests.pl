:- begin_tests(course_recommendations).
:- consult('recommendation_rules.pl').

test(supported_strands, true(Count =:= 5)) :-
    findall(Strand, strand(Strand, _, _), Strands), length(Strands, Count).

test(course_catalogue_has_at_least_30, true(Count >= 30)) :-
    findall(Id, course(Id, _, _, _, _, _), Ids), length(Ids, Count).

test(stem_high_math_science_returns_five, true(Count =:= 5)) :-
    Grades = grades{math:95, science:94, physics:93, chemistry:91,
                    biology:90, ict:88, english:85},
    recommend_courses(stem, Grades, Ranked), length(Ranked, Count),
    Ranked = [First|_], get_dict(id, First, civil_engineering).

test(stem_ict_strengths_recommend_it, true(First = information_technology)) :-
    Grades = grades{math:70, english:90, science:75, ict:99, research:80},
    recommend_courses(stem, Grades, [Rec|_]), get_dict(id, Rec, First).

test(abm_business_strengths_recommend_business, true(First = accountancy)) :-
    Grades = grades{math:90, business_math:97, accounting:98,
                    business_finance:93, organization_management:95,
                    applied_economics:92, english:88},
    recommend_courses(abm, Grades, [Rec|_]), get_dict(id, Rec, First).

test(humss_language_strengths, true(First = english_studies)) :-
    Grades = grades{english:99, creative_writing:98, creative_nonfiction:96,
                    social_science:83, research:91, politics:78,
                    social_disciplines:88, community_engagement:80},
    recommend_courses(humss, Grades, [Rec|_]), get_dict(id, Rec, First).

test(tvl_technical_strengths, true(First = industrial_technology)) :-
    Grades = grades{math:82, english:84, science:78, ict:99,
                    technical:98, research:80},
    recommend_courses(tvl, Grades, [Rec|_]), get_dict(id, Rec, First).

test(missing_subjects_are_excluded_and_weights_normalized,
     true((Academic =:= 80, Evidence =:= 0.5))) :-
    course_score(computer_science, grades{math:80}, Academic, _),
    available_contributions(computer_science, grades{math:80}, _, Evidence).

test(average_grades_keep_scores_in_range) :-
    Grades = grades{math:75, science:75, physics:75, chemistry:75,
                    biology:75, ict:75, english:75, research:75},
    recommend_courses(stem, Grades, Ranked), Ranked = [_|_],
    forall(member(Rec, Ranked),
        (get_dict(score, Rec, Score), Score >= 0, Score =< 100)).

test(cross_strand_can_outrank_aligned_course, true(First = industrial_technology)) :-
    Grades = grades{math:98, english:40, business_math:40, accounting:40,
                    business_finance:40, organization_management:40,
                    applied_economics:40, social_science:40, ict:99},
    recommend_courses(abm, Grades, [Rec|_]), get_dict(id, Rec, First),
    aligned(abm, accountancy),
    alignment_score(abm, industrial_technology, 60),
    suitability_score(abm, industrial_technology, Grades, CrossScore),
    suitability_score(abm, accountancy, Grades, AlignedScore),
    CrossScore > AlignedScore.

test(equal_scores_have_stable_order) :-
    Grades = grades{math:90},
    recommend_courses(stem, Grades, First),
    recommend_courses(stem, Grades, Second),
    recommendation_ids(First, FirstIds), recommendation_ids(Second, SecondIds),
    FirstIds == SecondIds.

test(insufficient_evidence_produces_no_course) :-
    recommend_courses(stem, grades{filipino:95}, []).

test(consecutive_assessments_do_not_share_input) :-
    recommend_courses(stem, grades{math:99, ict:99, english:99}, First),
    recommend_courses(abm, grades{accounting:60, business_math:61, english:60}, Second),
    First \= Second.

recommendation_ids(Recs, Ids) :- maplist(recommendation_id, Recs, Ids).
recommendation_id(Rec, Id) :- get_dict(id, Rec, Id).

:- end_tests(course_recommendations).

:- initialization(main, main).
main :- run_tests, halt.
