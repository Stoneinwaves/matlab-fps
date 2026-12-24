# MATLAB FPS · 0.41.0

用 MATLAB App Designer 实现的第一人称射击模拟器，源自面向对象程序设计课程。项目把实时三维绘制、角色行为、物品管理和武器实验放在同一个应用中。

> 作者制作本项目仅供个人学习、课程展示与技术参考。原创源码按 [MIT 许可](LICENSE) 开源。仓库不含游戏素材和预编译组件，不能直接启动完整游戏。学习用途声明不改变代码许可，也不代表已获第三方素材授权。

## 先跑一个例子

在 MATLAB R2023a 中将当前文件夹切换到仓库根目录，运行

~~~matlab
demo_grid
~~~

示例把三件物品放进 4×3 背包，检查重叠、满包和旋转。看到 `Grid checks passed` 即通过。打开 [Grid.m](+fps/Grid.m) 可以看到物品如何按行寻找空位，以及原方向放不下时如何尝试旋转。

## 从哪里读起

| 想了解的问题 | 从这里开始 |
| --- | --- |
| 从主菜单进入靶场、死斗或搜打撤时，场景何时加载？ | [主类](fps_v_0_41_0.m) 中的 chooseMode、loadMatchMap、startRound |
| 移动、开火和命中怎样串起来？ | 主类的 updatePlayer、fire → [Weapon](+fps/Weapon.m) 和 [traceMesh](+fps/traceMesh.m) |
| 敌人怎样巡逻和追击？ | [Bot](+fps/Bot.m)、[Guard](+fps/Guard.m) 和 [Navigation](+fps/Navigation.m) |
| 怎样比较改装前后的后坐力和散布？ | [LoadoutExperiment](+fps/LoadoutExperiment.m) 和 [TrialReport](+fps/TrialReport.m) 中的 A/B 实验与结果导出 |
| 对局背包和长期仓库如何分开管理？ | [LootRun](+fps/LootRun.m)、[Profile](+fps/Profile.m) 和 [MatPlayerStore](+fps/MatPlayerStore.m) |

## 公开版与本地课程版

本地开发环境为 Windows 和 MATLAB R2023a。主类从 0.41.0 的 App Designer 文件导出为可检索的 .m 源码，保留界面创建逻辑和回调。仓库未附 .mlapp 设计文件、个人账号、存档和课程提交包。[登录页面](fps_account.html) 用于本地演示，请勿使用真实账号密码。

完整运行还依赖地图与碰撞数据、导航点、角色与武器动画、贴图、界面图集、音效和 Windows 组件。[native](native) 收录键盘输入和 V6 音频引擎的 C# 源码。自行适配时，需要使用有相应授权的资源，并匹配代码中的数据结构、坐标和相对路径。仅改文件名无法完成适配。

## 许可与再分发

- **原创源码**采用 MIT 许可。允许使用、修改、商用及再分发。分发副本或实质性部分时，请保留 [LICENSE](LICENSE) 中的版权声明与许可声明。
- **第三方内容**的权利归各自权利人。请查阅[素材来源、改动与再分发说明](素材说明.md)。发布衍生版本前，请单独核对所用资源的许可范围，未取得相应权限的内容请移除或替换。
- 本项目与相关游戏厂商无隶属关系，未获其官方背书。若发现署名或权利问题，请通过 [Issues](https://github.com/Stoneinwaves/matlab-fps/issues) 提供文件路径及来源信息，便于核查和更正。

ChatGPT 与 Codex 辅助编写、调试代码和整理说明，也参与了本地课程版部分图标及演示内容的制作。
