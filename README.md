# Sztuczna-inteligencja-projekt

Regułowy system ekspercki doradzający wybór gry planszowej (na podstawie diagramu
„I want to buy a game!”).

## Autorzy

- Jan Ślepaczuk, 164007
- Dawid Jopek, 164142

## Wersje

- Python 3.12.0 (z biblioteką standardową `tkinter` do GUI)
- clipspy 1.0.6 (zawiera silnik CLIPS 6.42)
- zależności: `requirements.txt`

## Struktura

- `kb/` – baza wiedzy w CLIPS (szablony faktów, reguły pytań i rekomendacji)
- `resources/texts.json` – pełne treści pytań, odpowiedzi i tytuły gier
- `expert_system.py` – obsługa silnika wnioskowania (clipspy)
- `main.py` – interfejs graficzny

## Uruchomienie

```
pip install -r requirements.txt
python main.py
```
