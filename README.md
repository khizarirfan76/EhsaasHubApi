# EhsaasHub API

REST API for managing donations, staff and salary records.

**Stack:** C#, ASP.NET Core (.NET 8), Entity Framework Core, SQL Server, JWT, Swagger

## Team

University team project by Abdullah Butt, Muhammad Hassan and Muhammad Khizar Irfan.
Original repository: https://github.com/Git-of-Abdullah/EhsaasHubApi

## Setup

1. Create a `.env` file with `DB_CONNECTION_STRING`, `SUPER_SECRET` and `JWT_ISSUER`.
2. Run `dotnet ef database update`.
3. Run `dotnet run`, then open `/swagger`.

## Run in the browser (GitHub Codespaces)

1. Click **Code > Codespaces > Create codespace on main**.
2. In the terminal, run `bash start.sh`. It creates random local secrets, starts SQL Server in Docker, applies the migrations and runs the API.
3. Open the forwarded port 5143 and add `/swagger` to the address.

## Screenshots

Taken with test data.

![Swagger page listing the endpoints](screenshots/swagger.jpg)

![Staff list returned from SQL Server](screenshots/staff-response.jpg)
