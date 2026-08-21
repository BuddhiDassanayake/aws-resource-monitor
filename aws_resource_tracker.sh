#!/bin/bash

############################################
# Author:Buddhi
# Date  :21/08/2026
#
# Version:v1
#
# This script will report the aws resource usage
############################################

set -x

# AWS S3
# AWS EC2
# AWS Lambda
# AWS IAM Users

OUTPUT_FILE = resourceTracker.txt

# list s3 buckets
echo "Print list of s3 buckets"
aws s3 ls > OUTPUT_FILE

# list EC2 instances
echo "Print list of ec2"
aws ec2 describe-instances | jq '.Reservations[].Instances[].InstanceId' >> resourceTracker

# list aws lambda
echo "Print list of lambda"
aws lambda list-functions >> OUTPUT_FILE

# list IAM users
echo "Print list of IAM users"
aws iam list-users >> OUTPUT_FILE
