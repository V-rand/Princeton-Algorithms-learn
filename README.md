# Princeton Algorithms 学习笔记

> 我不是名校学生，但我一样可以学名校的课。

[Princeton Algorithms, Part I](https://www.coursera.org/learn/algorithms-part1) ·
[Part II](https://www.coursera.org/learn/algorithms-part2) ·
[课程官网](https://algs4.cs.princeton.edu/)

---

## 这项目是干嘛的？

Princeton Algorithms 公认是全球最好的算法课之一。但这课用 Java 写作业，如果你没碰过 Java，起步很痛苦。

这个项目帮你解决两个问题：
- **不用翻墙配环境** —— algs4 源码直接放项目里了，打开 IntelliJ 就能写
- **一键打包提交** —— `./submit.sh` 把作业文件打成 zip，自动打开 Coursera 提交页

## 快速开始

### 1. 装 IntelliJ IDEA

[下载 Community 免费版](https://www.jetbrains.com/idea/download/)

### 2. 克隆项目

```
git clone git@github.com:V-rand/Princeton-Algorithms-learn.git
```

或者在 IntelliJ 里：`File → New → Project from Version Control`

### 3. 打开项目

`File → Open` → 选择项目文件夹，等右下角索引完成。

**无需下载任何 JAR，** algs4 源码已在 `src/main/java/edu/princeton/cs/algs4/`，IntelliJ 会自动编译。

### 4. 写作业 → 提交

```
# 写完代码后，一键打包
./submit.sh hello

# 浏览器自动打开 Coursera 提价页
# 把生成的 hello-submit.zip 拖进去上传
```

## 我的开发流程

```
# 1. 创建新作业的脚手架
./create-assignment.sh part1 week2_queues Deque

# 2. 在 IntelliJ 里写代码

# 3. 写完提交到 Coursera
./submit.sh deque
```

## 各作业需要提交的文件

| 作业 | 需要提交的文件 |
|------|---------------|
| `hello` | HelloWorld.java, HelloGoodbye.java, RandomWord.java |
| `percolation` | Percolation.java, PercolationStats.java |
| `deque` | Deque.java, RandomizedQueue.java, Permutation.java |
| `collinear` | Point.java, BruteCollinearPoints.java, FastCollinearPoints.java |
| `puzzle` | Board.java, Solver.java |
| `kdtree` | PointSET.java, KdTree.java |
| `wordnet` | WordNet.java, SAP.java, Outcast.java |
| `seam` | SeamCarver.java |
| `baseball` | BaseballElimination.java |
| `boggle` | BoggleSolver.java |
| `burrows` | MoveToFront.java, CircularSuffixArray.java, BurrowsWheeler.java |

## 项目结构

```
├── submit.sh                 # 一键打包提价
├── create-assignment.sh      # 创建新作业脚手架
├── pom.xml                   # Maven 配置（IntelliJ 自动识别）
└── src/main/java/
    ├── com/princeton/algorithms/...  # 你的作业代码
    └── edu/princeton/cs/algs4/       # algs4 标准库源码（不用改）
```

## 常见问题

**编译报错 `cannot find symbol StdOut`？**
algs4 源码没编译到。在 IntelliJ 里：`File → Invalidate Caches → Restart`

**Coursera 评分说我用了禁止的类库？**
有些作业不允许用 `java.util.HashSet`、`java.util.ArrayList` 等。检查作业说明里的限制。

**看不懂作业说明？**
问我就行，我帮你翻译和解释。

---

## 学习路线

### Part I
| 周 | 主题 | 作业 |
|----|------|------|
| 1 | Union-Find / 基础 | Percolation + Hello |
| 2 | 栈和队列 | Deque, RandomizedQueue |
| 3 | 排序 | Collinear Points |
| 4 | 优先队列 | 8-Puzzle |
| 5 | 符号表 | Kd-Trees |

### Part II
| 周 | 主题 | 作业 |
|----|------|------|
| 1 | 有向图 | WordNet |
| 2 | 最小生成树 | Seam Carving |
| 3 | 最短路径 | Baseball Elimination |
| 4 | 最大流 | Boggle |
| 5 | 字符串排序 | Burrows-Wheeler |