#/bin/bash

# create the incident
curl -v -u alice: -X POST "http://localhost:4004/odata/v4/admin/Incidents" -H "Content-Type: application/json" -d "{\"ID\":\"$INC_ID\",\"title\":\"My Incident\"}"

# create an attachment (metadata)
ATT_ID=$(curl -v -u alice: -X POST "http://localhost:4004/odata/v4/admin/Incidents($INC_ID)/attachments" -H "Content-Type: application/json" -d '{"filename":"image.png"}' |jq -r .ID)

# provide the attachment (omit this step when testing the case where the content is missing
curl -X PUT -v  "http://localhost:4004/odata/v4/processor/Incidents(ID=$INC_ID)/attachments(ID=$ATT_ID)/content" -H "Content-Type: application/pdf" --data-binary @image.png -u "alice:"

# download the attachment 
curl -v -X GET -u alice: "http://localhost:4004/odata/v4/admin/Incidents(ID=$INC_ID)/attachments(ID=$ATT_ID)/content" --output downloaded.png
