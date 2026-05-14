package com.princeton.algorithms.part1.week1_hello;

import edu.princeton.cs.algs4.StdIn;
import edu.princeton.cs.algs4.StdOut;
import edu.princeton.cs.algs4.StdRandom;

/*
 * 作业 3：Random Word
 *
 * 要求：从标准输入中读取单词列表，随机输出其中一个。
 * 使用 Knuth 洗牌算法（蓄水池抽样）——只需要 O(1) 额外空间。
 *
 * 算法原理：
 *   1. 读第 i 个单词时，以 1/i 的概率替换当前选中的单词
 *   2. 最终每个单词被选中的概率相等
 *
 * 示例输入输出：
 *   $ echo "a b c d e f" | java RandomWord
 *   c    （每次运行结果不同）
 *
 * 测试方法：在 IntelliJ 里运行前需要配置标准输入
 *   Run → Edit Configurations → Redirect input → 选择 data/week1_random.txt
 *   或者直接用测试类 RandomWordTest
 */
public class RandomWord {

    public static void main(String[] args) {
        // 蓄水池抽样算法 (Reservoir Sampling)
        String champion = "";
        int count = 0;

        while (!StdIn.isEmpty()) {
            String word = StdIn.readString();
            count++;

            // 以 1/count 的概率替换 champion
            if (StdRandom.bernoulli(1.0 / count)) {
                champion = word;
            }
        }

        StdOut.println(champion);
    }
}