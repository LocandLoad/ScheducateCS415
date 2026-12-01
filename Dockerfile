# Runtime image
FROM mcr.microsoft.com/dotnet/aspnet:9.0 AS base
WORKDIR /app
EXPOSE 8080
ENV ASPNETCORE_HTTP_PORTS=8080

# Build image
FROM mcr.microsoft.com/dotnet/sdk:9.0 AS build
WORKDIR /src

COPY ["Scheducate/Scheducate.csproj", "Scheducate/"]
RUN dotnet restore "Scheducate/Scheducate.csproj"

COPY . .
WORKDIR /src/Scheducate

RUN dotnet publish "Scheducate.csproj" \
    -c Release \
    -o /app/publish \
    /p:UseAppHost=false

# Final runtime image
FROM base AS final
WORKDIR /app
COPY --from=build /app/publish .
ENTRYPOINT ["dotnet", "Scheducate.dll"]