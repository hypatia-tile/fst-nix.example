{
  # No input
  outputs = _: {
    now = builtins.currentTime;
    user = builtins.getEnv "USER";
  };
}
