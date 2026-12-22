
pipeline {
    agent any

    parameters {
        choice(
            name: 'ACTION',
            choices: ['init', 'plan', 'apply', 'destroy'],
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
                        withCredentials([
                            string(credentialsId: 'azure-subscription-id', variable: 'ARM_SUBSCRIPTION_ID'),
                            string(credentialsId: 'azure-client-id', variable: 'ARM_CLIENT_ID'),
                            string(credentialsId: 'azure-client-secret', variable: 'ARM_CLIENT_SECRET'),
                            string(credentialsId: 'azure-tenant-id', variable: 'ARM_TENANT_ID')
                        ]) {
                            if (params.ACTION == 'init') {
                                echo 'Terraform Init completed successfully.'
                            } else if (params.ACTION == 'plan') {
                                bat 'terraform plan -var="subscription_id=%ARM_SUBSCRIPTION_ID%"'
                            } else if (params.ACTION == 'apply') {
                                input message: 'Approve Terraform Apply?'
                                bat 'terraform apply -auto-approve -var="subscription_id=%ARM_SUBSCRIPTION_ID%"'
                            } else if (params.ACTION == 'destroy') {
                                input message: 'Approve Terraform Destroy?'
                                bat 'terraform destroy -auto-approve -var="subscription_id=%ARM_SUBSCRIPTION_ID%"'
                            }
                        }
                    }
                }
            }
        }
    }
    post {
        success {
            echo 'Pipeline completed successfully.'
        }
        failure {
            echo 'Pipeline failed. Check console output.'
        }
        always {
            echo 'Pipeline execution finished.'
        }
    }
}
