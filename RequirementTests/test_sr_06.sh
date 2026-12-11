# Testing if one user can access another user's resources
curl -X POST -d "username=user1&password=user1pass" -H "Content-Type: application/x-www-form-urlencoded" -c cookies.txt http://localhost:8000/login
curl -b cookies.txt -d 'g.user["id"]=user2' -X GET 'http://localhost:8000/records'
