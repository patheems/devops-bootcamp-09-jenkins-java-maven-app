#!/usr/bin/env groovy

pipeline {   
    agent any
    stages {
        stage("test") {
            steps {
                script {
                    echo "Testing the application..."

                }
            }
        }
        stage("build") {
            steps {
                script {
                    echo "Building the application..."
                }
            }
        }

        stage("deploy") {
            steps {
                script {
                    echo "Deploying the application..."
                    def dockerCmd = 'docker run -d -p 3000:3080 justphit/demo-app:react-nodejs-1.0'
                    withCredentials([string(credentialsId: 'ec2-instance-host', variable: 'EC2_HOST')]) {
                        sshagent(credentials: ['ec2-instance-key']) {
                            sh "ssh -o StrictHostKeyChecking=no ec2-user@\$EC2_HOST ${dockerCmd}"
                        }
                    }
                }
            }
        }               
    }
} 
