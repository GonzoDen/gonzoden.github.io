#!/usr/bin/env bash
# One-time setup: creates a conda env called "website" with Ruby + Jekyll,
# so you can preview the site locally before pushing.
#
# Usage:   bash setup_env.sh
# Preview: conda activate website
#          jekyll serve
#          -> open http://localhost:4000 (Ctrl+C to stop)

set -e  # stop at the first error

ENV_NAME=website

# Jekyll is written in Ruby, so the env needs Ruby.
# compilers + make are needed because a few Jekyll dependencies build C code on install.
conda create -y -n "$ENV_NAME" -c conda-forge "ruby=3.3" compilers make

# "conda run" runs a command inside the env (more reliable in scripts than "conda activate").
# jekyll = the site generator; webrick = the small web server "jekyll serve" uses
conda run -n "$ENV_NAME" ruby -S gem install jekyll webrick

echo "Done! Run: conda activate $ENV_NAME && jekyll serve"
