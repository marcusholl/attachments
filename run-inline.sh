#/bin/bash

# create the entity with inline attachment metadata
SA_ID=$(curl -s -u alice: -X POST "http://localhost:4004/odata/v4/admin/SingleAttachment" -H "Content-Type: application/json" -d "{\"name\":\"My Single Attachment\",\"myAttachment_filename\":\"image.png\"}" | jq -r .ID)
echo "SingleAttachment ID: $SA_ID"

# provide the attachment content (omit this step when testing the case where the content is missing)
# curl -X PUT -v "http://localhost:4004/odata/v4/admin/SingleAttachment(ID=$SA_ID)/myAttachment_content" -H "Content-Type: image/png" --data-binary @image.png -u "alice:"

# download the attachment
curl -v -X GET -u alice: "http://localhost:4004/odata/v4/admin/SingleAttachment(ID=$SA_ID)/myAttachment_content" --output downloaded.png
