# Terraform Destroy / Recovery

## 概要

Terraformによるインフラリソースの削除および再構築を検証する。

環境別に分離されたTerraform Stateを利用し、特定の環境を独立して削除・復旧できることを確認する。

## 検証手順

1. DEV・STG・PROD環境の稼働状況を確認する。
2. 各環境のコンテナIDを取得する。
3. `terraform plan -destroy`によって削除対象を確認する。
4. `terraform destroy`によってDEV環境を削除する。
5. STG・PROD環境の稼働状況を確認する。
6. `terraform apply`によってDEV環境を再構築する。
7. 再構築前後のコンテナIDを比較する。
8. 全環境に対して`terraform plan`を実行する。

## 検証結果

- DEV環境のインフラリソースの再構築に成功した。
- 再構築前後でDEV環境のコンテナIDおよびネットワークIDが変更されたことを確認した。
- 既存のTerraform構成ファイルを利用して同一構成を再現できることを確認した。
- DEV・STG・PROD・LOCALの全環境において構成差分がないことを確認した（No changes）。

## 注意事項

Terraformによるインフラの再構築は、削除されたデータの復元を保証するものではない。

本番環境では、削除保護、バックアップ、アクセス権限管理および事前の影響調査が必要となる。

## 目的

Infrastructure as Codeによるインフラ構成の再現性を理解し、環境単位での安全な削除・復旧およびインフラ運用に関する基礎知識を習得する。
