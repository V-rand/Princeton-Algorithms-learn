#!/bin/bash
# =============================================
# Princeton Algorithms 一键打包提交脚本
#
# 用法：
#   ./submit.sh hello       # 打包 Week 1 Hello 作业
#   ./submit.sh percolation # 打包 Week 1 Percolation 作业
#
# 它会自动：
#   1. 找到你写的 .java 文件
#   2. 打包成 zip
#   3. 打开 Coursera 提价页面
#   4. 你只需要拖拽 zip 到浏览器
# =============================================

set -e

# 定义每个作业需要哪些文件
declare -A ASSIGNMENTS
ASSIGNMENTS["hello"]="HelloWorld.java HelloGoodbye.java RandomWord.java"
ASSIGNMENTS["percolation"]="Percolation.java PercolationStats.java"
ASSIGNMENTS["deque"]="Deque.java RandomizedQueue.java Permutation.java"
ASSIGNMENTS["collinear"]="Point.java BruteCollinearPoints.java FastCollinearPoints.java"
ASSIGNMENTS["puzzle"]="Board.java Solver.java"
ASSIGNMENTS["kdtree"]="PointSET.java KdTree.java"
ASSIGNMENTS["wordnet"]="WordNet.java SAP.java Outcast.java"
ASSIGNMENTS["seam"]="SeamCarver.java"
ASSIGNMENTS["baseball"]="BaseballElimination.java"
ASSIGNMENTS["boggle"]="BoggleSolver.java"
ASSIGNMENTS["burrows"]="MoveToFront.java CircularSuffixArray.java BurrowsWheeler.java"

# Coursera 提价页面 URL
declare -A URLS
URLS["hello"]="https://www.coursera.org/learn/algorithms-part1/programming/Lp4dv/hello-world/submit"
URLS["percolation"]="https://www.coursera.org/learn/algorithms-part1/programming/Lp4dv/percolation/submit"
URLS["deque"]="https://www.coursera.org/learn/algorithms-part1/programming/Lp4dv/deques-and-randomized-queues/submit"
URLS["collinear"]="https://www.coursera.org/learn/algorithms-part1/programming/Lp4dv/collinear-points/submit"
URLS["puzzle"]="https://www.coursera.org/learn/algorithms-part1/programming/Lp4dv/8-puzzle/submit"
URLS["kdtree"]="https://www.coursera.org/learn/algorithms-part1/programming/Lp4dv/kd-trees/submit"
URLS["wordnet"]="https://www.coursera.org/learn/algorithms-part2/programming/Lp4dv/wordnet/submit"
URLS["seam"]="https://www.coursera.org/learn/algorithms-part2/programming/Lp4dv/seam-carving/submit"
URLS["baseball"]="https://www.coursera.org/learn/algorithms-part2/programming/Lp4dv/baseball-elimination/submit"
URLS["boggle"]="https://www.coursera.org/learn/algorithms-part2/programming/Lp4dv/boggle/submit"
URLS["burrows"]="https://www.coursera.org/learn/algorithms-part2/programming/Lp4dv/burrows-wheeler/submit"

# 显示帮助
if [ $# -eq 0 ] || [ "$1" = "-h" ] || [ "$1" = "--help" ]; then
    echo "用法: ./submit.sh <作业名称>"
    echo ""
    echo "可用作业:"
    echo "  Part I:"
    for key in hello percolation deque collinear puzzle kdtree; do
        printf "    %-15s %s\n" "$key" "${ASSIGNMENTS[$key]}"
    done
    echo "  Part II:"
    for key in wordnet seam baseball boggle burrows; do
        printf "    %-15s %s\n" "$key" "${ASSIGNMENTS[$key]}"
    done
    exit 0
fi

ASSIGNMENT=$1
FILES=${ASSIGNMENTS[$ASSIGNMENT]}

# 验证作业名称
if [ -z "$FILES" ]; then
    echo "❌ 未知作业 '$ASSIGNMENT'"
    echo "运行 ./submit.sh 查看可用作业列表"
    exit 1
fi

# 找文件——在 src/main/java 下递归搜索
ZIP_DIR=$(mktemp -d)
MISSING=0

echo "=== 打包作业: $ASSIGNMENT ==="
echo ""

for f in $FILES; do
    FOUND=$(find src/main/java -name "$f" -type f 2>/dev/null | head -1)
    if [ -z "$FOUND" ]; then
        echo "   ⚠️  未找到 $f（跳过，你可能还没写）"
    else
        cp "$FOUND" "$ZIP_DIR/$f"
        echo "   ✅  $f"
    fi
done

echo ""

# 检查是否至少有一个文件
FILE_COUNT=$(ls -1 "$ZIP_DIR" 2>/dev/null | wc -l)
if [ "$FILE_COUNT" -eq 0 ]; then
    echo "❌ 没有找到任何作业文件"
    echo "   请先在 src/main/java/... 下创建 $FILES"
    rm -rf "$ZIP_DIR"
    exit 1
fi

# 生成 zip
ZIP_NAME="${ASSIGNMENT}-submit.zip"
cd "$ZIP_DIR" && zip -q "../$ZIP_NAME" ./* && cd - > /dev/null
mv "$ZIP_DIR/../$ZIP_NAME" "./$ZIP_NAME"
rm -rf "$ZIP_DIR"

echo "✅ 已生成: $ZIP_NAME ($FILE_COUNT 个文件)"
echo ""

# 打开 Coursera 提交页面
URL=${URLS[$ASSIGNMENT]}
echo "🌐 正在打开提价页面..."
echo "   如果浏览器没打开，手动访问："
echo "   $URL"
echo ""

# 跨平台打开浏览器
case "$(uname -s)" in
    Linux*)  xdg-open "$URL" 2>/dev/null || true ;;
    Darwin*) open "$URL" 2>/dev/null || true ;;
    CYGWIN*|MINGW*|MSYS*) start "$URL" 2>/dev/null || true ;;
esac

echo "📤 请把 $ZIP_NAME 拖到浏览器中上传"
echo "   然后等 Coursera 出评分结果"