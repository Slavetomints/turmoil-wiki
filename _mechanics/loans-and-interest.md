---
title: Loans and interest
names: [loan, interest, debt, borrowing]
pic: spr_curlicue_bank_coins_0
order: 6
facts: [["Town loan", "{= @campaigns.turmoil.loan.interest * 100:0}% a year"], ["Loan in a level", "From {=(LoanMonthlyInterest + LoanInterestFactor) * 100:0}% a month"], ["Steps", "${LoanUnitAmount}"]]
see: ["Bank", "Bank loans", "Lower interest", "Bankruptcy"]
---
There are two kinds of loan, and the one inside a level is far more expensive.

## In town

[[William]] charges {= @campaigns.turmoil.loan.interest * 100:0}% for one year. Borrow $10,000 and you pay back ${= 10000 * (1 + @campaigns.turmoil.loan.interest):0} at the end of the next level.

## In a level

You borrow in steps of ${LoanUnitAmount}. The interest is {=LoanMonthlyInterest * 100:0}% a month, plus {=LoanInterestFactor * 100:0}% for every ${LoanUnitAmount} you owe.

<div class="scroll"><table><thead><tr><th class="n">You owe</th><th class="n">Interest</th><th class="n">Costs each month</th></tr></thead><tbody><tr><td class="n">$500</td><td class="n">{=(LoanMonthlyInterest + LoanInterestFactor) * 100:0}%</td><td class="n">${=500 * (LoanMonthlyInterest + LoanInterestFactor):0}</td></tr><tr><td class="n">$1,000</td><td class="n">{=(LoanMonthlyInterest + LoanInterestFactor * 2) * 100:0}%</td><td class="n">${=1000 * (LoanMonthlyInterest + LoanInterestFactor * 2):0}</td></tr><tr><td class="n">$2,500</td><td class="n">{=(LoanMonthlyInterest + LoanInterestFactor * 5) * 100:0}%</td><td class="n">${=2500 * (LoanMonthlyInterest + LoanInterestFactor * 5):0}</td></tr><tr><td class="n">$5,000</td><td class="n">{=(LoanMonthlyInterest + LoanInterestFactor * 10) * 100:0}%</td><td class="n">${=5000 * (LoanMonthlyInterest + LoanInterestFactor * 10):0}</td></tr></tbody></table></div>

A small loan at the start pays for a second [[Rig|rig]] or a few wagons, and you can pay it back a month or two later. A big one eats the whole level.
