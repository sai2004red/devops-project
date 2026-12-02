pipeline {
    agent any

    tools {
        maven '#Maven version'
    }

    stages {
        stage('1.Git Checkout') {
            steps {
                git branch: 'main', url: 'https://github.com'
            }
        }
        stage('2.Maven Unit test') {
            steps {
                sh 'mvn test'
            }
        }
        stage('3.Maven Build') {
            steps {
                sh 'mvn package'
            }
        }
        stage('4.Maven Integration test') {
            steps {
                sh 'mvn verify'
            }
        }
    }
}
