
FROM mcr.microsoft.com/dotnet/sdk:10.0 AS build
WORKDIR /src

# TODO 1 : Copier le fichier .csproj
COPY src/LibraryApi/LibraryApi.csproj src/LibraryApi/

# TODO 2 : Restaurer les dépendances
RUN dotnet restore src/LibraryApi/LibraryApi.csproj

COPY . .

RUN dotnet publish src/LibraryApi/LibraryApi.csproj -c Release -o /app/publish

FROM mcr.microsoft.com/dotnet/aspnet:10.0 AS runtime
WORKDIR /app

# TODO 3 : Exposer le port 8080
EXPOSE 8080

COPY --from=build /app/publish .

ENTRYPOINT ["dotnet", "LibraryApi.dll"]
