# Use the official .NET Core SDK image
FROM mcr.microsoft.com/dotnet/aspnet:8.0 AS base
WORKDIR /app
EXPOSE 80

FROM mcr.microsoft.com/dotnet/sdk:8.0 AS build
WORKDIR /src
COPY ["Kinoro.Server.csproj", "./"]
RUN dotnet restore "./Kinoro.Server.csproj"
COPY . .
WORKDIR "/src/"
RUN dotnet build "Kinoro.Server.csproj" -c Release -o /app/build

FROM build AS publish
RUN dotnet publish "Kinoro.Server.csproj" -c Release -o /app/publish

FROM base AS final
WORKDIR /app
COPY --from=publish /app/publish .
ENTRYPOINT ["dotnet", "Kinoro.Server.dll"]
