mapfile -t usernames < test_users.txt
mapfile -t passwords < test_pass.txt

for name in "${usernames[@]}"; do
    for pass in "${passwords[@]}"; do
        printf 'Trying username=%q password=%q\n' "$name" "$pass" >> results.txt
        curl -sS -X POST \
          --data-urlencode "username=$name" \
          --data-urlencode "password=$pass" \
          http://localhost:8000/login >> results.txt
        printf '\n' >> results.txt
    done
done