$ErrorActionPreference = "Stop"

$repoRoot = Split-Path -Parent $PSScriptRoot
$releaseRoot = Join-Path $repoRoot "build\release"
$stagingDirectory = Join-Path $releaseRoot "PetCarePetHotel"
$classesDirectory = Join-Path $releaseRoot "classes"
$jarPath = Join-Path $stagingDirectory "PetCarePetHotel.jar"
$manifestPath = Join-Path $releaseRoot "MANIFEST.MF"
$archivePath = Join-Path $releaseRoot "PetCarePetHotel.zip"

foreach ($generatedPath in @($stagingDirectory, $classesDirectory)) {
    if (Test-Path $generatedPath) {
        Remove-Item -LiteralPath $generatedPath -Recurse -Force
    }
}
foreach ($generatedFile in @($manifestPath, $archivePath)) {
    if (Test-Path $generatedFile) {
        Remove-Item -LiteralPath $generatedFile -Force
    }
}

New-Item -ItemType Directory -Path $stagingDirectory -Force | Out-Null
New-Item -ItemType Directory -Path $classesDirectory -Force | Out-Null
New-Item -ItemType Directory -Path (Join-Path $stagingDirectory "lib") -Force | Out-Null

$dependencies = @(
    "flatlaf-3.8.jar",
    "mysql-connector-j-8.4.0.jar"
)

foreach ($dependency in $dependencies) {
    $dependencyPath = Join-Path $repoRoot "lib\$dependency"
    if (-not (Test-Path $dependencyPath -PathType Leaf)) {
        throw "Required dependency not found: $dependencyPath"
    }
}

& javac --release 17 -encoding UTF-8 -cp (Join-Path $repoRoot "lib\*") `
    -sourcepath (Join-Path $repoRoot "src") `
    -d $classesDirectory (Join-Path $repoRoot "src\Main.java")
if ($LASTEXITCODE -ne 0) {
    throw "Java compilation failed with exit code $LASTEXITCODE."
}

$resourceDirectory = Join-Path $repoRoot "src\resources"
if (Test-Path $resourceDirectory -PathType Container) {
    Copy-Item -Path (Join-Path $resourceDirectory "*") `
        -Destination $classesDirectory -Recurse -Force
}

@"
Manifest-Version: 1.0
Main-Class: Main
Class-Path: lib/flatlaf-3.8.jar lib/mysql-connector-j-8.4.0.jar

"@ | Set-Content -LiteralPath $manifestPath -Encoding ASCII

& jar --create --file $jarPath --manifest $manifestPath -C $classesDirectory .
if ($LASTEXITCODE -ne 0) {
    throw "JAR packaging failed with exit code $LASTEXITCODE."
}

foreach ($dependency in $dependencies) {
    Copy-Item -LiteralPath (Join-Path $repoRoot "lib\$dependency") `
        -Destination (Join-Path $stagingDirectory "lib\$dependency")
}

Copy-Item -LiteralPath (Join-Path $repoRoot "sql\schema.sql") `
    -Destination (Join-Path $stagingDirectory "schema.sql")

@"
Pet Care & Pet Hotel

Requirements: Java 17 or newer.

Run the application with in-memory data:
  java -jar PetCarePetHotel.jar

Run with MySQL:
  1. Create the petcare_db database using schema.sql.
  2. Start MySQL on localhost:3306.
  3. Run: java -jar PetCarePetHotel.jar --db

Keep the lib folder beside PetCarePetHotel.jar.
"@ | Set-Content -LiteralPath (Join-Path $stagingDirectory "README.txt") -Encoding UTF8

Compress-Archive -Path (Join-Path $stagingDirectory "*") `
    -DestinationPath $archivePath -Force

Write-Output "Release package created: $archivePath"
