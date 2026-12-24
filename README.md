> [!WARNING]
> **目前，本次上传的内容尚未经我本人审核，也未进行跨设备测试。我不保证项目能在所有设备上运行。请以我在课堂上的演示为主要参考。如有问题，请[提交 PR（Pull Request）](https://github.com/Stoneinwaves/matlab-fps/compare)。**

# 基于 MATLAB App Designer 的射击、搜索与改枪模拟器

面向对象课程设计，供学习、课堂演示和技术交流使用。版本 0.41.0。

## 运行

1. 在 Windows 上完整解压，打开 MATLAB，进入包含 fps_v_0_41_0.mlapp 的目录。开发环境为 MATLAB R2023a。
2. 在命令窗口运行以下命令。也可以在 App Designer 中打开同名应用并点击运行。

~~~matlab
fps_v_0_41_0
~~~

3. 在首页左下角注册本地演示账号并登录。请使用专门的演示密码。首次体验可先进入靶场，再尝试死斗、搜打撤和军械库。Esc 打开设置，F11 切换全屏。

## 项目结构

- 主入口 .mlapp 管理界面、输入、游戏循环和摄像机。可在 App Designer 的代码视图中阅读。
- +fps 是 MATLAB 包目录。ActorPool 和 traceMesh 负责人物姿态与命中，Weapon 和 ViewRig 负责武器状态与动画，Grid 和 LootRun 处理背包，Profile 和 MatPlayerStore 保存数据。
- MAT 文件包含场景、碰撞、导航和模型数据。fps_v_0_5_1_assets.mat 是当前入口仍读取的关卡数据。
- fps_audio 提供声音和播放组件。随附 DLL 用于 Windows 输入、窗口和音频，音频组件保留程序调用的兼容分支。fps_account.html 为本地登录界面。请保持文件相对位置。
- 存档在 MATLAB 的 fullfile(prefdir,'FPS课程项目','本地账号') 下按账号隔离。提交包不包含个人存档。请勿同时在两个窗口使用同一账号。

## 学习与素材说明

素材来源及改动见 [素材说明](素材说明.md)。第三方素材权利归各自权利人。部分素材的公开再分发许可尚未确认，本项目仅用于课程学习，不对第三方资源授予额外许可。ChatGPT 与 Codex 辅助生成物品图标、编写和调试代码、制作演示动画及整理说明。
