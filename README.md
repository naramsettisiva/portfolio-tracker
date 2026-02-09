# 📊 Investment Portfolio Tracker

A sophisticated web-based portfolio tracker for the **₹5,000/Day Investment Strategy** targeting 30% annual returns.

![Portfolio Tracker](https://img.shields.io/badge/Target-30%25%20Returns-00ff88?style=for-the-badge)
![Investment](https://img.shields.io/badge/Daily-₹5000-00d4ff?style=for-the-badge)
![Status](https://img.shields.io/badge/Status-Live-00ff88?style=for-the-badge)

## 🚀 Live Demo

**Visit:** `https://YOUR-USERNAME.github.io/portfolio-tracker/`

## ✨ Features

### 📈 Real-Time Tracking
- **Portfolio Dashboard** - Live overview of investments, returns, and performance
- **Transaction History** - Complete log of all daily investments
- **Holdings Management** - Current positions with gain/loss tracking
- **Alert System** - Risk monitoring with priority-based notifications
- **Performance Analytics** - Monthly tracking and benchmark comparison

### 🎨 Design
- **Financial Terminal Aesthetic** - Cyberpunk-inspired dark theme
- **Animated Interface** - Smooth transitions and micro-interactions
- **Responsive Design** - Works perfectly on desktop, tablet, and mobile
- **Local Storage** - All data persists in your browser automatically

### 🔔 Alert Features
- Individual stock stop-loss triggers (15% trailing, 25% absolute)
- Portfolio drawdown alerts (12% monthly, 20% from peak)
- Market crash monitoring (Nifty > 15% drop)
- Concentration risk warnings (single stock > 10%)
- Sector concentration alerts (sector > 25%)

### 📊 Portfolio Allocation
- **Large Cap (30%)** - Blue chips and index funds
- **Multi-Cap Funds (20%)** - Diversified equity funds
- **Sectoral Leaders (10%)** - Thematic sector plays
- **Mid-Cap (15%)** - Growth-focused mid-caps
- **Small-Cap (15%)** - High-growth small-caps
- **Opportunities (10%)** - Tactical allocation fund

## 🛠️ Installation & Setup

### Option 1: GitHub Pages (Recommended)

1. **Fork or Clone this repository**
   ```bash
   git clone https://github.com/YOUR-USERNAME/portfolio-tracker.git
   cd portfolio-tracker
   ```

2. **Enable GitHub Pages**
   - Go to repository **Settings**
   - Navigate to **Pages** section
   - Under **Source**, select `main` branch
   - Click **Save**
   - Your site will be live at `https://YOUR-USERNAME.github.io/portfolio-tracker/`

3. **That's it!** No build process needed - it's pure HTML/CSS/JS

### Option 2: Local Development

1. **Clone the repository**
   ```bash
   git clone https://github.com/YOUR-USERNAME/portfolio-tracker.git
   cd portfolio-tracker
   ```

2. **Open in browser**
   ```bash
   # Simply open index.html in your browser
   # Or use a local server:
   python -m http.server 8000
   # Then visit http://localhost:8000
   ```

### Option 3: Deploy to Netlify/Vercel

[![Deploy to Netlify](https://www.netlify.com/img/deploy/button.svg)](https://app.netlify.com/start/deploy?repository=https://github.com/YOUR-USERNAME/portfolio-tracker)

Just click and follow the prompts!

## 📖 How to Use

### Adding Your First Investment

1. Open the tracker in your browser
2. Click **"+ Add Daily Investment"** button
3. Fill in the details:
   - **Date** - Transaction date
   - **Category** - Asset class (Large Cap, Mid-Cap, etc.)
   - **Stock/Fund Name** - Name of investment
   - **Quantity** - Number of shares/units
   - **Price** - Price per share
   - **Amount** - Total investment (default ₹5,000)
4. Click **"Add Transaction"**

### Viewing Your Portfolio

Navigate through 5 main sections:
- **📊 Dashboard** - Quick overview and stats
- **📝 Transactions** - All investment history
- **💼 Holdings** - Current positions
- **🚨 Alerts** - Risk monitoring
- **📈 Performance** - Monthly tracking

### Data Persistence

All your data is stored locally in your browser using `localStorage`. This means:
- ✅ Data persists between sessions
- ✅ No server or database needed
- ✅ Complete privacy - data never leaves your device
- ⚠️ Clearing browser data will erase portfolio data
- 💡 Use Export feature (coming soon) to backup

## 🎯 Investment Strategy

This tracker implements the **100-Day ₹5,000 Daily SIP Strategy**:

### Core Principles
- **Daily Investment:** ₹5,000 every day
- **Total Capital:** ₹5,00,000 over 100 days
- **Target Return:** 30% annually (aspirational)
- **Risk Management:** Systematic stop-losses and rebalancing

### Allocation Strategy
```
Core Portfolio (60%)     → Stable growth, lower volatility
Growth Portfolio (30%)   → Higher returns, higher risk
Tactical Allocation (10%) → Opportunistic investments
```

### Risk Management
- **Stop-Loss Rules:** 15% trailing, 25% absolute
- **Portfolio Limits:** Max 12% monthly drawdown
- **Concentration Caps:** No stock > 10%, no sector > 25%
- **Rebalancing:** Monthly review, quarterly adjustments

## 📁 Repository Structure

```
portfolio-tracker/
├── index.html              # Main tracker application
├── README.md              # This file
├── LICENSE                # MIT License
├── docs/
│   ├── investment-plan.md # Detailed strategy guide
│   └── user-guide.md      # Complete user manual
├── assets/
│   └── screenshots/       # App screenshots
└── .github/
    └── workflows/         # GitHub Actions (optional)
```

## 🔧 Customization

### Changing Target Allocation

Edit the `initialPortfolioData.allocation` object in `index.html`:

```javascript
allocation: {
    'Large Cap': { target: 30, ... },      // Change 30 to your %
    'Multi-Cap Funds': { target: 20, ... }, // Change 20 to your %
    // ... etc
}
```

### Modifying Alert Thresholds

Edit the alert conditions in the JavaScript section:

```javascript
alerts: [
    { 
        type: 'Portfolio Drawdown', 
        condition: 'Down 12% in a month',  // Modify condition
        priority: 'HIGH' 
    },
    // ... add more alerts
]
```

### Custom Color Scheme

Modify CSS variables in the `<style>` section:

```css
:root {
    --bg-primary: #0a0e1a;        /* Main background */
    --accent-green: #00ff88;      /* Primary accent */
    --accent-blue: #00d4ff;       /* Secondary accent */
    /* ... customize all colors */
}
```

## 🚧 Roadmap

### Coming Soon
- [ ] **Export to CSV/Excel** - Download your data
- [ ] **Import from CSV** - Bulk upload transactions
- [ ] **Live Price Updates** - Integration with NSE/BSE APIs
- [ ] **Charts & Graphs** - Visual performance analytics
- [ ] **Email Alerts** - Get notified of stop-loss triggers
- [ ] **PDF Reports** - Generate monthly reports
- [ ] **Multi-Currency Support** - Track international investments
- [ ] **Tax Calculator** - STCG/LTCG calculations
- [ ] **Dividend Tracker** - Monitor dividend income
- [ ] **Broker Integration** - Auto-import from Zerodha/Groww

### Future Enhancements
- [ ] Mobile app (React Native)
- [ ] Desktop app (Electron)
- [ ] Cloud sync (optional)
- [ ] Social features (share returns anonymously)
- [ ] AI-powered insights
- [ ] Portfolio optimization suggestions

## ⚠️ Disclaimer

**Important:** This tracker is for educational and portfolio management purposes only.

- ❌ **NOT financial advice** - Consult a SEBI-registered advisor
- ❌ **No guarantees** - Past performance doesn't predict future returns
- ❌ **High risk** - 30% target requires aggressive allocation
- ✅ **Tool only** - You make all investment decisions
- ✅ **Educational** - Learn and track your investments

**Risks:**
- Stock markets can lose money in any period
- 30% annual return is aspirational and unlikely
- Expected volatility: 20-30% portfolio swings
- Minimum time horizon: 5+ years recommended

## 📊 Target Returns vs Reality

| Scenario | Expected Return | Probability |
|----------|----------------|-------------|
| Best Case | 35-40% annual | 5% |
| Target Case | 30% annual | 15% |
| Realistic | 15-20% annual | 50% |
| Conservative | 10-15% annual | 25% |
| Loss Scenario | Negative | 5% |

Historical Nifty 50 returns: **~12-14% annually**

## 🤝 Contributing

Contributions are welcome! Here's how:

1. **Fork the repository**
2. **Create a feature branch** (`git checkout -b feature/amazing-feature`)
3. **Commit changes** (`git commit -m 'Add amazing feature'`)
4. **Push to branch** (`git push origin feature/amazing-feature`)
5. **Open a Pull Request**

### Contribution Ideas
- Bug fixes and improvements
- New features from roadmap
- UI/UX enhancements
- Documentation improvements
- Test coverage
- Performance optimizations

## 📝 License

This project is licensed under the **MIT License** - see [LICENSE](LICENSE) file for details.

You are free to:
- ✅ Use commercially
- ✅ Modify and distribute
- ✅ Use privately
- ✅ Sublicense

## 🙏 Acknowledgments

- **Fonts:** [Google Fonts](https://fonts.google.com) - Syne & JetBrains Mono
- **Icons:** Unicode emoji (no external dependencies)
- **Framework:** Pure HTML/CSS/JavaScript + React (CDN)
- **Inspiration:** Financial terminal interfaces and trading platforms

## 📧 Contact & Support

- **Issues:** [GitHub Issues](https://github.com/YOUR-USERNAME/portfolio-tracker/issues)
- **Discussions:** [GitHub Discussions](https://github.com/YOUR-USERNAME/portfolio-tracker/discussions)
- **Email:** your-email@example.com

## 📱 Screenshots

### Dashboard
![Dashboard](assets/screenshots/dashboard.png)

### Transaction Log
![Transactions](assets/screenshots/transactions.png)

### Alerts
![Alerts](assets/screenshots/alerts.png)

---

## 🌟 Star This Repo

If you find this tracker useful, please ⭐ star this repository!

**Built with ❤️ for Indian investors**

---

### Quick Start Commands

```bash
# Clone repository
git clone https://github.com/YOUR-USERNAME/portfolio-tracker.git

# Navigate to directory
cd portfolio-tracker

# Open in browser (Mac)
open index.html

# Open in browser (Linux)
xdg-open index.html

# Open in browser (Windows)
start index.html

# Or run local server
python -m http.server 8000
```

Happy Investing! 📈💰
