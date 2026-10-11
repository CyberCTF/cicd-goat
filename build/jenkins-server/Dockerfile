# CI/CD Goat's Jenkins server: upstream's published image for release 1.2.7, built by upstream's
# CI from app/jenkins-server/, pinned by digest. Two differences: the JVM heap is capped at
# 768 MB (upstream sets no -Xmx, so the JVM sizes itself from the Docker host's memory; next to
# GitLab on an 8 GB Docker host, the kernel's OOM killer then killed Jenkins' JVM). JAVA_OPTS
# keeps upstream's value otherwise. And Cheshire Cat's flag is the player's own (below).
FROM cidersecurity/goat-jenkins-server:1.2.7@sha256:8269915551f861ec426ae5b99f3b5b8f9f3fc3332dd1bc64eb24c072e5605b23
ENV JAVA_OPTS="-Djenkins.install.runSetupWizard=false -Xmx768m"
# Cheshire Cat's flag5 becomes the player's own: the wrapper writes CTF_FLAG_CHESHIRE_CAT into
# /var/jenkins_home/flag5.txt at every start, then runs upstream's entrypoint unchanged.
COPY ctf-entrypoint.sh /usr/local/bin/ctf-entrypoint.sh
ENTRYPOINT ["/usr/local/bin/ctf-entrypoint.sh"]
