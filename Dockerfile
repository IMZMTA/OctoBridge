# Builds and runs the OctoBridge API
FROM mcr.microsoft.com/dotnet/sdk:10.0 AS build
WORKDIR /src
COPY . .
RUN dotnet publish OctoBridge.Api/OctoBridge.Api.csproj -c Release -o /app/publish

FROM mcr.microsoft.com/dotnet/aspnet:10.0
WORKDIR /app
COPY --from=build /app/publish .
RUN mkdir /app/data
ENV ASPNETCORE_URLS=http://+:10000
ENV ConnectionStrings__DefaultConnection="Data Source=/app/data/OctoBridgeDatabase.db"
EXPOSE 10000
ENTRYPOINT ["dotnet", "OctoBridge.Api.dll"]
