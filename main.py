"""Interfejs graficzny systemu eksperckiego (tkinter).

GUI nie zawiera wiedzy dziedzinowej: pytania, opcje i rekomendacje pochodza
z bazy wiedzy CLIPS, a ich pelne tresci z pliku resources/texts.json.
"""
import json
import tkinter as tk
from pathlib import Path

from expert_system import ExpertSystem

TEXTS_FILE = Path(__file__).resolve().parent / "resources" / "texts.json"

BACKGROUND = "#f4f1f8"
PRIMARY = "#4b2177"
PRIMARY_HOVER = "#5e2d92"
TILE = "#ffffff"
TILE_HOVER = "#ede6f7"
TILE_BORDER = "#d6cce6"
TEXT = "#2b2233"
DISABLED = "#b9aecb"
FONT = "Segoe UI"
TILE_WRAP = 280


class Tile(tk.Frame):
    """Klikalny kafelek z tekstem odpowiedzi."""

    def __init__(self, parent, text, on_click):
        super().__init__(parent, bg=TILE, cursor="hand2",
                         highlightthickness=2, highlightbackground=TILE_BORDER)
        self.selected = False
        self.label = tk.Label(self, text=text, bg=TILE, fg=TEXT,
                              font=(FONT, 11), wraplength=TILE_WRAP,
                              justify="center", padx=16, pady=18)
        self.label.pack(fill="both", expand=True)
        for widget in (self, self.label):
            widget.bind("<Button-1>", lambda _event: on_click(self))
            widget.bind("<Enter>", lambda _event: self.paint(hover=True))
            widget.bind("<Leave>", lambda _event: self.paint(hover=False))

    def set_selected(self, selected):
        self.selected = selected
        self.paint(hover=False)

    def paint(self, hover):
        if self.selected:
            background, foreground, border = PRIMARY, "#ffffff", PRIMARY
        else:
            background = TILE_HOVER if hover else TILE
            foreground, border = TEXT, PRIMARY if hover else TILE_BORDER
        self.config(bg=background, highlightbackground=border)
        self.label.config(bg=background, fg=foreground)


class App(tk.Tk):
    def __init__(self):
        super().__init__()
        self.texts = json.loads(TEXTS_FILE.read_text(encoding="utf-8"))
        self.ui = self.texts["ui"]
        self.title(self.ui["window_title"])
        self.geometry("720x560")
        self.minsize(640, 480)
        self.configure(bg=BACKGROUND)

        header = tk.Frame(self, bg=PRIMARY, padx=20, pady=12)
        header.pack(fill="x")
        tk.Label(header, text=self.ui["window_title"], bg=PRIMARY, fg="#ffffff",
                 font=(FONT, 14, "bold")).pack(side="left")
        tk.Button(header, text=self.ui["restart"], command=self.restart,
                  bg=PRIMARY_HOVER, fg="#ffffff", activebackground=TILE_HOVER,
                  relief="flat", font=(FONT, 10, "bold"), padx=14, pady=4,
                  cursor="hand2").pack(side="right")

        self.body = tk.Frame(self, bg=BACKGROUND, padx=24, pady=20)
        self.body.pack(fill="both", expand=True)

        self.system = ExpertSystem()
        self.show_current_state()

    def clear(self):
        for widget in self.body.winfo_children():
            widget.destroy()

    def show_current_state(self):
        self.clear()
        question = self.system.pending_question()
        if question:
            self.show_question(*question)
        else:
            self.show_result()

    def heading(self, text):
        tk.Label(self.body, text=text, bg=BACKGROUND, fg=TEXT,
                 font=(FONT, 14, "bold"), wraplength=640, justify="left"
                 ).pack(anchor="w", pady=(0, 16))

    def tile_grid(self):
        grid = tk.Frame(self.body, bg=BACKGROUND)
        grid.pack(fill="x")
        grid.columnconfigure((0, 1), weight=1, uniform="tiles")
        return grid

    def place_tile(self, grid, tile, index):
        tile.grid(row=index // 2, column=index % 2, sticky="nsew", padx=6, pady=6)

    def show_question(self, question_id, selection, options):
        texts = self.texts["questions"].get(question_id, {})
        answer_texts = texts.get("answers", {})
        self.heading(texts.get("text", question_id))
        grid = self.tile_grid()

        if selection == "single":
            for index, option in enumerate(options):
                tile = Tile(grid, answer_texts.get(option, option),
                            lambda _tile, value=option: self.submit(question_id, [value]))
                self.place_tile(grid, tile, index)
            return

        tiles = {}
        next_button = tk.Button(self.body, text=self.ui["next"], state="disabled",
                                bg=PRIMARY, fg="#ffffff", disabledforeground=DISABLED,
                                activebackground=PRIMARY_HOVER, activeforeground="#ffffff",
                                relief="flat", font=(FONT, 11, "bold"), padx=20, pady=6,
                                cursor="hand2")

        def toggle(tile):
            tile.set_selected(not tile.selected)
            chosen = any(t.selected for t in tiles.values())
            next_button.config(state="normal" if chosen else "disabled")

        for index, option in enumerate(options):
            tiles[option] = Tile(grid, answer_texts.get(option, option), toggle)
            self.place_tile(grid, tiles[option], index)

        next_button.config(command=lambda: self.submit(
            question_id, [option for option, tile in tiles.items() if tile.selected]))
        next_button.pack(anchor="e", pady=(16, 0))

    def submit(self, question_id, values):
        self.system.answer(question_id, values)
        self.show_current_state()

    def show_result(self):
        games = self.system.recommendations()
        if not games:
            self.heading(self.ui["no_result"])
            return
        self.heading(self.ui["result_header"])
        grid = self.tile_grid()
        for index, game in enumerate(games):
            tile = tk.Label(grid, text=self.texts["games"].get(game, game),
                            bg=PRIMARY, fg="#ffffff", font=(FONT, 12, "bold"),
                            wraplength=TILE_WRAP, padx=16, pady=22)
            self.place_tile(grid, tile, index)

    def restart(self):
        self.system.restart()
        self.show_current_state()


if __name__ == "__main__":
    App().mainloop()
