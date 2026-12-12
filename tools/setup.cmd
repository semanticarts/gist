: # This script will do any configuration needed after cloning the gist git repository.
: # This is written to work with most linux shells and Windows command shell.
: # Be careful trying to modify it unless you understand how it really works.

: # Currently, this performs the following operations:
: # - Install a git pre-commit hook to enforce certain expectations prior to making a commit.
: # - Download the EDM Council RDF Toolkit serializer (rdf-toolkit.jar) if it is not already present.

:; if [ -z 0 ]; then
  @echo off
  goto :WINDOWS
fi

# Get root directory of this git repository.
base_dir=$(git rev-parse --show-toplevel)

# Print out commands so user can see what is being done.
set -x

# Copy pre-commit-hook to the git hooks directory.
cp "${base_dir}/tools/pre-commit-hook" "${base_dir}/.git/hooks/pre-commit"

# Download the pinned, checksum-verified rdf-toolkit.jar.
bash "${base_dir}/tools/download-rdf-toolkit.sh"

# Exit linux shell.
exit


:WINDOWS
CHDIR "%~dp0"
IF EXIST "tools" chdir tools
IF EXIST "pre-commit-hook" (
  copy "pre-commit-hook" ..\.git\hooks\pre-commit
) ELSE (
  echo ERROR: Could not find the "pre-commit-hook" file in %cd%.
)

REM Download the pinned, checksum-verified rdf-toolkit.jar using Git for Windows' bash.
REM Locate bash relative to git itself: "where bash" may find WSL's bash.exe instead,
REM and Git's bash is not on the PATH in a default Git for Windows installation.
SET "GIT_BASH=NOT_FOUND"
FOR /F "delims=" %%G IN ('git --exec-path') DO SET "GIT_BASH=%%G/../../../bin/bash.exe"
SET "GIT_BASH=%GIT_BASH:/=\%"
IF EXIST "%GIT_BASH%" (
  "%GIT_BASH%" download-rdf-toolkit.sh
) ELSE (
  echo ERROR: Could not find Git for Windows' bash.exe; rdf-toolkit.jar was not downloaded.
  echo Run "bash tools/download-rdf-toolkit.sh" from Git Bash to download it.
)
