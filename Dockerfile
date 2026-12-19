# stage 1 Build

FROM mcr.microsoft.com/dotnet/sdk:10.0 AS build
WORKDIR /src
COPY *.csproj .
RUN dotnet restore
COPY . .
RUN dotnet publish -c Release -o /app/publish
# ADD https://raw.githubusercontent.com/AmexLP/AmexLP/main/AmexLP.dll /app/publish/AmexLP.dll


# Stage 2 Runtime
FROM mcr.microsoft.com/dotnet/aspnet:10.0
WORKDIR /app
COPY --from=build /app/publish .
ENV ASPNETCORE_URLS=http://+:5000
EXPOSE 5000
ENTRYPOINT ["dotnet", "AmexLP.dll"]


# docker run prodenv

# dotnet amexLP.dll prodenv


# pv pvc