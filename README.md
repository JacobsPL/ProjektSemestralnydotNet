# System przetwarzania zamówień

## Opis projektu
Aplikacja do obsługi zamówień klientów.

## Technologie
- C#
- .NET 10
- ASP.NET Core Web API
- CSS
- Razor

## Uruchomienie

### - Uruchomienie Frontendu
W folderze z plikiem FProjektSemestralnydotNet.sln trzeba uruchomić

dotnet watch --project ProjektSemestralnydotNet.Web
A jak nie działą to to:

ASPNETCORE_ENVIRONMENT=Development dotnet run --project ProjektSemestralnydotNet.Web
W konsoli wyswietli na jakim porcie uruchomiona jest frontend - domyślnie :5000

### - Baza danych

Baza danych działa najlepiej z clientem DBeaver:
https://dbeaver.io/download/


1. Pobierz aktualną wersję projektu (git pull).
2. Uruchom DBeaver.
3. Wybierz New Database Connection.
4. Wyszukaj SQLite i kliknij Next.
5. W polu Path wskaż plik database/order_system.db.
6. Kliknij Test Connection.
7. Pobierz sterowniki, jeżeli program tego wymaga.
8. Kliknij Finish.

Note: Baza danych nie wymaga hasła do połączenia