# 🧪 Sandbox

Prywatne repozytorium testowe do nauki Gita, wspólnej pracy na branchach (Pull Requests, Code Review) oraz przechowywania luźnych skryptów w **Lua**, **Python** i **C++**.

---

## 📂 Struktura projektu

| Folder | Opis | Przykładowe pliki |
| :--- | :--- | :--- |
| **`api/`** | Zapytania HTTP, autoryzacja, rate limiting, webhooki oraz mechanizmy ponawiania prób | `request.cpp`, `auth.py`, `rate_limiter.lua`, `retry.lua`, `endpoints.json` |
| **`bots/`** | Moduły dla botów tekstowych, routery komend i auto-respondery | `command_router.lua`, `auto_responder.py` |
| **`data/`** | Przykładowe zbiory danych testowych oraz skrypty do ich parsowania | `users.json`, `stats.csv`, `csv_parser.lua` |
| **`utils/`** | Narzędzia pomocnicze, generatory identyfikatorów oraz walidatory danych | `id_generator.lua`, `validator.lua` |

---

## ⚙️ Zasady pracy w repozytorium

1. **Issues** – nowe pomysły i zadania zapisujemy jako *Issue* przed rozpoczęciem pracy.
2. **Branche** – zmiany wprowadzamy na osobnych gałęziach (np. `feat/nazwa-funkcji`), bez bezpośredniego pushowania na `main`.
3. **Pull Requests & Review** – każda zmiana trafia na `main` przez *Pull Request* po sprawdzeniu przez drugą osobę.
4. **Powiadomienia** – repozytorium jest połączone z webhookiem na Discordzie, który na bieżąco raportuje wszystkie commity, PR-y i Issues.

---

## 👥 Autorzy

* **[@ablutd2-sketch](https://github.com)**
* **[@przerail7](https://github.com)**
