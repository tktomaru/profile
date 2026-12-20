プロフィールサイト

## 写真アルバムの追加手順

1. 写真を `docs/photo/<アルバム名>/` に置く（アルバム名は半角英数字とハイフン）
2. `powershell -ExecutionPolicy Bypass -File tools/make-thumbs.ps1` で縮小画像を作る（ImageMagick が必要）
3. `docs/_albums/<アルバム名>.md` を作る。既存のファイルをコピーして書き換えるとよい

| 項目 | 内容 |
| --- | --- |
| `title` / `period` | アルバム名と時期（`period` は省略可） |
| `order` | 一覧での並び順。大きいほど先頭。時期が分かるものは `202611` のように年月で書く |
| `folder` / `cover` | 写真のフォルダ名と、一覧に出す表紙のファイル名 |
| `view` / `cols` | 最初の表示形式（`grid` か `list`）と列数（1〜6）。省略時は `grid` と `3` |
| `photos` | 写真の一覧（`file`、`alt`、`desc`）。場所ごとに分けるときは代わりに `sections` を使う |
| `wide: true` | 写真ごとの指定。パノラマ写真を横幅いっぱいに表示する |
| `thumb: false` | 写真ごとの指定。縮小画像を使わず元画像を表示する（gif 用） |
