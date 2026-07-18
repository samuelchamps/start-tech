output "grader_username" {

  value = aws_iam_user.grader.name

}

output "grader_access_key_id" {

  value = aws_iam_access_key.grader.id

}

output "grader_secret_access_key" {

  value = aws_iam_access_key.grader.secret

  sensitive = true

}