#!/bin/sh
set -e

echo "==> Установка началась"
DIR="$HOME/Documents/myapp"
mkdir -p "$DIR"

cat > "$DIR/hello.sh" <<'EOT'
#!/bin/sh
echo "Привет из a-Shell!"
EOT

chmod +x "$DIR/hello.sh"
echo "==> Готово! Запуск: sh $DIR/hello.sh"
