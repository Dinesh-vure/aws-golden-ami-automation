pipeline {
    agent any

    stages {

        stage('Checkout') {
            steps {
                echo 'Checking out Golden AMI project'
                checkout scm
            }
        }

        stage('Packer Version') {
            steps {
                sh 'packer version'
            }
        }

        stage('Packer Validate') {
            steps {
                sh 'packer validate golden-ami.pkr.hcl'
            }
        }

        stage('Packer Initialize') {
            steps {
                sh 'packer init golden-ami.pkr.hcl'
            }
        }

        stage('Build Golden AMI') {
            steps {
                sh 'packer build golden-ami.pkr.hcl'
            }
        }
    }
}pipeline {
        stage('Packer Version') {
            steps {
                echo 'Preparing Packer build'
            }
        }

        stage('Build Information') {
            steps {
                echo 'Packer and Ansible Golden AMI automation'
            }
        }
    }
}
