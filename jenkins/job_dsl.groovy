folder('Whanos base images')
folder('Projects')

def langs = ['c', 'java', 'javascript', 'python', 'befunge']

langs.each { lang ->
    job("Whanos base images/whanos-${lang}") {
        steps {
            shell("""
                docker build -f /images/${lang}/Dockerfile.base -t localhost:5000/whanos-${lang}:latest /images/${lang}
                docker push localhost:5000/whanos-${lang}:latest
            """)
        }
    }
}

job('Whanos base images/Build all base images') {
    steps {
        langs.each { lang ->
            downstreamParameterized {
                trigger("Whanos base images/whanos-${lang}")
            }
        }
    }
}

job('link-project') {
    parameters {
        stringParam('PROJECT_NAME', '', 'Name of the project')
        stringParam('GIT_URL', '', 'Git repository URL')
    }
    steps {
        dsl {
            text('job("Projects/${PROJECT_NAME}"){scm{git(GIT_URL,"*/main")}triggers{scm("* * * * *")}steps{shell("/var/jenkins_home/whanos.sh ${PROJECT_NAME}")}}')
        }
    }
}
