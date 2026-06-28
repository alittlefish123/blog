package com.example.blog2;


import org.junit.After;
import org.junit.Before;
import org.junit.Test;


import java.lang.reflect.Array;
import java.util.Arrays;
import java.util.Random;


public class LogicStudy {


    private int[] arr;

    @Before()
    public void initArray(){
        arr= new int[100];
        Random random=new Random();
        for(int i=0;i<arr.length;i++){
            arr[i]=random.nextInt(100)+1;
        }
    }


    @Test
    public void bubbleSort(){
        for(int i=0;i<arr.length;i++){
            for(int j=1;j<arr.length-i;j++){
                //注意这里是j和j-1 是相邻数相比较
                if(arr[j]<arr[j-1]){
                    int temp=arr[j];
                    arr[j]=arr[j-1];
                    arr[j-1]=temp;
                }
            }
        }
    }


    @Test
    public void selectSort(){
        System.out.println("我是选择排序");
        for(int i=0;i<arr.length;i++){
            int minIndex=i;
            for(int j=i;j<arr.length;j++){
                if(arr[j]<arr[minIndex]){
                    minIndex=j;
                }
            }
            int temp=arr[i];
            arr[i]=arr[minIndex];
            arr[minIndex]=temp;
        }
    }

    @Test
    public void insertSort(){
        System.out.println("我是插入排序");
        for(int i=1;i<arr.length;i++){
            int key=arr[i];
            int j=i-1;
            while(j>=0 && arr[j]>key){
                arr[j+1]=arr[j];
                j--;
            }
            arr[j+1]=key;
        }
    }

    @After
    public void isSorted(){
        Boolean b=true;
        for(int i=1;i<arr.length;i++){
            if(arr[i]<arr[i-1]){
                b=false;
                break;
            }
        }
        if(b){
            //这里直接+arr打印的是地址
            System.out.println("成功排序，数组内容如下"+ Arrays.toString(arr));
        }else{
            System.out.println("没有成功排序，数组如下"+Arrays.toString(arr));
        }
    }
}
