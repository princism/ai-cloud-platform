# Terraform State Locking

## 概要

PostgreSQL Backendを利用したTerraform State Lockingの動作を検証する。

複数の開発者が同一のTerraform Stateに対して同時に操作を実行した場合の排他制御について確認する。

## 検証環境

- Terraform 1.17.2
- WSL2 Ubuntu
- Docker
- PostgreSQL 16
- PostgreSQL Remote Backend
- Workspace: default

## 検証手順

1. PostgreSQL Backendへの接続を確認する。
2. 検証用のterraform_dataリソースを作成する。
3. ターミナルAでterraform applyを実行し、承認待ちの状態を維持する。
4. PostgreSQLのpg_locksからAdvisory Lockを確認する。
5. ターミナルBでterraform planを実行する。
6. State Lockによって同時操作が制限されることを確認する。
7. ターミナルAの処理を完了する。
8. State Lockが解除されたことを確認する。
9. terraform planおよびHTTPアクセスによって既存環境の正常性を確認する。

## 検証結果

- PostgreSQL Advisory Lockの取得に成功した。
- ExclusiveLockによる排他制御を確認した。
- 同一Workspaceへの同時操作が制限されることを確認した。
- lock-timeoutオプションによるロック取得処理を確認した。
- Error acquiring the state lockが発生することを確認した。

## 注意事項

複数の開発者が同一のStateを管理する場合、State Lockingを無効化するとStateの不整合が発生する可能性がある。

原則として、lock=falseによるロックの無効化は行わない。

## 目的

Remote StateおよびState Lockingを活用した安全なチーム開発環境を構築し、Infrastructure as Codeによるインフラ管理の整合性を確保する。
