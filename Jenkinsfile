pipeline {
    agent any
    parameters {
        choice(
            name: 'ACTION',
            choices: ['plan', 'apply'],
            description: 'Select the action to perform'
        )
        string(
            name: 'BRANCH',
            defaultValue: 'main',
            description: 'Enter the branch name to checkout'
        )
    }
    stages {
        stage('Checkout') {
            steps {
                checkout scmGit(
                    branches: [[name: "*/${params.BRANCH}"]],
                    extensions: [],
                    userRemoteConfigs: [[url: 'https://github.com/sarita-shinde-2025/Terraform_Automation_using_JenkinsPipeline.git']]
                )
            }
        }

        stage("terraform init") {
            steps {
                sh("terraform init -reconfigure")
            }
        }

        stage("Action") {
            steps {
                script {
                    switch (params.ACTION) {
                        case 'plan':
                            echo 'Executing Plan...'
                            sh "terraform plan -lock=false"
                            break
                        case 'apply':
                            echo 'Executing Apply...'
                            sh "terraform apply -lock=false -auto-approve"
                            break
                        default:
                            error 'Unknown action'
                    }
                }
            }
        }
    }
}
