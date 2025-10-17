###Stage Build

FROM quay.io/strimzi/maven-builder as builder

WORKDIR /app

COPY . . 

RUN mvn clean install package -Dskiptest

###Stage RUN

FROM quay.io/joget/hashgraph-tomcat9

COPY --from=builder /app/target/*.war /usr/local/tomcat/webapps