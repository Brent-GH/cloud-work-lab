# Create IAM user in Terraform

resource "aws_iam_user" "user_name" {
         name = "brent-admin"
}
resource "aws_iam_policy" "iam_policy" {
         name       =  "s3-read-only"
         policy     = jsonencode ({
         Version    = "2012-10-17"
         Statement  = [{
         Effect     = "Allow"
         Action     = ["s3:GetObject","s3:ListBucket"]
         Resource    = "*"
}]
})
}
resource "aws_iam_user_policy_attachment" "iam_attachment" {
         user       = aws_iam_user.user_name.name
         policy_arn = aws_iam_policy.iam_policy.arn
} 
 

