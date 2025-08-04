<div align="center">
<h1>ANSI转义序列</h1>
</div>

<p align="center">
<img alt="" src="https://img.shields.io/badge/release-v0.1.0-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/cjc-v0.55.3-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/state-孵化-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/domain-HOS/Cloud-brightgreen" style="display: inline-block;" />
</p>

## <img alt="" src="./doc/assets/readme/readme-icon-introduction.png" style="display: inline-block;" width=3%/> 1 介绍

以ANSI转义序列生成为基础，实现仓颉语言控制台应用程序中输出文本的颜色、样式、输出位置和屏幕区域擦除等功能，以提升UI质量和用户体验。

### 1.1 项目特性
+ 🚀 ANSI转义序列生成
+ 💡 支持8/16/256/24bit颜色模式
+ 💡 支持粗体、斜体、模糊、隐藏、闪烁、下划线、删除线、反转等样式的设置和重置
+ 💡 支持光标移动
+ 💡 支持屏幕区域擦除
+ 💪 ANSI转义序列的函数式命令
+ 💪 支持宏
+ 💪 文本输出控制快捷工具类（ColorText）

### 1.2 项目计划
1. [ ] ANSI转义序列生成，基于ANSI转义序列的文本输出控制
2. [ ] 文本屏幕窗口（SDI）
3. [ ] 文本屏幕窗口（MDI）
4. [ ] 多线程支持

## <img alt="" src="./doc/assets/readme/readme-icon-framework.png" style="display: inline-block;" width=3%/> 2 架构

### 2.1 项目结构

```shell
.
├── README.md
├── LICENSE
├── CHANGELOG.md
├── cjpm.toml
├── doc
    ├── assets
      └── ...               文档中使用的图片等资源       
    ├── design.md           设计方案
    └── feature_api.md      接口说明
├── src
    ├── macros
      └── csi_marcos.cj     基于转义序列的输出控制宏集合
    ├── csi
        ├── csi_builder.cj  转义序列构造器(为旧版本保留)
        ├── tcolor.cj       颜色枚举类型定义(未来版本即将废弃不再使用，使用ColorName替代)
        ├── color.cj        颜色设置序列生成器
        ├── tstyle.cj       样式枚举类型定义(未来版本即将废弃不再使用，使用Modifier替代)
        ├── style.cj        样式设置序列生成器
        ├── cusor.cj        光标控制序列生成器
        └── screen.cj       屏幕擦除控制序列生成器
    ├── utils
        ├── color_text.cj   文本输出控制快捷工具类
        └── commands.cj     转义序列的函数化支持
    └── test
        └── color_test.cj   ANSI转义序列颜色控制序列测试
└── ...
```

## <img alt="" src="./doc/assets/readme/readme-icon-compile.png" style="display: inline-block;" width=3%/> 3 使用说明

### 3.1 编译构建（Win/Linux/Mac）
在工程根目录下运行：  
`cjpm build`

### 3.2 单元测试
在工程根目录下运行：  
`cjpm test`

### 3.3 功能示例
1. 示例代码

```cangjie
    clear()  //清屏
    println("3/4-bit color text output.") 
    print(Color.fbColor(RED, BLACK)) //打印控制序列
    println("this is a test.   这是一个测试") //输出文本
    println(Color.foreground(YELLOW) + "this is a test." + Color.foreground(CYAN) + "   这是一个测试") //嵌入控制序列
    println(Color.reset()) //重置

    print("8-bit color text output.")
    for(c in 0 .. 256) {  //打印256色前景支持
        if(c % 20 == 0) {
            println()
        }
        print(Color.foreground(UInt8(c)) + c.format("03") + " ")
    }
    println(Color.reset())

    print("8-bit color text output.")
    setForeground(15)
    for(c in 0 .. 256) { //打印256色背景支持
        if(c % 20 == 0) {
            println()
        }
        print(Color.background(UInt8(c)) + c.format("03") + " ")
    }
    resetCorlor()
    println()


    setBackground(160) //命令模式
    println("8-bit background set.")
    setColor(RED, BLUE)
    println("this is a test. 这是一个测试")
    setColor(BLACK, CYAN)
    println("this is a test. 这是一个测试")
    setBackground(UInt8(122))
    println("this is a test." + Color.foreground(RED) + " 这是一个测试")
    println(Color.reset())

    gotoColumen(32) //光标位置变更测试
    print("print 123 at 32 in current line")
    gotoNextLines(4)
    println("ddddddddddddd")
    gotoPrevLines(2)
    gotoColumen(30)
    println("AAAAAAAA")

    let x = ColorText("[3,41]this is a test.") //ColorText对象模式
    x.color(TColor.WHITE, TColor.RED)
    x.printAt(3,41)
    x.text = "Right At [4,41]this is a test."
    x.printRightAt(4, 41)
    resetCorlor()
    gotoXY(6,1)
    clearLine() //擦除第6行
    gotoXY(41, 1)
```
2. 文本输入效果图

<img alt="" src="./doc/assets/readme/demo.png" style="display: inline-block;" width=80%/>


**[使用文档](doc/design.md)**

## <img alt="" src="./doc/assets/readme/readme-icon-contribute.png" style="display: inline-block;" width=3%/> 4 参与贡献

本项目由 vchuoshen6 实现并维护。技术支持和意见反馈请提Issue。

本项目基于 木兰宽松许可证 2.0，欢迎给我们提交PR，欢迎参与任何形式的贡献。

本项目commiter：[@vchuoshen6](https://gitcode.com/vchuoshen6)