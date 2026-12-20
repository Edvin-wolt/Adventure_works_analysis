# AdventureWorks försäljningsanalys

Detta projekt innehåller en Jupyter Notebook som analyserar
försäljningsdata från SQL Server-databasen AdventureWorks2025.

Projektet innehåller tre försäljningsanalyser samt en
återanvändbar rapportfunktion för periodjämförelser.

## 1. Notebook

Öppna filen `AW_analys.ipynb` i Visual Studio Code.

## 2. Pythonpaket

Projektet använder följande Pythonpaket:

- pandas
- matplotlib
- sqlalchemy
- pyodbc

Samtliga nödvändiga Pythonpaket finns angivna i
`requirements.txt`.

Installera paketen genom att köra:

```bash
pip install -r requirements.txt
```

## 3. Databasanslutning

Projektet använder en lokal SQL Server-databas.

För att köra notebooken behöver du:

1. Ha SQL Server tillgänglig.
2. Ha databasen `AdventureWorks2025`.
3. Anpassa servernamn och anslutningsinställningar i
   notebookens anslutningskod.
4. Säkerställa att rätt databasdrivrutin är installerad (rekommenderar ODBC Drivers 17/18).

Anslutningen skapas med SQLAlchemy och används sedan
av funktionen `query_df()`.

## 4. Köranvisningar

1. Installera Pythonpaketen från `requirements.txt`.
2. Öppna notebooken i Visual Studio Code.
3. Välj rätt Pythonmiljö/kernel.
4. Kontrollera att databasanslutningen fungerar.
5. Kör notebooken uppifrån och ned med `Run All`.

Notebooken innehåller SQL-frågor, resultattabeller,
diagram och kontroller för både G- och VG-delen.