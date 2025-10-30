# 音效说明

## 🎵 JavaScript 音频生成

本游戏使用 **Web Audio API** 直接在 JavaScript 中生成音效，无需外部音频文件。

### 音效类型

1. **落子音效** - `playMoveSound()`
   - 使用三角波振荡器
   - 频率从 800Hz 滑落到 200Hz
   - 持续时间：0.1 秒
   - 效果：清脆的点击声

2. **获胜音效** - `playWinSound()`
   - 播放 C 大调三和弦上行音阶
   - 音符：C4(261.63Hz) → E4(329.63Hz) → G4(392Hz) → C5(523.25Hz)
   - 每个音符持续：0.2 秒
   - 效果：欢快的胜利旋律

### 技术实现

- **Web Audio API**：现代浏览器原生支持的音频处理接口
- **振荡器**：使用 `OscillatorNode` 生成音调
- **增益控制**：使用 `GainNode` 控制音量包络
- **无文件依赖**：不需要下载或加载任何音频文件

### 浏览器兼容性

- ✅ Chrome 36+
- ✅ Firefox 25+
- ✅ Safari 14.1+
- ✅ Edge 79+

### 优势

- **快速加载**：无需下载音频文件
- **小体积**：不增加项目大小
- **可定制**：可以轻松调整音效参数
- **跨平台**：在所有支持的浏览器中一致工作

### 自定义音效

如果您想修改音效，可以在 `script.js` 中的以下方法中调整参数：

```javascript
playMoveSound() {
    // 修改频率：oscillator.frequency.setValueAtTime(新频率, 时间)
    // 修改音量：gainNode.gain.setValueAtTime(新音量, 时间)
    // 修改持续时间：oscillator.stop(now + 新持续时间)
}

playWinSound() {
    // 修改音符：const notes = [新频率数组]
    // 修改节奏：const noteLength = 新持续时间
}
```

### 注意事项

- 首次播放音效需要用户与页面交互（点击或触摸）
- 如果浏览器不支持 Web Audio API，音效将自动禁用
- 音效音量已调整为适中，不会过于突兀