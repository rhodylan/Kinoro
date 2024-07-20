# See https://aka.ms/customizecontainer to learn how to customize your debug container and how Visual Studio uses this Dockerfile to build your images for faster debugging.
FROM mcr.microsoft.com/dotnet/aspnet:8.0 AS base
USER app
WORKDIR /app
EXPOSE 8080
EXPOSE 8081

# Use a multi-arch image for the SDK to support both amd64 and arm64
FROM --platform=$BUILDPLATFORM mcr.microsoft.com/dotnet/sdk:8.0 AS build
ARG BUILD_CONFIGURATION=Release
WORKDIR /src

# Install Node.js
RUN apt-get update && apt-get install -y nodejs npm

# Copy project files
COPY ["kinoro.client/nuget.config", "kinoro.client/"]
COPY ["Kinoro.Server/Kinoro.Server.csproj", "Kinoro.Server/"]
COPY ["kinoro.client/kinoro.client.esproj", "kinoro.client/"]

# Restore dependencies
RUN dotnet restore "./Kinoro.Server/Kinoro.Server.csproj"

# Copy the rest of the source code
COPY . .

# Build the project
WORKDIR "/src/Kinoro.Server"
RUN dotnet build "./Kinoro.Server.csproj" -c $BUILD_CONFIGURATION -o /app/build

# Publish the project
FROM build AS publish
ARG BUILD_CONFIGURATION=Release
RUN dotnet publish "./Kinoro.Server.csproj" -c $BUILD_CONFIGURATION -o /app/publish /p:UseAppHost=false

# Final stage
FROM base AS final
WORKDIR /app
COPY --from=publish /app/publish .
ENTRYPOINT ["dotnet", "Kinoro.Server.dll"]