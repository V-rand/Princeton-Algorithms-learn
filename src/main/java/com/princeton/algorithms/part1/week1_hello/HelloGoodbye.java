package com.princeton.algorithms.part1.week1_hello;

import edu.princeton.cs.algs4.StdOut;

/*
 * 作业 2：Hello Goodbye
 *
 * 要求：接收两个名字作为命令行参数，打印问候和告别
 *
 * 示例输入输出：
 *   $ java HelloGoodbye Kevin Bob
 *   Hello, Kevin and Bob.
 *   Goodbye, Bob and Kevin.
 */
public class HelloGoodbye {

    public static void main(String[] args) {
        // args 是命令行参数数组，args[0] 是第一个参数
        String name1 = args[0];
        String name2 = args[1];

        StdOut.println("Hello, " + name1 + " and " + name2 + ".");
        StdOut.println("Goodbye, " + name2 + " and " + name1 + ".");
    }
}