package com.princeton.algorithms.common;

import edu.princeton.cs.algs4.StdIn;
import edu.princeton.cs.algs4.StdOut;

/*
 * Princeton 标准库辅助类
 *
 * Princeton 课程使用 algs4.jar 提供的 StdIn / StdOut / StdDraw 等类。
 * 这个类展示如何用它们，方便你理解。
 *
 * 使用方式：
 *   // 读取一个整数
 *   int n = StdIn.readInt();
 *
 *   // 打印输出
 *   StdOut.println("Hello");
 *
 *   // 读取标准输入中的所有单词
 *   String[] words = StdIn.readAllStrings();
 *
 * 更多用法：https://algs4.cs.princeton.edu/code/
 */
public class PrincetonStdIn {

    /*
     * 使用示例：从标准输入中逐行读取并打印
     */
    public static void echoInput() {
        while (!StdIn.isEmpty()) {
            String line = StdIn.readLine();
            StdOut.println(line);
        }
    }

    public static void main(String[] args) {
        echoInput();
    }
}