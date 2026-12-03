cd /home/user/www/tex-latex

docker run --rm \
  --user "$(id -u):$(id -g)" \
  -v "$PWD:/work" \
  compline-tex dom_compl.tex
