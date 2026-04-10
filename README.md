# 🌳 GetTree Tool

---

### 🌐 LANGUAGE: ENGLISH
**DOCUMENTATION: GetTree Tool**

GetTree is a utility designed to capture the text-based structure of your folders and files. It is built to filter out unnecessary clutter based on your settings in `GetTree_ignore.txt`.

#### ✨ MAIN FEATURES:
* **Automatic Copy:** Run the script and immediately have the result in your clipboard (Ctrl+V).
* **Smart Ignoring:** Define what you don't care about (e.g., `.git`, `node_modules`) via `GetTree_ignore.txt`.
* **Speed:** The script does not enter ignored folders at all, ensuring high performance.
* **Windows & WSL Support:** Works flawlessly even in Ubuntu/WSL environments where standard Windows commands often fail.
* **Clean Output:** Copies only the clean structure with a clear header to the clipboard, without the program logo.

#### ⚙️ INSTALLATION AND SETUP:
1. Place `GetTree.bat` and `GetTree_logic.ps1` into the root folder of your project.
2. Create the `GetTree_ignore.txt` file (if you haven't copied it already).
3. In `GetTree_ignore.txt`, write the names of folders or files you want to hide (e.g., `.git|bin|obj|file1.txt|file2.cs`).
    * Separate individual items using the `|` character.
    * You can filter both folder names and file names.

#### 🚀 HOW TO USE:
1. Run `GetTree.bat` in the folder you want to analyze.
2. Watch the console – you will see the path and the list of ignored items.
3. The result is now in your clipboard. You can paste it anywhere using (Ctrl+V).
4. If you want to save the result, type `y` in the console to create `GetTree_output.txt`. If not, press `n` and hit Enter.
5. Press any key to close the window.

#### ℹ️ ADDITIONAL INFORMATION:
* The tool automatically hides itself (`GetTree.bat`, `GetTree_logic.ps1`, etc.), so you don't have to worry about them.
* To ensure the best results in AI models, we use stable characters (`+--` and `|--`).

---

### 🇨🇿 JAZYK: ČEŠTINA
**DOKUMENTACE: GetTree Tool**

Tento nástroj slouží k získání textové struktury tvých složek a souborů. Je navržen tak, aby odfiltroval zbytečný balast, který si uživatel napíše do `GetTree_ignore.txt`.

#### ✨ HLAVNÍ FUNKCE:
* **Automatické kopírování:** Spustíš skript a hned máš výsledek v Ctrl+V.
* **Chytré ignorování:** Přes soubor `GetTree_ignore.txt` definuješ, co tě nezajímá (např. `.git`, `node_modules`).
* **Rychlost:** Skript do ignorovaných složek vůbec nevstupuje, takže nezdržuje.
* **Podpora Windows i WSL:** Funguje bezchybně i v Ubuntu/WSL prostředí, kde běžné Windows příkazy selhávají.
* **Čistý výstup:** Do schránky kopíruje jen čistou strukturu s přehlednou hlavičkou, bez loga programu.

#### ⚙️ INSTALACE A SETUP:
1. Vlož soubory `GetTree.bat` a `GetTree_logic.ps1` do hlavní složky svého projektu.
2. Vytvoř soubor `GetTree_ignore.txt` (pokud sis ho také nezkopíroval).
3. Do `GetTree_ignore.txt` zapiš názvy složek nebo souborů, které chceš skrýt (např. `.git|bin|obj|file1.txt|file2.cs`).
    * Jednotlivé položky odděluješ znakem `|`.
    * Můžeš filtrovat jak názvy složek, tak názvy souborů.

#### 🚀 JAK TO POUŽÍVAT:
1. Spusť `GetTree.bat` ve složce, kam sis všechno přesunul a kde chceš danou složku zanalyzovat.
2. Sleduj konzoli – uvidíš cestu a seznam ignorovaných věcí.
3. Výsledek je teď ve tvé schránce. Můžeš si ho kamkoliv vložit pomocí (Ctrl+V).
4. Pokud chceš výsledek i uložit, napiš v konzoli `y` a vytvoří se `GetTree_output.txt`, pokud ne, zmáčkni `n` a odentruj to.
5. Pak stačí zmáčknout jakoukoliv klávesu a okno se zavře.

#### ℹ️ DALŠÍ INFORMACE:
* Nástroj automaticky skrývá sám sebe (`GetTree.bat`, `GetTree_logic.ps1`, atd.), takže se o ně nemusíš starat.
* Pro nejlepší výsledky v AI modelech používáme stabilní znaky (`+--` a `|--`), které se nerozsypou.
