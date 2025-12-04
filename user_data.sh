#!/bin/bash
set -xe

# Update and install Java 21 and AWS CLI
yum update -y
yum install -y java-21-amazon-corretto-headless awscli

mkdir -p /opt/app
cd /opt/app

# Download the JAR from S3
aws s3 cp "s3://${s3_bucket}/${jar_key}" /opt/app/app.jar

# Create Spring Boot config
cat <<EOF >/opt/app/application.properties
spring.datasource.url=jdbc:mysql://${db_host}:3306/${db_name}?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC
spring.datasource.username=${db_username}
spring.datasource.password=${db_password}
spring.datasource.driver-class-name=com.mysql.cj.jdbc.Driver

spring.jpa.hibernate.ddl-auto=update
spring.jpa.properties.hibernate.dialect=org.hibernate.dialect.MySQL8Dialect

app.s3.bucket=${s3_bucket}

server.port=${app_port}
EOF

# Run the app in background using Java 21
nohup java -jar /opt/app/app.jar --spring.config.location=/opt/app/application.properties > /var/log/app.log 2>&1 &
