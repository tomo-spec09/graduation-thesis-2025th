# graduation-thesis-template-ja
【日本語版】卒業論文用テンプレート

# 卒業論文の書き方

論文の書き方について、軽く注意点をまとめておきます。

## 卒業論文作成要領(2020年度版)

1. 原稿はＡ４縦とし、少なくとも上下に 3cm、左右に 2.5cm の余白を確保して下さい
   両面印刷して製本するので，右側にも十分な余白が必要となることをご理解下さい．
2. ページ数は概ね
   > 卒業論文：30， 修士論文：50
   を上限と考えて下さい．それを大きく超える場合はご相談ください
3. 提出いただく論文にページ番号を入れる場合は，下部中央に入れて下さい．
   「卒業論文集・修士論文集」には通しのページ番号を入れますが，その通し
   ページは上部隅に入れます
4. 最初のページは「タイトルページ」にしてください
5. 概要，序文，目次，本文等は 2 ページ目から書き始めてください
6. 提出されたものをそのまま両面印刷（カラー）をして製本します
7. 印刷した際の画質などが気になる人はご相談ください

以上を踏まえて、設定の方法や注意について書きます。

1. 原稿サイズは`documentclass`のクラスオプションに指定します。
   既に`a4paper`(A4用紙)を指定してあります。
   余白は`main.tex`内の
   ```latex
   \usepackage[top=30truemm,bottom=30truemm,left=25truemm,right=25truemm]{geometry}
   ```
   にて、上(`top`)、下(`bottom`)、左(`left`)、右(`right`)の余白指定ができます。
   **デフォルトでは余白は、要領の下限の値に設定してあります。**
   LaTeXのデフォルト仕様にする場合はコメントアウト、自分で細かく調整する場合は
   下限に注意して設定してください。幅の単位にはmm(`truemm`)またはcm(`truecm`)を使います。
2. ページ数上限の設定はできないため、自分でページ数を超えないように調整してください。
   どうしても超える場合は卒論の担当者に相談しましょう。
   > コントリビューターの`PotassiumIodide`は卒業論文40ページになりましたが、相談して
   > 受理されました。提出者全体のページ数での上限を超えない範囲で調整されているようです。
3. デフォルトでページ番号は下部中央に入るようになっています。
   変更可能なので、**誤ってページ番号の配置を変更しないように注意**してください。
4. デフォルトで`\maketitle`により`src/info.tex`を元に自動生成されるようになっています。
   `main.tex`内の`\maketitle`を消したり、コメントアウトしないように注意してください。
5. デフォルトで`\whitepage`を1ページ目に挿入することで、2ページ目から本文が始まるように
   指定しています。`main.tex`内の`\whitepage`を消したり、コメントアウトしないように注意
   してください。
6. カラー印刷されるようなので、図を挿入することがあればカラーで作成することも検討しましょう。
   印刷されることを考えると、作成画像と印刷物との色の差を減らすため、`RGB`ではなく`CMYK`を
   利用して作成した方が良いかもしれません(詳しい人に尋ねてください*)。
   > 知見があればこれについて加筆・修正をお願いします。
7. LaTeXの推奨画像形式は`eps`という形式です。聞きなれませんが、`jpg`や`png`ファイルを
   添付するのは面倒だったように覚えています。馴染みのある形式だと`pdf`形式の図は挿入し
   やすいので、`png`や`svg`等で作成した画像を`eps`や`pdf`に変換するのが良いかと思います。
   画質を考えると`jpg`形式で作成するのはあまり良くないかもしれません。
   > LaTeXの仕様変更や、記述に誤りがあれば、加筆・修正お願いします。

## 卒業論文と修士論文の切り替え

### 卒業論文の場合

次のように変更してください:

- `main.tex`
  - 5行目: `\input{src/titlepage/main_grad.tex}`
  - 6行目: `\input{src/info_grad.tex}`

### 修士論文の場合

次のように変更してください:

- `main.tex`
  - 5行目: `\input{src/titlepage/main_master.tex}`
  - 6行目: `\input{src/info_master.tex}`

## 先生の敬称

〇〇教授や〇〇准教授のように役職名を具体的に書くことは避けた方が良いそうです。
無難に**〇〇先生**と書きましょう。(一応ページタイトルのテンプレートでは敬称をデフォルトで先生にしてあります。)

## セクションの割り当て

卒論の全体としては、

- 表紙
- 空白ページ
- 序論
- 目次
- **本文**
- 謝辞
- 参考文献

となっていて、本文のセクションの割り当てについてですが、例えば、

1. 体と線形代数
2. 符号理論
3. 主結果
4. まとめと今後の課題

や

1. 群・環・体・線形代数
2. 符号理論
3. 暗号理論
4. 主結果1
5. 主結果2
6. まとめと今後の課題

のように、基本的に第1節目から第2, 3節目あたりまでが予備知識、
残りの1,2節を使って主結果を示し、最後にまとめと今後の課題について軽く触れるという感じです。
普通の論文とは結構違っていて、分野ごとにセクションを設けています。

また、通常の論文とは異なり、予備知識の部分は主結果に用いないものでも書いて良いらしく、
勉強したことは書きたい分だけ書いて良いみたいです(ただ、ページ数制限があるのでほどほどに)。

# Texの書き方

Texの書き方について、避けた方が良いことを簡単にまとめておきます。

## ローマン体、斜体、太字などの指定

昔まで`\rm`、`\it`、`\bf`を利用して
```latex
{\rm ローマン体}
{\it 斜体}
{\bf 太字}
```
と書いていましたが、
`\textrm`、`\textit`、`\textbf`を利用して
```latex
\textrm{ローマン体}
\textit{斜体}
\textbf{太字}
```
のようにした方が良いそうです。実際VSCodeの編集画面でも、
前者の書き方ではソースコードの表示は変わりませんが、
後者の書き方をするとソースコード上でも斜体や太字が反映されて、
変更したことがわかりやすくなっています。

## 改行の仕方について

改行は通常バックスラッシュ(または円マーク)2つ(`\\`)によってされますが、
これにより改行された行の行頭にはスペースが空きません(段落が変わったと見做されません)。

段落を変える場合は`\\`ではなく`\par`コマンドを使うか、間に空行を1行入れれば実現されます。
どちらでも良いのですが、個人的には空行を入れた方がソースコードが見やすくなるので最近は
そう書くようにしています。

また、空行を入れると段落が変わったと見做されて行頭に空白が空くのですが、部分的に空白を消すためには
`\noindent`と入れれば良いです。

## バックスラッシュで書けない関数

一般的に使われる数学の関数(ex. dim, sin, cos, logなど)はコマンドで用意されています
(ex. `\dim`, `\sin`, `\cos`, `\log`など)。

しかし，たとえば符号語の台(support)を表す関数suppなどはコマンドとして用意されていません。
過去の卒論では`{\rm supp}(\bm{x})`のような書き方がされていましたが、このような関数は自作できるので、
こういう書き方はやめましょう。

自作コマンドは`src/preset/operators.tex`にまとめるように作っています。
```latex
\DeclareMathOperator{\supp}{supp}
```
と`src/preset/operators.tex`に定義しておくと、`\supp`というコマンドでdimなどと同じように
Texを記述できるようになります。

## 参考文献のページ番号

参考文献に論文を書く場合、雑誌のページ番号を書くことになりますが、これは`12-34`のようにハイフン1つではなく、
`12--34`のように、ハイフンを2個繋げて書かなければなりません。

## 変数を太字に(ベクトル等)

ベクトル等、変数を太字にする場合、変数を立てる(太字にするだけ)なら`\mathbf`、斜体にして太字にしたいなら`\bm`
コマンドを使います。符号理論の論文でも、暗号理論の論文でも、ベクトルの変数を立てて書いてあるものはよく目にする
ので、どちらを使っても良いとは思いますが、必ず論文全体を通してどちらか一方に統一してください。

> ただし`\bm`は`bm`パッケージを導入する必要があり、`src/preset/packages.tex`内に
> `\usepackage{bm}`と書いておかなければなりません(テンプレートでは既に書いてあります)。

## 集合の表記について

集合の区切り文字は`|`(パイプ)ではなく`\mid`を使いましょう。関係演算子として定義されているため、
パイプ記号の前後に適切な空白が入ります。たとえば、以下のように記述します。

```latex
C^{\bot} = \{ \bm{c} \in \mathbb{F}_{q}^{n} \mid \bm{c} \cdot \bm{x} = 0 \mbox{ for all } \bm{x} \in C \}.
```

## 数式内で文章を使いたい場合

集合内包表記等で、数式内に文章を入れたい場合があると思いますが、その場合は`\mbox`を使います。
```latex
Y = \{ X \mid \mbox{$X$は$X \notin X$を満たす集合} \}
Y = \{ X \mid X \in \mathbf{Set} \mbox{ s.t. } X \notin X \}
```
のように記述します。`\mbox`内では半角スペースも適用されるので、s.t.等の記述にも便利です。

## 中央揃えの数式

数式を中央揃えで記述したい場合、結論から言うと、

- 数式が一行で式番号を付けない場合は`\[ \]`か`equation*`環境
- 数式が一行で番号を付ける場合は`equation`環境
- 数式が複数行で番号を付けない場合は`align*`環境
- 数式が複数行で番号を付ける場合は`align`環境

を用いて記述してください。つまり、

```latex
% 式番号付き1行
\begin{equation}
  e^{i \theta} = \cos \theta + i \sin \theta
\end{equation}

% 式番号なし1行
\begin{equation*}
  e^{i \theta} = \cos \theta + i \sin \theta
\end{equation*}
% または単に
\[
  e^{i \theta} = \cos \theta + i \sin \theta
\]

% 式番号付き複数行
\begin{align}
  (a + b)^{2} &= a^{2} + ab + ba + b^{2} \\
              &= a^{2} + 2ab + b^{2}
\end{align}

% 式番号なし複数行
\begin{align*}
  (a + b)^{2} &= a^{2} + ab + ba + b^{2} \\
              &= a^{2} + 2ab + b^{2}
\end{align*}
```

「結論から言うと」と書きましたが、複数行の数式は`$$`(ドルマーク2つ)で囲んだり、
`eqnarray`環境といった方法でも形式的に出力はされるのですが、
`$$`で挟むのはLaTeXではなくPlain TeXのやり方らしく、
`eqnarray`環境は`amsmath.sty`でサポートされていないため、場合によっては
空白が綺麗に入らない場合があります。詳しい情報は[TeX Wiki - 古い情報](
  https://texwiki.texjp.org/?%E5%8F%A4%E3%81%84%E6%83%85%E5%A0%B1
)を参照してください。

> 個人的には、1行か複数行か考えながら書くのが面倒なのですべて`align`または`align*`環境で統一して書いています。
> 少なくとも、`eqnarray`環境や`$$`などは使用しないようにしましょう(以下に理由を書いています)。

## 作業環境について

このテンプレートは基本的にVisual Studio Codeで利用することを想定しています。

> 恐らくTexWorks等では分割されたファイルの編集がかえって面倒なことになると思います。

### WSL2の導入(Windowsユーザー)

まずは[Windows 10 用 Windows Subsystem for Linux のインストール ガイド](
    https://docs.microsoft.com/ja-jp/windows/wsl/install-win10
)
を参考に，WSL2を導入してください．

### VSCodeのインストールとTeXの環境構築

VSCodeとTexの環境構築については[VSCode で最高の LaTeX 環境を作る](
    https://qiita.com/rainbartown/items/d7718f12d71e688f3573
)
で詳しく説明されています。

ただし、上の記事の通りにVSCodeの`settings.json`を書いてもビルドが上手くいかないことがあります。
その場合、以下を`settings.json`にコピペしてみてください。
(もし動かなければ、残念ですが自力で調べて設定してもらうことになります。)

```json
  // ---------- LaTexの設定 ----------

  "[tex]": {
  // スニペット補完中にも補間を使えるようにする
  "editor.suggest.snippetsPreventQuickSuggestions": false,
  // インデント幅を2にする
  "editor.tabSize": 2
  },
  "[latex]": {
    // スニペット補完中にも補間を使えるようにする
    "editor.suggest.snippetsPreventQuickSuggestions": false,
    // インデント幅を2にする
    "editor.tabSize": 2
  },
  "[bibtex]": {
    // インデント幅を2にする
    "editor.tabSize": 2
  },
  // ---------- LaTex Workshop ----------
  // 使用パッケージのコマンドや環境の補間を有効にする
  "latex-workshop.intellisense.package.enabled": true,
  // 生成ファイルを削除するときに対象とするファイル
  // デフォルト値に "*.synctex.gz"を追加
  "latex-workshop.latex.clean.fileTypes": [
    "*.aux",
    "*.bbl",
    "*.blg",
    "*.idx",
    "*.ind",
    "*.lof",
    "*.lot",
    "*.out",
    "*.toc",
    "*.acn",
    "*.acr",
    "*.alg",
    "*.glg",
    "*.glo",
    "*.gls",
    "*.ist",
    "*.fls",
    "*.log",
    "*.fdb_latexmk",
    "*.snm",
    "*.nav",
    "*.dvi",
    "*.synctex.gz"
  ],
  // 生成ファイルをカレントディレクトリに吐き出す
  "latex-workshop.latex.outDir": ".",
  "latex-workshop.latex.tools": [
    {
      "name": "latexmk",
      "command": "latexmk",
      "args": [
        "-synctex=1",
        "-interaction=nonstopmode",
        "-file-line-error",
        "-pdf",
        "%DOC%"
      ]
    },
    {
      "name": "pdflatex",
      "command": "pdflatex",
      "args": [
        "-synctex=1",
        "-interaction=nonstopmode",
        "-file-line-error",
        "%DOC%"
      ]
    },
    {
      "name": "bibtex",
      "command": "bibtex",
      "args": [
        "%DOCFILE%"
      ]
    },
    {
      "name": "ptex2pdf",
      "command": "ptex2pdf",
      "args": [
        "-l",
        "-ot",
        "-shell-escape",
        "-kanji=utf8 -synctex=1",
        "-interaction=nonstopmode",
        "%DOC%"
      ]
    },
    {
      "name": "ptex2pdf (uplatex)",
      "command": "ptex2pdf",
      "args": [
        "-l",
        "-u",
        "-ot",
        "-kanji=utf8 -synctex=1",
        "-interaction=nonstopmode",
        "%DOC%"
      ]
    },
    {
      "name": "pbibtex",
      "command": "pbibtex",
      "args": [
        "-kanji=utf8",
        "%DOCFILE%"
      ]
    }
  ],
  //レシピの設定
  "latex-workshop.latex.recipes": [
    {
      "name": "ptex2pdf",
      "tools": [
        "ptex2pdf"
      ]
    },
    {
      "name": "latexmk",
      "tools": [
        "latexmk"
      ]
    },
    {
      "name": "pdflatex",
      "tools": [
        "pdflatex",
      ]
    },
    {
      "name": "pdflatex -> bibtex -> pdflatex",
      "tools": [
        "pdflatex",
        "bibtex",
        "pdflatex",
      ]
    },
    {
      "name": "ptex2pdf -> pbibtex -> ptex2pdf",
      "tools": [
        "ptex2pdf",
        "pbibtex",
        "ptex2pdf",
      ]
    },
    {
      "name": "ptex2pdf (uplatex)",
      "tools": [
        "ptex2pdf (uplatex)",
      ]
    },
    {
      "name": "ptex2pdf (uplatex) -> pbibtex -> ptex2pdf (uplatex)",
      "tools": [
        "ptex2pdf (uplatex)",
        "pbibtex",
        "ptex2pdf (uplatex)",
      ]
    },
  ],
  "latex-workshop.view.pdf.viewer": "tab",
```

### Nixを用いたLaTeX執筆環境構築

LaTeXの環境構築を行うのは一般的に難しいので、Nix Flakeを用いた環境を用意しています。

Windowsを使っている方は、まずWSLを導入します。
主目的ではないので、WSLが何であるかの説明は省略します。

#### WSLの導入(Windowsを使っている人)

スタートメニューの検索ボックスに「PowerShell」と入力し、「`Windows PowerShell`」を
**管理者権限で**実行し、出てきた画面に以下の行を入力し、Enterキーを押します:
```
wsl --install
```
次に、以下を実行します:
```
wsl -l -o
```
この結果に出てくる`Ubuntu-xx.xx`をインストールします。
執筆段階では、`Ubuntu-20.04`が最新であるため、これを以下のコマンドでインストールします:
```
wsl --install -d Ubuntu-20.04
```
これを実行した後、PCを再起動してください。

#### Nix、Nix Flakeのインストール

OSごとにインストール方法が異なるので、自身がお使いのOSの説明を参照してください。

#### Mac

ターミナルを起動し、以下を実行する:
```
sh <(curl -L https://nixos.org/nix/install) --darwin-use-unencrypted-nix-store-volume --daemon
```
これで上手くいかない場合は、以下を実行する:
```
sh <(curl https://abathur-nix-install-tests.cachix.org/serve/yihf8zbs0jwph2rs9qfh80dnilijxdi2/install) --tarball-url-prefix https://abathur-nix-install-tests.cachix.org/serve
```

`~/.config/nix/nix.conf`を作成し、ファイル内に以下を記述する:
```
experimental-features = nix-command flakes
```

Nix Flakeをインストールする:
```
nix-env -iA nixpkgs.nixFlakes
```

#### Linux

ターミナルを起動して、以下のコマンドで依存関係をインストールする:
```
sudo apt update
sudo apt upgrade
sudo apt install git curl make -y
```
Nixのインストール:
```
curl -L https://nixos.org/nix/install | sh
```
VimやEmacsなどお好きなエディタで、`~/.bashrc`に以下を記述する:
```
. ~/.nix-profile/etc/profile.d/nix.sh
```
その他のインストール方法は[公式ドキュメント](https://nixos.org/download.html)を参照。

`~/.config/nix/nix.conf`を作成し、ファイル内に以下を記述する:
```
experimental-features = nix-command flakes
```
Nix Flakeをインストールする:
```
nix-env -iA nixpkgs.nixFlakes
```

#### Windows(WSL)

WSLを利用します。導入がお済みでない場合は、前節を参照してWSLを導入してください。
依存関係のインストール:
```
sudo apt update
sudo apt upgrade
sudo apt install git curl make xdg-utils -y
```
`~/.bashrc`に以下を記述する:
```
PATH=$(/usr/bin/printenv PATH | /usr/bin/perl -ne 'print join(":", grep { !/\/mnt\/[a-z]/ } split(/:/));')
. ~/.nix-profile/etc/profile.d/nix.sh
```
Nix用のフォルダを作成:
```
sudo mkdir -p /etc/nix
```
`/etc/nix/nix.conf`を作成し、以下をファイル内に記述:
```
sandbox = false
use-sqlite-wal = false
experimental-features = nix-command flakes
```
Nixをインストールしたあと、環境を再読み込みし、Nix Flakeをインストールする:
```
curl -L https://nixos.org/nix/install | sh
source ~/.bashrc
nix-env -iA nixpkgs.nixFlakes
```

### Nixを用いたLaTeXファイルのビルド方法

以下のコマンドでLaTeXをビルドすることができる環境に入ることができます:
```
nix develop path:$PWD
```
(この操作は最初にLaTeX環境を作成するため、**初回はかなり時間が掛かります**。)

以下のコマンドで、`main.tex`ファイルがビルドされ、`result`フォルダ内に`main.pdf`ファイルが出力されます。
```
nix build path:$PWD
```
