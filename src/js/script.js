class TicTacToe {
    constructor() {
        this.board = Array(9).fill('');
        this.currentPlayer = 'X';
        this.gameMode = 'pvp'; // 'pvp', 'ai', 'infinite'
        this.gameActive = true;
        this.infiniteMode = {
            active: false,
            roundStartTime: null,
            totalStartTime: null,
            countdownTimer: null,
            roundTimer: null,
            totalTimer: null,
            roundCount: 0
        };
        this.scores = {
            X: 0,
            O: 0,
            tie: 0
        };
        
        this.winningConditions = [
            [0, 1, 2], [3, 4, 5], [6, 7, 8], // 横向
            [0, 3, 6], [1, 4, 7], [2, 5, 8], // 纵向
            [0, 4, 8], [2, 4, 6]             // 对角线
        ];
        
        // 初始化音频上下文
        this.audioContext = null;
        this.initAudio();
        
        this.initializeGame();
        this.loadScores();
    }
    
    initAudio() {
        try {
            this.audioContext = new (window.AudioContext || window.webkitAudioContext)();
        } catch (e) {
            console.warn('Web Audio API not supported');
        }
    }
    
    initializeGame() {
        this.setupEventListeners();
        this.updateDisplay();
    }
    
    setupEventListeners() {
        // 游戏板点击事件 - 支持桌面和移动端
        const gameBoard = document.getElementById('game-board');
        
        // 桌面端点击事件
        gameBoard.addEventListener('click', (e) => {
            if (e.target.classList.contains('cell')) {
                this.handleCellClick(e.target);
            }
        });
        
        // 移动端触摸事件
        gameBoard.addEventListener('touchend', (e) => {
            e.preventDefault();
            const touch = e.changedTouches[0];
            const element = document.elementFromPoint(touch.clientX, touch.clientY);
            if (element && element.classList.contains('cell')) {
                this.handleCellClick(element);
            }
        });
        
        // 模式切换按钮
        document.getElementById('pvp-mode').addEventListener('click', () => {
            this.setGameMode('pvp');
        });
        
        document.getElementById('ai-mode').addEventListener('click', () => {
            this.setGameMode('ai');
        });
        
        document.getElementById('infinite-mode').addEventListener('click', () => {
            this.setGameMode('infinite');
        });
        
        // 控制按钮
        document.getElementById('reset-btn').addEventListener('click', () => {
            this.resetGame();
        });
        
        document.getElementById('clear-score-btn').addEventListener('click', () => {
            this.clearScores();
        });
        
        document.getElementById('play-again-btn').addEventListener('click', () => {
            this.hideResult();
            this.resetGame();
        });
        
        // 无限模式控制按钮
        document.getElementById('stop-infinite-btn').addEventListener('click', () => {
            this.stopInfiniteMode();
        });
        
        document.getElementById('skip-countdown-btn').addEventListener('click', () => {
            this.skipCountdown();
        });
    }
    
    setGameMode(mode) {
        this.gameMode = mode;
        
        // 停止当前的无限模式
        if (this.infiniteMode.active) {
            this.stopInfiniteMode();
        }
        
        // 更新按钮状态
        document.querySelectorAll('.mode-btn').forEach(btn => {
            btn.classList.remove('active');
        });
        
        if (mode === 'pvp') {
            document.getElementById('pvp-mode').classList.add('active');
        } else if (mode === 'ai') {
            document.getElementById('ai-mode').classList.add('active');
        } else if (mode === 'infinite') {
            document.getElementById('infinite-mode').classList.add('active');
            this.startInfiniteMode();
        }
        
        this.resetGame();
    }
    
    handleCellClick(cell) {
        const index = parseInt(cell.dataset.index);
        
        if (this.board[index] !== '' || !this.gameActive) {
            return;
        }
        
        this.makeMove(index, this.currentPlayer);
        
        // 检查游戏状态
        const result = this.checkGameEnd();
        
        if (result) {
            this.endGame(result);
            return;
        }
        
        // 切换玩家
        this.currentPlayer = this.currentPlayer === 'X' ? 'O' : 'X';
        this.updateDisplay();
        
        // 只有在AI模式和无限模式下，O才是AI玩家
        if ((this.gameMode === 'ai' || this.gameMode === 'infinite') && this.currentPlayer === 'O' && this.gameActive) {
            const delay = this.gameMode === 'infinite' ? 300 : 500;
            setTimeout(() => {
                this.makeAIMove();
            }, delay);
        }
    }
    
    startInfiniteMode() {
        this.infiniteMode.active = true;
        this.infiniteMode.totalStartTime = Date.now();
        this.infiniteMode.roundCount = 0;
        
        // 显示无限模式状态
        document.getElementById('infinite-status').classList.remove('hidden');
        
        // 开始计时器
        this.startTimers();
        
        this.resetGame();
    }
    
    stopInfiniteMode() {
        this.infiniteMode.active = false;
        
        // 清除所有计时器
        this.clearTimers();
        
        // 隐藏无限模式状态
        document.getElementById('infinite-status').classList.add('hidden');
        
        // 隐藏倒计时
        document.getElementById('infinite-countdown').classList.add('hidden');
        
        // 重置模式为AI模式
        this.setGameMode('ai');
    }
    
    startTimers() {
        this.infiniteMode.roundStartTime = Date.now();
        
        // 每秒更新计时器
        this.infiniteMode.roundTimer = setInterval(() => {
            this.updateRoundTimer();
        }, 1000);
        
        this.infiniteMode.totalTimer = setInterval(() => {
            this.updateTotalTimer();
        }, 1000);
    }
    
    clearTimers() {
        if (this.infiniteMode.roundTimer) {
            clearInterval(this.infiniteMode.roundTimer);
            this.infiniteMode.roundTimer = null;
        }
        
        if (this.infiniteMode.totalTimer) {
            clearInterval(this.infiniteMode.totalTimer);
            this.infiniteMode.totalTimer = null;
        }
        
        if (this.infiniteMode.countdownTimer) {
            clearInterval(this.infiniteMode.countdownTimer);
            this.infiniteMode.countdownTimer = null;
        }
    }
    
    updateRoundTimer() {
        if (!this.infiniteMode.roundStartTime) return;
        
        const elapsed = Math.floor((Date.now() - this.infiniteMode.roundStartTime) / 1000);
        const minutes = Math.floor(elapsed / 60);
        const seconds = elapsed % 60;
        
        document.getElementById('round-timer').textContent = 
            `${minutes.toString().padStart(2, '0')}:${seconds.toString().padStart(2, '0')}`;
    }
    
    updateTotalTimer() {
        if (!this.infiniteMode.totalStartTime) return;
        
        const elapsed = Math.floor((Date.now() - this.infiniteMode.totalStartTime) / 1000);
        const minutes = Math.floor(elapsed / 60);
        const seconds = elapsed % 60;
        
        document.getElementById('total-timer').textContent = 
            `${minutes.toString().padStart(2, '0')}:${seconds.toString().padStart(2, '0')}`;
    }
    
    startCountdown() {
        let countdown = 3;
        const countdownElement = document.getElementById('countdown-timer');
        const progressBar = document.querySelector('.countdown-progress');
        
        // 显示倒计时
        document.getElementById('infinite-countdown').classList.remove('hidden');
        document.getElementById('play-again-btn').style.display = 'none';
        
        countdownElement.textContent = countdown;
        progressBar.style.width = '100%';
        
        this.infiniteMode.countdownTimer = setInterval(() => {
            countdown--;
            countdownElement.textContent = countdown;
            progressBar.style.width = `${(countdown / 3) * 100}%`;
            
            if (countdown <= 0) {
                this.skipCountdown();
            }
        }, 1000);
    }
    
    skipCountdown() {
        this.clearTimers();
        this.hideResult();
        this.infiniteMode.roundCount++;
        this.resetGame();
        this.startTimers();
    }
    
    makeMove(index, player) {
        this.board[index] = player;
        const cell = document.querySelector(`[data-index="${index}"]`);
        cell.textContent = player;
        cell.classList.add('taken', player.toLowerCase());
        
        // 播放音效
        this.playSound('move');
        
        // 添加动画效果
        cell.style.animation = 'fadeIn 0.3s ease-in-out';
    }
    
    makeAIMove() {
        if (!this.gameActive) return;
        
        const bestMove = this.getBestMove();
        this.makeMove(bestMove, 'O');
        
        const result = this.checkGameEnd();
        if (result) {
            this.endGame(result);
            return;
        }
        
        this.currentPlayer = 'X';
        this.updateDisplay();
    }
    
    getBestMove() {
        // 使用Minimax算法实现AI
        let bestScore = -Infinity;
        let bestMove = 0;
        
        for (let i = 0; i < 9; i++) {
            if (this.board[i] === '') {
                this.board[i] = 'O';
                let score = this.minimax(this.board, 0, false);
                this.board[i] = '';
                
                if (score > bestScore) {
                    bestScore = score;
                    bestMove = i;
                }
            }
        }
        
        return bestMove;
    }
    
    minimax(board, depth, isMaximizing) {
        const result = this.checkWinner(board);
        
        if (result === 'O') return 10 - depth;
        if (result === 'X') return depth - 10;
        if (result === 'tie') return 0;
        
        if (isMaximizing) {
            let bestScore = -Infinity;
            for (let i = 0; i < 9; i++) {
                if (board[i] === '') {
                    board[i] = 'O';
                    let score = this.minimax(board, depth + 1, false);
                    board[i] = '';
                    bestScore = Math.max(score, bestScore);
                }
            }
            return bestScore;
        } else {
            let bestScore = Infinity;
            for (let i = 0; i < 9; i++) {
                if (board[i] === '') {
                    board[i] = 'X';
                    let score = this.minimax(board, depth + 1, true);
                    board[i] = '';
                    bestScore = Math.min(score, bestScore);
                }
            }
            return bestScore;
        }
    }
    
    checkGameEnd() {
        return this.checkWinner(this.board);
    }
    
    checkWinner(board) {
        // 检查获胜条件
        for (let condition of this.winningConditions) {
            const [a, b, c] = condition;
            if (board[a] && board[a] === board[b] && board[a] === board[c]) {
                return board[a];
            }
        }
        
        // 检查平局
        if (board.every(cell => cell !== '')) {
            return 'tie';
        }
        
        return null;
    }
    
    endGame(result) {
        this.gameActive = false;
        
        if (result !== 'tie') {
            this.highlightWinningCells(result);
            this.scores[result]++;
            this.playSound('win');
        } else {
            this.scores.tie++;
        }
        
        this.updateScoreDisplay();
        this.saveScores();
        
        // 显示结果
        setTimeout(() => {
            this.showResult(result);
            
            // 无限模式下自动开始倒计时
            if (this.infiniteMode.active) {
                setTimeout(() => {
                    this.startCountdown();
                }, 1000);
            }
        }, 1000);
    }
    
    highlightWinningCells(winner) {
        for (let condition of this.winningConditions) {
            const [a, b, c] = condition;
            if (this.board[a] === winner && this.board[b] === winner && this.board[c] === winner) {
                document.querySelector(`[data-index="${a}"]`).classList.add('winning');
                document.querySelector(`[data-index="${b}"]`).classList.add('winning');
                document.querySelector(`[data-index="${c}"]`).classList.add('winning');
                break;
            }
        }
    }
    
    showResult(result) {
        const resultModal = document.getElementById('game-result');
        const resultMessage = document.getElementById('result-message');
        
        let message = '';
        if (result === 'tie') {
            message = this.infiniteMode.active ? 
                `第 ${this.infiniteMode.roundCount + 1} 轮：平局！` : 
                '平局！';
        } else if (this.gameMode === 'ai' || this.gameMode === 'infinite') {
            if (this.infiniteMode.active) {
                message = result === 'X' ? 
                    `第 ${this.infiniteMode.roundCount + 1} 轮：你赢了！` : 
                    `第 ${this.infiniteMode.roundCount + 1} 轮：AI获胜！`;
            } else {
                message = result === 'X' ? '恭喜！你赢了！' : 'AI获胜！再试一次？';
            }
        } else {
            // 双人对战模式
            message = `玩家 ${result} 获胜！`;
        }
        
        resultMessage.textContent = message;
        
        // 在无限模式下隐藏"再玩一局"按钮
        if (this.infiniteMode.active) {
            document.getElementById('play-again-btn').style.display = 'none';
        } else {
            document.getElementById('play-again-btn').style.display = 'inline-block';
        }
        
        resultModal.classList.remove('hidden');
    }
    
    hideResult() {
        document.getElementById('game-result').classList.add('hidden');
        document.getElementById('infinite-countdown').classList.add('hidden');
        document.getElementById('play-again-btn').style.display = 'inline-block';
    }
    
    resetGame() {
        this.board = Array(9).fill('');
        this.currentPlayer = 'X';
        this.gameActive = true;
        
        // 重置轮次计时器
        if (this.infiniteMode.active) {
            this.infiniteMode.roundStartTime = Date.now();
        }
        
        // 清除棋盘
        document.querySelectorAll('.cell').forEach(cell => {
            cell.textContent = '';
            cell.classList.remove('taken', 'x', 'o', 'winning');
            cell.style.animation = '';
        });
        
        this.updateDisplay();
        this.hideResult();
    }
    
    clearScores() {
        this.scores = { X: 0, O: 0, tie: 0 };
        this.updateScoreDisplay();
        this.saveScores();
        
        // 重置无限模式计时器
        if (this.infiniteMode.active) {
            this.infiniteMode.totalStartTime = Date.now();
            this.infiniteMode.roundCount = 0;
        }
    }
    
    updateDisplay() {
        const playerDisplay = document.getElementById('player-display');
        
        if (this.gameMode === 'ai' || this.gameMode === 'infinite') {
            if (this.currentPlayer === 'X') {
                playerDisplay.textContent = '你';
            } else {
                playerDisplay.textContent = 'AI';
            }
        } else {
            // 双人对战模式
            playerDisplay.textContent = `玩家 ${this.currentPlayer}`;
        }
    }
    
    updateScoreDisplay() {
        document.getElementById('x-score').textContent = this.scores.X;
        document.getElementById('o-score').textContent = this.scores.O;
        document.getElementById('tie-score').textContent = this.scores.tie;
    }
    
    playSound(type) {
        if (!this.audioContext) return;
        
        try {
            if (type === 'move') {
                this.playMoveSound();
            } else if (type === 'win') {
                this.playWinSound();
            }
        } catch (e) {
            // 忽略音频错误
        }
    }
    
    playMoveSound() {
        const now = this.audioContext.currentTime;
        
        // 创建振荡器 - 清脆的点击声
        const oscillator = this.audioContext.createOscillator();
        const gainNode = this.audioContext.createGain();
        
        // 连接音频节点
        oscillator.connect(gainNode);
        gainNode.connect(this.audioContext.destination);
        
        // 设置频率 - 从高到低快速滑落
        oscillator.frequency.setValueAtTime(800, now);
        oscillator.frequency.exponentialRampToValueAtTime(200, now + 0.1);
        
        // 设置音量包络
        gainNode.gain.setValueAtTime(0, now);
        gainNode.gain.linearRampToValueAtTime(0.2, now + 0.01);
        gainNode.gain.exponentialRampToValueAtTime(0.01, now + 0.1);
        
        oscillator.type = 'triangle';
        oscillator.start(now);
        oscillator.stop(now + 0.1);
    }
    
    playWinSound() {
        const now = this.audioContext.currentTime;
        
        // 胜利旋律 - 简单的上行音阶
        const notes = [261.63, 329.63, 392.00, 523.25]; // C4, E4, G4, C5
        const noteLength = 0.2;
        
        notes.forEach((frequency, index) => {
            const oscillator = this.audioContext.createOscillator();
            const gainNode = this.audioContext.createGain();
            
            oscillator.connect(gainNode);
            gainNode.connect(this.audioContext.destination);
            
            const startTime = now + (index * noteLength);
            
            oscillator.frequency.setValueAtTime(frequency, startTime);
            oscillator.type = 'triangle';
            
            // 音量包络
            gainNode.gain.setValueAtTime(0, startTime);
            gainNode.gain.linearRampToValueAtTime(0.15, startTime + 0.05);
            gainNode.gain.exponentialRampToValueAtTime(0.01, startTime + noteLength);
            
            oscillator.start(startTime);
            oscillator.stop(startTime + noteLength);
        });
    }
    
    saveScores() {
        localStorage.setItem('ticTacToeScores', JSON.stringify(this.scores));
    }
    
    loadScores() {
        const savedScores = localStorage.getItem('ticTacToeScores');
        if (savedScores) {
            this.scores = JSON.parse(savedScores);
            this.updateScoreDisplay();
        }
    }
}

// 页面加载完成后初始化游戏
document.addEventListener('DOMContentLoaded', () => {
    const game = new TicTacToe();
    
    // 在首次用户交互时启用音频
    const enableAudio = () => {
        if (game.audioContext && game.audioContext.state === 'suspended') {
            game.audioContext.resume();
        }
    };
    
    // 监听首次用户交互
    document.addEventListener('click', enableAudio, { once: true });
    document.addEventListener('touchstart', enableAudio, { once: true });
});

// 添加一些额外的交互效果
document.addEventListener('DOMContentLoaded', () => {
    // 添加键盘支持
    document.addEventListener('keydown', (e) => {
        if (e.key >= '1' && e.key <= '9') {
            const index = parseInt(e.key) - 1;
            const cell = document.querySelector(`[data-index="${index}"]`);
            if (cell && !cell.classList.contains('taken')) {
                cell.click();
            }
        } else if (e.key === 'r' || e.key === 'R') {
            document.getElementById('reset-btn').click();
        } else if (e.key === 'i' || e.key === 'I') {
            // 快捷键切换到无限模式
            document.getElementById('infinite-mode').click();
        } else if (e.key === 's' || e.key === 'S') {
            // 快捷键停止无限模式
            const stopBtn = document.getElementById('stop-infinite-btn');
            if (!stopBtn.parentElement.classList.contains('hidden')) {
                stopBtn.click();
            }
        } else if (e.key === ' ' || e.key === 'Space') {
            // 空格键跳过倒计时
            e.preventDefault();
            const skipBtn = document.getElementById('skip-countdown-btn');
            if (!skipBtn.parentElement.classList.contains('hidden')) {
                skipBtn.click();
            }
        } else if (e.key === 'Escape') {
            const resultModal = document.getElementById('game-result');
            if (!resultModal.classList.contains('hidden')) {
                const infiniteCountdown = document.getElementById('infinite-countdown');
                if (!infiniteCountdown.classList.contains('hidden')) {
                    document.getElementById('skip-countdown-btn').click();
                } else {
                    document.getElementById('play-again-btn').click();
                }
            }
        }
    });
    
    // 添加触摸反馈效果（仅视觉反馈，不影响功能）
    document.querySelectorAll('.cell').forEach(cell => {
        cell.addEventListener('touchstart', (e) => {
            if (!cell.classList.contains('taken')) {
                cell.style.transform = 'scale(0.95)';
                cell.style.backgroundColor = 'rgba(0, 123, 255, 0.1)';
            }
        });
        
        cell.addEventListener('touchend', (e) => {
            if (!cell.classList.contains('taken')) {
                cell.style.transform = '';
                cell.style.backgroundColor = '';
            }
        });
        
        cell.addEventListener('touchcancel', (e) => {
            cell.style.transform = '';
            cell.style.backgroundColor = '';
        });
    });
    
    // 为按钮添加触摸反馈
    document.querySelectorAll('button').forEach(button => {
        // 桌面端点击效果
        button.addEventListener('click', function() {
            this.style.transform = 'scale(0.95)';
            setTimeout(() => {
                this.style.transform = '';
            }, 150);
        });
        
        // 移动端触摸反馈
        button.addEventListener('touchstart', function() {
            this.style.transform = 'scale(0.95)';
        });
        
        button.addEventListener('touchend', function() {
            setTimeout(() => {
                this.style.transform = '';
            }, 150);
        });
        
        button.addEventListener('touchcancel', function() {
            this.style.transform = '';
        });
    });
});