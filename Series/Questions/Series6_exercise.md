## Series 5 - October 14, 2026

## Exercise 1.

(The maximum principle) Consider a d-dimensional SDE driven by an m-dimensional Brownian motion with  $m \geqslant d$ .

$$d X _ t = b ( X _ t ) d t + \sigma ( X _ t ) d B _ t , \quad t \geqslant 0$$

and its corresponding generator

$$L = \frac { 1 } { 2 } \sum _ { k = 1 } ^ M a _ { i j } ( x ) \frac { 0 ^ 2 } { \partial x _ i \delta x _ j } + \sum _ { i = 1 } ^ { d - 1 } b _ i ( x ) \frac { 0 } { \partial x _ i }$$

with  $a _ { i j } = \sum _ { i = 1 } ^ { m } \sigma _ { i l } \sigma _ { j l }$ . Let  $D \subset \mathbb { R } ^ { d }$  be a bounded domain and suppose  $b , \sigma$  are globally Lipschitz and satisfy the linear growth bound. Assume moreover  $a$  uniformly elliptic on  $\bar { D }$  (i.e.  $\exists \lambda > 0$  such that  $v ^ { T } a ( x ) v \geqslant \lambda | v | ^ { 2 }$  for all  $x \in \overline { D } , v \in \mathbb { R } ^ d$  ). Let  $u \in C ^ 2 ( D ) \cap C ( \bar { D } )$ . Using the Feynman-Kac formula, show the maximum principle, i.e.

• if  $L u \geqslant 0$ , then  $u ( x ) \leqslant \max _ { 0 , D } u$  for all  $x \in D$   
• if  $L u = 0$ , then  $\min _ { 0 , D } u \leqslant u ( x ) \leqslant \max u$  for all  $x \in D$ 

Hint. Use the following characterization of the Feynman-Kac formula: let  $\tau = \operatorname { i n f } \{ t \geqslant 0 : \; X _ { t } ^ { x , 0 } \notin D \} ,$  where  $X _ { t } ^ { x , 0 }$  is the process that starts in  $x$  at time zero,  $D$  is a bounded domanin, and let  $f = L u$  and  $g = u | _ { 0 D } ;$  then  $u ( x ) = \mathbb { E } \left [ g ( X _ { \tau } ^ { x _ 0 } ) \right ] - \mathbb { E } \left [ \int _ 0 ^ r f \left ( X _ s ^ { x _ 0 ^ { x _ 0 } } \right ) d s \right ] .$ 

## Exercise 2.

Consider a d-dimensional SDE driven by an m-dimensional Brownian motion with  $m \geqslant d$ .

and its corresponding generator  $d X _ t = b ( X _ t ) d t + \sigma ( X _ t ) d B _ t , \quad t \geqslant 0$  - (2.1)

$$L = \frac { 1 } { 2 } \sum _ { k = 1 } ^ M a _ { i j } ( x ) \frac { 0 ^ 2 } { 0 x _ i b _ j ^ 2 x _ j } + \sum _ { i = 1 } ^ { d / 2 } h _ i ( x ) \frac { 0 } { 0 x _ i }$$

with  $a _ { i j } = \sum _ { l = 1 } ^ { m } \sigma _ { i l } \sigma _ { j l } . ~$  Let  $D \subset \mathbb { R } ^ { d }$  be a bounded open domain and suppose  $b , \sigma$  are globally Lipschitz and satisfy the linear growth bound. Moreover assume  $a$  uniformly elliptic on  $\bar { D }$  (i.e.  $\exists \lambda > 0$  such that  $v ^ { T } a ( x ) v \geqslant \lambda | v | ^ { 2 }$  for all  $x \in \bar { D } , \ v \in \mathbb { R } ^ { d } ) .$ 

1) Show that if  $u \in C ^ { 2 } ( D ) \cap C ( \bar { D } )$  is the solution of

lu = -1 on (2)

then  $u$  has the characterization  $u ( x ) = \mathbb { E } ^ x ( \tau )$  where  $\tau = \mathrm { i n f } \{ t \geqslant 0 \; : \; X _ { t } \notin D \}$  and  $\mathbb { E } ^ { x }$  denotes expectation when the process (2.1) starts in x at time zero.

2) Let  $\{ B _ t \} _ t$  be a one-dimensional Brownian motion and  $\tau = \mathrm { i n f } \{ t \geqslant 0 \; : \; B _ t \notin ( - 1 , 1 ) \}$ . Compute  $\mathbb { E } [ \tau ]$ .

3) Let  $d X _ t = \sigma ( X _ t ) d B _ t$   $X _ 0 = x$  - - (2.3)

with  $\sigma$  globally Lipschitz on  $\mathbb { R }$  and strictly positive in  $[ 0 , 1 ]$ . Let  $\tau = \mathrm { i n f } \{ t \geqslant 0 \; : \; X _ { t } \notin ( 0 , 1 ) \}$  be the exit time from  $( 0 , 1 )$ . Show that  $\tau < \infty$  a.s. and compute  $P ( X _ { \tau } = 1 )$  (notice that this probability does not depend on  $\sigma$ ).

## Exercise 3.

Consider a d-dimensional Ornstein-Uhlenbeck (OU) process

| X_{0}=x_{0.\$ | \$\int d X _ t = - X _ t d t + \sigma d B _ t , \quad t \in ( 0 , T ]\$ - | (8) |
|---------------|---------------------------------------------------------------------------|-----|
|---------------|---------------------------------------------------------------------------|-----|

where  $\sigma > 0 , \, T > 0 , \, x _ { 0 } \in \mathbb { R } ^ { d } ,$  and  $B _ { t }$  is a d-dimensional Brownian motion.

1) Derive the Fokker-Planck partial differential equation satisfied by the probability density function  $\rho ( x , t | x _ 0 , 0 )$  of the process  $X _ t$  in (3.1).

Given that the PDE admits, for all  $x , x _ 0 \in \mathbb { R } ^ d , \ t \in [ 0 , T ]$  , the following analytical solution

conclude that  $\rho ( x , t _ 1 , 0 ) = \frac { 1 } { ( 2 \pi \alpha _ 1 ) ^ { d / 2 } } \exp \left ( - \frac { | x - \epsilon ^ { - t _ 1 } x _ 0 | ^ 2 } { 2 \alpha _ t } \right ) , \quad \alpha _ t = \frac { \sigma ^ 2 } { 2 } ( 1 - e ^ { - 2 t } ) ,$   $X _ t | X _ 0 = x _ 0 \sim \mathcal { N } ( \text { e } ^ { - t } x _ 0 , \alpha _ t I _ d ) .$  - (0.2)

2) Perform the following time change in the Fokker-Planck equation: t → T - t. Show that this time change yields a reversed Fokker-Planck equation. 3) Propose an SDE  $d \overline { X } _ t = \overline { b } ( t , \overline { X } _ t ) d t + \sigma d \overline { B } _ t , \quad t \in ( 0 , T ] ,$  (3.4) with  $\overline { B } _ { t }$  a d-dimensional Brownian motion and suitable drift function  $\bar { b } : [ 0 , T ] \times \mathbb { R } ^ { d } \to \mathbb { R } ^ { d }$  and initial condition  $\overline { X } _ 0$ , so that the solution  $\overline { \rho } ( x , t )$  of the Fokker-Planck equation satisfied by the probability density function of  $\overline { X } _ t$  is such that

$$\overline { \rho } ( x , t ) = \rho ( x , T - t | x _ 0 , 0 ) .$$

We call  $\overline { X } _ t$  a reversed process associated with (3.1) because  $\overline { X } _ t$  has the same law of  $X _ { T - t }$ .

## Exercise 4.

Let us consider the stochastic basis  $( \Omega , \mathcal { A } , \mathbb { P } ; ( \mathcal { F } _ { t } ) _ { t \geq 0 } )$  and the following  $1 D$  autonomous SDE

| X = (X) to ( | 10.7). | (4.1) |
|--------------|--------|-------|
|--------------|--------|-------|

The stochastic \theta-method applied to (4.1) reads  $Y _ { n + 1 } = Y _ n + \theta \Delta t b ( Y _ { n + 1 } ) + ( 1 - \theta ) \Delta t b ( Y _ n ) + \sigma ( Y _ n ) \Delta W _ n$  Assume  $b , \sigma$  to satisfy a global Lipschitz condition with constant  $L$  and a linear growth bound. Moreover, assume when  $\theta > 0$  , that

 $\theta L \Delta t < 1 .$  (4.3)

1) Show that  $\exists C > 0$  independent of  $N$  and  $\Delta t : { }$  sup  $\| \mathbb { E } [ | Y _ { n } | ^ { p } ] \leqslant C$ , for  $p > 2$ .  $0\leq n\leq N$ 

2) Assume further that  $b \in C ^ 2 ( \mathbb { R } )$  with bounded first and second derivatives. Prove that, for  $\theta \in [ 0 , 1 ] ,$  the stochastic  $\theta$ -method achieves strong order  $1 / 2$  in  $L ^ p$  norm., i.e.