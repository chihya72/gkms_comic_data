# 学园偶像大师 · 可选漫画汉化包

本仓库只发布一格和四格漫画。[基础贴图](https://github.com/chihya72/gkms_texture_data)单独维护。

- [下载最新漫画包](https://github.com/chihya72/gkms_comic_data/releases/latest/download/texture2d-comic.zip)
- [漫画更新接口](https://api.github.com/repos/chihya72/gkms_comic_data/releases/latest)
- 仅供支持独立漫画资源的插件使用。旧版插件的基础贴图地址请勿填写此仓库。压缩包不包含插件、PSD 或游戏文件。

## 维护

向 main 同步下表中的 PNG。每次有图片变更，Actions 会独立递增版本并打包。补发失败的版本可以手动运行 Publish optional comics。仅修改说明不会发布。

| 目录 | 文件名示例 | 像素 |
| --- | --- | --- |
| image/comic/1ko | img_general_comic_0001.png | 1024 × 1024 |
| image/comic/4ko | img_general_comic4_0001.png | 512 × 2048 |
| image/comic/4ko | img_general_comic4_0001-thumb.png | 256 × 256 |

放送部沿用游戏名，例如 `img_general_comic4_radio-0002.png`。四格正文与缩略图须成对。方形一格在游戏内会展开，请保留原生比例。

本地可用 PowerShell 7.4 或更高版本执行 `& (Join-Path $PWD '.github\Pack.ps1')`，输出文件不能已存在。包内根目录为 `texture2d-comic`，其中包括 `comic_version.txt` 和 `image/comic`。
