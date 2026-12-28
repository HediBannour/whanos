FROM jenkins/jenkins:lts

USER root

RUN apt-get update && \
    apt-get install -y \
        apt-transport-https \
        ca-certificates \
        curl \
        gnupg && \
    curl -fsSL https://download.docker.com/linux/debian/gpg | gpg --dearmor -o /usr/share/keyrings/docker-archive-keyring.gpg && \
    echo "deb [arch=amd64 signed-by=/usr/share/keyrings/docker-archive-keyring.gpg] https://download.docker.com/linux/debian $(. /etc/os-release && echo $VERSION_CODENAME) stable" > /etc/apt/sources.list.d/docker.list && \
    apt-get update && \
    apt-get install -y docker-ce-cli && \
    rm -rf /var/lib/apt/lists/*

COPY jenkins.yml /var/jenkins_home/jenkins.yaml
COPY job_dsl.groovy /var/jenkins_home/job_dsl.groovy
COPY language.sh /var/jenkins_home/
COPY whanos.sh /var/jenkins_home/
COPY plugins.txt /usr/share/jenkins/ref/plugins.txt

RUN chmod +x /var/jenkins_home/*.sh

RUN jenkins-plugin-cli --plugin-file /usr/share/jenkins/ref/plugins.txt

ENV CASC_JENKINS_CONFIG=/var/jenkins_home/jenkins.yaml

USER jenkins
