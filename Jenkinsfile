pipeline {
    agent any

    tools {
        jdk 'Java21'
        maven 'Maven'
    }

    stages {

        stage('Checkout Code') {
            steps {
                echo 'Pulling code from GitHub'
                git branch: 'main',
                    url: 'https://github.com/Kamal216/myspringbootproj.git'
            }
        }

        stage('Build Project') {
            steps {
                echo 'Building Spring Boot project'
                bat 'mvn clean package'
            }
        }

        stage('Build Docker Image') {
            steps {
                echo 'Building Docker image'
                bat 'docker build -t springbootdemo .'
            }
        }

        stage('Run Docker Container') {
            steps {
                echo 'Running Docker container'
                bat '''
                docker stop springbootdemo-container || exit 0
                docker rm springbootdemo-container || exit 0
                docker run -d -p 8081:8080 --name springbootdemo-container springbootdemo
                '''
            }
        }
    }

    post {
        success {
            echo 'Pipeline executed SUCCESSFULLY'
        }
        failure {
            echo 'Pipeline FAILED'
        }
    }
}