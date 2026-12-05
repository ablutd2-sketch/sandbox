# 🧪 Sandbox

![Sandbox CI](https://github.com)

Publiczne repozytorium testowe do nauki Gita, wspólnej pracy na branchach (Pull Requests, Code Review, `CODEOWNERS`), automatyzacji CI/CD oraz przechowywania modułów narzędziowych w **Lua**, **Python**, **C++**, **C**, **Ruby**, **React (JSX)** oraz **HLSL**.

📖 **Pełna dokumentacja i poradniki:** [Zobacz zakładkę Wiki](https://github.com)

---

## 📂 Struktura projektu

| Folder | Opis | Przykładowe pliki |
| :--- | :--- | :--- |
| **`api/`** | Zapytania HTTP, autoryzacja, cache TTL, rate limiting, retry, webhooki i logger middleware | `request.cpp`, `auth.py`, `cache.lua`, `rate_limiter.lua`, `retry.lua`, `webhooks/`, `middleware/` |
| **`bots/`** | Moduły dla botów tekstowych, routery komend i auto-respondery | `command_router.lua`, `auto_responder.py` |
| **`console/`** | Narzędzia terminalowe, parser argumentów CLI, kolorowe logi ANSI i generator tabelek ASCII | `arg_parser.cpp`, `ansi_logger.py`, `table_printer.lua` |
| **`core/`** | Struktury danych niskiego poziomu, kolejki FIFO, stosy LIFO, sumy kontrolne i dzienniki audytowe | `ring_buffer.cpp`, `checksum.c`, `queue.lua`, `stack.lua`, `audit_log.py` |
| **`data/`** | Przykładowe zbiory danych testowych, agregatory statusu oraz skrypty do parsowania | `users.json`, `stats.csv`, `csv_parser.lua`, `health_check.py` |
| **`math/`** | Obliczenia wektorowe 3D, funkcje interpolacji oraz algorytmy liczb pierwszych | `vector3.cpp`, `interpolator.lua`, `primes.py` |
| **`net/`** | Parser adresów URL, walidator IPv4 oraz generator nagłówków pakietów sieciowych | `url_parser.cpp`, `ip_validator.py`, `packet_builder.lua` |
| **`security/`** | Szyfrowanie tekstu, generatory tokenów API oraz podpisy HMAC | `cipher.lua`, `token_gen.py` |
| **`shaders/`** | Shadery graficzne i efekty post-processingu | `scanline.hlsl` |
| **`src/`** | Główna logika systemowa, wielowątkowość, szyna zdarzeń, menedżer zadań i informacje o wersji | `thread_pool.cpp`, `task_manager.lua`, `version_info.lua`, `event_bus.py` |
| **`ui/`** | Reużywalne komponenty interfejsu użytkownika w React (JSX) | `StatusCard.jsx`, `LogConsole.jsx`, `MetricBadge.jsx`, `CommandInput.jsx` |
| **`utils/`** | Narzędzia pomocnicze, parsery `.ini`, formatowanie tekstu, generatory ID i walidatory | `ini_parser.cpp`, `text_formatter.rb`, `id_generator.lua`, `validator.lua` |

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
