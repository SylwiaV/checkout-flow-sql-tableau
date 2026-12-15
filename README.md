# Checkout Flow Optimization (SQL + Tableau)
Contact: [LinkedIn](https://pl.linkedin.com/in/sylwiavogel)

**Black Friday brought 6× more payment attempts, yet payment success fell to 32%. About 70% of failed payments were form errors, not bank declines, and mobile users hit the card number error 3.5× more often than desktop users.**

🔗 **Interactive Tableau Story:** [Checkout Flow Optimization Dashboard](https://public.tableau.com/app/profile/sylwia.vogel/viz/checkout-flow-optimization_twbx/CheckoutFlowOptimizationDashboard)

---

## 1. Business question

An e-learning platform sells subscriptions online. **Where do users drop out between adding a plan to the cart and completing payment, and what should be fixed first?**

Success metric: **checkout success rate** = successful payments / all payment attempts.

## 2. Data

Event-level data from the platform's checkout (July 2022 – January 2023): carts created, checkout attempts, successful payments, and error messages by device (desktop / mobile). The data comes from a guided project by 365 Data Science; the questions, analysis, recommendations and dashboard design are my own.

## 3. Tools

* **MySQL**: CTEs to build daily cart, attempt and success metrics and to count errors by device
* **Tableau**: dual-axis charts, Top N filter, 3-point Story
* **AI assistance**: SQL written with Claude, then reviewed and validated by me: results match the project's checks. 

## 4. Key insights

1. **The November paradox.** During Black Friday the platform had 1,184 payment attempts, about 6× more than in quiet months (98–202). Cart abandonment hit its lowest level (46.7%), so users clearly wanted to buy. Yet checkout success dropped to 32.3%, compared with 39.8% in August. **The bottleneck moved from the buying decision to the payment itself.**
2. **Most failures are the form, not the bank.** Of 2,962 failed attempts, about 70% were empty or rejected form fields. "Number field is required" alone accounted for 1,220 failures (41%). Bank declines (card declined, insufficient funds) were a much smaller share.
3. **Mobile users are hit hardest.** About 58% of mobile users saw the card number error, compared with about 16% of desktop users (3.5× more often). Mobile made up 29% of traffic but 59% of this error.

## 5. Recommendations

* **Fix the card number field on mobile first:** numeric keyboard, auto-formatting, card autofill and inline validation while typing.
* **Add Apple Pay / Google Pay** so mobile users skip manual card entry.
* **Simplify the expiry date** to one MM/YY field (the "year field is required" error is mostly a desktop problem: 551 vs 133).
* **Measure it with an A/B test** on the mobile form. Primary KPI: mobile checkout success rate. Guardrail KPI: average order value / share of annual plans.

**Opportunity sizing:** at $30 per purchase, +1 p.p. of checkout success is worth about $108/month at January traffic and about $355/month at November traffic.

## 6. Dashboard

**Black Friday: 6× more attempts, success rate 32%**
![Monthly checkout success rate](images/01_checkout_success_rate.png)

**November: lowest cart abandonment (47%)**
![Monthly cart abandonment rate](images/02_cart_abandonment_rate.png)

**Mobile users hit the card number error 3.5× more often**
![Checkout errors by device](images/03_errors_by_device.png)

## 7. How it was built

* `sql/part1.sql`: daily metrics for carts, checkout attempts and successful payments → checkout success rate and cart abandonment rate
* `sql/part2.sql`: error messages by device for users who reached payment
* Tableau: monthly dual-axis charts (volume as bars, rate as a line), Top 8 errors stacked by device, combined into a Story with insight-led captions

## 8. Limitations

* Queries group by user, so error counts are an approximation (one action per user).
* Part 1 (users with a cart) and part 2 (all users who clicked pay) cover different populations.
* On some days attempts exceed carts, because carts are dated by creation and attempts by action.
* The link between mobile and the card number error is a correlation. A UX test is needed to confirm the cause.

## 9. What I'd do next

* Break down card declines by card type, bank and region (declines are 3–4× more common on desktop: 294 vs 73).
* Track mobile checkout success weekly after the form fix to confirm the effect.

