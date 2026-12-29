# 一元微积分

**[直接在线阅读](https://spring-1211.github.io/calculus-notes/)　·　[下载离线版 index.html](https://github.com/Spring-1211/calculus-notes/raw/refs/heads/main/index.html)**

下载后用浏览器打开即可，公式、字体与交互图均已内嵌。

[五个模块](https://spring-1211.github.io/calculus-notes/) · [基础知识](https://spring-1211.github.io/calculus-notes/#ideas) · [常见公式](https://spring-1211.github.io/calculus-notes/#reference)

[提交学习反馈](https://github.com/Spring-1211/calculus-notes/issues/new?template=feedback.yml) · [查看已提交的问题](https://github.com/Spring-1211/calculus-notes/issues)

没有 GitHub 账号的同学可将章节、具体位置和疑问直接交给老师。

## 内容维护

根目录的 `index.html` 由源码生成。修改下列源文件后运行 `npm test`，将更新的 `index.html` 与源码一同提交。部署前会自动检查离线版与构建结果一致。

| 文件 | 内容 |
| --- | --- |
| layout.tpl | 五个模块、基础知识、目录与图注 |
| reference.tpl | 公式表，行内公式用美元符号包围，行间公式在起始美元符号后加空格 |
| app.js | 页面导航与主要图形 |
| insights.js | 定理图解与泰勒近似 |
| style.css | 排版、明暗主题与屏幕适配 |

使用 Node.js 22，运行 `npm ci --ignore-scripts` 和 `npm test`。直接打开生成的 `dist/index.html` 即可离线预览。KaTeX 字体和 Lucide 图标内嵌，授权声明随文件保留。

提交修改前核对公式条件、余项阶数、交互图的极端值和手机换行。新增图形时同步更新 check.cjs 的预期数量。

推送到 main 后，GitHub Actions 自动检查并发布 dist。拉取请求只检查，不发布。发布后打开对应章节复核，关联并回复反馈。需要回退时用 git revert 撤销问题提交后推送。

## 写在最后

这个仓库的作者，是个挺随意、也挺有意思的人。

很久以前，他有个女朋友。他答应过她，要给她辅导微积分。后来，他们分手了。他也就再没机会给她讲微积分了。

于是，他做了这个网页。算是用自己的方式，弥补一点当年没能兑现承诺的遗憾吧……
