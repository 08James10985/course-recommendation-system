% Configurable college-course recommendation knowledge base.
% Scores and weights are project-defined academic guidance, not validated measures.

strand(stem, 'STEM', 'Science, Technology, Engineering, and Mathematics').
strand(abm, 'ABM', 'Accountancy, Business, and Management').
strand(humss, 'HUMSS', 'Humanities and Social Sciences').
strand(gas, 'GAS', 'General Academic Strand').
strand(tvl, 'TVL', 'Technical-Vocational-Livelihood').

specialization(ict, 'Information and Communications Technology').
specialization(home_economics, 'Home Economics').
specialization(industrial_arts, 'Industrial Arts').
specialization(agri_fishery, 'Agri-Fishery Arts').

% subject(Key, DisplayName, Strands). A subject is requested only if the selected
% strand configuration says the student may have studied it.
subject(math, 'Mathematics', [stem, abm, humss, gas, tvl]).
subject(english, 'English', [stem, abm, humss, gas, tvl]).
subject(science, 'Science', [stem, abm, humss, gas, tvl]).
subject(filipino, 'Filipino', [stem, abm, humss, gas, tvl]).
subject(research, 'Research', [stem, abm, humss, gas, tvl]).
subject(ict, 'ICT', [stem, abm, humss, gas, tvl]).
subject(social_science, 'Social Science', [stem, abm, humss, gas, tvl]).
subject(precalculus, 'Pre-Calculus', [stem]).
subject(calculus, 'Basic Calculus', [stem]).
subject(biology, 'General Biology', [stem]).
subject(chemistry, 'General Chemistry', [stem]).
subject(physics, 'General Physics', [stem]).
subject(business_math, 'Business Mathematics', [abm]).
subject(accounting, 'Fundamentals of Accountancy', [abm]).
subject(organization_management, 'Organization and Management', [abm]).
subject(business_finance, 'Business Finance', [abm]).
subject(applied_economics, 'Applied Economics', [abm, humss, gas]).
subject(creative_writing, 'Creative Writing', [humss]).
subject(creative_nonfiction, 'Creative Nonfiction', [humss]).
subject(politics, 'Philippine Politics and Governance', [humss]).
subject(social_disciplines, 'Disciplines and Ideas in Social Sciences', [humss]).
subject(community_engagement, 'Community Engagement', [humss]).
subject(humanities, 'Humanities', [gas, humss]).
subject(elective, 'Academic Elective', [gas]).
subject(technical, 'Technical Specialization', [tvl]).
subject(agriculture, 'Agriculture Specialization', [tvl]).

% course(Id, FullName, Abbreviation, Category, Description, Careers).
course(information_technology, 'Bachelor of Science in Information Technology', 'BSIT', technology, 'Builds practical skills in software, networks, databases, and IT services.', ['IT support specialist','web developer','systems administrator']).
course(computer_science, 'Bachelor of Science in Computer Science', 'BSCS', technology, 'Studies computation, algorithms, programming, and software design.', ['software developer','data analyst','research assistant']).
course(information_systems, 'Bachelor of Science in Information Systems', 'BSIS', technology, 'Connects business processes with information systems and technology.', ['business analyst','systems analyst','IT project coordinator']).
course(computer_engineering, 'Bachelor of Science in Computer Engineering', 'BSCpE', engineering, 'Combines computing, electronics, hardware, and embedded systems.', ['computer engineer','embedded systems developer','network engineer']).
course(civil_engineering, 'Bachelor of Science in Civil Engineering', 'BSCE', engineering, 'Applies mathematics and science to infrastructure planning and construction.', ['civil engineer','site engineer','project estimator']).
course(mechanical_engineering, 'Bachelor of Science in Mechanical Engineering', 'BSME', engineering, 'Applies engineering principles to machines, energy, and manufacturing.', ['mechanical engineer','design engineer','maintenance engineer']).
course(electrical_engineering, 'Bachelor of Science in Electrical Engineering', 'BSEE', engineering, 'Studies electrical systems, power, controls, and electronics.', ['electrical engineer','power systems engineer','controls engineer']).
course(electronics_engineering, 'Bachelor of Science in Electronics Engineering', 'BSECE', engineering, 'Focuses on electronic circuits, communications, and signal systems.', ['electronics engineer','telecommunications engineer','test engineer']).
course(architecture, 'Bachelor of Science in Architecture', 'BS Arch', design, 'Combines design, building science, and technical planning for spaces.', ['architectural apprentice','CAD designer','design assistant']).
course(accountancy, 'Bachelor of Science in Accountancy', 'BSA', business, 'Develops accounting, auditing, taxation, and financial reporting skills.', ['accountant','auditor','tax associate']).
course(business_administration, 'Bachelor of Science in Business Administration', 'BSBA', business, 'Provides broad foundations in management, operations, and business strategy.', ['management trainee','operations associate','business owner']).
course(management_accounting, 'Bachelor of Science in Management Accounting', 'BSMA', business, 'Uses accounting information to support planning and management decisions.', ['management accountant','cost analyst','budget analyst']).
course(entrepreneurship, 'Bachelor of Science in Entrepreneurship', 'BSEntrep', business, 'Develops skills for starting and managing new ventures.', ['entrepreneur','business development associate','venture coordinator']).
course(financial_management, 'Bachelor of Science in Business Administration major in Financial Management', 'BSBA-FM', business, 'Covers investments, financial planning, and organizational finance.', ['financial analyst','bank associate','credit analyst']).
course(marketing_management, 'Bachelor of Science in Business Administration major in Marketing Management', 'BSBA-MM', business, 'Studies markets, customer behavior, and product communication.', ['marketing associate','brand assistant','sales analyst']).
course(nursing, 'Bachelor of Science in Nursing', 'BSN', health, 'Prepares students for evidence-based nursing and patient care.', ['registered nurse','community health nurse','clinical assistant']).
course(medical_technology, 'Bachelor of Science in Medical Technology', 'BS MedTech', health, 'Studies laboratory science used in disease diagnosis and healthcare.', ['medical laboratory scientist','laboratory analyst','research aide']).
course(pharmacy, 'Bachelor of Science in Pharmacy', 'BS Pharmacy', health, 'Studies medicines, their use, and safe delivery in healthcare.', ['pharmacist','pharmacy assistant','drug safety associate']).
course(biology, 'Bachelor of Science in Biology', 'BS Biology', science, 'Studies living systems, laboratory methods, and biological processes.', ['laboratory assistant','research aide','environmental specialist']).
course(chemistry, 'Bachelor of Science in Chemistry', 'BS Chemistry', science, 'Studies chemical substances, analysis, and laboratory practice.', ['chemist','quality analyst','laboratory technician']).
course(mathematics, 'Bachelor of Science in Mathematics', 'BS Math', science, 'Develops quantitative reasoning, mathematical modeling, and analysis.', ['actuarial assistant','data analyst','quantitative researcher']).
course(psychology, 'Bachelor of Science in Psychology', 'BS Psychology', social_sciences, 'Studies behavior, cognition, and psychological research methods.', ['HR associate','research assistant','community support worker']).
course(political_science, 'Bachelor of Arts in Political Science', 'BA PolSci', social_sciences, 'Examines government, public policy, political systems, and institutions.', ['policy assistant','government staff','legal research aide']).
course(communication, 'Bachelor of Arts in Communication', 'BA Communication', humanities, 'Builds skills in media, public communication, and storytelling.', ['writer','communications associate','media producer']).
course(social_work, 'Bachelor of Science in Social Work', 'BS Social Work', social_sciences, 'Prepares students to support individuals, families, and communities.', ['community worker','case aide','program assistant']).
course(english_studies, 'Bachelor of Arts in English Language Studies', 'BA English', humanities, 'Studies language, writing, literature, and communication.', ['editorial assistant','writer','language trainer']).
course(elementary_education, 'Bachelor of Elementary Education', 'BEEd', education, 'Prepares teachers for foundational and elementary learning.', ['elementary teacher','learning support aide','education program assistant']).
course(secondary_education, 'Bachelor of Secondary Education', 'BSEd', education, 'Prepares teachers to teach a subject area at secondary level.', ['secondary teacher','tutor','curriculum assistant']).
course(hospitality_management, 'Bachelor of Science in Hospitality Management', 'BSHM', services, 'Covers hospitality operations, guest services, and food service management.', ['hotel associate','events coordinator','restaurant supervisor']).
course(tourism_management, 'Bachelor of Science in Tourism Management', 'BSTM', services, 'Studies tourism planning, travel services, and destination management.', ['travel consultant','tour coordinator','tourism officer']).
course(industrial_technology, 'Bachelor of Science in Industrial Technology', 'BSITech', technology, 'Applies technical skills to production, maintenance, and industrial systems.', ['technician','production supervisor','quality control aide']).
course(agriculture, 'Bachelor of Science in Agriculture', 'BSAgr', agriculture, 'Applies science and management to crops, livestock, and food systems.', ['agricultural technician','farm manager','extension aide']).
course(criminology, 'Bachelor of Science in Criminology', 'BSCrim', public_service, 'Studies crime, justice systems, investigation, and public safety.', ['criminology aide','public safety staff','investigation assistant']).

% aligned(Strand, CourseId, AlignmentClass, Score). Partial is used where
% strand preparation is useful but not a direct curricular match.
aligned(stem, computer_science, direct, 100). aligned(stem, information_technology, direct, 100). aligned(stem, information_systems, partial, 80).
aligned(stem, computer_engineering, direct, 100). aligned(stem, civil_engineering, direct, 100). aligned(stem, mechanical_engineering, direct, 100).
aligned(stem, electrical_engineering, direct, 100). aligned(stem, electronics_engineering, direct, 100). aligned(stem, architecture, partial, 80).
aligned(stem, nursing, partial, 80). aligned(stem, medical_technology, direct, 100). aligned(stem, pharmacy, direct, 100). aligned(stem, biology, direct, 100). aligned(stem, chemistry, direct, 100). aligned(stem, mathematics, direct, 100).
aligned(abm, accountancy, direct, 100). aligned(abm, business_administration, direct, 100). aligned(abm, management_accounting, direct, 100). aligned(abm, entrepreneurship, direct, 100). aligned(abm, financial_management, direct, 100). aligned(abm, marketing_management, direct, 100). aligned(abm, information_systems, partial, 80). aligned(abm, hospitality_management, partial, 80). aligned(abm, tourism_management, partial, 80).
aligned(humss, psychology, direct, 100). aligned(humss, political_science, direct, 100). aligned(humss, communication, direct, 100). aligned(humss, social_work, direct, 100). aligned(humss, english_studies, direct, 100). aligned(humss, elementary_education, partial, 80). aligned(humss, secondary_education, partial, 80). aligned(humss, criminology, partial, 80).
aligned(gas, psychology, partial, 80). aligned(gas, communication, partial, 80). aligned(gas, business_administration, partial, 80). aligned(gas, elementary_education, partial, 80). aligned(gas, secondary_education, partial, 80). aligned(gas, hospitality_management, partial, 80). aligned(gas, tourism_management, partial, 80).
aligned(tvl, information_technology, partial, 80). aligned(tvl, industrial_technology, direct, 100). aligned(tvl, hospitality_management, partial, 80). aligned(tvl, agriculture, partial, 80). aligned(tvl, entrepreneurship, partial, 80).

% subject_weight(Course, Subject, Weight). Each course's available weights are
% normalized during scoring, so missing or unstudied subjects are never zeros.
subject_weight(information_technology, math, 0.25). subject_weight(information_technology, ict, 0.50). subject_weight(information_technology, english, 0.25).
subject_weight(computer_science, math, 0.50). subject_weight(computer_science, ict, 0.35). subject_weight(computer_science, english, 0.15).
subject_weight(information_systems, math, 0.30). subject_weight(information_systems, ict, 0.35). subject_weight(information_systems, business_math, 0.20). subject_weight(information_systems, english, 0.15).
subject_weight(computer_engineering, math, 0.40). subject_weight(computer_engineering, physics, 0.30). subject_weight(computer_engineering, ict, 0.20). subject_weight(computer_engineering, english, 0.10).
subject_weight(civil_engineering, math, 0.50). subject_weight(civil_engineering, physics, 0.25). subject_weight(civil_engineering, science, 0.15). subject_weight(civil_engineering, english, 0.10).
subject_weight(mechanical_engineering, math, 0.45). subject_weight(mechanical_engineering, physics, 0.30). subject_weight(mechanical_engineering, science, 0.15). subject_weight(mechanical_engineering, english, 0.10).
subject_weight(electrical_engineering, math, 0.45). subject_weight(electrical_engineering, physics, 0.30). subject_weight(electrical_engineering, ict, 0.15). subject_weight(electrical_engineering, english, 0.10).
subject_weight(electronics_engineering, math, 0.40). subject_weight(electronics_engineering, physics, 0.25). subject_weight(electronics_engineering, ict, 0.25). subject_weight(electronics_engineering, english, 0.10).
subject_weight(architecture, math, 0.25). subject_weight(architecture, creativity, 0.35). subject_weight(architecture, technical, 0.25). subject_weight(architecture, english, 0.15).
subject_weight(accountancy, math, 0.40). subject_weight(accountancy, accounting, 0.35). subject_weight(accountancy, business_math, 0.15). subject_weight(accountancy, english, 0.10).
subject_weight(business_administration, business_math, 0.25). subject_weight(business_administration, organization_management, 0.30). subject_weight(business_administration, applied_economics, 0.25). subject_weight(business_administration, english, 0.20).
subject_weight(management_accounting, math, 0.30). subject_weight(management_accounting, accounting, 0.40). subject_weight(management_accounting, business_finance, 0.20). subject_weight(management_accounting, english, 0.10).
subject_weight(entrepreneurship, business_math, 0.20). subject_weight(entrepreneurship, organization_management, 0.30). subject_weight(entrepreneurship, applied_economics, 0.25). subject_weight(entrepreneurship, english, 0.25).
subject_weight(financial_management, math, 0.30). subject_weight(financial_management, business_finance, 0.35). subject_weight(financial_management, business_math, 0.20). subject_weight(financial_management, english, 0.15).
subject_weight(marketing_management, english, 0.30). subject_weight(marketing_management, organization_management, 0.25). subject_weight(marketing_management, applied_economics, 0.25). subject_weight(marketing_management, social_science, 0.20).
subject_weight(nursing, science, 0.35). subject_weight(nursing, biology, 0.30). subject_weight(nursing, english, 0.20). subject_weight(nursing, math, 0.15).
subject_weight(medical_technology, biology, 0.35). subject_weight(medical_technology, chemistry, 0.30). subject_weight(medical_technology, science, 0.20). subject_weight(medical_technology, math, 0.15).
subject_weight(pharmacy, chemistry, 0.35). subject_weight(pharmacy, biology, 0.25). subject_weight(pharmacy, math, 0.25). subject_weight(pharmacy, english, 0.15).
subject_weight(biology, biology, 0.40). subject_weight(biology, science, 0.30). subject_weight(biology, chemistry, 0.20). subject_weight(biology, math, 0.10).
subject_weight(chemistry, chemistry, 0.45). subject_weight(chemistry, math, 0.25). subject_weight(chemistry, physics, 0.15). subject_weight(chemistry, english, 0.15).
subject_weight(mathematics, math, 0.65). subject_weight(mathematics, research, 0.20). subject_weight(mathematics, english, 0.15).
subject_weight(psychology, social_science, 0.35). subject_weight(psychology, research, 0.25). subject_weight(psychology, english, 0.25). subject_weight(psychology, biology, 0.15).
subject_weight(political_science, politics, 0.35). subject_weight(political_science, social_science, 0.30). subject_weight(political_science, research, 0.20). subject_weight(political_science, english, 0.15).
subject_weight(communication, english, 0.40). subject_weight(communication, creative_writing, 0.25). subject_weight(communication, social_science, 0.20). subject_weight(communication, research, 0.15).
subject_weight(social_work, community_engagement, 0.35). subject_weight(social_work, social_science, 0.30). subject_weight(social_work, english, 0.20). subject_weight(social_work, research, 0.15).
subject_weight(english_studies, english, 0.50). subject_weight(english_studies, creative_writing, 0.25). subject_weight(english_studies, creative_nonfiction, 0.15). subject_weight(english_studies, research, 0.10).
subject_weight(elementary_education, english, 0.30). subject_weight(elementary_education, math, 0.25). subject_weight(elementary_education, humanities, 0.25). subject_weight(elementary_education, social_science, 0.20).
subject_weight(secondary_education, english, 0.30). subject_weight(secondary_education, social_science, 0.25). subject_weight(secondary_education, research, 0.20). subject_weight(secondary_education, math, 0.15). subject_weight(secondary_education, science, 0.10).
subject_weight(hospitality_management, english, 0.30). subject_weight(hospitality_management, organization_management, 0.25). subject_weight(hospitality_management, technical, 0.25). subject_weight(hospitality_management, math, 0.20).
subject_weight(tourism_management, english, 0.35). subject_weight(tourism_management, social_science, 0.25). subject_weight(tourism_management, applied_economics, 0.20). subject_weight(tourism_management, organization_management, 0.20).
subject_weight(industrial_technology, technical, 0.45). subject_weight(industrial_technology, math, 0.20). subject_weight(industrial_technology, science, 0.20). subject_weight(industrial_technology, ict, 0.15).
subject_weight(agriculture, agriculture, 0.40). subject_weight(agriculture, science, 0.25). subject_weight(agriculture, biology, 0.20). subject_weight(agriculture, math, 0.15).
subject_weight(criminology, social_science, 0.35). subject_weight(criminology, english, 0.25). subject_weight(criminology, research, 0.20). subject_weight(criminology, politics, 0.20).

% Competency aliases reuse a grade only when the student entered that subject.
subject_competency(creative_writing, creativity).
subject_competency(ict, technical).
subject_competency(science, agriculture).
subject_competency(biology, science).
subject_competency(chemistry, science).

preparation_need(computer_engineering, 'Review physics and advanced mathematics foundations.').
preparation_need(civil_engineering, 'Review physics and advanced mathematics foundations.').
preparation_need(mechanical_engineering, 'Review physics and advanced mathematics foundations.').
preparation_need(electrical_engineering, 'Review physics and advanced mathematics foundations.').
preparation_need(electronics_engineering, 'Review physics, circuits, and advanced mathematics foundations.').
preparation_need(medical_technology, 'Review laboratory science, biology, and chemistry foundations.').
preparation_need(pharmacy, 'Review chemistry and biology foundations.').
preparation_need(accountancy, 'Review introductory accounting and business mathematics.').
preparation_need(_, 'Review the target college curriculum and strengthen any prerequisite subjects.').

system_weight(academic, 0.90).
system_weight(alignment, 0.10).
minimum_evidence(0.25).

% Convenient classroom-facing views of the richer course/6 records above.
course(Id, Name, Abbreviation) :- course(Id, Name, Abbreviation, _, _, _).
course_description(Id, Description) :- course(Id, _, _, _, Description, _).
career_opportunity(Id, Career) :- course(Id, _, _, _, _, Careers), member(Career, Careers).
aligned(Strand, CourseId) :- aligned(Strand, CourseId, _, _).
academic_strength(Grades, Subject, Grade) :-
    is_dict(Grades), get_dict(Subject, Grades, Grade), number(Grade).
alignment_score(Strand, CourseId, Score) :- alignment_score(Strand, CourseId, _, Score).
