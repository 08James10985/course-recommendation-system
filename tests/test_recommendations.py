import unittest

from app import ask_prolog


class PrologRecommendationTests(unittest.TestCase):
    def recommend(self, strand, grades):
        return ask_prolog({"action": "recommend", "name": "Test Student", "grade_level": "12", "strand": strand, "grades": grades})

    def test_stem_science_and_math(self):
        data = self.recommend("stem", {"math": 95, "science": 94, "physics": 93, "chemistry": 91, "biology": 90, "ict": 88, "english": 85})
        self.assertEqual(len(data["recommendations"]), 5)
        self.assertEqual(data["recommendations"][0]["id"], "civil_engineering")

    def test_abm_business_strengths(self):
        data = self.recommend("abm", {"math": 90, "business_math": 97, "accounting": 98, "business_finance": 93, "organization_management": 95, "applied_economics": 92, "english": 88})
        self.assertEqual(data["recommendations"][0]["id"], "accountancy")

    def test_humss_writing_strengths(self):
        data = self.recommend("humss", {"english": 99, "creative_writing": 98, "creative_nonfiction": 96, "social_science": 83, "research": 91, "politics": 78, "social_disciplines": 88, "community_engagement": 80})
        self.assertEqual(data["recommendations"][0]["id"], "english_studies")

    def test_tvl_technical_strengths(self):
        data = self.recommend("tvl", {"math": 82, "english": 84, "science": 78, "ict": 99, "technical": 98, "research": 80})
        self.assertEqual(data["recommendations"][0]["id"], "industrial_technology")

    def test_low_evidence_is_not_recommended(self):
        data = self.recommend("stem", {"filipino": 95})
        self.assertEqual(data["recommendations"], [])

    def test_cross_strand_course_can_rank_first(self):
        data = self.recommend("abm", {"math": 98, "english": 40, "business_math": 40, "accounting": 40, "business_finance": 40, "organization_management": 40, "applied_economics": 40, "social_science": 40, "ict": 99})
        self.assertEqual(data["recommendations"][0]["id"], "industrial_technology")
        self.assertEqual(data["recommendations"][0]["alignment_class"], "cross_strand")

    def test_scores_have_explanations_and_prolog_evidence(self):
        rec = self.recommend("stem", {"math": 91, "ict": 92, "english": 90})["recommendations"][0]
        self.assertTrue(0 <= rec["score"] <= 100)
        self.assertTrue(rec["subject_breakdown"])
        self.assertTrue(rec["prolog_evidence"])

    def test_consecutive_assessments_are_isolated(self):
        stem = self.recommend("stem", {"math": 99, "ict": 99, "english": 99})
        abm = self.recommend("abm", {"accounting": 60, "business_math": 61, "english": 60})
        self.assertEqual(stem["student"]["strand"], "stem")
        self.assertEqual(abm["student"]["strand"], "abm")
        self.assertNotEqual(stem["student"]["grades"], abm["student"]["grades"])


if __name__ == "__main__":
    unittest.main()
