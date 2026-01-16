FROM openjdk:17.0.2-jdk

WORKDIR /app

COPY target/springbootdemo-0.0.1-SNAPSHOT.jar /app/SpringbootdemoApplication.jar

ENTRYPOINT ["java","-jar","/app/SpringbootdemoApplication.jar"]


