# fst-nix

Nix examples as startings points for Nix beginners.

## Create a Flake

### Hello World Flake

```zsh
mkdir hello-world
cd hello-world
touch hello-world
```

```nix
{
  outputs = {
    hello = "Hello, World!";
  }
}
```

Evaluate the flake:

```zsh

$ nix eval .#hello
"Hello, World!"
```

### Sub-Flake

create a sub-flake:

```zsh

mkdir sub
touch sub/flake.nix
```

```
.
├── hello-world
│   ├── flake.lock
│   ├── flake.nix
│   └── sub
│       └── flake.nix
```

`.sub/flake.nix` exports a function `add_a_b` that take two arguments and return their sum:

```nix ./sub/flake.nix

{
  outputs = _inputs: {
    add_a_b = a: b: a + b;
  };
}
```

In `flake.nix` specify `sub` directory in inputs section:

```nix ./flake.nix
{
  inputs = {
    sub_flake.url = "path:./sub";
  };
  outputs = { sub_flake, ... }: {
    sum_1_2 = sub_flake.add_a_b 1 2;
  }
}
```


## Overlays

We can expand Nixpkgs using overlays; apply patches or add new packages to Nixpkgs .

