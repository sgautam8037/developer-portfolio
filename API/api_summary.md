

\# API Interaction Summary



\## 1. What is a REST API?



A REST API (Representational State Transfer Application Programming Interface) allows different software applications to communicate with each other over the internet using HTTP methods. It enables applications to request, send, and exchange data in formats such as JSON.



\## 2. HTTP Status Codes Observed



\- \*\*200 OK:\*\* Indicates that the request was successful and the server returned the requested data.

\- \*\*404 Not Found:\*\* Indicates that the requested resource could not be found on the server.



\## 3. jq Filter Used



Command:



```bash

cat API/github\_profile.json | jq '{name:.name, repos:.public\_repos, followers:.followers, joined:.created\_at}'

```



Explanation:



\- `cat API/github\_profile.json`: Reads the saved GitHub profile JSON file.

\- `|`: Passes the output to the next command.

\- `jq`: Processes and extracts information from JSON data.

\- `.name`: Extracts the GitHub profile name.

\- `.public\_repos`: Extracts the number of public repositories.

\- `.followers`: Extracts the number of followers.

\- `.created\_at`: Extracts the account creation date.

\- `{...}`: Creates a new JSON object containing the selected fields.



\## 4. API Data Files



The following API responses were fetched and saved:



1\. `github\_profile.json` – Contains my public GitHub profile information.

2\. `sample\_posts.json` – Contains public sample posts fetched from JSONPlaceholder.



The JSONPlaceholder API returned 100 posts successfully.



