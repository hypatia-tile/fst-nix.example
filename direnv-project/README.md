# direnv example

```bash
$ echo 'export FOO=foo' > .envrc
.envrc is not allowed

$ direnv allow
direnv: loading ~/path/to/my-project/.envrc
direnv: export +Foo

$ echo $FOO
foo

$ cd ..
direnv: unloading

$echo $FOO
# (no output)
```

Before using direnv, make sure that direnv is hooked into your shell. You can find instructions [here](https://direnv.net/docs/hook.html).

```bash
eval "$(direnv hook bash)"
```

Or for zsh:

```zsh
eval "$(direnv hook zsh)"
```


