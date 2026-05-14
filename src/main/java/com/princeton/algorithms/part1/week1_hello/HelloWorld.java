package com.princeton.algorithms.part1.week1_hello;

import edu.princeton.cs.algs4.StdOut;

/*
 * 作业 1：Hello World
 *
 * 课程：Princeton Algorithms, Part I, Week 1
 * 这是最简单的一个作业，用来熟悉 Java + Princeton 标准库。
 *
 * 要求：打印 "Hello, World"
 *
 * 运行方式：
 *   方式一（IntelliJ）：右键 → Run
 *   方式二（命令行）：mvn exec:java -Dexec.mainClass="com.princeton.algorithms.part1.week1_hello.HelloWorld"
 */
public class HelloWorld {

    /*
     * 主方法 —— Java 程序的入口
     * args 是命令行参数（String 数组）
     */
    public static void main(String[] args) {
        // 打印 Hello, World 到标准输出
        // 注意：Princeton 课程要求必须用 StdOut 而不是 System.out
        StdOut.println("Hello, World");
    }
}