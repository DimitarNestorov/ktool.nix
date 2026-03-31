{
  fetchFromGitHub,
  python3Packages,
  versionCheckHook,
}:

python3Packages.buildPythonApplication (finalAttrs: {
  pname = "ktool";
  version = "2.1.1";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "0cyn";
    repo = "ktool";
    rev = "adddfcd3d6a605f09ffc6306bc8520f1db62247b";
    hash = "sha256-B8BERmF7nP9RGLdeaMHth8ohvqU5JtYFIS24Fsyjr8w=";
  };

  build-system = with python3Packages; [
    poetry-core
  ];

  dependencies = with python3Packages; [
    packaging
    pygments
  ];

  nativeCheckInputs = [
    versionCheckHook
  ];
  versionCheckProgramArg = "-V";

  meta = {
    mainProgram = "ktool";
  };
})
