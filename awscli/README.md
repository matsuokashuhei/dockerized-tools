# awscli

## Installation

```
alias aws='docker run --rm -ti -v ~/.aws:/root/.aws -v $(pwd):/aws amazon/aws-cli'
```

## Usage

Login using SSO

```
aws sso login
```

Use the AWS CLI as usual

```
aws <command>
```

## For more information

https://hub.docker.com/r/amazon/aws-cli
