#!/bin/bash
# 将Markdown转换为HTML的脚本

cd /workspace/projects/workspace/world-unity-book

# 创建HTML模板
cat > template.html << 'HTMLTEMPLATE'
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta name="description" content="世界大同之路：弥勒救世与人类觉醒的终极预言 - 张付明著">
    <meta name="keywords" content="世界大同, 弥勒, 人类觉醒, 宇宙奥秘, 灵性修行">
    <title>{{TITLE}} - 世界大同之路</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', 'PingFang SC', 'Hiragino Sans GB', 'Microsoft YaHei', sans-serif;
            line-height: 1.8;
            color: #333;
            background: #f5f5f5;
        }

        .container {
            max-width: 900px;
            margin: 0 auto;
            padding: 2rem;
        }

        header {
            text-align: center;
            padding: 2rem 0;
            border-bottom: 3px solid #667eea;
            margin-bottom: 2rem;
        }

        header h1 {
            color: #667eea;
            font-size: 2rem;
            margin-bottom: 0.5rem;
        }

        .nav-btn {
            display: inline-block;
            padding: 0.6rem 1.2rem;
            margin: 0.5rem;
            background: #667eea;
            color: white;
            text-decoration: none;
            border-radius: 5px;
            font-size: 0.9rem;
            transition: all 0.3s;
        }

        .nav-btn:hover {
            background: #5568d3;
            transform: translateY(-2px);
        }

        .content {
            background: white;
            padding: 2.5rem;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }

        .content h1 {
            color: #667eea;
            font-size: 1.8rem;
            margin-bottom: 1.5rem;
            padding-bottom: 0.5rem;
            border-bottom: 2px solid #eee;
        }

        .content h2 {
            color: #764ba2;
            font-size: 1.5rem;
            margin: 1.5rem 0 1rem;
        }

        .content h3 {
            color: #555;
            font-size: 1.3rem;
            margin: 1.3rem 0 0.8rem;
        }

        .content h4 {
            color: #666;
            font-size: 1.1rem;
            margin: 1.2rem 0 0.6rem;
        }

        .content p {
            margin-bottom: 1rem;
            text-align: justify;
            text-indent: 2em;
        }

        .content strong {
            color: #667eea;
            font-weight: 600;
        }

        .content blockquote {
            margin: 1.5rem 0;
            padding: 1rem 1.5rem;
            background: #f8f9fa;
            border-left: 4px solid #667eea;
            border-radius: 5px;
        }

        .content ul, .content ol {
            margin: 1rem 0;
            padding-left: 2rem;
        }

        .content li {
            margin: 0.5rem 0;
        }

        footer {
            text-align: center;
            padding: 2rem;
            margin-top: 3rem;
            color: #666;
            border-top: 2px solid #ddd;
        }

        .back-home {
            display: inline-block;
            margin-top: 1rem;
            padding: 0.8rem 1.5rem;
            background: #28a745;
            color: white;
            text-decoration: none;
            border-radius: 25px;
            font-weight: bold;
            transition: all 0.3s;
        }

        .back-home:hover {
            background: #218838;
            transform: scale(1.05);
        }

        @media (max-width: 768px) {
            .container {
                padding: 1rem;
            }

            .content {
                padding: 1.5rem;
            }

            header h1 {
                font-size: 1.5rem;
            }
        }
    </style>
</head>
<body>
    <div class="container">
        <header>
            <h1>世界大同之路</h1>
            <a href="index.html" class="back-home">🏠 返回首页</a>
        </header>

        <div class="content">
            {{CONTENT}}
        </div>

        <footer>
            <p>© 张付明 | 世界大同之路</p>
            <p>免费分享，欢迎传播</p>
        </footer>
    </div>
</body>
</html>
HTMLTEMPLATE

# 转换所有Markdown文件
for md_file in *.md; do
    if [ "$md_file" != "README.md" ]; then
        # 提取标题
        title=$(head -n 1 "$md_file" | sed 's/^#* //')

        # 将Markdown转换为HTML（简单版）
        html_content=$(python3 << PYTHONEOF
import re
import sys

with open('$md_file', 'r', encoding='utf-8') as f:
    content = f.read()

# 简单的Markdown到HTML转换
html = content

# 处理标题
html = re.sub(r'^#### (.+)$', r'<h4>\1</h4>', html, flags=re.MULTILINE)
html = re.sub(r'^### (.+)$', r'<h3>\1</h3>', html, flags=re.MULTILINE)
html = re.sub(r'^## (.+)$', r'<h2>\1</h2>', html, flags=re.MULTILINE)
html = re.sub(r'^# (.+)$', r'<h1>\1</h1>', html, flags=re.MULTILINE)

# 处理加粗
html = re.sub(r'\*\*(.+?)\*\*', r'<strong>\1</strong>', html)

# 处理引用
html = re.sub(r'^> (.+)$', r'<blockquote>\1</blockquote>', html, flags=re.MULTILINE)

# 处理列表（简单版）
html = re.sub(r'^- (.+)$', r'<li>\1</li>', html, flags=re.MULTILINE)
html = re.sub(r'(<li>.*</li>\n)+', r'<ul>\n\0</ul>\n', html)

# 处理段落
html = re.sub(r'\n\n', '</p><p>', html)
html = '<p>' + html + '</p>'

# 清理空标签
html = re.sub(r'<p></p>', '', html)
html = re.sub(r'<p>(<h[1-6])', r'\1', html)
html = re.sub(r'(</h[1-6]>)</p>', r'\1', html)
html = re.sub(r'<p>(<ul>)', r'\1', html)
html = re.sub(r'(</ul>)</p>', r'\1', html)
html = re.sub(r'<p>(<li>)', r'\1', html)
html = re.sub(r'(</li>)</p>', r'\1', html)

print(html)
PYTHONEOF
)

        # 生成HTML文件名
        html_file="${md_file%.md}.html"

        # 替换模板中的内容
        sed "s/{{TITLE}}/$title/g; s|{{CONTENT}}|$html_content|g" template.html > "$html_file"

        echo "✅ 已转换: $md_file -> $html_file"
    fi
done

echo ""
echo "🎉 所有Markdown文件已转换为HTML！"
