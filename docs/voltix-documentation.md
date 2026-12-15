# Voltix

### Interactive Engineering Mathematics Laboratory

---

## Abstract

**Voltix** is a Flutter application that turns three topics from engineering
mathematics into interactive laboratories: the Gamma and Beta functions, Bayesian
comparison of two products, and Gamma-distributed waiting times. The application
was developed as a graduation project for *Applied Topics in Engineering
Mathematics*.

The project has two goals. The first is mathematical: present each model with its
assumptions, formulas and interpretation, and connect every displayed number to a
computable quantity. The second is software engineering: implement the models in a
tested Flutter codebase with a consistent interface and an explicit separation
between mathematics, state and presentation.

This document covers the mathematical foundations, the Bayesian and
Gamma-distribution models, the numerical methods used in the implementation, the
software architecture, validation results, limitations and possible extensions.
It also includes worked examples and implementation details.

**Keywords:** Gamma function; Beta function; Bayesian inference; credible
interval; Gamma distribution; Monte Carlo simulation; Flutter; engineering
mathematics.

---

## 1. Introduction

### 1.1 Why this app exists

Engineering mathematics is often taught as a sequence of formulas. The formulas
are correct, but the connection between a formula and a decision is easy to lose.
Voltix makes that connection visible:

> **Explore. Simulate. Engineer.**

The app contains three small laboratories:

| Tool | Question it answers | Mathematics |
|---|---|---|
| **Math Lab** | What is the value of Γ(x) or B(m, n)? What does the curve look like? | Gamma and Beta functions |
| **Reality Check** | Which of two products is really better, given votes? | Bayesian inference with Beta distributions |
| **Deadline Check** | What is the chance a task finishes before a deadline? | Gamma distribution and its CDF |

Each tool is intentionally narrow. The goal is not to replace a statistics
package; the goal is to make one mathematical idea at a time concrete,
interactive and explainable.

### 1.2 Learning outcomes

After working through the app and this document, a student should be able to:

1. Define the Gamma and Beta functions and state their main properties.
2. Explain the difference between a raw average and a Bayesian estimate.
3. Build a Beta–Bernoulli model for likes and dislikes.
4. Interpret a credible interval and a probability of superiority.
5. Model waiting times with the Gamma distribution.
6. Compute and interpret a Gamma CDF, a quantile and an expected value.
7. Describe how the app evaluates these quantities numerically.
8. Read the app's curves and explain what area, peaks and markers mean.

### 1.3 Technology snapshot

| Component | Choice |
|---|---|
| Language / UI | Dart, Flutter |
| State management | `bloc` / `flutter_bloc` (`Cubit`) |
| Dependency injection | `get_it` |
| Math rendering | `flutter_math_fork` |
| Charts | Custom `CustomPainter` widgets |
| Persistence | None (in-memory session state) |
| Platforms | Mobile-first; tablet and desktop show a "not supported" screen |

The app is deliberately small. There is no backend: every result is computed
locally in double-precision floating point.

---

## 2. The Application Tour

### 2.1 Splash and Home

The app opens on a splash screen that loads the project identity and then
navigates to the home screen. The home screen presents three tiles:

- **Math Lab** — cyan accent
- **Reality Check** — lime accent
- **Deadline Check** — lime accent

The colour system is shared across screens: a dark surface (`#161B22`), a cyan
accent (`#18FFFF`) and a lime accent (`#D6FF79`). The two accents are used
together in gradients and as semantic product colours in Reality Check.

### 2.2 Math Lab

Math Lab has two tabs.

**Gamma tab**

- Shows the definition of Γ(n), a formula table and a calculator.
- The user enters a positive number; negative non-integers are also evaluated
  through the reflection formula, while the poles at `0, -1, -2, ...` are rejected.
- The result is Γ(n), shown to four significant digits and plotted as a curve.

**Beta tab**

- Shows the definition of B(m, n), a formula table and a calculator with two inputs.
- The user enters positive `m` and `n`.
- The result is B(m, n), shown to four significant digits and plotted as a curve.

Both tabs reject invalid input with a readable message. The inputs accept
decimals, which matters because Γ and B are defined well beyond the integers.

### 2.3 Reality Check

Reality Check compares two products, A and B.

1. The user taps **Like** or **Dislike** for each product.
2. The app updates:
   - the raw score,
   - a Bayesian estimate,
   - a 95% credible interval,
   - the probability that A is better than B,
   - a verdict sentence.
3. A curve card shows the posterior Beta densities and a bar shows the
   probability split.

The two products are drawn with the app's cyan and lime accents. The interface
is intentionally optimistic about uncertainty: it never says "A is better with
certainty"; it says how likely that is.

### 2.4 Deadline Check

Deadline Check answers a planning question:

> Given that a task needs `k` events and events arrive at rate `λ`, what is the
> chance that it finishes before a deadline `t`?

The user adjusts three sliders:

- number of events `k`,
- event rate `λ` per hour,
- deadline `t` in hours.

The screen shows:

- the probability of finishing on time, as a percentage and a bar,
- a verdict ("Likely on time — keep a buffer"),
- the Gamma density curve, with the on-time region shaded and the deadline
  marked by a vertical line.

The screen was deliberately reduced to three cards: inputs, result and curve.
The mathematics is richer than the interface, which is the right direction for
a teaching tool.

### 2.5 Responsive behaviour

Every screen is wrapped in a responsive layout. Mobile gets the full experience.
Tablet and desktop get a failure screen explaining that the preview is not
supported. This is a deliberate scope decision, not an unfinished feature.

---

## 3. Mathematical Foundations

### 3.1 The Gamma function

For a complex number `z` with positive real part, the Gamma function is defined by

$$
\Gamma(z)=\int_0^\infty t^{z-1}e^{-t}\,dt,\qquad \Re(z)>0.
$$

It is the continuous extension of the factorial:

$$
\Gamma(n)=(n-1)!,\qquad n=1,2,3,\dots
$$

The fundamental recurrence is

$$
\Gamma(z+1)=z\Gamma(z).
$$

Two values appear repeatedly in probability and in this app:

$$
\Gamma(1)=1,\qquad \Gamma\!\left(\frac12\right)=\sqrt{\pi}.
$$

The reflection formula extends Γ to negative non-integers:

$$
\Gamma(z)\Gamma(1-z)=\frac{\pi}{\sin(\pi z)}.
$$

Γ has simple poles at `z = 0, -1, -2, ...` and is not defined there.

### 3.2 The Beta function

For `m > 0` and `n > 0`,

$$
B(m,n)=\int_0^1 t^{m-1}(1-t)^{n-1}\,dt.
$$

It is related to the Gamma function by

$$
B(m,n)=\frac{\Gamma(m)\Gamma(n)}{\Gamma(m+n)}.
$$

This identity is what the Math Lab Beta calculator evaluates. Useful special
values are

$$
B(1,1)=1,\qquad B(2,3)=\frac{1}{12},\qquad
B\!\left(\frac12,\frac12\right)=\pi.
$$

The function is symmetric:

$$
B(m,n)=B(n,m).
$$

### 3.3 Why these two functions matter

The Gamma function is the normalising constant of the Gamma distribution and of
the Beta distribution. The Beta function is the normalising constant of the Beta
distribution:

$$
f(x;a,b)=\frac{x^{a-1}(1-x)^{b-1}}{B(a,b)},\qquad 0<x<1.
$$

That single sentence explains why both functions are in the same app:

- **Math Lab** studies Γ and B directly.
- **Reality Check** uses the Beta distribution, whose denominator is `B(a,b)`.
- **Deadline Check** uses the Gamma distribution, whose denominator is `Γ(k)`.

The app is therefore a tour of one family of special functions and two of its
most useful probability distributions.

### 3.4 Numerical evaluation in the app

Direct integration is slow and unnecessary. The app evaluates Γ with the
**Lanczos approximation**:

$$
\Gamma(z)\approx \sqrt{2\pi}\,(z+g-\tfrac12)^{z-\frac12}
e^{-(z+g-\frac12)}\,A_g(z),
$$

where `g = 7` and `A_g` is a short rational sum with nine coefficients. For
`z < 0.5`, the reflection formula is used first, so the approximation is only
evaluated where it is accurate.

The implementation lives in `lib/features/math_lab/data/math_lab_repo.dart`:

```dart
static double gamma(double n) {
  // poles at 0, -1, -2, ...
  if (n <= 0 && n == n.truncateToDouble()) return double.nan;

  // reflection for n < 0.5
  if (n < 0.5) {
    final denominator = math.sin(math.pi * n) * gamma(1 - n);
    if (denominator == 0 || !denominator.isFinite) return double.nan;
    return math.pi / denominator;
  }

  // Lanczos approximation for n >= 0.5
  // ... nine coefficients ...
}
```

The Beta calculator uses the identity

$$
B(m,n)=\frac{\Gamma(m)\Gamma(n)}{\Gamma(m+n)}
$$

and rejects non-positive inputs before calling Γ. The result is checked for
finiteness, so overflow or a pole becomes a user-facing error instead of a
silent `NaN` on screen.

### 3.5 What the Math Lab curves show

For an input `x`, the graph samples the relevant function over

$$
0 \le u \le \max(8,\;1.1x)
$$

and draws the curve with a filled area, a stroked line and x-axis labels. The
plotted value is clipped at 25 to keep the chart readable. When the selected
value would exceed that limit, the screen shows an explanatory message instead
of a misleading vertical spike.

- **Gamma tab:** plots `Γ(u)` and marks `Γ(x)`.
- **Beta tab:** plots `B(u, m)` and marks `B(n, m)`.

The charts are explanatory, not measurement instruments: they show shape and
magnitude, while the numeric result remains the authoritative answer.

---

## 4. Reality Check

### 4.1 The problem

Suppose Product A has 12 likes and 3 dislikes, and Product B has 8 likes and
6 dislikes. Which one is better?

The raw percentages are 80% and 57%, but the sample sizes differ and both are
small. A fair comparison should answer:

> How probable is it that A is actually better than B?

Reality Check answers that question with a Beta–Bernoulli model.

### 4.2 The Beta–Bernoulli model

Each vote is modelled as a Bernoulli trial:

$$
\text{vote}_i \sim \text{Bernoulli}(p),
$$

where `p` is the unknown probability that a user likes the product. The
conjugate prior is

$$
p \sim \text{Beta}(1,1),
$$

which is uniform on `[0, 1]`: before seeing any votes, every quality level is
equally plausible.

After observing `L` likes and `D` dislikes, the posterior is

$$
p \mid (L,D) \sim \text{Beta}(L+1,\,D+1).
$$

This is the entire model. The +1 terms are the prior "pseudo-votes".

### 4.3 Raw score versus Bayesian estimate

The app shows both numbers:

$$
\text{raw score}=\frac{L}{L+D},
\qquad
\text{estimate}=\frac{L+1}{L+D+2}.
$$

The raw score is the maximum-likelihood estimate. The Bayesian estimate is the
posterior mean and shrinks small samples toward 50%. A product with 1 like and
0 dislikes has a raw score of 100%, but an estimate of 67%, which is a more
honest summary.

### 4.4 The 95% credible interval

The posterior variance of `Beta(a,b)` is

$$
\operatorname{Var}(p)=\frac{ab}{(a+b)^2(a+b+1)}.
$$

The app uses a normal approximation:

$$
p \approx \hat p \pm 1.96\sqrt{\operatorname{Var}(p)},
\qquad \hat p=\frac{a}{a+b},
$$

with `a = L+1`, `b = D+1`. The interval is clipped to `[0, 1]`. In code this is
`Product.range` in `lib/features/reality_check/data/models/product.dart`.

Because of the clipping and the normal approximation, the interval is a
practical summary rather than an exact Beta quantile interval. For the small
samples used in the app it is accurate enough to show the direction of
uncertainty, and the app labels it as a "likely" range.

### 4.5 Probability that A is better than B

The exact quantity is

$$
P(A>B)=\int_0^1 f_A(x)\,F_B(x)\,dx,
$$

where `f_A` is the Beta density of A and `F_B` is the CDF of B. The integral has
no simple closed form for general parameters, so the app estimates it with
**Monte Carlo simulation**:

1. Draw `x ~ Beta(a_A, b_A)`.
2. Draw `y ~ Beta(a_B, b_B)`.
3. Count how often `x > y`.
4. Divide by the number of draws.

The app uses 20,000 draws and a fixed seed (`Random(7)`), so the same votes
always produce the same probability. This is important for teaching: the result
does not flicker between runs.

Beta variates are generated from Gamma variates:

$$
X\sim\Gamma(a,1),\quad Y\sim\Gamma(b,1)
\quad\Longrightarrow\quad
\frac{X}{X+Y}\sim\text{Beta}(a,b).
$$

Gamma variates are generated with the Marsaglia–Tsang method.

The Monte Carlo standard error is approximately

$$
\text{SE}=\sqrt{\frac{p(1-p)}{N}},
$$

which is about `0.002` at `p = 0.9` and `N = 20,000`. The verdict thresholds are
much wider than that, so the simulation noise does not change the message.

### 4.6 Verdict thresholds

Let

$$
\text{lead}=\max\bigl(P(A>B),\,1-P(A>B)\bigr).
$$

The app maps the lead to words:

| Lead | Verdict |
|---|---|
| `< 0.60` | Too close to call |
| `0.60 – 0.80` | "… is probably better" |
| `0.80 – 0.95` | "… is very likely better" |
| `≥ 0.95` | "… is clearly better" |

The thresholds are presentation choices, not statistical laws. They are
documented in `RealityCheckStateExtensions.verdict`.

### 4.7 Worked example

Take the example from the beginning:

| Product | Likes `L` | Dislikes `D` | `a=L+1` | `b=D+1` | Raw score | Estimate | 95% interval |
|---|---:|---:|---:|---:|---:|---:|---|
| A | 12 | 3 | 13 | 4 | 0.800 | 0.765 | 0.569 – 0.961 |
| B | 8 | 6 | 9 | 7 | 0.571 | 0.563 | 0.327 – 0.798 |

The Monte Carlo comparison gives

$$
P(A>B)\approx 0.902.
$$

Since `0.80 ≤ 0.902 < 0.95`, the verdict is:

> **Product A is very likely better.**

Notice what the app does **not** claim. It does not say that A is better with
certainty, and it does not reduce the comparison to `80% > 57%`. It reports a
probability of superiority.

### 4.8 Reading the curve card

The curve card plots both posterior densities:

$$
f(p)=\frac{p^{a-1}(1-p)^{b-1}}{B(a,b)}.
$$

Each density is filled with 22% opacity and stroked with its product colour.
A bar below the curve shows the probability split: the flex ratio is the rounded
percentage for A versus B. A narrow, tall density means confidence; a wide, flat
density means the data are still weak. This is the same visual grammar used by
the Deadline Check curve.

### 4.9 Assumptions and limitations

- Votes are independent, identically distributed and equally weighted.
- The prior is uniform `Beta(1,1)`; changing the prior changes the estimate.
- The credible interval uses a normal approximation and is clipped at the
  boundaries.
- The simulation is deterministic and has no draws; exact ties have
  probability zero.

---

## 5. Deadline Check

### 5.1 The problem

A task requires `k` events, and events arrive at a constant average rate
`λ` per hour. What is the chance the task finishes before a deadline `t`?

Examples: `k` customers until a queue clears, `k` failures until maintenance,
`k` requests until a batch is complete. If the time between events is
exponential with rate `λ`, the time until the `k`-th event follows a Gamma
distribution.

### 5.2 The Gamma distribution

For shape `k > 0` and rate `λ > 0`, the density is

$$
f(t)=\frac{\lambda^k t^{k-1}e^{-\lambda t}}{\Gamma(k)},
\qquad t>0.
$$

The CDF is the regularized lower incomplete Gamma function:

$$
F(t)=P(k,\lambda t)
=\frac{1}{\Gamma(k)}\int_0^{\lambda t}u^{k-1}e^{-u}\,du.
$$

The app's `DeadlineCheckRepo` uses this exact correspondence:

```dart
static double gammaCdf(double x, double shape, double rate) {
  if (x <= 0 || shape <= 0 || rate <= 0) return 0;
  return regularizedGammaP(shape, rate * x);
}
```

A useful warning: some textbooks parametrise the Gamma distribution with a
**scale** `θ` instead of a rate `λ`. Then `λ = 1/θ`. Voltix uses the rate
parametrisation throughout, because rate matches "events per hour".

### 5.3 Mean, variance and mode

$$
\mathbb{E}[T]=\frac{k}{\lambda},
\qquad
\operatorname{Var}(T)=\frac{k}{\lambda^2},
\qquad
\text{mode}(T)=\frac{k-1}{\lambda}\quad(k\ge 1).
$$

For integer `k`, `T` is the sum of `k` independent exponential variables and the
CDF has the closed form

$$
F(t)=1-e^{-\lambda t}\sum_{i=0}^{k-1}\frac{(\lambda t)^i}{i!}.
$$

For `k = 2` this reduces to

$$
F(t)=1-e^{-\lambda t}(1+\lambda t),
$$

which is a convenient closed-form check for the numerical implementation.

### 5.4 Probability of finishing on time

The headline number is simply

$$
P(\text{on time})=F(t)=P(k,\lambda t).
$$

The app turns that probability into a status:

| Probability | Status |
|---|---|
| `≥ 0.65` | SAFE |
| `0.45 – 0.65` | TIGHT |
| `< 0.45` | RISKY |

and into a sentence:

| Probability | Verdict |
|---|---|
| `≥ 0.85` | Almost certainly on time |
| `0.65 – 0.85` | Likely on time — keep a buffer |
| `0.45 – 0.65` | Too close to call |
| `0.25 – 0.45` | Likely late — add buffer |
| `< 0.25` | Almost certainly late |

As with Reality Check, these thresholds are communication choices. They are
defined in `DeadlineCheckStateExtensions`.

### 5.5 Quantiles and planning deadlines

A planner often needs the reverse question: *which deadline should I promise?*
The `q`-quantile `t_q` satisfies

$$
F(t_q)=q.
$$

The CDF is monotone, so the app finds `t_q` by bisection:

1. Start with `[0, t_high]`, doubling `t_high` until `F(t_high) ≥ q`.
2. Bisect the interval 90 times.
3. Return the midpoint.

The quantiles are used by the model and are tested even though the simplified
screen does not display them. They are the natural input for a future "safe
deadline" card.

### 5.6 Worked example

Use the app's default inputs: `k = 2`, `λ = 0.5 /h`, deadline `t = 5 h`.

The expected time is

$$
\mathbb{E}[T]=\frac{2}{0.5}=4\ \text{h}.
$$

The on-time probability is

$$
F(5)=1-e^{-0.5\cdot 5}(1+0.5\cdot 5)
=1-3.5e^{-2.5}
\approx 0.7127.
$$

So the app shows **71%** and the verdict **"Likely on time — keep a buffer"**.

The planning quantiles are

$$
t_{0.80}\approx 5.99\ \text{h},
\qquad
t_{0.95}\approx 9.49\ \text{h}.
$$

The average finish is 4 h, but an 80% promise needs about 6 h. This difference
between the mean and the upper quantile is the practical lesson of the screen:
**averages are not promises**.

### 5.7 Reading the curve card

The chart plots `f(t)`. The region from `0` to the deadline is shaded more
strongly. The vertical cyan line marks the deadline; the lime dot sits on the
density at that time. The shaded fraction is not literally the area reading in
pixels, but it corresponds to `F(t)` conceptually. The x-axis spans
`max(1.6t, 1.15t_{0.95})`, which keeps the curve and the deadline in view.

### 5.8 Assumptions and limitations

- Inter-arrival times are independent and exponential.
- The rate `λ` is constant; real systems have rush hours and slowdowns.
- Events are counted without delay and without loss.
- The same event stream is assumed for the whole task; there is no learning
  from observed events.
- Units are abstract hours; the mathematics is unchanged if another unit is used.
- The model is a planning aid, not a guarantee. The output is a probability, not
  a promise date.

---

## 6. Numerical Methods Used in the Code

### 6.1 Lanczos approximation for Γ

The Lanczos form used in the app is

$$
\Gamma(z)\approx \sqrt{2\pi}\,t^{z-\frac12}e^{-t}A_g(z),
\qquad t=z+g-\frac12,
$$

with `g = 7` and

$$
A_g(z)=c_0+\sum_{i=1}^{8}\frac{c_i}{z+i}.
$$

For `z < 0.5`, reflection is applied first:

$$
\Gamma(z)=\frac{\pi}{\sin(\pi z)\,\Gamma(1-z)}.
$$

This avoids evaluating the approximation near the poles and keeps relative
accuracy high for the positive range used by the app.

### 6.2 Regularized lower incomplete Gamma

The CDF of the Gamma distribution requires

$$
P(a,x)=\frac{1}{\Gamma(a)}\int_0^x t^{a-1}e^{-t}\,dt.
$$

The app uses two classical expansions:

**Power series** for `x < a + 1`:

$$
P(a,x)=e^{-x}\frac{x^a}{\Gamma(a+1)}
\sum_{n=0}^{\infty}\frac{x^n}{(a+1)(a+2)\cdots(a+n)}.
$$

**Continued fraction** for `x ≥ a + 1`, which computes
`Q(a,x) = 1 - P(a,x)` efficiently. Both loops stop when the relative change is
below `10^-12` or after 200 iterations.

Branching at `x = a + 1` is not arbitrary: the series converges quickly for small
`x`, while the continued fraction is stable for large `x`. This is the standard
Numerical Recipes strategy.

### 6.3 Bisection for quantiles

Bisection is slower than Newton's method but has no derivative and no
starting-point sensitivity. Because the CDF is monotone and cheap to evaluate,
90 iterations are more than enough for double precision. The cost is
`O(iterations × CDF cost)`, which is negligible for a slider-driven app.

### 6.4 Monte Carlo and Beta sampling

Reality Check compares two Beta posteriors. The exact integral is avoided with
20,000 draws:

$$
\hat P(A>B)=\frac{1}{N}\sum_{i=1}^{N}\mathbf{1}\{x_i>y_i\},
\qquad x_i\sim\text{Beta}(a_A,b_A),\quad y_i\sim\text{Beta}(a_B,b_B).
$$

Beta variates come from two Gamma variates normalised by their sum. Gamma
variates use Marsaglia–Tsang, which is exact for shape `≥ 1` and uses a boost for
shape `< 1`.

The fixed seed makes the result reproducible. Reproducibility matters more than
fresh randomness here, because students compare screenshots and answers.

### 6.5 Normal approximation for credible intervals

The exact Beta interval would require Beta quantiles. The app instead uses the
posterior mean and variance:

$$
\hat p=\frac{a}{a+b},
\qquad
\widehat{\operatorname{Var}}(p)=\frac{ab}{(a+b)^2(a+b+1)},
$$

and reports `p̂ ± 1.96√Var`. This is the familiar Wald-style approximation. It is
fast, easy to explain in a first course, and accurate enough for the app's
sample sizes. The documentation is explicit that it is an approximation.

### 6.6 Drawing curves

Both curve painters follow the same recipe:

1. Sample the function at 220 evenly spaced points.
2. Clamp non-finite or negative values to the baseline.
3. Clip values above the vertical limit.
4. Build a line path and a closed area path.
5. Fill the area, stroke the line, draw the baseline.
6. Draw five x-axis labels and an optional marker.

The cost is linear in the number of samples. There is no adaptive sampling and
no anti-aliasing tuning; Flutter's canvas handles the rendering.

### 6.7 Accuracy checks in the repository

`test/deadline_check_repo_test.dart` checks the numerical core:

- the Gamma CDF against the closed form for `k = 2`,
- that a quantile inverts the CDF to `10^-6`,
- that the state exposes the expected time, status and verdict.

A widget smoke test renders the Deadline Check screen and checks that the three
sliders, percentage and curve title appear without exceptions.

Run:

```bash
flutter test
flutter analyze
```

---

## 7. Software Architecture

### 7.1 Layers

| Layer | Responsibility | Example |
|---|---|---|
| UI | Widgets, layout, painting | `mobile_deadline_check_view.dart` |
| Logic | State and user actions | `DeadlineCheckCubit` |
| Data / math | Pure calculations | `DeadlineCheckRepo` |
| Core | Theme, routing, DI, shared widgets | `app_theme.dart`, `injection.dart` |

The rule is simple: **widgets never do probability mathematics**. They read an
immutable state object and render it. This keeps formulas testable without a
Flutter widget tree.

### 7.2 State management

Each feature uses a `Cubit` that emits an immutable state.

Reality Check:

```text
tap Like
  → RealityCheckCubit.voteFirst(like: true)
  → Product.like()
  → RealityCheckRepo.stateFor(...)
  → RealityCheckState(first, second, probabilityFirst)
  → BlocBuilder rebuilds the cards
```

Deadline Check:

```text
drag slider
  → cubit.updateRate(value)
  → repo.state(shape, rate, deadline)
  → DeadlineCheckState(...)
  → BlocBuilder rebuilds result and curve
```

No hidden mutable model is shared between widgets. The state is the single
source of truth.

### 7.3 Dependency injection

`get_it` registers repositories and cubit factories once in
`lib/core/injection/injection.dart`. The router creates a cubit scope per route,
so a screen always starts with a fresh session.

### 7.4 Feature map

```text
lib/
├── app/
│   ├── routing/          → routes and route generation
│   └── theming/          → colours, typography, ThemeData
├── core/
│   ├── extensions/       → responsive sizes, gaps, formatting
│   ├── injection/        → get_it setup
│   ├── responsive/       → mobile / tablet / desktop switch
│   └── shared/
│       ├── logic/        → TabBarCubit
│       └── widgets/      → app bar, buttons, curve chart, gradient icon
└── features/
    ├── deadline_check/   → data, logic, screen, widgets
    ├── failure/          → unsupported-platform screen
    ├── home/             → category tiles
    ├── math_lab/         → Γ and B calculators, graphs
    ├── reality_check/    → votes, posterior comparison, curves
    └── splash/           → startup flow
```

### 7.5 Theming

The theme is dark by design, with a small palette:

- **Surfaces:** background `#080B0F`, surface `#161B22`, variant `#21262D`
- **Text:** primary `#F0F6FC`, secondary `#8B949E`; border `#30363D`
- **Accents:** cyan `#18FFFF`, lime `#D6FF79`
- **Status:** error `#F85149`, warning `#D29922`, success `#3FB950`

Rounded surfaces (`16–20` radius), tinted borders (`accent` at 35% opacity) and
filled curve areas are the shared visual grammar. This is why the three tools
feel like one product rather than three demos.

### 7.6 Routing

`AppRouter.onGenerateRoute` maps route names to screens:

| Route | Screen |
|---|---|
| `/` | Splash |
| `/home` | Home |
| `/mathLab` | Math Lab |
| `/realityCheck` | Reality Check |
| `/deadlineCheck` | Deadline Check |

Math Lab and Reality Check receive a `CategoryModel` as route arguments; Deadline
Check does the same. Unknown routes fall back to the failure screen.

---

## 8. Validation, Limitations and Discussion

### 8.1 What has been validated

- `flutter analyze` reports no errors (one pre-existing unused-field warning in
  `icon_constants.dart`).
- The numerical tests pass.
- The Deadline Check widget renders without layout exceptions.
- The Gamma CDF matches the closed-form Erlang CDF for `k = 2`.
- Quantile inversion recovers the requested probability to `10^-6`.

The repository does not claim a formal error bound for every input. The
Lanczos coefficients and the incomplete-Gamma expansions are standard
double-precision methods, and the tests cover the range used by the UI.

### 8.2 Limitations

**Mathematical**

- Reality Check treats votes as independent and equally weighted.
- The credible interval is a normal approximation.
- The probability of superiority is simulated, not exact.
- Deadline Check assumes a constant event rate and exponential gaps.
- Neither tool models correlation, seasonality or selection bias.

**Software**

- No persistence: closing the app loses the session.
- Mobile-only UI; tablet and desktop show a failure screen.
- The Math Lab calculator uses a short artificial delay to make computation
  visible; the maths itself is instantaneous.
- Units are labels, not converted quantities.

### 8.3 Engineering interpretation

The two statistical tools share one design philosophy: **show uncertainty, not
just a point estimate**.

- Reality Check replaces "80% versus 57%" with a probability and an interval.
- Deadline Check replaces "the average is 4 hours" with a probability of meeting
  a chosen deadline.

That is the applied-mathematics lesson of the project. The formulas are classical;
the engineering contribution is making them legible, interactive and honest about
their assumptions.

### 8.4 Future work

- Add a "safe deadline" card driven by the already-computed quantiles.
- Add a Wait Check tool that compares two Gamma waiting processes.
- Persist projects and vote histories.
- Add units (minutes, hours, days) and input validation for extreme values.
- Replace the normal approximation with exact Beta quantiles.
- Add uncertainty bands to the comparison and deadline curves.
- Extend the responsive layouts to tablet and desktop.
- Add accessibility labels and larger-text support.
