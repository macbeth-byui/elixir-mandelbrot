# Elixir Mandelbrot

Create a Mandelbrot fractal (PNG) using Elixir.


## Instructions for Build and Use

Steps to build and/or run the software:

1. `mix deps.get`
2. `mid deps.compile`
3. `mix run -e "Fractal.main"`

The `fractal.png` file will be created at 1024x1024 resolution.

## Development Environment 

To recreate the development environment, you need the following software and/or libraries with the specified versions:

* Ubuntu 22.04 (WSL2)
* Elixir 1.13.4 with Erlang/OTP 24
* Vix 0.35.0

Packages:

* build-essential
* pkg-config
* libvips-dev
* erlang-dev
* elixir
* erlang

In WSL, there was a missing certificate file:

* curl -L https://curl.se/ca/cacert.pem -o ~/cacerts.pem
* export HEX_CACERTS_PATH="$HOME/cacerts.pem"

## Useful Websites to Learn More

I found these websites useful in developing this software:

* [Elixir Official Documentation](https://hexdocs.pm/elixir)
* [Vix](https://hexdocs.pm/vix)

## Future Work

The following items I plan to fix, improve, and/or add to this project in the future:

* [ ] Provide multiple colors
