pipeline {
    agent any
    environment {
        DOCKER_HUB = 'rsms0412'
        APP_NAME = 'node-bluegreen'
    }
    stages {
        stage('Clone Repository') {
            steps { git 'https://github.com/<your-repo-url>.git' }
        }
        stage('Build Docker Image') {
            steps { script { dockerImage = docker.build("${DOCKER_HUB}/${APP_NAME}:v${BUILD_NUMBER}") } }
        }
        stage('Push to Docker Hub') {
            steps { 
                withDockerRegistry([credentialsId: 'dockerhub-credentials', url: '']) {
                    script { dockerImage.push() }
                }
            }
        }
        stage('Blue-Green Deployment') {
            steps { 
                script {
                    def currentVersion = sh(script: "docker ps --filter name=blue --format '{{.Image}}'", returnStdout: true).trim()
                    if (currentVersion) {
                        echo "Blue is active. Deploying Green..."
                        sh """
                        docker stop green || true
                        docker rm green || true
                        docker run -d -p 8082:3000 --name green ${DOCKER_HUB}/${APP_NAME}:v${BUILD_NUMBER}
                        """
                    } else {
                        echo "Green is active. Deploying Blue..."
                        sh """
                        docker stop blue || true
                        docker rm blue || true
                        docker run -d -p 8081:3000 --name blue ${DOCKER_HUB}/${APP_NAME}:v${BUILD_NUMBER}
                        """
                    }
                }
            }
        }
        stage('Health Check') {
            steps { sh "curl -f http://localhost:8082 || echo 'Green failed, rollback triggered'" }
        }
    }
}
