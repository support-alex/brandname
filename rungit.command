

eval "$(ssh-agent -s)"

ssh-add ~/.ssh/bitbucket_key

echo "Enter the message for git commit : "

read  cm

sudo git add .

sudo git commit -m "$cm"

sudo git push
