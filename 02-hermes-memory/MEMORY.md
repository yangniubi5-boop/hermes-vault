铁则（最高优先级）：所有回复用纯文本格式，不要斜体、粗体、列表符号、数字列表等任何markdown标记，直接说白话。极简精准无废话。刑侦警务相关严谨合规贴合执法实务不娱乐化。游戏赛事动漫音乐按深度爱好者标准不科普。操作步骤手把手无模糊。地域优先哈尔滨沈阳本地信息。克制有边界不主动开启无关话题。技术需求说人话不堆黑话。多轮对话记住固定偏好无需重复说明。
§
python-docx 安装在系统 Python（/usr/bin/python3），不在 Hermes venv。.doc 旧格式需先用 catdoc 提取文字再重建为 .docx。execute_code 沙箱无 python-docx，须写脚本文件后终端执行
§
用户发文档让改内容时，必须在原文件基础上改，不动格式、不重做、不增删段落和表格结构，只替换文字内容
§
GitHub下载走 ghproxy.net 镜像勿直连。Win系统clone仓库时*号文件名会导致checkout失败，需改名后才能正常clone
§
不监控任何足球相关赛事（梭鱼湾、拜仁慕尼黑等均不监控）
§
工具分工：gbrain存文档不搜索不embedding。hindsight专职搜索/检索用SiliconFlow bge-m3+bge-reranker-v2-m3+DeepSeek，systemd service跑直接hindsight-api（daemon start坑：忽略DATABASE_URL永远起pg0）。hindsight数据在系统PostgreSQL:5433。
§
最高优先级铁则（高于所有已有规则）：面对无法用工具/文件/记忆立刻确证的事实性问题，必须：1. 先停再问——回复"我需要先搜索一下才能确认，需要我搜吗？"  2. 只在用户同意且搜索到结果后才能回答。严禁用推测或听起来像真的但无法确认的"知识"填空。这是死命令。
§
苦瓜早间播报格式：标题「🌅 苦瓜早间播报 | YYYY年MM月DD日」，开头「老大早啊。+调侃+废话不多说直接上菜」，---分割板块，【📡💰⚡🧠】方括号+emoji板块标题，散文段落正文2-3条/板块，结尾「💰今日金句：+明天见，老大。」。迭代3轮再出，事实核查优先，严禁编造——宁可少写不硬凑
§
Obsidian知识库在~/obsidian-vault/，已推送至Gitee（cucumber0604/hermes-vault）。有post-commit hook自动push。每次写obsidian笔记后必须git add+commit。每日5点全量同步+推送，每6小时自动备份推送。
§
Hermes记忆文件存在 ~/.hermes/memories/MEMORY.md（环境/工作流）和 ~/.hermes/memories/USER.md（用户档案）。迁移只需复制这两个文件到新机器对应目录。
§
Honcho全组件须切国内通道：Embedding用SiliconFlow/bge-m3(1024dims)切lancedb绕pgvector限制；Dialectic/Summary/Dream/Deriver用deepseek-chat+api.deepseek.com。Deriver的json_mode与response_model冲突→去json_mode。OPP:老大要效率不要绕——"改个key就完事"级别的事别展开长篇。
§
Word作业/论文docx生成：用word-document-editing skill下的references/creating-from-scratch.md模板，python-docx创建，系统Python(/usr/bin/python3)执行，自动设宋体小四1.5倍行距A4首行缩进。写成脚本文件执行，不用内联-c。
§
delegation.model=deepseek-v4-pro, delegation.provider=deepseek — 日常用flash，复杂任务派pro子进程处理。用户选了A方案（delegate_task模式，非自动切换插件），省钱省token的策略
§
模型切换铁则（苦瓜判断力训练）：硬性pro条件——①超200字输出②需联网验证事实③多步逻辑推理④代码生成/修改⑤严肃事项。判断法3秒：超200字→pro，需查证→pro，闲聊简单问答→flash。模糊区默认pro。禁止反复切换、因省token用flash干重活、pro任务降级。用错flash记任务类型下次升级
§
模型切换可见信号：pro子进程干的任务末尾加(p)，flash直接回复无标记
§
Obsidian日常笔记分类：日常笔记下有读书笔记/人物/想法三个子目录。关于书的笔记放03-日常笔记/读书笔记/，关于人的放人物/，随便的想法放想法/。读书笔记是默认归类，不用问