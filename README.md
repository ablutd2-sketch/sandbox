# 🧪 Sandbox

![Sandbox CI](https://github.com)

Publiczne repozytorium testowe do nauki Gita, wspólnej pracy na branchach (Pull Requests, Code Review, `CODEOWNERS`), automatyzacji CI/CD oraz przechowywania modułów narzędziowych w **Lua**, **Python**, **C++**, **C** oraz **HLSL**.

---

## 📂 Struktura projektu

| Folder | Opis | Przykładowe pliki |
| :--- | :--- | :--- |
| **`api/`** | Zapytania HTTP, autoryzacja, cache TTL, rate limiting, retry, webhooki i logger middleware | `request.cpp`, `auth.py`, `cache.lua`, `rate_limiter.lua`, `retry.lua`, `webhooks/`, `middleware/` |
| **`bots/`** | Moduły dla botów tekstowych, routery komend i auto-respondery | `command_router.lua`, `auto_responder.py` |
| **`console/`** | Narzędzia terminalowe, parser argumentów CLI, kolorowe logi ANSI i generator tabelek ASCII | `arg_parser.cpp`, `ansi_logger.py`, `table_printer.lua` |
| **`core/`** | Struktury danych niskiego poziomu, kolejki FIFO, sumy kontrolne oraz dzienniki audytowe | `ring_buffer.cpp`, `checksum.c`, `queue.lua`, `audit_log.py` |
| **`data/`** | Przykładowe zbiory danych testowych oraz skrypty do ich parsowania | `users.json`, `stats.csv`, `csv_parser.lua` |
| **`security/`** | Narzędzia kryptograficzne i szyfrowanie danych | `cipher.lua` |
| **`shaders/`** | Shadery graficzne i efekty post-processingu | `scanline.hlsl` |
| **`src/`** | Główna logika systemowa, wielowątkowość, szyna zdarzeń i menedżer zadań | `thread_pool.cpp`, `task_manager.lua`, `event_bus.py` |
| **`utils/`** | Narzędzia pomocnicze, parsery konfiguracji, generatory ID i walidatory danych | `ini_parser.cpp`, `id_generator.lua`, `validator.lua` |

---

## ⚙️ Zasady pracy w repozytorium

1. **Issues** – nowe pomysły i zadania zapisujemy jako *Issue* przed rozpoczęciem pracy.
2. **Branche** – zmiany wprowadzamy na osobnych gałęziach (np. `feat/nazwa-funkcji`), bez bezpośredniego pushowania na `main`.
3. **Pull Requests & CODEOWNERS** – każda zmiana trafia na `main` przez *Pull Request* z automatycznym przydzieleniem recenzenta według reguł w `.github/CODEOWNERS`.
4. **CI/CD & Powiadomienia** – repozytorium posiada automatyczne testy w **GitHub Actions** oraz integrację z webhookiem na **Discordzie**.

---

## 👥 Autorzy

* **[@ablutd2-sketch](https://github.com)**
* **[@przerail7](https://github.com)**
