# 8:3画面用の絵コンテ用紙

A4縦の1ページに5カット入ります。

<img src="storyboard.png" alt="絵コンテ用紙の見本" width="480">

## 印刷

[storyboard.pdf](storyboard.pdf) を倍率100%（実際のサイズ）で印刷します。画面枠は120mm × 45mmです。

## 変更

[storyboard.typ](storyboard.typ) の先頭にある値を変えます。

- `rows`：1ページのカット数
- `frame-width`：画面枠の幅
- `frame-ratio`：画面の比率

フォントは BIZ UDPGothic を使います。変更したら、[Typst](https://typst.app/) でPDFと画像を書き出します。

```sh
typst compile storyboard.typ
typst compile storyboard.typ storyboard.png
```
