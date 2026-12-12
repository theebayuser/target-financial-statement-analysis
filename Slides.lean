import VersoSlides
import Deck

open VersoSlides

set_option verso.code.warnLineLength 500

#doc (Slides) "Financial Statement Analysis: Target" =>

# Financial Statement Analysis

%%%
state := some "cover"
%%%

:::::box "by"
{image "images/dv-fbla.png"}[Dougherty Valley FBLA]

::::box "who"
*Dougherty Valley*

Aiden Jiang, Aneesh Krishna, Daniel Liao
::::
:::::

```html
<div class="brand"><svg viewBox="0 0 200 200" role="img" aria-label="Target logo"><circle r="100" cx="100" cy="100"/><circle class="w" r="67" cx="100" cy="100"/><circle r="34" cx="100" cy="100"/></svg><b>TARGET</b></div>
```

# Why has Target’s stock significantly underperformed compared to its peers?

%%%
state := some "stock"
%%%

:::svg "figures/stock.svg"
:::

::::fragment fadeUp
:::box "banner"
How can Target improve profitability, drive growth, and create shareholder value?
:::
::::

::::box "source"
Chart: Yahoo Finance. SEC Filing (Form 10-K): Target Corporation. Form 10-K for the Fiscal Year Ended February 3, 2024. U.S. Securities and Exchange Commission, 28 Mar. 2024, [www.sec.gov/ix?doc=/Archives/edgar/data/27419/000002741924000032/tgt-20240203.htm](https://www.sec.gov/ix?doc=/Archives/edgar/data/27419/000002741924000032/tgt-20240203.htm).
::::

# Statement of Operations

%%%
state := some "income"
%%%

```html
<div class="fall">
  <b class="in" style="--a:1;--b:21">Revenue</b><span>Indicator of pure <strong>growth</strong></span>
  <b class="out" style="--a:15;--b:21">COGS</b>
  <b class="in" style="--a:1;--b:15">Gross Profit</b><span><strong>Efficiency</strong> of production &amp; sales</span>
  <b class="out" style="--a:10;--b:15">OpEx</b>
  <b class="in" style="--a:1;--b:10">Operating Income</b><i style="--a:10;--b:15">+</i><b class="add" style="--a:15;--b:21">D&amp;A</b><span>Operational <strong>efficiency</strong></span>
  <b class="out" style="--a:6;--b:10">Non-OpEx</b><i style="--a:15;--b:21">↓</i>
  <b class="in" style="--a:1;--b:6">Net Earnings</b><b class="add" style="--a:15;--b:21">EBITDA</b><span>Core <strong>profitability</strong></span>
</div>
```

:::box "pair"
Growth

Profitability
:::

::::box "source"
“Income Statement Analysis: How to Read an Income Statement.” Business Insights Blog, 28 May 2020, [online.hbs.edu/blog/post/income-statement-analysis](https://online.hbs.edu/blog/post/income-statement-analysis).
::::

# Statement of Operations

%%%
state := some "numbers"
%%%

```sheet
^ | Target | | | Walmart | Costco
= (millions) | FY2023 | FY2022 | FY2021 | FY2023 | FY2023
* Total revenue | 107,412 | 109,120 | 106,005 | 611,289 | 242,290
Cost of sales | 77,736 | 82,229 | 74,963 | 463,721 | 212,586
* Gross Profit | 29,676 | 26,891 | 31,042 | 147,568 | 29,704
SG&A | 21,554 | 20,658 | 19,752 | 127,140 | 21,590
D&A | 2,415 | 2,385 | 2,344 | 10,945 | 2,077
* Operating income | 5,707 | 3,848 | 8,946 | 20,428 | 8,114
Net interest expense | 502 | 478 | 421 | 1,874 | 533
Net other income | -92 | -48 | -382 | 1,538 | -160
* Earnings before income taxes (PBT) | 5,297 | 3,418 | 8,907 | 17,016 | 8,437
Taxes | 1,159 | 638 | 1,961 | 5,724 | 2,195
* Net earnings | 4,138 | 2,780 | 6,946 | 11,680 | 6,292
* EBITDA | 8,214 | 6,281 | 11,672 | 30,223 | 11,097
! Revenue Growth Y/Y | -2% | 3% | | 6% | 7%
Gross Profit Margin (GM%) | 28% | 25% | 29% | 24% | 12%
Operating Profit Margin (OM%) | 5.3% | 3.5% | 8.4% | 4.2% | 3.3%
! Net Profit Margin (NM%) | 3.9% | 2.5% | 6.6% | 2.4% | 2.6%
Return on Assets (ROA) | 7.5% | 5% | 13% | 6.1% | 9.1%
Return on Equity (ROE) | 31% | 25% | 54% | 17% | 25%
```

:::::box "side"
::::box "verdict"
Conclusion

*Lack of Growth*

*Recovered Profitability*
::::

{class "h"}[Growth:] {class "neg"}[Negative]

* Post-pandemic inflationary woes
* Change in consumer shopping behavior

{class "h"}[Profitability:] {class "pos"}[Positive]

* Operations focus on core business
* Recovery to pre-pandemic levels

::::box "facts"
10-Year Average NM% *4.1%*

10-Year Revenue CAGR *4%*
::::
:::::

::::box "source"
Rozario, Kevin. “Target’s Sales Down By 1.7% But Profits Jump In 2023.” Forbes, 5 Mar. 2024, [www.forbes.com/sites/kevinrozario/2024/03/05/targets-sales-down-by-17-but-profits-jump-in-2023/](https://www.forbes.com/sites/kevinrozario/2024/03/05/targets-sales-down-by-17-but-profits-jump-in-2023/). D’Innocenzio, Anne. “A Tale of Two Retailers: Target Reports Sluggish Spending While Walmart Has a Stellar Quarter.” The Associated Press, 21 Nov. 2024, [apnews.com/article/3d089d122d04937ac700cfcf70619f4c](https://apnews.com/article/3d089d122d04937ac700cfcf70619f4c).
::::

# Statement of Financial Position

%%%
state := some "position"
%%%

::::box "equation"
Assets

=

Equity

{class "op"}[+]

Liabilities

Description

Resources a company owns and/or operates

Shareholder’s stake in the company

Debts and financial obligations

Insight

*Operational* capacity of a company

Financial *stability* and *leverage*: indicator of risk
::::

::::::box "ratios"
{class "h"}[Key Ratios]

:::::columns
::::column
*Efficiency Ratios*

Asset Turnover, Inventory Turnover Ratio, Receivable Turnover Ratio
::::

::::column
*Liquidity Ratios*

Current Ratio, Quick Ratio
::::

::::column
*Leverage Ratios*

Debt Ratio, Debt-Equity Ratio, Equity Ratio
::::
:::::
::::::

::::box "source"
“How to Read & Understand a Balance Sheet: HBS Online.” Business Insights Blog, 2 Apr. 2020, [online.hbs.edu/blog/post/how-to-read-a-balance-sheet](https://online.hbs.edu/blog/post/how-to-read-a-balance-sheet).
::::

# Statement of Financial Position

%%%
state := some "numbers tight"
%%%

```sheet
^ | Target | | | Walmart | Costco
= (millions) | FY2023 | FY2022 | FY2021 | FY2023 | FY2023
Cash and cash equivalents | 3,805 | 2,229 | 5,911 | 9,867 | 13,700
Receivables | 1,404 | 1,695 | 1,353 | 8,796 | 2,285
Inventory | 11,886 | 13,499 | 13,902 | 54,892 | 16,651
Total current assets | 17,498 | 17,846 | 21,573 | 76,877 | 35,879
* Total assets | 55,356 | 53,335 | 53,811 | 252,399 | 68,994
Accounts payable | 12,098 | 13,487 | 15,478 | 56,812 | 17,483
Total current liabilities | 19,304 | 19,500 | 21,747 | 92,415 | 33,583
* Total Liabilities | 41,924 | 42,103 | 40,984 | 162,050 | 43,936
* Total shareholders' investment | 13,432 | 11,232 | 12,827 | 90,349 | 25,058
Total liabilities and shareholders' investment | 55,356 | 53,335 | 53,811 | 252,399 | 68,994
# Efficiency Ratios
AR Days (DSO) | 4.8 | 5.7 | 4.7 | 4.8 | 3.4
AR Turnover Ratio | 76.5x | 64.4x | 78.3x | 76.0x | 106.0x
AP Days (DPO) | 57 | 60 | 75 | 42 | 30
Inventory Turnover Ratio | 6.5x | 6.1x | 5.4x | 8.9x | 12.8x
! Asset Turnover Ratio (sales / assets) | 1.9x | 2.0x | 2.0x | 2.6x | 3.5x
# Liquidity Ratios
Current Ratio | 0.9x | 0.9x | 1.0x | 0.8x | 1.1x
Quick Ratio | 0.2x | 0.1x | 0.3x | 0.2x | 0.5x
# Leverage Ratio
Interest Coverage Ratio | 16.4x | 13.1x | 27.7x | 13.4x | 63.7x
! Debt-to-Equity Ratio | 3.1x | 3.8x | 3.2x | 1.8x | 1.8x
```

:::::box "side"
::::box "verdict"
Conclusion

*High Financial Risks*

High Leverage, Low Efficiency
::::

{class "h"}[Efficiency:] {class "mid"}[Neutral]

* Lower ATO compared to competitors
* Not necessarily problematic due to business model differences

{class "h"}[Leverage:] {class "neg"}[Negative]

* Almost double the D/E ratio of competitors

{class "h"}[Inventory:] {class "neg"}[Negative]

* Ordered excess inventory during COVID leading to overstocking and selling at a loss

```html
<div class="stockpile" role="img" aria-label="Target inventory in millions by fiscal year">
  <span style="--v:8597"><b>8,597</b>FY18</span><span style="--v:9497"><b>9,497</b>FY19</span><span style="--v:10653"><b>10,653</b>FY20</span><span style="--v:13902"><b>13,902</b>FY21</span><span style="--v:13499"><b>13,499</b>FY22</span><span style="--v:11886"><b>11,886</b>FY23</span>
</div>
```
:::::

::::box "source"
Hayes, Adam. “What Is the Asset Turnover Ratio? Calculation and Examples.” Investopedia, [www.investopedia.com/terms/a/assetturnover.asp](https://www.investopedia.com/terms/a/assetturnover.asp). Fernando, Jason. “Debt-to-Equity (D/E) Ratio Formula and How to Interpret It.” Investopedia, [www.investopedia.com/terms/d/debtequityratio.asp](https://www.investopedia.com/terms/d/debtequityratio.asp).
::::

# Statement of Cash Flows

%%%
state := some "cash"
%%%

::::box "flows"
Definition

Insight

*CFO*

Money generated/spent through main business activities

*Profitability* of core business

*CFI*

Buying & selling of long-term assets and investments

Amount *reinvested* to fuel growth

*CFF*

Monetary transactions to fund operations

Amount *returned* to shareholders
::::

::::box "free"
Free Cash Flow

Amount of truly *spendable cash*
::::

:::box "banner"
Evaluates: Investments, capital allocation, creditworthiness
:::

::::box "source"
Harvard Business School Online Article: Birt, Julia. “How to Read a Cash Flow Statement.” Harvard Business School Online, 26 Aug. 2020, [online.hbs.edu/blog/post/how-to-read-a-cash-flow-statement](https://online.hbs.edu/blog/post/how-to-read-a-cash-flow-statement).
::::

# Statement of Stockholder Equity

%%%
state := some "holders"
%%%

::::box "asks"
Shareholder’s focus

Insight

Is equity growing?

*Adding* or *Eroding* value for shareholders?

Retained Earnings

Is the business *Profitable?*

New stock issuance vs. share buybacks / dividends

*Rewarding* or *Diluting* Shareholders?
::::

:::box "banner"
How a company *manages shareholders’ money*
:::

::::box "source"
“How to Read Financial Statements: A Beginner’s Guide.” Harvard Business School Online, [online.hbs.edu/blog/post/how-to-read-financial-statements](https://online.hbs.edu/blog/post/how-to-read-financial-statements).
::::

# Cash Flows

%%%
state := some "numbers tight"
%%%

```sheet
^ | Target | | | Walmart | Costco
= (millions) | FY2023 | FY2022 | FY2021 | FY2023 | FY2023
Net earnings | 4,138 | 2,780 | 6,946 | 16,270 | 6,292
Depreciation and amortization | 2,801 | 2,700 | 2,642 | |
* Cash provided by operating activities | 8,621 | 4,018 | 8,625 | 35,726 | 11,068
Expenditures for property and equipment | -4,806 | -5,528 | -3,544 | -20,606 | -4,323
* Cash required for investing activities | -4,760 | -5,504 | -3,154 | -21,287 | -4,972
Additions to long-term debt | 0 | 2,625 | 1,972 | 4,967 | 917
Reductions of long-term debt | -147 | -163 | -1,147 | -4,217 | -935
Dividends paid | -2,011 | -1,836 | -1,548 | -6,140 | -1,251
Repurchase of stock | 0 | -2,646 | -7,188 | -2,779 | -676
* Cash required for financing activities | -2,285 | -2,196 | -8,071 | -13,414 | -2,614
Net increase / (decrease) in cash and equivalents | 1,576 | -3,682 | -2,600 | 1,094 | 3,497
Cash and equivalents at beginning of period | 2,229 | 5,911 | 8,511 | 8,841 | 10,203
Cash and equivalents at end of period | 3,805 | 2,229 | 5,911 | 9,935 | 13,700
DPS (Dividend per Share) | $4.36 | $3.96 | $3.16 | $2.28 | $4.08
CFO to Current Liabilities | 0.45x | 0.21x | 0.40x | 0.39x | 0.33x
! FCF Ratio (FCF/Revenue) | 3.6% | -1.4% | 4.8% | 2.3% | 2.8%
CapEx to CFI ratio | 0.56x | 1.38x | 0.41x | 0.58x | 0.39x
Dividend Payment Ratio (Dividend / FCF) | 0.53x | -1.22x | 0.30x | 0.41x | 0.19x
! Free Cash Flow (FCF) | 3,815 | -1,510 | 5,081 | 15,120 | 6,745
Dividend | 2,011 | 1,836 | 1,548 | 6,140 | 1,251
Repurchase | 0 | 2,646 | 7,188 | 2,779 | 676
Cash Return Ratio | 53% | -122% | 30% | 41% | 19%
```

:::::box "side"
::::box "verdict"
Conclusion

*Risky Capital Allocation*
::::

{class "h"}[FCF Ratio:] {class "pos"}[Positive]

* Highest FCF Ratio of the group

{class "h"}[Cash Return on FCF:] {class "neg"}[Negative]

* Aggressive dividend payout and stock repurchase
* Returning more to investors than is earned

```html
<div class="payout">
  <p>Total FCF (FY21-FY23)</p><b style="--v:7.4">$7.4B</b>
  <p>Total Div + Repurchase (FY21-FY23)</p><b class="over" style="--v:15.2">$15.2B</b>
</div>
```
:::::

# Stockholder Equity

%%%
state := some "equity"
%%%

```sheet
= (millions) | Common Stock Shares | Stock Par Value | Additional Paid-in Capital | Retained Earnings | Accumulated Other Comprehensive (Loss) / Income | Total
* January 30, 2021 | 500.9 | $42 | $6,329 | $8,825 | $(756) | $14,440
Net earnings | — | — | — | 6,946 | — | 6,946
Other comprehensive income | — | — | — | — | 203 | 203
Dividends declared | — | — | — | (1,655) | — | (1,655)
! Repurchase of stock | (31.3) | (3) | — | (7,196) | — | (7,199)
Stock options and awards | 1.7 | — | 92 | — | — | 92
* January 29, 2022 | 471.3 | $39 | $6,421 | $6,920 | $(553) | $12,827
Net earnings | — | — | — | 2,780 | — | 2,780
Other comprehensive income | — | — | — | — | 134 | 134
Dividends declared | — | — | — | (1,931) | — | (1,931)
! Repurchase of stock | (12.5) | (1) | 119 | (2,764) | — | (2,646)
Stock options and awards | 1.5 | — | 68 | — | — | 68
* January 28, 2023 | 460.3 | $38 | $6,608 | $5,005 | $(419) | $11,232
Net earnings | — | — | — | 4,138 | — | 4,138
Other comprehensive loss | — | — | — | — | (41) | (41)
Dividends declared | — | — | — | (2,050) | — | (2,050)
Stock options and awards | 1.4 | — | 153 | — | — | 153
* February 3, 2024 | 461.7 | $38 | $6,761 | $7,093 | $(460) | $13,432
```

# Financial Condition

%%%
state := some "dupont"
%%%

```html
<div class="chain">
  <span></span><b>ROE</b><i>=</i><b class="g">PM%</b><i>×</i><b class="g">ATO</b><i>×</i><b class="g">Equity Mult.</b><i>=</i><b>ROA</b><i>×</i><b>Equity Mult.</b>
  <span>Target</span><em>31%</em><i>=</i><em class="pos">3.9%</em><i>×</i><em class="neg">1.9x</em><i>×</i><em class="neg">4.1x</em><i>=</i><em>7.5%</em><i>×</i><em class="neg">4.1x</em>
  <span>Walmart</span><em>17%</em><i>=</i><em>2.4%</em><i>×</i><em>2.6x</em><i>×</i><em>2.8x</em><i>=</i><em>6.1%</em><i>×</i><em>2.8x</em>
  <span>Costco</span><em>25%</em><i>=</i><em>2.6%</em><i>×</i><em class="pos">3.5x</em><i>×</i><em class="pos">2.8x</em><i>=</i><em class="pos">9.1%</em><i>×</i><em>2.8x</em>
</div>
```

:::::box "below"
::::box "plot"
P/B vs. ROE% (Price as of 1/1/2024)

:::svg "figures/scatter.svg"
:::
::::

::::box "verdict"
Conclusion

Stock Underperformance due to:

*Lack of Growth*

*Financial Risk*
::::
:::::

::::box "source"
Baltova, Antoniya. “Dupont Analysis – a Pyramid of Ratios.” 365 Financial Analyst, 2 June 2023, [365financialanalyst.com/knowledge-hub/financial-analysis/dupont-analysis-a-pyramid-of-ratios/](https://365financialanalyst.com/knowledge-hub/financial-analysis/dupont-analysis-a-pyramid-of-ratios/).
::::

# Summary & Proposals

%%%
state := some "plan"
%%%

::::::box "plans"
:::::box "plan" "a" "fragment"
{class "h"}[Questionable Capital Allocation]

Keep dividend payments static

Stop stock buybacks
:::::

:::::box "plan" "b" "fragment"
{class "h"}[High Leverage]

Reduce long-term debt by 50% over 4 years
:::::

:::::box "plan" "c" "fragment"
{class "h"}[Lack of Growth]

::::box "ways"
Shift to consumer staples

Target *30%* revenue from digital sales

Loyalty Program
::::

{class "goal"}[7%+ Revenue CAGR]
:::::
::::::

::::box "source"
Bureau of Economic Analysis (BEA) - Consumer Spending: U.S. Bureau of Economic Analysis. “Personal Consumption Expenditures.” BEA, [www.bea.gov/data/consumer-spending/main](https://www.bea.gov/data/consumer-spending/main).
::::

# References

%%%
state := some "refs"
%%%

:::box "list"
*Harvard Business School Article:* Stobierski, Tim. “The Beginner’s Guide to Reading & Understanding Financial Statements.” Business Insights Blog, Harvard Business School Online, 10 June 2020, [online.hbs.edu/blog/post/how-to-read-financial-statements](https://online.hbs.edu/blog/post/how-to-read-financial-statements).

*Wall Street Journal Article:* “Target Q1 Earnings Report 2024.” The Wall Street Journal, 22 May 2024, [www.wsj.com/business/earnings/target-tgt-q1-earnings-report-2024-dcaaf0d3](https://www.wsj.com/business/earnings/target-tgt-q1-earnings-report-2024-dcaaf0d3).

*Forbes Article:* Petro, Greg. “The Real Reason Target Is Failing While Walmart Prospers.” Forbes, 19 June 2025, [www.forbes.com/sites/gregpetro/2025/06/19/the-real-reason-target-is-failing-while-walmart-prospers/](https://www.forbes.com/sites/gregpetro/2025/06/19/the-real-reason-target-is-failing-while-walmart-prospers/).

*Csimarket article:* “Target (TGT) Quarterly and Annual Segment Results by Country and Region.” CSIMarket, CSIMarket, Inc., n.d., [csimarket.com/stocks/segments.php?code=TGT](https://csimarket.com/stocks/segments.php?code=TGT).

*EBC article:* “Why Is Target Stock Falling? 4 Key Reasons Explained.” EBC Financial Group, 21 Apr. 2025, [www.ebc.com/forex/why-is-target-stock-falling-key-reasons-explained](https://www.ebc.com/forex/why-is-target-stock-falling-key-reasons-explained).

*Forbes Article:* Rozario, Kevin. “Target’s Sales Down By 1.7% But Profits Jump In 2023.” Forbes, 5 Mar. 2024, [www.forbes.com/sites/kevinrozario/2024/03/05/targets-sales-down-by-17-but-profits-jump-in-2023/](https://www.forbes.com/sites/kevinrozario/2024/03/05/targets-sales-down-by-17-but-profits-jump-in-2023/).

*Harvard Business School Online Article:* Birt, Julia. “How to Read a Cash Flow Statement.” Harvard Business School Online, 26 Aug. 2020, [online.hbs.edu/blog/post/how-to-read-a-cash-flow-statement](https://online.hbs.edu/blog/post/how-to-read-a-cash-flow-statement).
:::

# References

%%%
state := some "refs"
%%%

:::box "list"
*Target Corporate Press Release:* Target Corporation. “Target Corporation Reports Fourth Quarter and Full-Year 2023 Earnings.” Target Corporate, 5 Mar. 2024, [corporate.target.com/press/release/2024/03/target-corporation-reports-fourth-quarter-and-full-year-2023-earnings](https://corporate.target.com/press/release/2024/03/target-corporation-reports-fourth-quarter-and-full-year-2023-earnings).

*SEC Filing (Form 10-K):* Target Corporation. Form 10-K for the Fiscal Year Ended February 3, 2024. U.S. Securities and Exchange Commission, 28 Mar. 2024, [www.sec.gov/ix?doc=/Archives/edgar/data/27419/000002741924000032/tgt-20240203.htm](https://www.sec.gov/ix?doc=/Archives/edgar/data/27419/000002741924000032/tgt-20240203.htm).

*CNBC Article:* Kohan, Shelley E. “Target’s Holiday Quarter Shows Resilience as Shoppers Return.” CNBC, 5 Mar. 2024, [www.cnbc.com/2024/03/05/target-tgt-earnings-q4-2023.html](https://www.cnbc.com/2024/03/05/target-tgt-earnings-q4-2023.html).

D’Innocenzio, Anne. “A Tale of Two Retailers: Target Reports Sluggish Spending While Walmart Has a Stellar Quarter.” The Associated Press, 21 Nov. 2024, [apnews.com/article/3d089d122d04937ac700cfcf70619f4c](https://apnews.com/article/3d089d122d04937ac700cfcf70619f4c).

*S&P Global Market Intelligence Compustat:* S&P Global Market Intelligence. Compustat. “Target Corporation.”

Rozario, Kevin. “Target’s Sales Dropped By 1.7% In 2023, But Profits Soared.” Forbes, [www.forbes.com/sites/kevinrozario/2024/03/05/targets-sales-down-by-17-but-profits-jump-in-2023/](https://www.forbes.com/sites/kevinrozario/2024/03/05/targets-sales-down-by-17-but-profits-jump-in-2023/). Accessed 30 June 2025.

*Federal Reserve Economic Data (FRED) - UMCSENT:* University of Michigan. Consumer Sentiment (UMCSENT). FRED, Federal Reserve Bank of St. Louis, [fred.stlouisfed.org/series/UMCSENT](https://fred.stlouisfed.org/series/UMCSENT).

*Bureau of Economic Analysis (BEA) - Consumer Spending:* U.S. Bureau of Economic Analysis. “Personal Consumption Expenditures.” BEA, [www.bea.gov/data/consumer-spending/main](https://www.bea.gov/data/consumer-spending/main).
:::
