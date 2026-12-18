resource "aws_lambda_function" "example" {
  function_name = "example_lambda"
  role = aws_iam_role.iam_for_lambda.arn
  handler = "lambda_function.lambda_handler"
  runtime = "python3.9"

  filename = "lambda_function.zip"

  source_code_hash = filebase64sha256("lambda_function.zip")
}

resource "aws_iam_role" "iam_for_lambda" {
  name = "iam_for_lambda"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          Service = "lambda.amazonaws.com"
        }
      },
    ]
  })
}

resource "aws_iam_role_policy" "policy_for_lambda" {
  name = "policy_for_lambda"
  role = aws_iam_role.iam_for_lambda.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = [
          "logs:CreateLogGroup",
          "logs:CreateLogStream",
          "logs:PutLogEvents",
          "events:InvokeFunction"
        ]
        Effect   = "Allow"
        Resource = "*"
      },
    ]
  })
}

resource "aws_iam_role" "scheduler_role" {
  name = "eventbridge-scheduler-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"

    Statement = [
      {
        Effect = "Allow"

        Principal = {
          Service = "scheduler.amazonaws.com"
        }

        Action = "sts:AssumeRole"
      }
    ]
  })
}

resource "aws_iam_role_policy" "scheduler_policy" {
  name = "scheduler_policy"
  role = aws_iam_role.scheduler_role.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = [
          "lambda:InvokeFunction"
        ]
        Effect   = "Allow"
        Resource = "*"
      },
    ]
  })
}


resource "aws_scheduler_schedule" "job" {
  name                = "run-lambda-job"
  schedule_expression = "cron(0 9 * * ? *)"
  flexible_time_window { mode = "OFF" }
  target { 
    arn = aws_lambda_function.example.arn
      role_arn = aws_iam_role.scheduler_role.arn
      }
}

#Create S3 Bucket
resource "aws_s3_bucket" "example-1" {
  bucket = "lupin-eventbridge-demo-2026-12345"
}

#Enable EventBridge notifications in S3
resource "aws_s3_bucket_notification" "example" {
  bucket      = aws_s3_bucket.example-1.id
  eventbridge = true
}

#Create EventBridge Rule
resource "aws_cloudwatch_event_rule" "s3_event" {
  name        = "s3-eventbridge-rule"
  description = "Trigger Lambda when an object is uploaded to S3"

  event_pattern = jsonencode({
    source = [
      "aws.s3"
    ]

    detail-type = [
      "Object Created"
    ]

    detail = {
      bucket = {
        name = [
          aws_s3_bucket.example-1.id
        ]
      }
    }
  })
}

#Attach Lambda as EventBridge Target
resource "aws_cloudwatch_event_target" "lambda_target" {
  rule      = aws_cloudwatch_event_rule.s3_event.name
  target_id = "SendToLambda"
  arn       = aws_lambda_function.example.arn
}

#Give EventBridge permission to invoke Lambda
resource "aws_lambda_permission" "allow_eventbridge" {
  statement_id  = "AllowExecutionFromEventBridge"
  action        = "lambda:InvokeFunction"
  function_name = aws_lambda_function.example.function_name
  principal     = "events.amazonaws.com"
  source_arn   = aws_cloudwatch_event_rule.s3_event.arn
}