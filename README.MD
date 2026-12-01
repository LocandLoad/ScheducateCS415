# Scheducate

## Definition of Done

A backlog item is Done when:
- [ ] Code is committed with a descriptive commit message.
- [ ] All relevant tests are passing.
- [ ] Related documentation is updated.

## How to Set Up Scheducate

### Prerequisites
- Visual Studio 2022 or later with the following workloads:
  - ASP.NET and web development
  - .NET desktop development
  - Data storage and processing
- .NET 9.0 SDK installed.
- Docker (if running the containerized application).

### Installation
1. Clone the repository.
2. Open the `Scheducate.sln` file in Visual Studio.
3. Open the terminal from the View menu.
4. Navigate to the application project:

   cd Scheducate

5. Install the Entity Framework Core CLI tool:

   dotnet tool install --global dotnet-ef

6. Apply database migrations:

   dotnet ef database update

7. In Visual Studio, right-click the `Scheducate` project and select **Set as Startup Project**.
8. Click the green Start arrow to build and run the application.

## Testing

Scheducate uses automated tests to verify application functionality and help prevent regressions when changes are introduced.

The test project is `Scheducate.Tests`, which uses:
- **xUnit** for automated test execution and assertions.
- **ASP.NET Core WebApplicationFactory** for integration testing.
- **In-memory SQLite** for isolated test database operations.
- **Coverlet** for collecting code coverage information.
- **Fake authentication** for testing authenticated application functionality.

Tests run in a separate Testing environment and use an isolated in-memory database rather than modifying the development database.

### How to Run Automated Tests

1. Open a terminal.
2. Navigate to the repository root (`ScheducateCS415`).
3. Navigate to the test project:

   cd Scheducate.Tests

4. Run the complete automated test suite:

   dotnet test

5. To build the solution independently, run:

   dotnet build

The test command automatically discovers and executes the available tests, reporting the number of passed, failed, and skipped tests.

### How to Collect Code Coverage

Code coverage measures how much of the application's code is executed during automated testing.

1. Navigate to the `Scheducate.Tests` directory.
2. Run the test suite with coverage collection enabled:

   dotnet test --collect:"XPlat Code Coverage"

3. Install ReportGenerator if it is not already installed:

   dotnet tool install --global dotnet-reportgenerator-globaltool

   - If already installed, update it with:

   dotnet tool update --global dotnet-reportgenerator-globaltool

4. Generate an HTML coverage report:

   reportgenerator "-reports:TestResults/**/coverage.cobertura.xml" "-targetdir:coveragereport" "-reporttypes:Html"

5. Navigate to the generated report:

   ScheducateCS415/Scheducate.Tests/coveragereport/index.html

6. Open `index.html` in a browser to view the coverage report.
The report provides an overview of code coverage, including covered and uncovered lines and branches.

**Note:** Coverage output is generated locally. The `TestResults/` and `coveragereport/` directories should not be committed to the repository.

## Docker

### Building the Docker Image

From the directory containing the Dockerfile, run:

docker build -t scheducate .

### Running the Docker Container

Run the container with the database password configured:

docker run --rm -p 8080:8080 -e "SQLPassword=(actual password)" scheducate

Replace `(actual password)` with the appropriate database password.

### Accessing the Application

Once the container is running, navigate to:

http://localhost:8080