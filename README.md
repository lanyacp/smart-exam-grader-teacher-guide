# 智能批改系统（一线教师优化版）

基于开源项目 SmartExamGrader v2.9.0（Apache-2.0）优化整理的可运行项目版本。
- 原项目仓库：<https://gitee.com/luzzzzzz/smart-exam-grader>
- 本仓库与软件包同样遵循 **Apache License 2.0**（`LICENSE` 保留协议全文，`NOTICE` 保留出处与修改说明）。

## 下载安装包（Windows 10/11）

- **Gitee Release（国内推荐）**：<https://gitee.com/lanyacp/smart-exam-grader-teacher-guide/releases/tag/v1.0.0-teacher>
  - 直链：<https://gitee.com/lanyacp/smart-exam-grader-teacher-guide/releases/download/v1.0.0-teacher/SmartExamGrader_Teacher_Optimized_v1.0.zip>
- **GitHub Release（备用）**：<https://github.com/lanyacp/smart-exam-grader-teacher-guide/releases/tag/v1.0.0-teacher>
- 文件名：`SmartExamGrader_Teacher_Optimized_v1.0.zip`（大小 12,529,785 字节，约 11.95 MB）
- SHA-256：`df84b10534a6636554db58013e9b417cbd5e45ddb45c43cbc2cb94ac55e9c574`

也可以通过**微信公众号后台回复「自动批改」**获取安装包与配套使用教程。

## 相对上游优化了什么

1. **运行环境与模型缓存默认放 D 盘**：优化版 `双击1` 默认把运行环境装到 `D:\SmartExamGraderRuntime\venvs`，pip 缓存与 PaddleOCR 模型缓存放在 `D:\SmartExamGraderRuntime\cache`（纯英文路径，避免模型中文路径报错），自动持久配置环境变量；无 D 盘自动回退，C 盘老环境自动复用。
2. **安装更省心**：兼容本机 Python 3.12/3.13，国内华为云下载 + 清华镜像装依赖，当前用户安装免管理员权限；OCR 填空识别可选安装。
3. **无黑窗启动、防多开**：`双击2-启动系统(优化版).bat` 用 pythonw 启动，日志写入 `logs/app_runtime.log`，重复双击不会多开。
4. **清理原包残留与无关文件**：清掉原包残留的 59 套私有答案方案（避免文件夹撞名报错），清理多余文档与教程文件，只保留软件本体与开源协议文件；最上行窗口标题统一简洁显示为 `智能批改教师版v1.01`（不再拼接冗长进度版本号文字）。
5. **内置扫描图一键排序小工具**：「工具 → 🧰 扫描图一键排序编号」按数字顺序复制编号，不改原图（`tools/` 目录同时提供独立脚本版）。
6. **新增可选「大模型批改助手」（默认不填 Key 纯本地模式完全不变）**：在「设置 → 🤖 大模型批改助手」或「批改 → 大模型看图批改」里选好服务商、粘贴一次 API Key 即可（可自动同步填空/实验与计算大题两套接口，无需配两遍），内置按采分点给部分分、文科简答语义给分、数学物理按步骤给部分分等科目模板；「大模型结果审核」窗口新增「✅ 一键采纳建议分」按钮，支持一键采纳高置信建议（自动跳过存疑退回人工项与老师已改草稿），分数仍由老师审核把关。

## 三步安装使用

1. 下载 zip 后右键「全部解压」到短路径（如 D 盘或桌面）。
2. 双击 `双击1-安装运行环境(优化版).bat`（只装一次；需要填空题自动识别输入 `Y` 安装 OCR，否则直接回车跳过）。
3. 双击 `双击2-启动系统(优化版).bat` 启动软件（首次约 20~30 秒）。

> 请不要点击软件内「帮助 → 检查软件更新」，否则会被上游官方包覆盖优化脚本。
