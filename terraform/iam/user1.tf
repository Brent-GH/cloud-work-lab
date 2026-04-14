# Create user in AWS

resource "aws_iam_user" "user_name2" {
          name      =  "brentos-admin"
}

resource "aws_iam_policy" "iam_policy2" {
          name      =  "s3-bucket-access"
          policy    =  jsonencode({
          Version   = "2012-10-17"
          Statement = [{
          Effect    = "Allow"
          Action    = ["s3:Listbucket","s3:GetObject"]
          Resource  = "*"
}]
})
}

resource "aws_iam_user_policy_attachment" "attachment2" {
          user          = aws_iam_user.user_name2.name
          policy_arn    = aws_iam_policy.iam_policy2.arn
}


