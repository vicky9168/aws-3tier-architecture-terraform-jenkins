pipeline {
    agent any 
    
    stages {
        stage('checkout') {
            steps {
                git branch: 'main', url: 'https://github.com/vicky9168/aws-3tier-architecture-terraform-jenkins.git'
            }
        }
        stage('init') {
            steps {
                sh 'terraform init'
            }
        }
        stage('validate') {
            steps {
                sh 'terraform validate'                
            }
        }
        stage('plan') {
            steps {
                sh 'terraform plan'
            }
        }
        stage('action') {
            steps {
                sh 'terraform $action --auto-approve' 
            }
        }
    }
}


