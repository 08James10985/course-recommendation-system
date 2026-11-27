import unittest

from app import app


class RecommendationApiTests(unittest.TestCase):
    def setUp(self):
        self.client = app.test_client()

    def test_pages_load(self):
        for path in ("/", "/assessment", "/about", "/results"):
            with self.subTest(path=path):
                self.assertEqual(self.client.get(path).status_code, 200)

    def test_strands_and_dynamic_subjects(self):
        strands = self.client.get("/api/strands")
        self.assertEqual(strands.status_code, 200)
        self.assertEqual(len(strands.json["strands"]), 5)
        subjects = self.client.get("/api/subjects?strand=stem")
        self.assertIn("calculus", {s["id"] for s in subjects.json["subjects"]})

    def test_invalid_strand_rejected(self):
        self.assertEqual(self.client.get("/api/subjects?strand=unknown").status_code, 400)

    def test_missing_grades_rejected(self):
        response = self.client.post("/api/recommend", json={"strand": "stem", "grade_level": "12", "grades": {}})
        self.assertEqual(response.status_code, 400)

    def test_out_of_range_grade_rejected(self):
        response = self.client.post("/api/recommend", json={"strand": "stem", "grade_level": "12", "grades": {"math": 101}})
        self.assertEqual(response.status_code, 400)

    def test_unknown_subject_rejected(self):
        response = self.client.post("/api/recommend", json={"strand": "stem", "grade_level": "12", "grades": {"accounting": 90}})
        self.assertEqual(response.status_code, 400)


if __name__ == "__main__":
    unittest.main()
