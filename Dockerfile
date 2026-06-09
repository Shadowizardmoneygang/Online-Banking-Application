FROM tomcat:9-jdk11

# Remove default webapps
RUN rm -rf /usr/local/tomcat/webapps/*

# Copy web content
COPY DemoBanking/WebContent /usr/local/tomcat/webapps/ROOT

# Compile Java servlets
COPY DemoBanking/src /tmp/src
RUN mkdir -p /usr/local/tomcat/webapps/ROOT/WEB-INF/classes && \
    javac -cp /usr/local/tomcat/lib/servlet-api.jar \
          -d /usr/local/tomcat/webapps/ROOT/WEB-INF/classes \
          /tmp/src/*.java && \
    rm -rf /tmp/src

# Configure Tomcat to use Railway's PORT
RUN sed -i 's/port="8080"/port="${PORT}"/' /usr/local/tomcat/conf/server.xml

EXPOSE ${PORT:-8080}

CMD ["catalina.sh", "run"]
