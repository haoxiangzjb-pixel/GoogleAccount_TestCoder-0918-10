#!/bin/bash

# 检查是否已安装Kotlin
if ! command -v kotlinc &> /dev/null; then
    echo "Kotlin编译器未找到，正在设置环境..."
    
    # 检查是否已下载Kotlin编译器
    if [ ! -d "kotlinc" ]; then
        echo "正在下载Kotlin编译器..."
        if ! command -v curl &> /dev/null; then
            echo "需要安装curl"
            exit 1
        fi
        
        curl -L https://github.com/JetBrains/kotlin/releases/download/v2.2.20/kotlin-compiler-2.2.20.zip -o kotlin-compiler.zip
        unzip kotlin-compiler.zip
    fi
    
    # 将Kotlin添加到PATH
    export PATH=$PATH:$(pwd)/kotlinc/bin
fi

echo "正在编译Kotlin代码..."
kotlinc SimpleNetworkRequest.kt -cp "kotlinc/lib/*" -include-runtime -d SimpleNetworkRequest.jar

if [ $? -eq 0 ]; then
    echo "编译成功！正在运行程序..."
    java -cp "SimpleNetworkRequest.jar:kotlinc/lib/*" SimpleNetworkRequestKt
else
    echo "编译失败"
    exit 1
fi