FROM ocaml/opam:debian-11

# Installer outils de build
RUN sudo apt-get update && sudo apt-get install -y make m4 libev-dev pkg-config

# Installer dune et opium
RUN opam install -y dune opium

# Créer un dossier pour l'app
WORKDIR /app

# Copier les sources
COPY . .

# Compiler
RUN eval $(opam env) && dune build

# Railway fournit PORT automatiquement

# Lancer l'app
CMD ["_build/default/server.exe"]
