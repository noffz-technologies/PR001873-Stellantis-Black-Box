================================================================================
StatusAPI for EPSON Advanced Printer Driver 6

                                Copyright (C) 2019-2023 Seiko Epson Corporation
================================================================================

1. 本ソフトウェアについて
    本パッケージはTM Seriesプリンターを使用する上で、以下のソフトウェアを提供するものです。

    1) StatusAPI
        Microsoft Windows上のアプリケーションからTM Seriesプリンターの状態を取得するための
        APIを提供します。
        本製品は単体では使用できません。お使いになるプリンターのプリンタ―ドライバー 
        (EPSON Advanced Printer Driver 6) を別途インストールしてください。

        詳細は各種マニュアルを参照ください。

    2) サポートOS
        以下のOSをサポートしています。

        Windows 11
        Windows 10
        Windows 8.1
        Windows 8
        Windows 7 SP1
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

    3) サポートプリンター
        EPSON Advanced Printer Driver 6 がサポートするプリンター


2．提供ファイル
    - APD6_StatusAPI_I_WM.zip        : 各種マニュアルとインストーラーをまとめたもの
        +--- APD6_StatusAPI_I.exe    : インストーラー
        +--- APD6_Status_ja_revD.pdf : Status APIガイド
        +--- README_JP.txt           : 本ドキュメント

    インストール方法は､同梱のStatus APIガイド(APD6_Status_ja_revD.pdf)を参照ください｡


3. その他留意点
    1) 使用方法、使用上の注意、等の詳細は、マニュアル等を参照し､ご使用ください｡

    2) ネットワークプリンターを複数のホストから共有して使用する場合には、StatusAPIのバージョン
       をそろえてください。


4. 旧バージョンからの変更点
    Rev.I
        - 通信モジュールを最新版に更新しました。

    Rev.H
        - バッテリー状態取得系のAPIに対応しました。
        - 以下の不具合を修正しました。
            - 通信が不安定な環境で、印刷不可のままとなる場合がある。

    Rev.G
        - 以下の不具合を修正しました。
            - コマンドの応答データを分割して受け取った時に、StatusAPIからアプリケーションに正しくデータを通知できない場合がある。

    Rev.F
        - 通信モジュールを最新版に更新しました。

    Rev.E
        - 以下の不具合を修正しました。
            - PC起動時にプリンターからのコマンド応答が正しく処理されず、印刷不可のままとなる場合がある。

    Rev.D
        - DM-D70のコマンドに対応しました。
        - 以下の不具合を修正しました。
            - 印刷直後にStatusAPIを使ってステータスを確認すると、電源OFFステータスが返ることがある現象に対応しました。

    Rev.C
        - 以下の不具合を修正しました。
            - 複数スレッドからBiOpenMonPrinterを同時に実行すると、ステータスを取得できない場合がある。
            - プリンターの電源OFF/ONを繰り返すと、印刷が始まらない場合がある。
            - StatusAPI for .NETでGetPrnCapability/DirectIOExを使用すると、送信するコマンドが入れ替わってしまう場合がある。

    Rev.B
        - 以下の不具合を修正しました。
            - インストール中に表示されるUIの一部が文字化けしている。
            - USB接続のプリンターを認識しない場合がある。

    Rev.A
        - 新規リリース
