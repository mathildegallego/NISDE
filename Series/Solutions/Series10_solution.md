## Series 10 - November 18, 2026

## Exercise 1.

A numerical method for an SDE

 $d X ( t ) = f ( X ( t ) ) d t + g ( X ( t ) ) d W ( t ) , \quad 0 \leqslant t \leqslant T ,$   $X ( 0 ) = X _ 0 ,$  (a)

is said to have a weak order of convergence r if there exists a constant C such that

$$\max _ { 0 \leq n \leq N } | \mathbb { E } [ p ( Y _ n ) ] - \mathbb { E } [ p ( X ( t _ n ) ) ] | \leq C ( \Delta t ) ^ r ,$$

with  $N = T / \Delta t$  and for every sufficiently smooth test function  $p$ . Consider the following one dimensional SDE X (t) = x(t)+ X(t)(t), 0<tT,  $X ( 0 ) = X _ 0 ,$ 

with  $\lambda = 2 , \mu = 1$  , and  $e _ { Z t } ^ { \mathbf { q } } : = | \mathbb { E } ( X ( T ) ) |$  and verify numerically that the Euler-Maruyama method satisfies e CA.

## Solution

The plot is given in Figure 1.

10 Weak error er 1

 $\Delta \mathbf { t }$  102

Figure 1: Weak order of convergence 1 for the EM method applied to (1.1).

## Exercise 2.

Consider the modified Euler-Maruyama method given by  $X _ { n + 1 } = X _ n + f ( t _ n , X _ n ) h + g ( t _ n , X _ n ) \xi _ n ,$  \_(20)

where  $\{ \xi _ { n } \} _ { n \geq 0 }$  is a sequence of independent random variables such that  $\xi _ { n }$  is independent of  $X _ { n }$  for all  $n$  and  $\mathbb { E } [ \xi _ { n } ] = 0 , \qquad \mathbb { E } [ \xi _ { n } ^ { 2 } ] = h , \qquad \mathbb { E } [ \xi _ { n } ^ { 3 } ] = 0 , \qquad \mathbb { E } [ \xi _ { n } ^ { 4 } ] = \mathcal { O } ( h ^ { 2 } ) .$ 

Since  $\mathbb { E } [ \xi _ n ^ \ell ] = \mathbb { E } [ \Delta W _ n ^ \ell ]$  for  $\ell = 1 , 2 , 3$  and  $\mathbb { E } [ \xi _ n ^ 4 ]$  is bounded, then it is possible to prove that this method has weak order 1.

## -modified Euler-Maruyama 100 - - Order 1

10 2

$$\Delta \mathbf { t }$$

Figure 2: Weak order of convergence of the modified Euler-Maruyama method applied to (2.1).

 $i )$  Give an example of discrete random variables  $\xi _ { n }$  satisfying the hypotheses above.  $i i )$  Verify numerically that this method has weak order 1. Set  $f ( x ) = \lambda x$  with  $\lambda = 2 , \, g ( x ) = \mu x$  with  $\mu = 0 . 1 , X _ 0 = 1$  and  $T = 1$ . Choose different step sizes  $h = 2 ^ { - i }$  with  $i = 4 , . . . , 1 0$  and approximate the expectations of the weak error via using  $M = 1 0 ^ 4$  realizations of  $\{ \xi _ n \} _ { n \geq 0 }$ .

## Solution

An example of discrete random variable  $\xi _ { n }$  satisfying the requirements is

$$P ( \xi _ n = \sqrt { h } ) = P ( \xi _ n = - \sqrt { h } ) = 1 / 2 ,$$

and the plot of the weak order employing this random variable is given in Figure 2.

## Exercise 3.

Consider the following geometric Brownian motion  $d X _ t = \mu X _ t d t + \sigma X _ t d W _ t , \ t \in [ 0 , T ] ,$  -  $X ( 0 ) = X _ 0 \in \mathbb { R }$  (81)

with  $\mu , \sigma \in \mathbb { R }$ . Consider a uniform partition  $P = \{ 0 = t _ 0 < t _ 1 < . . . < t _ N = T \}$  of size  $\Delta t$ . For the linear SDE (3.1), the Euler-Maruyama method produces the recurrence

 $Y _ { n + 1 } = ( 1 + \mu \Delta t + \sigma \Delta W _ n ) Y _ n , \quad n = 0 , \dots , N - 1 .$   
1) Noting that  $\Delta W _ { n }$  is independent of  $Y _ { n } ,$  take the expected values to show that  $\mathbb { E } [ Y _ { n + 1 } ] = ( 1 + \mu \Delta t ) \mathbb { E } [ Y _ n ] .$ 

Considering the limit  $\Delta t \rightarrow 0$  and  $N \rightarrow \infty$  with  $N { \Delta } t = T$  fixed, show that  $\mathbb { E } [ Y _ N ] \to e ^ { \mu T } \mathbb { E } [ X _ 0 ] , \ N \to \infty$ 

2) Show that

 $\mathbb { E } [ Y _ { n + 1 } ^ 2 ] = ( ( 1 + \mu \Delta t ) ^ 2 + \sigma ^ 2 \Delta t ) \mathbb { E } [ Y _ n ^ 2 ]$  and, hence under  $\Delta t \rightarrow 0$  and  $N \rightarrow \infty$  with  $N { \cal A } t = T ,$  one has that  $\mathbb { E } [ Y _ N ^ 2 ] \rightarrow e ^ { ( 2 \mu + \sigma ^ 2 ) T } \mathbb { E } [ X _ 0 ^ 2 ] , \ N \to \infty .$   
3) For  $\mu = 2 , \sigma = 0 . 1 , X _ 0 = 1 , T = 1 , M = 1 0 ^ 4$  , plot the weak error  $| \mathbb { E } [ Y _ N ] - \mathbb { E } [ X _ T ] |$ .

## Solution

1) As  $\mathbb { E } [ \Delta W _ { n } ] = 0$  and by the property of independence of Brownian increments, one has -  $\mathbb { E } [ Y _ { n + 1 } ] = \mathbb { E } [ ( 1 + \mu \Delta t + \sigma \Delta W _ n ) ] \mathbb { E } [ Y _ n ] = ( 1 + \mu \Delta t ) \mathbb { E } [ Y _ n ] ,$  hence,  $\mathbb { E } [ Y _ N ] = ( 1 + \mu \frac { T } { N } ) ^ N \mathbb { E } [ X _ 0 ] .$ 

Then, conclusion follows by taking the limit for  $N \rightarrow \infty$ .

## 2) Squaring (3.2) and taking the expectation we get

 $\mathbb { E } [ Y _ { n + 1 } ^ 2 ] = \mathbb { E } [ ( 1 + \mu \Delta t + \sigma \Delta W _ n ) ^ 2 ] \mathbb { E } [ Y _ n ^ 2 ]$   $= \mathbb { E } [ ( 1 + \mu \Delta t ) ^ 2 + 2 ( 1 + \mu \Delta t ) ( \sigma \Delta W _ n ) + ( \sigma \Delta W _ n ) ^ 2 ] \mathbb { E } [ Y _ n ^ 2 ]$   $= ( ( 1 + \mu \Delta t ) ^ 2 + \sigma ^ 2 \Delta t ) \mathbb { E } [ Y _ n ^ 2 ]$   $= ( ( 1 + \mu \Delta t ) ^ 2 + \sigma ^ 2 \Delta t ) ^ { n + 1 } \mathbb { E } [ X _ 0 ^ 2 ]$   $= ( ( 1 + ( 2 \mu + \sigma ^ 2 ) \Delta t + \mu ^ 2 ( \Delta t ) ^ 2 ) ^ { n + 1 } \mathbb { E } [ X _ 0 ^ 2 ] .$  (3.5)

Therefore  $\mathbb { E } [ Y _ N ^ 2 ] = ( ( 1 + ( 2 \mu + \sigma ^ 2 ) \Delta t + \mu ^ 2 ( \Delta t ) ^ 2 ) ^ N \mathbb { E } [ X _ 0 ^ 2 ] .$  and considering  $N = \frac { T } { \Delta t }$ , one gets  $\operatorname* { l i m } _ { N \to \infty } \mathbb { E } [ Y _ { N } ^ { 2 } ] = \operatorname* { l i m } _ { N \to \infty } ( ( 1 + ( 2 \mu + \sigma ^ { 2 } ) \frac { T } { N } + \mu ^ { 2 } ( \frac { T } { N } ) ^ { 2 } ) ^ { N } \mathbb { E } [ X _ { 0 } ^ { 2 } ] \quad = \lim _ { N \to \infty } e ^ { 2 \mu + \sigma ^ { 2 } / T + \mu ^ { 2 } ( \frac { \pi } { N } ) T } \mathbb { E } [ X _ { 0 } ^ { 2 } ] .$  (3.7)

3) The results are shown in Figure 3.

## Exercise 4.

Consider the following Langevin dynamics

 $d X _ t = - \mu X _ t d t + \sigma d W _ t , \quad t \in [ 0 , T ] ,$   $X ( 0 ) = X _ 0 \in \mathbb { R }$  - - (ao)

with  $\mu , \sigma \in \mathbb { R }$ . Consider a uniform partition  $P = \{ 0 = t _ { 0 } < t _ { 1 } < . . . < t _ { N } = T \}$  of size  $\Delta t .$  For the linear SDE (4.1), the Euler-Maruyama method produces the following recurrence

1) Show that  $Y _ { n + 1 } = ( 1 - \mu \Delta t ) Y _ n + \sigma \Delta W _ n .$  (4.2)  $\mathbb { E } [ Y _ { n + 1 } ] = ( 1 - \mu \Delta t ) \mathbb { E } [ Y _ n ] ,$  and deduce that, as  $\Delta t \rightarrow 0$  and  $N \rightarrow \infty$  with  $N \Delta t = T$  fixed,  $\mathbb { E } [ Y _ N ] \to e ^ { - \mu T } \mathbb { E } [ X _ 0 ] .$ 

100

—Weak Convergence - - Order 1

103 103 102 At 101

Figure 3: Weak convergence for the EM method applied to (3.1).

## 2) Show that

 $\mathbb { E } [ Y _ { n + 1 } ^ 2 ] = ( 1 - \mu \Delta t ) ^ 2 \mathbb { E } [ Y _ n ^ 2 ] + \sigma ^ 2 \Delta t ,$  and deduce that, as  $\Delta t \rightarrow 0$  and  $N \rightarrow \infty$  with  $N \Delta t = T$  fixed,  $\mathbb { E } [ Y _ N ^ 2 ] \rightarrow e ^ { - 2 \mu T } \text { E } [ X _ 0 ^ 2 ] + \frac { \sigma ^ 2 } { 2 \mu } ( 1 - e ^ { - 2 \mu T } ) .$ 

3) For  $\mu = 2 , \sigma = 0 . 1 , X _ 0 = 1 , T = 1 ,$  and  $M = 1 0 ^ 4$  , plot the weak error  $| \mathbb { E } [ Y _ N ] - \mathbb { E } [ X _ T ] | .$ 

## Solution

1) The Euler-Maruyama method (4.2), passing to the expectation, after recursion, yields

## = {} [X{0}]

2) Squaring both sides of (4.2), we obtain

$$Y _ { n + 1 } ^ 2 = ( 1 - \mu \Delta t ) ^ 2 Y _ n ^ 2 + 2 \sigma ( 1 - \mu \Delta t ) Y _ n \Delta W _ n + \sigma ^ 2 ( \Delta W _ n ) ^ 2 .$$

Taking expectations and using that  $\Delta W _ { n }$  is independent of  $Y _ { n }$  , with

 $\mathbb { E } [ \Delta W _ n ] = 0 , \quad \mathbb { E } [ ( \Delta W _ n ) ^ 2 ] = \Delta t ,$  we get  $\mathbb { E } [ Y _ { n + 1 } ^ 2 ] = ( 1 - \mu \Delta t ) ^ 2 \mathbb { E } [ Y _ n ^ 2 ] + \sigma ^ 2 \Delta t .$  Iterating this recursion yields 1  $\mathbb { E } [ Y _ N ^ 2 ] = ( 1 - \mu \Delta t ) ^ { 2 N } \mathbb { E } [ X _ 0 ^ 2 ] + \sigma ^ 2 \Delta t \sum _ { i = 0 } ^ { N - 1 } ( 1 - \mu \Delta t ) ^ { 2 } .$ 

Since the sum is geometric,  $\sum _ { j = 0 } ^ { N - 1 } ( 1 - \mu \Delta t ) ^ { 2 j } = \frac { 1 - ( 1 - \mu \Delta t ) ^ { 2 N } } { 1 - ( 1 - \mu \Delta t ) ^ { 2 N } } ,$  hence  $\mathbb { E } [ Y _ N ^ 2 ] = ( 1 - \mu \Delta t ) ^ { 2 N } \mathbb { E } [ X _ 0 ^ 2 ] + \sigma ^ 2 \Delta t \frac { 1 - ( 1 - \mu \Delta t ) ^ 2 N } { 1 - ( 1 - \mu \Delta t ) ^ 2 } .$  Using  $1 - ( 1 - \mu \Delta t ) ^ 2 = 2 \mu \Delta t - \mu ^ 2 ( \Delta t ) ^ 2 = \Delta t ( 2 \mu - \mu ^ 2 \Delta t ) ,$  we can rewrite this as

Therefore, as  $\Delta t \rightarrow 0$  and  $N \rightarrow \infty$  with  $N \Delta t = T$  fixed,  $( 1 - \mu \Delta t ) ^ { 2 N } \rightarrow e ^ { - 2 \mu T } , \quad 2 \mu - \mu ^ 2 \Delta t \rightarrow 2 \mu ,$  and so  $\mathbb { E } [ Y _ N ^ 2 ] \rightarrow e ^ { - 2 \mu T } \mathbb { E } [ X _ 0 ^ 2 ] + \frac { \sigma ^ 2 } { 2 \mu } ( 1 - e ^ { - 2 \mu T } ) .$ 

3) The results are shown in Figure 4.

## Exercise 5.

Consider the SDE  $d X _ t = a ( t , X _ t ) d t + b ( t , X _ t ) d W _ t , \quad X ( 0 ) = X _ 0 ,$  (61)

where  $a : \mathbb { R } \times \mathbb { R } \to \mathbb { R } , \, b \in \mathcal { C } ^ 1 ( \mathbb { R } \times \mathbb { R } ; \mathbb { R } ) ,$  are Lipschitz in the spatial variable, uniformly in  $t ,$  with constant  $L$  and satisfy the linear-growth bound property.

Let {Y\_{n}\_n\_0 be the approximation of (5.1) defined by the following method

$$Y _ { n + 1 } = Y _ n + \hat { a } ( t _ { n + 1 } , Y _ { n + 1 } ) \Delta t + b ( t _ { n + 1 } , Y _ { n + 1 } ) \xi _ n \quad ( 5 . 2 )$$

where  $\mathbb { P } ( \xi _ n = \pm \sqrt { \Delta t } ) = \frac { 1 } { 2 }$  and  $\hat { a } = a - b b '$ .

1) Assume that  $\hat { a } = a - b b ^ { \prime }$  is Lipschitz in the spatial variable, uniformly in  $t ,$  with constant  $L .$  Show that there exists a unique solution of (5.2) for  $L ( \Delta t + \sqrt { \Delta t } ) < 1$ .  
2) Show numerically that (5.2) is converging to (5.1) weakly, while it is not the case for the method (5.2) with  $\widehat { a }$  replaced by  $a$ . To do so, you can apply (5.2) to a geometric Brownian motion with a scalar  $\mu = - 1$  in the drift, a scalar  $\sigma = 0 . 3$  in the diffusion,  $X _ 0 = 1$  and approximate the average with  $M = 1 0 ^ 5$  realizations.

100

—Weak Convergence - Order 1

103 103 102 At 101

Figure 4: Weak convergence for the EM method applied to (4.1).

3) Assume that (5.2) and (5.1) have bounded  $p$ -moments with  $p \geqslant 2$ . Show that (5.2) is is weakly convergent of order 1.

## Solution

1) Consider that  $\xi _ { n }$  can assume just two values, i.e.  $\pm \sqrt { \Delta t }$ . Suppose  $\xi _ { n } = \sqrt { \Delta t }$  and define  $\varphi ( x ) : =$   $Y _ n + \hat { a } ( t _ { n + 1 } , x ) \Delta t + b ( t _ { n + 1 } , x ) \sqrt { \Delta t }$ . Then  $| \varphi ( x ) - \varphi ( y ) | \leqslant \Delta t | \hat { a } ( t _ { n + 1 } , x ) - \hat { a } ( t _ { n + 1 } , y ) | + \sqrt { \Delta t } | b ( t _ { n + 1 } , x ) - b ( t _ { n + 1 } , y ) | \leqslant L ( \Delta t + \sqrt { \Delta t } ) | x - y | .$  Taking  $L ( \Delta t + \sqrt { \Delta t } ) < 1$  ,  $\varphi$  is a contractive map and, via Banach Theorem, there exists a unique fixed point  $y$  of  $\varphi ,$  i.e.  $y = \varphi ( y )$ . The case  $\xi _ n = - \sqrt { \Delta t }$  is analogous. Showing that the approximation is unique for all the possible (two) realizations yields the thesis.

2) From Figure (5) one can notice that the modified-drift implicit method is weakly convergent.  
3) Figure (5) shows that the fully implicit scheme achieves the desired weak convergence.

Proof. Let  $h = \Delta t , \, T = N h ,$  and let  $\varphi$  be a sufficiently smooth test function. We want to prove that  $| \mathbb { E } [ \varphi ( X _ T ) ] - \mathbb { E } [ \varphi ( Y _ N ) ] | \leq C h .$ 

We assume that the coefficients and  $\varphi$  are sufficiently regular for the backward Kolmogorov solution to have the required derivatives, with at most polynomial growth, and that the corresponding moments are uniformly bounded. We also assume that the increments  $\xi _ { n }$  are independent.

10 - Sol. â-Sol At

10-3 At 102

Figure 5: Weak convergence for the fully implicit method without the modified drift (blue) and with the modified drift (green) applied to a geometric Brownian motion.

Define the infinitesimal generator of the SDE by

 $\mathcal { L } _ t \varphi ( x ) = a ( t , x ) \varphi ' ( x ) + \frac { 1 } { 2 } b ^ 2 ( t , x ) \varphi ' ' ( x ) .$  We first establish the one-step weak expansion. Fix  $Y _ n = x$ , set  $t = t _ n$ , and define  $v ( z )$  implicitly by  $v ( z ) = x + h \hat { a } ( t + h , v ( z ) ) + z b ( t + h , v ( z ) ) , \qquad | z | \leqslant \sqrt { h } .$  By the contraction condition from point 1, v(z) is uniquely defined for sufficiently small h. Differentiating with respect to z yields  $v ' ( z ) = h \hat { a } _ x ( t + h , v ( z ) ) v ' ( z ) + b ( t + h , v ( z ) ) + z b _ x ( t + h , v ( z ) ) v ' ( z ) ,$   $v ' ' ( z ) = h \hat { a } _ { x x } ( t + h , v ( z ) ) ( v ' ( z ) ) ^ 2 + h \hat { a } _ x ( t + h , v ( z ) ) v ' ' ( z ) + 2 b _ x ( t + h , v ( z ) ) v ' ( z )$  + b{tith, v(z)(v(z)^2+z\_nth, v(z)v(z).

In particular, since  $v ( 0 ) = x + h \hat { a } ( t + h , v ( 0 ) ) ,$  the implicit function theorem and the smoothness assumptions imply

$$v ( 0 ) = x + h \widehat { a } ( t + h , x ) + O ( h ^ 2 ( 1 + | x | ^ q ) ) ,
v ' ( 0 ) = b ( t + h , x ) + O ( h ( 1 + | x | ^ q ) ) ,
v ' ' ( 0 ) = 2 b ( t + h , x ) b _ x ( t + h , x ) + O ( h ( 1 + | x | ^ q ) ) .$$

The value v(0) is not exactly x, because the drift term still contains h. This distinction is important.

Since  $\xi _ n = \pm \sqrt { h }$  with equal probabilities, Taylor expansion of  $\varphi ( v ( z ) )$  around  $z = 0$  , together with cancellation of the odd powers, gives

$$\mathbb { E } [ \varphi ( Y _ { n + 1 } ) \mid Y _ n = x ] = \frac { 1 } { 2 } \left [ \varphi ( v ( \sqrt { h } ) ) + \varphi ( v ( - \sqrt { h } ) \right ) ]$$

$$= \varphi ( v ( 0 ) ) + \frac { h } { 2 } [ \varphi ' ' ( v ( 0 ) ) ( v ' ( 0 ) ) ^ 2 + \varphi ' ( v ( 0 ) ) v ' ' ( 0 ) ] + O ( h ^ 2 ( 1 + | x | ^ q ) )
= \varphi ( x ) + h \hat { a } ( t + h , x ) \varphi ' ( x ) + \frac { h } { 2 } b ^ 2 ( t + h , x ) \varphi ' ' ( x ) + h b ( t + h , x ) b _ x ( t + h , x ) \varphi ' ( x ) + O ( h ^ 2 ( 1 + | x | ^ q ) )
= \varphi ( x ) + h a ( t + h , x ) \varphi ' ( x ) + \frac { h } { 2 } b ^ 2 ( t + h , x ) \varphi ' ' ( x ) + O ( h ^ 2 ( 1 + | x | ^ q ) )
= \varphi ( x ) + h \mathcal { L } _ { t + h } \varphi ( x ) + O ( h ^ 2 ( 1 + | x | ^ q ) ) ,$$

where we used  $\hat { a } = a - b b _ x$ . Thus, the modified drift cancels the additional term arising from the implicit evaluation of the diffusion coefficient.

To establish global weak convergence, introduce the backward Kolmogorov function

$$u ( t , x ) = \mathbb { E } [ \varphi ( X _ T ^ { t , x } ) ] , \qquad \partial _ t u ( t , x ) + \mathcal { L } _ t u ( t , x ) = 0 , \qquad u ( T , x ) = \varphi ( x ) ,$$

where  $X _ { s } ^ { \nu , x }$  denotes the exact solution starting from  $x$  at time  $t$ . Applying the previous one-step expansion to the function u(t + h, ·) gives

$$\mathbb { E } [ u ( t + h , Y _ { n + 1 } ) \mid Y _ n = x ] = u ( t + h , x ) + h \mathcal { L } _ { t + h } u ( t + h , x ) + O ( h ^ 2 ( 1 + | x | ^ q ) ) .$$

On the other hand, integrating the backward Kolmogorov equation over [t, t + h] yields

$$u ( t , x ) = u ( t + h , x ) + \int _ { t ^ { t + h } } ^ { t + h } \mathcal { L } _ { s } u ( s , x ) d s .$$

Assuming the required time regularity, so that  $\mathcal { L } _ { s } u ( s , x )$  is Lipschitz in  $s$  with a polynomial-growth bound, we obtain

$$| \mathbb { E } [ u ( t + h , Y _ { n + 1 } ) | Y _ n = x ] - u ( t , x ) |
\leq \left | h \mathcal { L } _ { t + h } u ( t + h , x ) - \int _ { t ^ { t + h } } ^ { t + h } \mathcal { L } _ s u ( s , x ) d s \right | + C h ^ 2 ( 1 + | x | ^ q )$$

<Ch 2 (1+|x|9).

Finally, since  $Y _ 0 = X _ 0$  ,  $u ( T , x ) = \varphi ( x )$  and  $u ( 0 , X _ 0 ) = \mathbb { E } [ \varphi ( X _ T ) \mid X _ 0 ]$  , we use a telescoping sum and the tower property of conditional expectation:

$$[ \mathbb { E } [ \varphi ( Y _ { X } ) ] - \mathbb { E } [ \varphi ( X _ { T } ) ] ] = \left | \sum _ { n = 0 } ^ { N - 1 } \mathbb { E } [ u ( t _ { n + 1 } , Y _ { n + 1 } ) - u ( t _ { n + 1 } Y _ { n + 1 } ) \right |
\leq \sum _ { i = 1 } \mathbb { E } [ | \mathbb { E } [ u ( t _ { n + 1 } , Y _ { n + 1 } ) | Y _ n ] - u ( t _ n , Y _ n ) | ]
\leq C h ^ 2 \sum _ { n = 0 } ^ { N - 1 } ( 1 + \mathbb { E } [ Y _ n ] ^ q ) \leq C N h ^ 2 = C T h .$$

where we used the assumed uniform moment bound  $\sec _ { n , h } \mathbb { E } [ | Y _ { n } | ^ { q } ] < \infty$  , with  $q$  not exceeding the available moment order. Since T is fixed, we conclude that

$$| \mathbb { E } [ \varphi ( X _ T ) ] - \mathbb { E } [ \varphi ( Y _ N ) ] | \leqslant C \Delta t .$$

Therefore, under the stated additional regularity and moment assumptions, the fully implicit scheme with modified drift  $\hat { a } = a - b b ^ { \prime }$  is weakly convergent of order 1. □