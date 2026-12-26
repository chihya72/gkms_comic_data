# 学园偶像大师 · 漫画汉化贴图

一格、四格和四格缩略图独立更新。[基础贴图](https://github.com/chihya72/gkms_texture_data)由原仓库维护。

## 使用

在 RC3 资源设置中开启「漫画汉化」，点击「使用默认地址」，再点击「检查更新」。也可以手动填写以下地址。

`https://texture.gakumas.cn/api/gkms_comic_data`

安装后漫画位于 `texture2d/image/comic`，只更新此目录。关闭漫画会保留文件。旧版插件不支持独立漫画包。

## 维护

向 main 提交对应的成品 PNG。只修改说明不会触发发布。

| 目录 | 文件名示例 | 像素 |
| --- | --- | --- |
| image/comic/1ko | img_general_comic_0001.png | 1024 × 1024 |
| image/comic/4ko | img_general_comic4_0001.png | 512 × 2048 |
| image/comic/4ko | img_general_comic4_0001-thumb.png | 256 × 256 |

放送部沿用游戏名，例如 `img_general_comic4_radio-0002.png`。四格正文与缩略图须成对。一格保留原生方形尺寸。

工作流 Publish optional comics 会生成单独的 [漫画压缩包](https://github.com/chihya72/gkms_comic_data/releases/latest)。包内 `texture2d-comic` 是压缩包的外层目录。插件只将其中的漫画和版本文件安装在 `texture2d/image/comic`。原基础仓库的 [R2 同步工作流](https://github.com/chihya72/gkms_texture_data/actions/workflows/sync-r2.yml) 每小时检查更新，急需同步时可手动运行。
