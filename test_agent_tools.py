import unittest
from agent_tools import build_prompt, study_plan
from backend import process_question
class AgentTests(unittest.TestCase):
    def test_plan(self):
        for n in (15,30,61,180):
            self.assertEqual(sum(study_plan(n).values()),n)
    def test_invalid_plan(self):
        for n in (0,181,True,"30"):
            with self.assertRaises(ValueError): study_plan(n)
    def test_guardrails(self):
        p=build_prompt("Explain gravity")
        self.assertIn("acknowledge uncertainty",p)
        self.assertIn("Never invent citations",p)
    def test_followup_context(self):
        p=build_prompt("Why?",history=[{"question":"What is AI?","answer":"Artificial intelligence"}])
        self.assertIn("Artificial intelligence",p)
    def test_guide_calls_tool(self):
        self.assertIn("study_plan_tool",build_prompt("Networking","guide",minutes=45))
    def test_invalid_history(self):
        self.assertEqual(process_question({"question":"Why?","history":[{}]})[0],400)
    def test_prompt_reaches_adapter(self):
        result=process_question({"question":"AI","mode":"guide"},lambda p:(True,p))
        self.assertEqual(result[0],200)
        self.assertIn("study_plan_tool",result[1]["message"])
