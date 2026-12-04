## Series 4 - September 30, 2026

## Exercise 1.

Let  $g \colon [ 0 , T ] \to \mathbb { R }$  be a continuous function and let  $b > 0$  and  $X _ { 0 } \in \mathrm { L } ^ { 2 } ( \Omega ) .$  Compute the solution of the following SDE for  $t \in [ 0 , T ]$ 

$$\mathrm { d } X ( t ) = - b X ( t ) \mathrm { d } t + g ( t ) \mathrm { d } W ( t ) ,
X ( 0 ) = X _ 0 .$$

## Solution

We apply the variation of constants method. First, we find the solution of the homogeneous equation, which is  $X ( t ) = P ( t ) X _ { 0 }$  and then we look for a particular solution  $Y ( t )$ . We consider the integrating factor  $P ^ { - 1 } ( t ) = e ^ { - \frac { ( f ^ * - b d s ) } { ( l ^ 2 - b d s ) } } = e ^ { b t }$ 

## and considering a particular solution of the form

Then

 $Y ( t ) = P ^ { - 1 } ( t ) X ( t ) .$   $d Y _ t = [ P ^ { - 1 } ( t ) ] ' X ( t ) d t + P ^ { - 1 } ( t ) d X ( t )$   $= b e ^ { b t } X ( t ) d t + e ^ { b t } ( - b X ( t ) d t + g ( t ) d W ( t ) )$   $= e ^ { b t } g ( t ) d W ( t ) .$  Hence  $X ( t ) = X _ 0 e ^ { - i t } + \int _ 0 ^ t e ^ { - i t t - s } g ( s ) d W ( s ) .$ 

## Exercise 2.

Let A\in\mathbb R}^{n\*n}, B\in\mathbb R^{n\*mn} and solve the n-dimensional SDE for t\in\mathbb [0, T] - dX(t) = AX(t)dt + BdW(t), (2.1)

with initial condition  $X ( 0 ) = X _ { 0 }$  and where  $W$  is an m-dimensional Brownian motion.

Hint. Generalize the one-dimensional case for which the solution is computable by the variation of constants method.

## Solution

We generalize the one-dimensional solution as  $X ( t ) = e ^ { A t } X _ 0 + \int _ 0 ^ t e ^ { A ( t - s ) } B d W ( s ) .$ 

We now prove using the Itô formula that it is indeed a solution. We have

$$Y ( t ) = e ^ { - A t } X ( t ) = X _ 0 + \int _ 0 ^ t e ^ { - A s } B d W ( s ) ,$$

hence the process  $( Y ( t ) , 0 \leqslant t \leqslant T )$  has the differential

$$d Y ( t ) = e ^ { - A t } B \mathrm { d } W ( t ) .$$

Let us now consider the function  $u \colon \mathbb { R } \times \mathbb { R } ^ { n } \to \mathbb { R } ^ { n }$  defined as

$$u ( t , x ) = e ^ { A t } x ,$$

so that  $X ( t ) = u ( t , Y ( t ) )$ . We can apply the multidimensional Itô formula to each of the components of u(t, Y(t)). The partial derivatives are given by

$$\partial _ t ( u ( t , x ) _ i ) = \sum _ { k = 1 } ^ n A _ { k k } ( e ^ { A t } ) _ { k l } x _ i , \qquad i = 1 , \dots , n ,$$

 $\partial _ { x _ j } ( u ( t , x ) _ i ) = ( e ^ { A t } ) _ { i j } ,$   $\partial _ { x _ j x _ k } ( u ( t , x ) _ i ) = 0 ,$   $i , j = 1 , \dots , n ,$  i,j, k = 1, ... , n.

## Hence, we have

$$( d X ( t ) ) _ i = d ( u ( t , Y ( t ) ) ) _ i = \sum _ { k = 1 } ^ n A _ { i k } ( e ^ { A k } ) _ { k l } Y ( t ) _ i d t + \sum _ { j = 1 } ^ n ( e ^ { i k t } ) _ { i j } d Y ( t ) _ j
= \sum _ { k , j = 1 } ^ n A _ { k k } ( e ^ { A L } ) _ { k } Y ( t ) d t + \sum _ { j , k = 1 } ^ n \sum _ { i = 1 } ^ m ( e ^ { A k } ) _ { i , j } ( e ^ { - A k } ) _ { j , j } B _ { k i } \mathrm { d i } W ( t ) _ i
= ( A e ^ { A t } e ^ { - A t } X ( t ) ) _ i \mathrm { d } t + ( e ^ { A t } e ^ { - A t } B \mathrm { d } W ( t ) ) _ i
= ( A X ( t ) ) _ i d t + ( B \mathrm { d } W ( t ) ) _ i ,$$

which proves that X(t) is a solution.

## Exercise 3.

For  $X _ 0 = ( X _ 0 ^ 1 \quad X _ 0 ^ 2 ) ^ \top \in ( L ^ 2 ( \Omega ) ) ^ 2$  , solve the system of SDEs for  $t \in [ 0 , T ]$ 

 $d X _ 1 ( t ) = X _ 2 ( t ) d t + \mathrm { d } W _ 1 ( t ) ,$   $d X _ 2 ( t ) = X _ 1 ( t ) d t + d W _ 2 ( t ) ,$  (6.1) -

with initial condition  $X ( 0 ) = X _ { 0 }$  and where  $W _ { 1 }$  and  $W _ { 2 }$  are two independent one-dimensional Brownian motions.

Hint. Rewrite (3.1) in the form  $\mathrm { d } X ( t ) = A X ( t ) \mathrm { d } t + B \mathrm { d } W ( t ) ,$  for  $A , B \in \mathbb { R } ^ { 2 \times 2 } ,$  or consider the processes  $Y _ 1 ( t ) = X _ 1 ( t ) + X _ 2 ( t ) ,$   $Y _ 2 ( t ) = X _ 1 ( t ) - X _ 2 ( t ) .$  09

Solution

(3.1) is a particular form of the following SDE

X () = X () + B (t), 0.

where  $X ( t ) \in \mathbb { R } ^ { n }$  and  $W ( t )$  is a  $m$ -dimensional Brownian motion. For  $A \in \mathbb { R } ^ { n \times n } , B \in \mathbb { R } ^ { n \times m } ,$  a previous exercise has shown that (3.3) admits the following general solution

$$X ( t ) = e ^ { A t } X _ 0 + \int _ 0 ^ t e ^ { A ( t - s ) } B d W ( s ) . \quad ( 3 . 4 )$$

## In our case, n = m = 2, and A, B are given by

$$A = \left ( \frac { 0 } { 1 } \quad \frac { 1 } { 0 } \right ) , \quad B = \left ( \frac { 1 } { 0 } \quad \frac { 0 } { 1 } \right ) .$$

We have now to compute exp(At). This can be done by diagonalizing A on an orthonormal basis as  $A = \left ( \frac { 0 } { 1 } \frac { 1 } { 0 } \right ) = \frac { \sqrt { 2 } } { 2 } \left ( \frac { - 1 } { 1 } \right ) \left ( \frac { 1 } { 0 } \frac { 0 } { 1 } \right ) \frac { \sqrt { 2 } } { 1 } \left ( \frac { 1 } { 1 } \right ) \frac { \sqrt { 2 } } { 2 } \left ( \frac { - 1 } { 1 } \right ) ^ { \frac { 1 } { 1 } } = U A U ^ { \top } ,$  which yields through  $\exp ( A t ) = U \exp ( A t ) U ^ { \top }$ 

Otherwise, one can compute

Noticing that  $e ^ { A t } = \frac { 1 } { 2 } \left ( \frac { e ^ t + e ^ { - t } } { e ^ t - e ^ { - t } } \quad \frac { e ^ t - e ^ { - t } } { e ^ t + e ^ { - t } } \right ) .$   $\exp ( A t ) = \sum _ { j = 0 } ^ { \infty } \frac { ( A t ) ^ j } { j ! } .$   $( A t ) ^ j = t ^ j \left ( \frac { 1 } { 0 } - \frac { 0 } { 1 } \right ) , \quad \text { i f f } j \text { e v e n } ,$   $( A t ) ^ j = t ^ j \left ( \frac { 0 } { 1 } - 0 \right ) , \quad \text { i f } j \text { o d d } ,$ 

we have

 $e ^ { A t } = \sum _ { j = 0 } ^ { \infty } \frac { ( 2 i ) } { ( 2 j ) ! } \left ( \frac { 2 i } { 0 } - \frac { 0 } { \ell ^ 2 } \right ) + \sum _ { j = 0 } ^ { \infty } \frac { 1 } { ( 2 j + 1 ) ! } \left ( \rho ^ { 0 , 1 } - \frac { t ^ { 2 j + 1 } } { 0 } \right )$  ( ) ( , ) - (1 )

Plugging the value of exp(At) into the general solution (3.4), we obtain  $\left ( \frac { X _ 1 ( t ) } { X _ 2 ( t ) } \right ) = \frac { 1 } { 2 } \left ( \frac { ( e ^ t + e ^ t ) X _ 0 ^ 1 + ( e ^ t - e ^ t ) X _ 0 ^ 2 } { ( e ^ t - e ^ { - t ) X _ 0 ^ 2 } } + \frac { 1 } { 2 } \left ( \frac { f _ 0 ^ t ( e ^ t + e ^ { - t ) d W _ 2 ( s ) } { ( e ^ t - s + ) d W _ 2 ( s ) } \right ) } .$  Alternatively, the processes  $Y _ { 1 } = X _ { 1 } + X _ { 2 }$  and  $Y _ { 2 } = X _ { 1 } - X _ { 2 }$  satisfy

0.0)

where  $\widetilde { W } _ { 1 } = ( W _ { 1 } + W _ { 2 } ) / \sqrt { 2 }$  and  $\widetilde { W } _ { 2 } = ( W _ { 1 } - W _ { 2 } ) / \sqrt { 2 }$ . The explicit solution of (3.6) reads  $Y _ 1 ( t ) = e ^ { i } Y _ 1 ( 0 ) + \int _ 0 ^ t e ^ { i - s } \sqrt { 2 } d \widetilde { W } _ 1 ( s ) ,$   $Y _ 2 ( t ) = e ^ { - t } Y _ 2 ( 0 ) + \int _ 0 ^ t e ^ { - ( t - s ) } \sqrt { 2 } d \widetilde { W } _ 2 ( t ) .$ 

Computing  $X _ 1 = ( Y _ 1 + Y _ 2 ) / 2$  and  $X _ 2 = ( Y _ 1 - Y _ 2 ) / 2$  one obtains the same result as (3.5).

## Exercise 4.

Let  $\xi$  be the solution of the SDE, for  $t < 1$ ,  $d \xi _ t = - \frac { 1 } { 2 } \frac { \xi _ t } { 1 - t } d t + \sqrt { 1 - t } d B _ t$   $\xi_{0}=x$ 

1) Find the solution of this equation and prove that it is a Gaussian process  
2) Compare the variance of  $\xi _ { t }$  with the corresponding variance of a Brownian bridge at time  $t$ . Is  $\xi$  a Brownian bridge?

## Solution

This is a particular case of the general situation for linear SDEs. The solution of the "homogeneous equation”

is immediately found to be equal to

$$d \xi _ t = - \frac { 1 } { 2 } \frac { \xi _ t } { 1 - t } d t
\xi_{0}=x
\xi _ t = \sqrt { 1 - t } x$$

and the ”particular solution” is given by  $t \mapsto \sqrt { 1 - t } C _ t$ , where  $C$  must satisfy

$$\sqrt { 1 - t } d C _ t = \sqrt { 1 - t } d B _ t$$

i.e.  $C _ t = B _ t$  and the solution is found to be

\xi is obviously a Gaussian process. Let us compute now its distribution. We have

$$\xi _ t = \sqrt { 1 - t } ( x + B _ t )
\text { V a r } ( \xi _ t ) = ( 1 - t ) t$$

which is the same as the variance of a Brownian bridge. As for the covariance function we have, for  $s \leqslant t$ ,  $\text { C o v } ( \xi _ t , \xi _ s ) = \text { E } \left [ \sqrt { 1 - t } B _ t \sqrt { 1 - s } B _ s \right ] = s \sqrt { 1 - s } \sqrt { 1 - t }$ 

which is different from the covariance function of a Brownian bridge. Note that, if the starting point x is the origin, then, for every  $t , 0 \leqslant t \leqslant 1$  , the distribution of  $\xi _ { t }$  coincides with the distribution of a Brownian bridge at time t, but  $\xi$  is not a Brownian bridge.

## Exercise 5.

Consider the SDE  $d \xi _ t = b ( \xi _ t , t ) d t + \sigma ( \xi _ t , t ) d W _ t \quad ( 5 . 1 )$   $\xi _ 0 = x$ 

with the standard assumptions on  $b : \mathbb { R } ^ d \times \mathbb { R } _ + \to \mathbb { R } ^ d$ ,  $\sigma : \mathbb { R } ^ d \times \mathbb { R } _ + \to \mathbb { R } ^ { d \times m }$  (global Lipschitz and linear growth bound with constant M).

1) Suppose that  $\sigma$  is bounded, i.e.  $\exists k > 0$  such that  $\| \sigma ( x , t ) \| _ { F } \leqslant k ,$  for all  $x \in \mathbb { R } ^ { d } , t \geqslant 0 .$  Show that for any  $T > 0$  there exists  $c _ T > 0$  such that for  $R$  large enough

i.e. the process has Gaussian tails.

| P(su  _t>Re-ren, T | . 6.2 |
|--------------------|-------|
|--------------------|-------|

Hint. use  $L ^ 1$  type bounds on  $| \xi _ t |$  on the set  $A = \left \{ \sup _ 0 | \int _ 0 ^ t \sigma ( \xi _ s , s ) d W _ s | \geq \rho \right \}$  and the following exponential martingale inequality to bound  $P ( A )$ : let  $G \in M ^ 2 ( [ 0 , T ] ; \mathbb { R } ^ { d \times m } )$  be s.t.

for all  $\theta \in \mathbb { R } ^ d$  , and  $I _ { t } = \int _ { 0 } ^ { t } G _ { s } d W _ { s }$ . Then

2) Show that  $\sup _ { t \geq r } | \xi _ t |$  has all exponential moments finite i.e.  $\mathbb { E } [ \exp \{ \lambda ] { \xi _ t } | \}$   $\langle \infty$  for every  $\lambda > 0$ . 95t<T Moreover, there exists  $c ^ * > 0$  such that

## {}exp(0){}+\$

for all  $c < c ^ *$ .

Hint. Use that for a positive random variable  $X$  with  $g \in C ^ 1 ( \mathbb { R } _ + , \mathbb { R } )$  we have  $\mathbb { E } [ g ( X ) ] = g ( 0 ) +$   $\int _ { 0 } ^ { \infty } g ^ { \prime } ( s ) P ( X \geqslant s ) d s$ 

3) Remove the assumption of boundedness for  $\sigma$ . Show that for every  $T > 0$ , there exists a constant  $c _ T > 0$  such that for R large enough

F( me, kl > 7) S pan.

0515

Hint. Write the stochastic differential of  $Y _ t = u ( \xi _ t )$  for  $u ( x ) = \log ( 1 + | x | ^ 2 )$  and observe that  $b ^ \top ( \xi _ t , t ) \nabla u ( \xi _ t ) , \sigma ( \xi _ t , t ) \sigma ^ \top ( \xi _ t , t ) : \nabla ^ 2 u ( \xi _ t ) , \sigma _ { : , k } ( \xi _ t , t ) \cdot \nabla u ( \xi _ t ) \ k = 1 , . . . , m$  are all bounded functions.

## Solution

1) Via the exponential martingale inequality we have

where  $c _ 0 = ( 2 T d k ) ^ { - 1 }$ . If we define  $A = \{ \sec _ { 0 \leq t \leq T } | \int _ 0 ^ t \sigma ( \xi _ s , s ) d W _ s | < \rho \}$ , then on  $A$  we have, for  $t \leqslant T$ ,  $| \xi _ t | \leq | x | + M \int _ 0 ^ t ( 1 + | \xi _ n | ) d s + \rho$ 

i.e.

$$\xi _ T ^ * : = \max _ { 0 \leq t \in T } | \xi _ t | \leq ( | x | + M T + \rho ) + M \int _ 0 ^ 1 \xi _ s ^ * d s$$

and by Gronwall’s Lemma  $\xi _ T ^ * \leqslant ( | x | + M T + \rho ) \mathrm { e } ^ { M T }$ . Therefore, if  $| x | \leqslant K$ ,

Setting  $R = ( K + M T + \rho ) \mathrm { e } ^ { M T }$  we have  $\rho = R e ^ { - M T } - ( K + M T )$  and therefore

P(a)(\_ R)24({0}(Re-1-(KAMT)2)\$

from which we obtain that, for every constant  $c = c _ T$  strictly smaller than

$$c _ 0 e ^ { - 2 M T } = \frac { e ^ { - 2 M T } } { 2 T d k }$$

the inequality (5.2) holds for R large enough.

2) Using the hint with  $g ( x ) = e ^ { \lambda x }$  and the estimate from the previous point we have

If we take instead  $g ( x ) = e ^ { \alpha x ^ 2 }$  , then

which is bounded for all  $\alpha < c _ T$  .

3) If  $u ( x ) = \log ( 1 + | x | ^ 2 )$ , let us compute the derivatives:

$$u _ { x _ t } ( x ) = \frac { 2 x _ t } { 1 + | x | ^ 2 }
u _ { x _ i x _ j } ( x ) = \frac { 2 \delta _ i y } { 1 + | x | ^ 2 } - \frac { 4 x _ i x _ j } { ( 1 + | x | ^ 2 ) ^ 2 }$$

In particular, as  $| x | \rightarrow + \infty$  the first-order derivatives go to  $0$  at least as  $x \mapsto | x | ^ { - 1 }$  and the second-order derivatives at least as  $x \mapsto | x | ^ { - 2 }$ . By Ito’s formula the process  $Y _ t = \log ( 1 + | \xi _ t | ^ 2 )$  has stochastic differential

$$d Y _ t = \left ( \sum _ { i = 1 } ^ d u _ { x _ i } ( \xi _ i ) b _ i ( \xi _ i , t ) + \frac { 1 } { 2 } \sum _ { i = j } ^ d u _ { x _ i x _ i } ( \xi _ i ) a _ { i j } ( \xi _ i , t ) \right ) d t$$

$$+ \sum _ { i = 1 } ^ d \sum _ { j = 1 } ^ m u _ { x _ i } ( \xi _ i ) \sigma _ { i j } ( \xi _ i , t ) d W _ j ( t )$$

where  $a = \sigma \sigma ^ T$ . As  $b$  and  $\sigma$  are assumed to satisfy the linear growth bound property, it is clear that all the terms  $u _ { x _ { i } } b _ { i } , u _ { x _ { i } x _ { j } } a _ { i j } , u _ { x _ { i } } \sigma _ { i j }$  are bounded. We can therefore apply 1) which guarantees that there exists a constant  $c _ T > 0$  such that, for large  $\rho$ ,

i.e.  $P \left ( \xi _ T ^ * \geq \sqrt { \rho - 1 } \right ) \leq e ^ { - c _ T ( \log \rho ) ^ 2 }$ . Letting  $R = \sqrt { \rho - 1 }$ , i.e.  $\rho = R ^ 2 + 1$ , the inequality becomes, for large R,  $P ( \xi _ T ^ * \geq R ) \leq e ^ { - c _ T ( \log ( R ^ 2 + 1 ) ) ^ 2 } \leq e ^ { - c _ T ( \log R ) ^ 2 } = \frac { 1 } { R e _ T \log R } .$ 

## Exercise 6.

Let  $\lambda = 2 , \mu = 1$  and consider the stochastic differential equation

 $d X ( t ) = \lambda X ( t ) d t + \mu X ( t ) d W ( t ) , \quad 0 \leqslant t \leqslant T ,$  (6.1) )  $X ( 0 ) = X _ 0 ,$ 

and the Euler-Maruyama (EM) method for (6.1)

$$Y _ { n + 1 } = Y _ n + \lambda Y _ n \Delta t + \mu Y _ n ( W ( t _ { n + 1 } ) - W ( t _ n ) ) .$$

Equation (6.1) admits a unique closed-form solution and it is called Geometric Brownian motion.

1) Find the closed form solution for (6.1).

2) Compute a discretized Brownian path over  $[ 0 , 1 ]$  with  $\delta t = 2 ^ { - 8 }$  and compare the exact solution (on the discretized path) with the EM method (using the same Brownian path) with  $\Delta t = 2 ^ 4 \delta t , 2 ^ 2 \delta t$ .

## Solution

1) Formally, the equation gives

$$\frac { d X } { X } = \lambda d t + \mu \mathrm { d } W .$$

Hence, applying the Itô formula to  $u ( x ) = \log ( x )$  , we obtain

$$\operatorname { d } u ( X ) = \frac { d X } { X } - \frac { 1 } { 2 \lambda ^ 2 } \mu ^ 2 X ^ 2 d t = ( \lambda - \frac { 1 } { 2 } \mu ^ 2 ) d t + \mu d W .$$

## Therefore, we have

$$\log ( X ( t ) ) = \log ( X _ 0 ) + \int _ 0 ^ t \left ( \lambda - \frac { 1 } { 2 } \mu ^ 2 \right ) d s + \int _ 0 ^ t \mu d W ( s ) ,$$

which implies

$$X ( t ) = X _ 0 e ^ { \left ( \lambda - \frac { 1 } { 2 } \mu ^ 2 \right ) t + \mu W ( t ) } .$$

Finally, we verify rigorously that X(t) is a strong solution of the SDE, indeed we know that:

 $i ) \ \ t \mapsto X ( t )$  is continuous, ii) X(t) is F(t)-adapted,

iii)  $( t , \omega ) \mapsto \lambda X ( t , \omega )$  is in  $\mathrm { M } ^ 1 ( 0 , T )$  and  $( t , \omega ) \mapsto \mu X ( t , \omega )$  is in  $\mathrm { M } ^ 2 ( 0 , T )$ ,

iv) the equation holds a.s. for each t.

Since  $f ( x ) = \lambda x$  and  $g ( x ) = \mu x$  are continuous then iii) is verified because the mappings are progressively measurable.

2) The plot is given in Figure 1.

15

Figure 1: EM approximation of the SDE (6.1).

## Exercise 7.

Consider the following Langevin dynamics  $d X _ t = - \mu X _ t d t + \sigma d W _ t , \ t \in [ 0 , T ] ,$  - (0)  $X ( 0 ) = X _ 0 \in \mathbb { R }$ 

with  $\mu , \sigma \in \mathbb { R }$ . Consider a uniform partition  $P = \{ 0 = t _ 0 < t _ 1 < . . . < t _ N = T \}$  of size  $\Delta t$ . For the linear SDE (7.1), the Euler-Maruyama method produces the following recurrence

$$Y _ { n + 1 } = ( 1 - \mu \Delta t ) Y _ n + \sigma \Delta W _ n . \quad ( 7 . 2 )$$

1) Show that  $\mathbb { E } [ Y _ { n + 1 } ] = ( 1 - \mu \Delta t ) \mathbb { E } [ Y _ n ] ,$ 

and deduce that, as  $\Delta t \rightarrow 0$  and  $N \rightarrow \infty$  with  $N \Delta t = T$  fixed,

$$\mathbb { E } [ Y _ N ] \to e ^ { - \mu T } \mathbb { E } [ X _ 0 ] .$$

## 2) Show that

 $\mathbb { E } [ Y _ { n + 1 } ^ 2 ] = ( 1 - \mu \Delta t ) ^ 2 \mathbb { E } [ Y _ n ^ 2 ] + \sigma ^ 2 \Delta t ,$  and deduce that, as  $\Delta t \rightarrow 0$  and  $N \rightarrow \infty$  with  $N \Delta t = T$  fixed,  $\mathbb { E } [ Y _ N ^ 2 ] \rightarrow e ^ { - 2 \mu T } \mathbb { E } [ X _ 0 ^ 2 ] + \frac { \sigma ^ 2 } { 2 \mu } ( 1 - e ^ { - 2 \mu T } ) .$  3) For  $\mu = 2 , \sigma = 0 . 1 , X _ 0 = 1 , T = 1 ,$  and  $M = 1 0 ^ 4$  , plot the weak error  $| \mathbb { E } [ Y _ N ] - \mathbb { E } [ X _ T ] | .$ 

## Solution

## 1) The Euler-Maruyama method (7.2), passing to the expectation, after recursion, yields as a ( )

3

we get Iterating this recursion yields

2) Squaring both sides of (7.2), we obtain  $Y _ { n + 1 } ^ 2 = ( 1 - \mu \Delta t ) ^ 2 Y _ n ^ 2 + 2 \sigma ( 1 - \mu \Delta t ) Y _ n \Delta W _ n + \sigma ^ 2 ( \Delta W _ n ) ^ 2 .$  Taking expectations and using that  $\Delta W _ { n }$  is independent of  $Y _ { n }$  , with  $\mathbb { E } [ \Delta W _ n ] = 0 , \quad \mathbb { E } [ ( \Delta W _ n ) ^ 2 ] = \Delta t ,$   $\mathbb { E } [ Y _ { n + 1 } ^ 2 ] = ( 1 - \mu \Delta t ) ^ 2 \mathbb { E } [ Y _ n ^ 2 ] + \sigma ^ 2 \Delta t .$   $\mathbb { E } [ Y _ N ^ 2 ] = ( 1 - \mu \Delta t ) ^ { 2 N } \mathbb { E } [ X _ 0 ^ 2 ] + \sigma ^ 2 \Delta t \sum _ { l = 0 } ^ { N - 1 } ( 1 - \mu \Delta t ) ^ { 2 j } .$  Since the sum is geometric,  $\sum _ { j = 0 } ^ { N - 1 } ( 1 - \mu \Delta t ) ^ { 2 j } = \frac { 1 - ( 1 - \mu \Delta t ^ 2 ) ^ { 2 j } } { 1 - ( 1 - \mu \Delta t ) ^ 2 } ,$  hence  $\mathbb { E } [ Y _ N ^ 2 ] = ( 1 - \mu \Delta t ) ^ { 2 N } \text { E } [ X _ 0 ^ 2 ] + \sigma ^ 2 \Delta t \frac { 1 - ( 1 - \mu \Delta t ) ^ 2 } { 1 - \mu \Delta t } .$  Using  $1 - ( 1 - \mu \Delta t ) ^ 2 = 2 \mu \Delta t - \mu ^ 2 ( \Delta t ) ^ 2 = \Delta t ( 2 \mu - \mu ^ 2 \Delta t ) ,$  we can rewrite this as  $\mathbb { E } [ Y _ N ^ 2 ] = ( 1 - \mu \Delta t ) ^ { 2 N } \mathbb { E } [ X _ 0 ^ 2 ] + \sigma ^ 2 \frac { 1 - ( 1 - \mu Z \Delta t ) ^ 2 N } { 2 t - \mu ^ 2 \Delta t } .$  Therefore, as  $\Delta t \rightarrow 0$  and  $N \rightarrow \infty$  with  $N \Delta t = T$  fixed,  $( 1 - \mu \Delta t ) ^ { 2 N } \rightarrow e ^ { - 2 \mu T } , \qquad 2 \mu - \mu ^ 2 \Delta t \rightarrow 2 \mu ,$  and so  $\mathbb { E } [ Y _ N ^ 2 ] \rightarrow e ^ { - 2 \mu T } \mathbb { E } [ X _ 0 ^ 2 ] + \frac { \sigma ^ 2 } { 2 \mu } ( 1 - e ^ { - 2 \mu T } ) .$  3) The results are shown in Figure 2.

100

–Weak Convergence - Order 1

103 103 102 At 101

Figure 2: Weak convergence for the EM method applied to (7.1).