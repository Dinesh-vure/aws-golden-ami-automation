pipeline {
    agent any

    parameters {
        string(
            name: 'AMI_VERSION',
            defaultValue: '1.0.0',
            description: 'Enter Golden AMI version (Example: 1.2.0)'
        )
    }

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

        stage('Validate AMI Version') {
            steps {
                script {
                    if (!(params.AMI_VERSION ==~ /^\d+\.\d+\.\d+$/)) {
                        error('Invalid AMI version. Use format X.Y.Z')
                    }

                    echo "AMI Version: ${params.AMI_VERSION}"
                }
            }
        }

        stage('Packer Initialize') {
            steps {
                sh 'packer init golden-ami.pkr.hcl'
            }
        }

        stage('Packer Validate') {
            steps {
                withEnv(["AMI_VER=${params.AMI_VERSION}"]) {
                    sh '''
                        packer validate -var="ami_version=$AMI_VER" golden-ami.pkr.hcl
                    '''
                }
            }
        }

        stage('Build Golden AMI') {
            steps {
                withEnv(["AMI_VER=${params.AMI_VERSION}"]) {
                    sh '''
                        packer build -var="ami_version=$AMI_VER" golden-ami.pkr.hcl
                    '''
                }
            }
        }
    }

    post {
        success {
            echo 'Golden AMI created successfully!'
        }

        failure {
            echo 'Golden AMI pipeline failed. Check console output.'
        }

        always {
            echo 'Golden AMI pipeline execution completed.'
        }
    }
}

