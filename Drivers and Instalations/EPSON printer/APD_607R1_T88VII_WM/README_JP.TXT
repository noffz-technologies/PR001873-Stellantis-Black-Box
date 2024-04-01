================================================================================
EPSON Advanced Printer Driver 6 for TM-T88VII

                                Copyright (C) 2021-2023 Seiko Epson Corporation
================================================================================

1. 本ソフトウェアについて
    本パッケージはTM Seriesプリンターを使用する上で、以下のソフトウェアを提供するものです。

    1) Windows Printer Driver
        Microsoft Windows上でTM Seriesプリンターに印刷するためのプリンタードライバーです。

    2) OS
        以下のOSをサポートしています。

        Windows 11
        Windows 10
        Windows 8.1
        Windows 8
        Windows 7 SP1 (*)
        Windows Server 2022
        Windows Server 2019
        Windows Server 2016
        Windows Server 2012 R2
        Windows Server 2012
        Windows Server 2008 R2 SP1
        Windows Server 2008 SP2
        Windows Embedded 8.1 Industry
        Windows Embedded Standard 7
        Windows Embedded POSReady 7

        Windows 7でドライバーをインストールする際に警告メッセージが表示される場合があります。
        最新のセキュリティ更新を実施している環境では発生しません。


    3) サポートプリンター
        EPSON TM-T88VII

        プリンターのファームウェアバージョンによる、動作制限はありません。


2．提供ファイル
    - APD_607R1_T88VII_WM.zip             : 各種マニュアルとインストーラーをまとめたもの
        +--- APD_607R1_T88VII.exe         : インストーラー
        +--- APD6_Install_ja_revF.pdf     : 導入ガイド
        +--- APD6_Printer_ja_revD.pdf     : 使い方ガイド
        +--- APD6_Spec_T88VII_ja_revA.pdf : プリンター仕様
        +--- README_JP.txt                : 本ドキュメント

    Printer Driverのインストール方法は、同梱の導入ガイドを参照ください｡


3. その他留意点
    1) 使用方法、使用上の注意、等の詳細は、マニュアルを参照し､ご使用ください｡

    2) インストール途中でエラーが表示された場合、以下の手順を実行する事で、回復できる場合があります。
       1./uninstallオプションを指定してインストーラーを実行してください。 APD_607R1_T88VII.exe /uninstall
       2.エラーとなる要因を取り除いてください。
       3.インストーラーを実行してください。 APD_607R1_T88VII.exe

    3) ネットワークプリンターを複数のホストから共有して使用する場合には、プリンタードライバーのバージョン
       をそろえてください。

    4) StatusAPIをご使用になる場合は、StatusAPI for EPSON Advanced Printer Driver 6を別途インストールしてください。


4. 旧バージョンからの変更点
    Ver6.07R1
        - 英国セキュリティ(PSTI法)対応のプリンターをサポートしました。

    Ver6.04
        - 新規リリース
