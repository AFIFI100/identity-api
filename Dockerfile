FROM mcr.microsoft.com/dotnet/sdk:8.0-alpine AS build 

WORKDIR /src

COPY Identity.API/*.csproj ./Identity.API/

WORKDIR /src/Identity.API

RUN dotnet restore

COPY Identity.API/. .

RUN dotnet publish -c Release -o /app/publish

FROM mcr.microsoft.com/dotnet/aspnet:8.0-alpine

WORKDIR /app

RUN addgroup -S appgroup && adduser -S appuser -G appgroup

COPY --from=build /app/publish .

USER appuser

ENTRYPOINT ["dotnet", "Identity.API.dll"]
