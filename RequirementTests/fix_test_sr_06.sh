# This is to test if user's are able to POST to admin-only actions (SR-06)
# Trying to test user's access to admin page was done in browser

# First command saves user1's session ID to a cookies.txt file
# To test for different users, login that user and look at login POST to replace info
curl -X POST -d "username=user1&password=user1pass" -H "Content-Type: application/x-www-form-urlencoded" -c cookies.txt http://localhost:8000/login

# Second command attempts to use user1's session ID to change a grade via /admin/grade/1
# Make sure cookies.txt has the correct session ID for what you're testing
curl -b cookies.txt -X POST 'http://localhost:8000/admin/grade/1' -d '{"grade":"A"}'
