# Robot Framework UI Testing Project

Automaattestimise projekt, mis kasutab Robot Framework ja SeleniumLibrary teeke Sauce Demo veebirakenduse testimiseks.

##  Projekti kirjeldus

See projekt sisaldab kolme UI testi:
1. **TC001**: Kasutaja sisselogimine ja väljalogimine
2. **TC002**: Toodete lisamine ostukorvi ja haldamine
3. **TC003**: Checkout vormi valideerimine

##  Tehnoloogiad

- **Robot Framework** 7.3.2
- **SeleniumLibrary** 6.8.0
- **Firefox** brauser
- **Python** 3.14.0

##  Installeerimine
```bash
# Paigalda vajalikud teegid
python -m pip install robotframework
python -m pip install robotframework-seleniumlibrary
python -m pip install webdriver-manager
```

##  Testide käivitamine
```bash
# Kõik testid
python -m robot --outputdir results tests/

# Üks test
python -m robot --outputdir results tests/login_test.robot

# Tag'ide järgi
python -m robot --outputdir results --include smoke tests/
```

##  Projekti struktuur
```
Robot-Framework-testing/
├── tests/                      # Testifailid
│   ├── login_test.robot
│   ├── shopping_cart_test.robot
│   └── form_validation_test.robot
├── resources/                  # Jagatud ressursid
│   └── common.robot
└── results/                    # Testide tulemused (HTML raportid)
```

##  Testide tulemused

Viimane käivitus: **3 testi, 3 läbitud, 0 ebaõnnestunud** 

##  Testitav rakendus

[Sauce Demo](https://www.saucedemo.com/) - e-kaubanduse demo rakendus testimiseks

##  Autor

**Agnes Tiit**  
Tartu Kutsehariduskeskus - Tarkvaraarendus  
2025