#!/bin/bash
# =============================================
# 一键创建新的作业脚手架
# 用法：./create-assignment.sh part1 week2_deque Deque
# 会在对应目录下创建空的 .java 文件
# =============================================

if [ $# -ne 3 ]; then
    echo "用法: ./create-assignment.sh <part> <week> <ClassName>"
    echo ""
    echo "示例:"
    echo "  ./create-assignment.sh part1 week2_queues Deque"
    echo "  ./create-assignment.sh part1 week3_collinear Point"
    echo "  ./create-assignment.sh part2 week1_wordnet WordNet"
    exit 1
fi

PART=$1
WEEK=$2
CLASS_NAME=$3

MAIN_DIR="src/main/java/com/princeton/algorithms/${PART}/${WEEK}"
mkdir -p "$MAIN_DIR"

cat > "${MAIN_DIR}/${CLASS_NAME}.java" << EOF
package com.princeton.algorithms.${PART}.${WEEK};

public class ${CLASS_NAME} {

    public static void main(String[] args) {
        // TODO: 在这里实现你的算法
    }
}
EOF

echo "✅ 已创建: ${MAIN_DIR}/${CLASS_NAME}.java"
echo ""
echo "写完后运行 ./submit.sh 打包提价到 Coursera"