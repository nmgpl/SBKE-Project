# Wytyczne do realizacji projektu

---

## Środowisko i konfiguracja podstawowa

- [x] **1. Maszyna wirtualna i system operacyjny**
  - Utworzenie maszyny wirtualnej w **Oracle VirtualBox**.
  - Instalacja systemu operacyjnego (**Windows 10 / 11**).

- [x] **2. Baza danych**
  - Instalacja systemu bazodanowego (**Oracle 18c XE / 21c XE**).

- [x] **3. Pliki parametrów**
  - Utworzenie dwóch plików parametrów:
    - [x] **Plik 1:** Zaproponowanie zmiany **10 parametrów** systemu bazodanowego.
    - [x] **Plik 2:** Zaproponowanie zmiany **10 parametrów** z *grupy NLS*.
  - Testowanie ustawień czytanych z pliku oraz wykonanie dokumentacji.

- [x] **4. Konfiguracja sieciowa (`listener.ora` oraz `tnsnames.ora`)**
  - Modyfikacja plików `listener.ora` oraz `tnsnames.ora`.
  - Dodanie trzech listenerów oraz odpowiadających im aliasów:
    - `Listener_1_[index_stud]` (Port: **1522**) $\rightarrow$ `Alias_1_[index_stud]`
    - `Listener_2_[index_stud]` (Port: **1544**) $\rightarrow$ `Alias_2_[index_stud]`
    - `Listener_3_[index_stud]` (Port: **1588**) $\rightarrow$ `Alias_3_[index_stud]`
  - Testowanie ustawień Listenerów oraz wykonanie dokumentacji.

---

## Kontenery (PDB), przestrzenie tabel i użytkownicy

- [x] **5. Tworzenie kontenerów (PDB)**
  - [x] Utworzenie trzech kontenerów:
    - `PDB_Nazwisko_1`
    - `PDB_Nazwisko_2`
    - `PDB_Nazwisko_3`
  - [x] Ustawienie innego kraju (lokalizacji) w każdym z nich (**PL**, **EN**, **USA**)

- [x] **6. Przestrzenie tabel (Tablespaces)**
  - Utworzenie i konfiguracja po jednej przestrzeni tabel o rozmiarze **500MB** w każdym kontenerze:
    - `PT_1` (w `PDB_Nazwisko_1`)
    - `PT_2` (w `PDB_Nazwisko_2`)
    - `PT_3` (w `PDB_Nazwisko_3`)

- [x] **7. Tworzenie użytkowników lokalnych**
  - Po jednym użytkowniku lokalnym przypisanym do odpowiedniego kontenera i przestrzeni tabel:
    - `PDB_Nazwisko_1` / `user_1_[index_stud]` $\rightarrow$ w `PT_1`
    - `PDB_Nazwisko_2` / `user_2_[index_stud]` $\rightarrow$ w `PT_2`
    - `PDB_Nazwisko_3` / `user_3_[index_stud]` $\rightarrow$ w `PT_3`

- [x] **8. Tworzenie użytkowników wspólnych (Common Users)**
  - Utworzenie dwóch użytkowników wspólnych:
    - `wspolny_1_[index_stud]`
    - `wspolny_2_[index_stud]`

---

## Połączenia, schematy i uprawnienia

- [ ] **9. Przydział listenerów i aliasów do kontenerów**
  - Przypisanie oddzielnych listenerów/aliasów dla każdego kontenera:
    - `Listener_1_[index_stud]` / `PDB_Nazwisko_1`
    - `Listener_2_[index_stud]` / `PDB_Nazwisko_2`
    - `Listener_3_[index_stud]` / `PDB_Nazwisko_3`

- [ ] **10. Testowanie połączeń w SQL Developerze**
  - Utworzenie i przetestowanie połączeń dla każdego użytkownika i kontenera z użyciem różnych Listenerów i Aliasów (wymagana dokumentacja):
    - `Listener_1_[index_stud]` / `PDB_Nazwisko_1` / `user_1_[index_stud]`
    - `Listener_2_[index_stud]` / `PDB_Nazwisko_2` / `user_2_[index_stud]`
    - `Listener_3_[index_stud]` / `PDB_Nazwisko_3` / `user_3_[index_stud]`

- [ ] **11. Instalacja schematów bazy i import danych**
  - Załadowanie danych dla poszczególnych użytkowników lokalnych:
    - `user_1_[index_stud]` – baza danych **OE** (Order Entry)
    - `user_2_[index_stud]` – baza danych **SH** (Sales History)
    - `user_3_[index_stud]` – **open data** (zbiór o wielkości **500 tys. – 1 mln wierszy**)
  - **Dokumentacja:** Udokumentowanie istnienia obiektów w odpowiednich kontenerach i przestrzeniach tabel oraz dostępu użytkowników do swoich danych.

- [ ] **12. Uprawnienia dla użytkowników wspólnych**
  - Nadanie uprawnień użytkownikom `wspolny_1_[index_stud]` oraz `wspolny_2_[index_stud]` do wszystkich kontenerów i umieszczonych tam baz danych.
  - **Dokumentacja:** Połączenie się z każdym kontenerem i udokumentowanie, że każdy wspólny użytkownik ma dostęp do udostępnionych danych w poszczególnych kontenerach.

---

## Migracja, bezpieczeństwo i obrona

- [ ] **13. Migracja kontenera (Unplug / Plug)**
  - Odłączenie kontenera `PDB_Nazwisko_3` z macierzystego systemu bazodanowego.
  - Skopiowanie i podłączenie kontenera `PDB_Nazwisko_3` w **nowym systemie / nowej maszynie wirtualnej**.
  - Sprawdzenie i udokumentowanie dostępności oraz widoczności baz/tabel.

- [ ] **14. Backup i odzyskiwanie**
  - Utworzenie backupu wewnątrz wybranego kontenera.
  - Zasymulowanie usunięcia danych i przywrócenie migawki.

- [ ] **15. Szyfrowanie danych (TDE)**
  - Zaszyfrowanie wybranej przestrzeni tabel przy użyciu **Oracle Wallet** + wykonanie testów.
  - *(Opcjonalnie)* Dodanie logowania portfelem Oracle.

- [ ] **16. Dokumentacja końcowa i obrona**
  - Przygotowanie kompletnej dokumentacji (opis działań, pliki konfiguracyjne, zrzuty ekranu) + wnioski.
  - Prezentacja działających maszyn wirtualnych – **interaktywna obrona / prezentacja projektu**.