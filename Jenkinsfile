pipeline {
    agent any

    parameters {
        choice(
            name: 'ACTION',
            choices: ['plan', 'apply', 'destroy'],
            description: 'Select Terraform action'
        )
    }

    stages {
        stage('Terraform Init') {
            steps {
                dir('terraform') {
                    bat 'terraform init'
                }
            }
        }

        stage('Terraform Validate') {
            steps {
                dir('terraform') {
                    bat 'terraform validate'
                }
            }
        }

        stage('Terraform Action') {
            steps {
                dir('terraform') {
                    script {
                        if (params.ACTION == 'plan') {
    withCredentials([string(credentialsId: 'azure-subscription-id', variable: 'AZURE_SUBSCRIPTION_ID')]) {
        bat 'terraform plan -var="subscription_id=%AZURE_SUBSCRIPTION_ID%"'
    }
} else if (params.ACTION == 'apply') {
                            input message: 'Approve Terraform Apply?'
                            bat 'terraform apply -auto-approve'
                        } else if (params.ACTION == 'destroy') {
                            input message: 'Approve Terraform Destroy?'
                            bat 'terraform destroy -auto-approve'
                        }
                    }
                }
            }
        }
    }
}