AWS_ACCESS_KEY_ID=<Access Key Goes Here>
export AWS_ACCESS_KEY_ID
AWS_SECRET_ACCESS_KEY=<Secret Key Goes Here>
export AWS_SECRET_ACCESS_KEY
date >> awsbackup.log
aws s3 cp /var/sfp-1.0.8/game/characters/ s3://<S3 Bucket Name>/sof/characters/ --include "*.dat" --recursive >> /home/SoFUser/awsbackup.log
aws s3 cp /var/sfp-1.0.8/data/sfp/ s3://<S3 Bucket Name>/sof/data/ --include "*.kvf" --recursive >> /home/SoFUser/awsbackup.log
