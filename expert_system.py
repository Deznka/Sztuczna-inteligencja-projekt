"""Warstwa wnioskowania: obsluga silnika CLIPS przez clipspy.

Modul nie zawiera zadnej wiedzy dziedzinowej - laduje baze wiedzy z plikow
*.clp, przekazuje do niej odpowiedzi uzytkownika i odczytuje z pamieci
roboczej aktualne pytanie oraz wywnioskowane rekomendacje.
"""
from pathlib import Path

import clips

KB_DIR = Path(__file__).resolve().parent / "kb"
TEMPLATES_FILE = "templates.clp"


class ExpertSystem:
    def __init__(self, kb_dir: Path = KB_DIR):
        self.env = clips.Environment()
        self.env.load(str(kb_dir / TEMPLATES_FILE))
        for clp_file in sorted(kb_dir.glob("*.clp")):
            if clp_file.name != TEMPLATES_FILE:
                self.env.load(str(clp_file))
        self.restart()

    def restart(self):
        self.env.reset()
        self.env.run()

    def pending_question(self):
        """Zwraca (id, selection, options) aktualnego pytania albo None."""
        for fact in self.env.facts():
            if fact.template.name == "question":
                return (str(fact["id"]),
                        str(fact["selection"]),
                        [str(option) for option in fact["options"]])
        return None

    def answer(self, question_id: str, values: list[str]):
        template = self.env.find_template("answer")
        for value in values:
            template.assert_fact(question=clips.Symbol(question_id),
                                 value=clips.Symbol(value))
        self.env.run()

    def recommendations(self) -> list[str]:
        return [str(fact["game"]) for fact in self.env.facts()
                if fact.template.name == "recommendation"]
