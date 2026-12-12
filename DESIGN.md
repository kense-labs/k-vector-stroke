# 描边轮廓生成设计

## 责任范围

在二维绘图场景中处理路径和绘制属性，仅负责描边轮廓生成，向调用方交付图元或像素覆盖。同领域的其他功能保持独立，见[职责分工](https://github.com/kense-labs/kense/tree/main/ecosystem/tracks/vector.md)。

## 技术路径

- 建议采用独立设计。先核对 gfx 已提供的能力，记录可以直接复用的接口和缺口。
- 依赖评审建议为「[k-collections-set](https://github.com/kense-labs/k-collections-set)」。这些引用只用于设计评审，不代表运行时依赖。
- 调用 `expand_stroke` 时的约束为「退化几何不产生无穷坐标」。资源的归属、失败后的状态和释放时机须写入实现说明。

## 首版完成条件

提交最小调用示例，独立运行[验收用例](ACCEPTANCE.md)，记录 K 编译器版本、平台和失败输出。完成后在主仓库更新成熟度。
