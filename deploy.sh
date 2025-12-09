

sudo docker build . -f Dockerfile -t brandname-web:13

sudo docker service update  --image brandname-web:13  brandname-web

# sudo docker service create --name brandname-web   -d -p 8087:80 brandname-web:1

# sudo docker run --name alex_admin_19   --restart always  -d -p 8089:80 alex-admin:19
