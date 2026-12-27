---
title: Lower interest
names: [interest deal, william's deal]
pic: spr_portrait_william_0
order: 4
facts: [["Offered by", "[[William]]"], ["Where", "[[Saloon]]"], ["Chance", "75% each level"], ["Lasts", "One level"]]
see: ["Loans and interest", "Bank", "William"]
---
Pay [[William]] and your interest is lower for one level.

## Is it worth it

Almost never. A town loan costs {= @campaigns.turmoil.loan.interest * 100:0}% a year, so $10,000 borrowed costs $2,500. Half off that saves $1,250, and the deals that big cost up to $1,440. It only pays with a very large loan.

## What he asks

{% include saloon.html ids="turmoil-offer_saloon_interest" names="Every campaign" gives="Discount" as="off" %}
