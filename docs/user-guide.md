# 📖 Portfolio Tracker User Guide

Complete guide to using the Investment Portfolio Tracker effectively.

## Table of Contents
- [Getting Started](#getting-started)
- [Dashboard Overview](#dashboard-overview)
- [Adding Transactions](#adding-transactions)
- [Managing Holdings](#managing-holdings)
- [Understanding Alerts](#understanding-alerts)
- [Performance Tracking](#performance-tracking)
- [Data Management](#data-management)
- [Tips & Best Practices](#tips--best-practices)
- [Troubleshooting](#troubleshooting)

---

## Getting Started

### First Time Setup

1. **Open the Tracker**
   - Visit your GitHub Pages URL or open `index.html` locally
   - No login or registration required

2. **Understanding the Interface**
   - **Header**: Shows portfolio name and live status
   - **Navigation Tabs**: Switch between different views
   - **Main Content Area**: Displays selected section

3. **Your First Investment**
   - Click the **Dashboard** tab
   - Press **"+ Add Daily Investment"** button
   - Fill in the transaction details
   - Click **"Add Transaction"**

---

## Dashboard Overview

The Dashboard is your command center, showing:

### Key Metrics (Top Cards)

1. **Total Invested**
   - Shows cumulative amount invested
   - Displays current day count (X of 100)
   - Should increase by ₹5,000 daily

2. **Portfolio Value**
   - Current market value of all holdings
   - Shows total gain/loss in rupees
   - Updates as you add current prices

3. **Absolute Return**
   - Percentage return on total investment
   - Formula: (Current Value - Invested) / Invested × 100
   - Target: 30% annually

4. **XIRR (Extended Internal Rate of Return)**
   - Annualized return accounting for cash flow timing
   - More accurate than absolute return for SIP
   - Target: 30%

### Asset Allocation Section

Shows your current allocation vs targets:
- **Green progress bar**: Allocation on track
- **Red progress bar**: Under or over-allocated
- **Percentage**: Current% / Target%

**Target Allocation:**
- Large Cap: 30%
- Multi-Cap Funds: 20%
- Sectoral Leaders: 10%
- Mid-Cap: 15%
- Small-Cap: 15%
- Opportunities: 10%

### Active Alerts

Displays risk alerts with priority levels:
- **CRITICAL** (Red): Immediate action required
- **HIGH** (Yellow): Review within 24 hours
- **MEDIUM** (Blue): Monitor closely
- **LOW** (Green): Informational

### Quick Actions

Fast access buttons:
- **Add Daily Investment**: Record new transaction
- **View Reports**: Performance analytics (coming soon)
- **Rebalance Portfolio**: Adjust allocation
- **Export Data**: Download portfolio data

---

## Adding Transactions

### Step-by-Step Process

1. **Click "Add Daily Investment"**
   - Opens transaction modal
   - Pre-filled with today's date and ₹5,000

2. **Select Category**
   - Choose from 6 asset categories
   - Based on your allocation strategy
   - Example: "Large Cap" for blue chips

3. **Enter Stock/Fund Name**
   - Type the exact name
   - Examples: "HDFC Bank", "Nifty 50 ETF", "Parag Parikh Flexi Cap"

4. **Input Quantity & Price**
   - **Quantity**: Number of shares/units purchased
   - **Price**: Price per share at purchase
   - Formula: Quantity × Price = Amount

5. **Verify Amount**
   - Default: ₹5,000
   - Can adjust if needed
   - Should match your daily investment

6. **Submit Transaction**
   - Click "Add Transaction"
   - Data saved automatically
   - Appears in transaction history

### Transaction Types

Currently supported:
- **BUY**: Purchase new shares (default)

Coming soon:
- **SELL**: Exit positions
- **DIVIDEND**: Record dividend income

### Best Practices

✅ **Do:**
- Add transactions daily for accuracy
- Double-check stock names (no autocomplete yet)
- Keep purchase price accurate
- Maintain ₹5,000 daily discipline

❌ **Don't:**
- Skip days without recording
- Use different stock name formats
- Forget to update quantities
- Ignore category selection

---

## Managing Holdings

### Viewing Your Portfolio

Navigate to **💼 Holdings** tab to see:

**Columns Explained:**
1. **Stock/Fund**: Investment name
2. **Category**: Asset class
3. **Quantity**: Total shares owned
4. **Avg Price**: Average purchase price
5. **Current Price**: Market price (manual update)
6. **Invested**: Total amount invested
7. **Current Value**: Quantity × Current Price
8. **Gain/Loss**: Current Value - Invested
9. **Return %**: (Gain/Loss / Invested) × 100

### Updating Current Prices

**Manual Method** (Current):
1. Check market prices from broker/app
2. Note down current prices
3. Update in your records
4. Recalculate portfolio value

**Coming Soon:**
- Auto-fetch from NSE/BSE APIs
- Live price updates
- Price alerts

### Analyzing Holdings

**Green (Positive Returns):**
- Stock performing well
- Consider holding or adding more
- Check if approaching target allocation

**Red (Negative Returns):**
- Stock underperforming
- Review fundamentals
- Check if stop-loss triggered (-15% or -25%)
- Consider exit if deteriorating

### Portfolio Rebalancing

**When to Rebalance:**
- Monthly: If allocation drifts > 5% from target
- Quarterly: Full review and adjustment
- Annually: Major portfolio reconstruction

**How to Rebalance:**
1. Check allocation on Dashboard
2. Identify over/under-weighted categories
3. Adjust future investments (don't sell for tax efficiency)
4. Direct new ₹5,000 to under-weighted areas

---

## Understanding Alerts

### Alert System Overview

The **🚨 Alerts** tab shows all risk monitoring:

### Critical Alerts (Immediate Action)

**1. Absolute Stop Loss (Stock down 25%)**
- **Trigger**: Any stock down 25% from purchase
- **Action**: Exit immediately
- **Why**: Prevents catastrophic losses

**2. Major Portfolio Loss (Down 20%)**
- **Trigger**: Portfolio down 20% from peak
- **Action**: Reduce high-risk allocation
- **Why**: Preserve capital

### High Priority Alerts (24hr Response)

**3. Individual Stop Loss (Stock down 15%)**
- **Trigger**: Stock down 15% from peak
- **Action**: Review fundamentals, consider exit
- **Why**: Early warning system

**4. Portfolio Drawdown (Down 12% in month)**
- **Trigger**: Monthly loss exceeds 12%
- **Action**: Pause new high-risk investments
- **Why**: Risk management

### Medium Priority Alerts (Weekly Review)

**5. Market Crash (Nifty down 15%+)**
- **Trigger**: Broader market crash
- **Action**: Deploy opportunity fund
- **Why**: Buy quality at discount

**6. Concentration Risk (Single stock > 10%)**
- **Trigger**: One stock becomes too large
- **Action**: Stop adding, diversify
- **Why**: Reduce single-stock risk

**7. Sector Concentration (Sector > 25%)**
- **Trigger**: Sector over-weighted
- **Action**: Diversify to other sectors
- **Why**: Sector-specific risk

### Risk Metrics

**Maximum Drawdown**
- Largest peak-to-trough decline
- Target: < 15%
- Alert: > 20%

**Portfolio Beta**
- Volatility vs Nifty 50
- Target: 1.0-1.2
- Alert: > 1.5 (too volatile)

**Sharpe Ratio**
- Risk-adjusted returns
- Target: > 1.5
- Alert: < 1.0

**Volatility (σ)**
- Standard deviation of returns
- Target: < 20% annually
- Alert: > 25%

---

## Performance Tracking

### Monthly Performance Tab

Track progress month-by-month:

**Metrics Tracked:**
1. **Invested This Month**: New capital added
2. **Total Invested**: Cumulative investment
3. **Portfolio Value**: Current worth
4. **Absolute Return %**: Overall gain/loss
5. **XIRR %**: Annualized return
6. **Nifty Return %**: Benchmark comparison
7. **Outperformance**: Your return - Nifty return

### Target vs Actual Progress

Three key progress bars:

**1. Daily Investment Target**
- Target: ₹5,000 every day
- Status: On track / Behind / Ahead

**2. Return Target (30% Annual)**
- Target: 30% XIRR
- Status: Building / On track / Exceeding

**3. 100-Day Journey Progress**
- Target: Complete in 100 days
- Status: X% complete

### Benchmark Comparison

Compare against:
- **Nifty 50**: Large-cap benchmark
- **Nifty Midcap 150**: Mid-cap benchmark
- **S&P BSE 500**: Broad market

**Interpreting Results:**
- Outperforming: Your strategy working
- Underperforming: Review allocation/picks
- In-line: Consider index funds

---

## Data Management

### Local Storage

**How It Works:**
- All data stored in browser's localStorage
- Automatically saves on every change
- Persists between sessions
- Private to your browser

**Data Stored:**
- Transaction history
- Portfolio holdings
- Allocation data
- Alert settings
- Performance metrics

### Backing Up Data

**Manual Backup:**
1. Open browser Developer Tools (F12)
2. Go to "Application" or "Storage" tab
3. Find "localStorage"
4. Copy data to text file
5. Save as `portfolio-backup-[date].json`

**Coming Soon:**
- Export to CSV button
- Export to Excel
- Auto-backup to cloud (optional)
- Import from CSV

### Clearing Data

**⚠️ Warning**: This will erase all portfolio data!

**To Clear:**
1. Open browser Developer Tools (F12)
2. Go to "Application" → "localStorage"
3. Right-click → "Clear"
4. Refresh page

**Or:**
- Clear browser cache/data
- Use incognito mode (no persistence)

### Moving Between Devices

**Current Method:**
1. Export data from Device A (manual)
2. Copy JSON file
3. Import to Device B (manual)

**Coming Soon:**
- Cloud sync (Google Drive, Dropbox)
- QR code transfer
- Account-based sync

---

## Tips & Best Practices

### Daily Routine

**Morning (Before Market Opens):**
1. Check Nifty 50 level and sentiment
2. Review watchlist for buy opportunities
3. Plan today's ₹5,000 investment

**During Market Hours:**
1. Execute planned investment
2. Monitor existing holdings
3. Check for stop-loss triggers

**Evening (After Market Close):**
1. Add transaction to tracker
2. Update current prices
3. Review alerts
4. Plan next day

### Weekly Checklist

- [ ] Review portfolio performance
- [ ] Check allocation drift
- [ ] Update all current prices
- [ ] Review and clear alerts
- [ ] Read company news for holdings
- [ ] Update watchlist

### Monthly Checklist

- [ ] Calculate XIRR and returns
- [ ] Check allocation vs targets
- [ ] Rebalance if needed (>5% drift)
- [ ] Review stop-loss triggers
- [ ] Tax planning check
- [ ] Update investment strategy

### Investment Discipline

**Stick to the Plan:**
- ₹5,000 every day, no exceptions
- Don't time the market
- Buy on red days too
- Follow stop-loss rules religiously

**Emotional Control:**
- Don't panic sell on crashes
- Don't FOMO buy on rallies
- Trust the process
- Think long-term (5+ years)

**Continuous Learning:**
- Research before buying
- Understand what you own
- Follow market news (don't overreact)
- Learn from mistakes

---

## Troubleshooting

### Common Issues

**Problem: Data disappeared after closing browser**
- **Solution**: Check if incognito mode was used. Enable localStorage.

**Problem: Allocation not updating**
- **Solution**: Refresh page. Check if transactions have correct categories.

**Problem: XIRR showing 0% or NaN**
- **Solution**: Need at least 2 transactions with different dates. Add more data.

**Problem: Can't add transaction**
- **Solution**: Check all required fields. Ensure price and quantity are numbers.

**Problem: Holdings not showing**
- **Solution**: Holdings calculated from transactions. Add transactions first.

### Browser Compatibility

**Supported Browsers:**
- ✅ Chrome 90+
- ✅ Firefox 88+
- ✅ Safari 14+
- ✅ Edge 90+

**Not Supported:**
- ❌ Internet Explorer (any version)
- ❌ Very old browsers without localStorage

### Performance Issues

**If tracker is slow:**
1. Reduce transaction history (export and archive old data)
2. Use a modern browser
3. Close other tabs
4. Clear browser cache
5. Restart browser

### Getting Help

**Resources:**
- Check README.md for setup issues
- See investment-strategy.md for strategy questions
- Open GitHub Issue for bugs
- Join Discussions for questions

---

## Advanced Features (Coming Soon)

### Price API Integration
- Auto-fetch from NSE/BSE
- Real-time updates
- Historical price data

### Advanced Analytics
- Chart visualization
- Correlation analysis
- Risk-return scatter plots
- Monte Carlo simulations

### Automation
- Auto-calculate XIRR
- Auto-trigger alerts
- Email/SMS notifications
- Auto-rebalancing suggestions

### Tax Features
- STCG/LTCG calculator
- Tax-loss harvesting
- Dividend tracking
- Form 16 helper

---

## Keyboard Shortcuts (Planned)

| Shortcut | Action |
|----------|--------|
| `Ctrl/Cmd + N` | New transaction |
| `Ctrl/Cmd + S` | Save/Export data |
| `Ctrl/Cmd + D` | Go to Dashboard |
| `Ctrl/Cmd + T` | Go to Transactions |
| `Ctrl/Cmd + H` | Go to Holdings |
| `Ctrl/Cmd + R` | Refresh prices |

---

## Support

**Questions?** Open a GitHub Issue or Discussion

**Feedback?** We'd love to hear from you!

Happy Tracking! 📊📈
