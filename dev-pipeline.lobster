# dev-pipeline.lobster
name: code-review-and-test
steps:
  - id: lint
    command: npm run lint --silent
  - id: test
    command: npm run test --silent
    stdin: $lint.stdout # 仅当 lint 通过时执行
  - id: approve_pr
    command: echo "All tests passed. Ready to create PR."
    approval: required # 在这里暂停，等待人类在飞书中点击批准
  - id: create_pr
    command: gh pr create --title "Feature: Snake Game" --body "Automated PR created by OpenClaw Pipeline"
    condition: $approve_pr.approved # 只有人类批准后才执行

