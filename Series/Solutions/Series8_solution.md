## Series 8 - November 4, 2026

## Exercise 1.

Let  $Z$  be a standard normal random variable. Prove that, for all  $x \in [ 0 , \infty )$ ,

P (1)

## Solution

For x = 0, both estimates are immediate. Let now x > 0. Since Z is standard normal,  $\mathbb { P } [ | Z | \geq x | = 2 \mathbb { P } [ Z \geq x ] = 2 \int _ { x } ^ { \infty } \frac { 1 } { \sqrt { 2 \pi } } e ^ { - x ^ 2 / 2 } d s .$  d. Hence

For s\in [x , {2x], one has

we obtain

 $e ^ { - s ^ 2 / 2 } \geqslant e ^ { - x ^ 2 } .$  Therefore,  $\mathbb { P } [ | Z | \geq x | \geq 2 ( \sqrt { 2 } - 1 ) x \frac { 1 } { \sqrt { 2 } \pi } e ^ { - x ^ 2 } = \frac { 2 ( \sqrt { 2 } - 1 ) } { \sqrt { 2 \pi } } x e ^ { - x ^ 2 } .$  Since  $\frac { 2 ( \sqrt { 2 - 1 } ) } { \sqrt { 2 \pi } } \geq \frac { 1 } { 4 } ,$  Similarly,  $\mathbb { F } [ | Z | \in [ x , 2 x ] ] = 2 \mathbb { P } [ Z \in [ x , 2 x ] ] = 2 \int _ 0 ^ { 2 x } \frac { 1 } { \sqrt { 2 \pi } } e ^ { - x ^ 2 / 2 } d s .$  For s€ [x , 2x], one has  $e ^ { - s ^ 2 / 2 } \geqslant e ^ { - ( 2 x ) ^ 2 / 2 } = e ^ { - 2 x ^ 2 } .$  Thus Since - we conclude that  $\mathbb { P } [ | Z | \in [ x , 2 x ] ] \geq \frac { x e ^ { - 2 x ^ 2 } } { 2 } .$ 

This proves (1.1).

## Exercise 2.

Consider the SDE on [0, 10]

$$d X ( t ) = - 1 0 \ \operatorname { s g n } ( X ( t ) ) | X ( t ) | ^ { 1 . 1 } d t + 4 \, d W ( t ) ,
X ( 0 ) = 0 .$$

20

This is an example of an SDE with a drift coefficient which is superlinearly growing and non-globally Lipschitz continuous. Let  $\{ Y _ n \} _ { n = 0 } ^ { N }$  be the Euler–Maruyama approximation of (2.1), with time step  $\Delta t = 1 0 / N ,$  given by  $Y _ { n + 1 } = Y _ n - 1 0 \text { s g n } ( Y _ n ) | Y _ n | ^ { 1 . 1 } \Delta t + 4 \Delta W _ n , \quad Y _ 0 = 0 , \quad ( 2 . 2 )$ 

where  $\Delta W _ n = W ( t _ { n + 1 } ) - W ( t _ n )$  and  $t _ n = n \Delta t$ .

1) Let  $b ( x ) = - 1 0 \text { s g n } ( x ) | x | ^ { 1 . 1 }$ 

be the drift coefficient of (2.1). Show that b has superlinear growth, in the sense that

2) Implement (2.2) for  $N = 1 , . . . , 5 0$ . For each value of N, use  $M = 1 0 ^ 4$  independent Monte Carlo samples to approximate  $\mathbb { E } [ | Y _ N | ]$ . Plot  $\mathbb { E } [ | Y _ N | ]$  as a function of N in semilogarithmic scale. Repeat the computation for  $N = 5 1 , 5 2 , 5 3$ . What do you observe?

## Solution

1) Let Then, for x \neq 0, Therefore,

$$b ( x ) = - 1 0 \ \operatorname { s g n } ( x ) | x | ^ { 1 \cdot 1 } .$$

$$\operatorname* { l i m } _ { | x | \rightarrow \infty } \frac { | b | ( x | ) | } { | x | } = \operatorname* { l i m } _ { | x | \to \infty } 1 0 | x | ^ { 0 , 1 } = \infty .$$

Thus the drift coefficient has superlinear growth.

2) The results are shown in Figure 1. The experiment illustrates the finite-time divergence of the explicit Euler-Maruyama method for this SDE with superlinear drift.

## Exercise 3.

Consider the SDE on [0,1]

dx(t) = x(0) + X ()().  $X ( 0 ) = 1 .$ 

This is an example of an SDE with a drift coefficient which is superlinearly growing and non-globally Lipschitz continuous. We denote by  $b ( x ) = - x ^ 5$  ,  $\sigma ( x ) = x$  the drift and diffusion coefficients of (3.1).

We recall the following numerical schemes for a scalar SDE

$$d X ( t ) = b ( X ( t ) ) d t + \sigma ( X ( t ) ) d W ( t ) .$$

30 N 40 50 60

Figure 1: Approximation of E[|Y\_{3}|] for the Euler-Maruyama method applied to (2.1).

The implicit Euler method is defined by

$$Y _ { n + 1 } = Y _ n + \Delta t b ( Y _ { n + 1 } ) + \sigma ( Y _ n ) \Delta W _ n .$$

(0.2)

## The tamed Euler method is defined by

$$Y _ { n + 1 } = Y _ n + \Delta \tilde { t } \tilde { b } ( Y _ n ) + \sigma ( Y _ n ) \Delta W _ n , \quad \tilde { b } ( Y _ n ) = \frac { b ( Y _ n ) } { 1 + \Delta t | b ( Y _ n ) | } .$$

## The tamed Milstein method is defined by

$$Y _ { n + 1 } = Y _ n + \Delta \bar { t } \tilde { b } ( Y _ n ) + \sigma ( Y _ n ) \Delta W _ n + \frac { 1 } { 2 } L ^ 1 \sigma ( Y _ n ) ( ( \Delta W _ n ) ^ 2 - \Delta t ) ,$$

where

$$L ^ 1 \sigma ( x ) = \sigma ( x ) \sigma ' ( x ) .$$

1) Show that the drift coefficient  $b ( x ) = - x ^ { 5 }$  has superlinear growth, in the sense that

$$\lim _ { | x | \rightarrow \infty } \frac { | b | ( x ) | } { | x | } = \infty .$$

2) Prove that the coefficients  $b$  and  $\sigma$  satisfy the following monotonicity and locally Lipschitz conditions:  $( x - y ) ( b ( x ) - b ( y ) ) \leqslant C _ { \max } | x - y | ^ 2 , \quad \forall x , y \in \mathbb { R } , \quad ( 3 . 5 )$   $| \sigma ( x ) - \sigma ( y ) | \leqslant C _ { \text { l i p } } | x - y | , \qquad \forall x , y \in \mathbb { R } ,$   $| b ( x ) - b ( y ) | ^ 2 \leqslant D ( 1 + | x | ^ q + | y | ^ q ) | x - y | ^ 2 , \quad \forall x , y \in \mathbb { R } ,$ 

and

 $| b ' ( x ) | \leqslant C ( 1 + | x | ^ c ) , \quad \forall x \in \mathbb { R } , \quad ( 3 . 8 )$  for suitable constants  $C _ { \max } , C _ { \text { l i p } } , D , C > 0$  and  $q , c > 0$ .  
3) Starting from (3.2), (3.3), and (3.4), write explicitly the implicit Euler, tamed Euler, and tamed Milstein schemes for (3.1). In the implicit Euler method, write the nonlinear equation that has to be solved at each time step.

4) Implement the three schemes obtained in the previous point and compare their root mean-square errors at final time. Use M = 5000 independent Brownian paths. Since the exact solution is not available, for each path compute a reference terminal value  $X _ { \mathrm { r e f } }$  using the tamed Milstein method on the fine grid  $N _ { \mathrm { r e f } } = 2 ^ { 1 3 } , ~ \Delta t _ { \mathrm { r e f } } = T / N _ { \mathrm { r e f } }$ . Then, for each coarser grid  $N = 2 ^ { 4 } , 2 ^ { 5 } , . . . , 2 ^ { 9 } , . . . , 2 ^ { 9 } ,$  compute the terminal value  $Y _ { N }$  at time  $T = 1$  using respectively the implicit Euler, tamed Euler, and tamed Milstein methods. In the implicit Euler method, solve the scalar nonlinear equation at each time step by Newton’s method, up to a prescribed tolerance. For each method, approximate  $( \mathbb { E } [ | X _ { \mathrm { r e f } } - Y _ { N } | ^ { 2 } ] ) ^ { 1 / 2 }$  by Monte Carlo and plot the three errors as functions of  $\Delta t = T / N$  in logarithmic scale.

## Solution

1) We have Therefore, for x \neq 0,  $b ( x ) = - x ^ 5 .$ 

Hence

$$\operatorname* { l i m } _ { | x | \to \infty } \frac { | b | ( x - ) | } { | x | | } = \lim _ { | x | \to \infty } | x | ^ { 4 } = \infty .$$

Thus the drift coefficient has superlinear growth.

## 2) First, we prove (3.5). Since

we have  $b ( x ) = - x ^ 5 ,$   $( x - y ) ( b ( x ) - b ( y ) ) = - ( x - y ) ( x ^ 5 - y ^ 5 ) .$  The map  $x \mapsto x ^ 5$  is increasing, hence  $( x - y ) ( x ^ 5 - y ^ 5 ) \geqslant 0 .$ 

Therefore, for any  $C _ { \max } > 0$ .  $( x - y ) ( b ( x ) - b ( y ) ) \leqslant 0 \leqslant C _ { \max } | x - y | ^ 2 ,$ 

Second, we prove (3.6). Since

we obtain  $\sigma ( x ) = x ,$   $| \sigma ( x ) - \sigma ( y ) | = | x - y | .$  Thus (3.6) holds with  $C _ { \text { l i p } } = 1$ . Third, we prove (3.7). Since  $b ( x ) - b ( y ) = - ( x ^ 5 - y ^ 5 ) ,$  we have Using  $| b ( x ) - b ( y ) | ^ 2 = | x ^ 5 - y ^ 5 | ^ 2 .$   $x ^ 5 - y ^ 5 = ( x - y ) ( x ^ 4 + x ^ 3 y + x ^ 2 y ^ 2 + x y ^ 3 + y ^ 4 ) ,$  we obtain  $| b ( x ) - b ( y ) | ^ 2 = | x - y | ^ 2 | x ^ 4 + x ^ 3 y + x ^ 2 y ^ 2 + x y ^ 3 + y ^ 4 | ^ 2 .$  By the triangle inequality,  $| x ^ 4 + x ^ 3 y + x ^ 2 y ^ 2 + x y ^ 3 + y ^ 4 | \leqslant | x | ^ 4 + | x | ^ 3 | y | + | x | ^ 2 | y | ^ 2 + | x | | y | ^ 3 + | y | ^ 4 .$ 

## By Young’s inequality,

$$| x | ^ 3 | y | \leq \frac { 3 } { 4 } | x | ^ 4 + \frac { 1 } { 4 } | y | ^ 4 , \quad | x | ^ 2 | y | ^ 2 \leqslant \frac { 1 } { 2 } | x | ^ 4 + \frac { 1 } { 2 } | y | ^ 4 , \quad | x | | y | ^ 3 \leq \frac { 1 } { 4 } | x | ^ 4 + \frac { 3 } { 4 } | y | ^ 4 .$$

## Therefore,

|              | \$  x   ^ 4 +   x   ^ 3   y   +   x   ^ 2   y   ^ 2 +   x     y   ^ 3 +   y   ^ 4 <   x   ^ 4   x   ^ 4 + \frac { 1 } { 4 }   y   ^ 4 ) + \left ( \frac { 1 } { 2 }   x   ^ 4 \right ) + \left ( \frac { 1 } { 4 }   x   ^ 4 + \frac { 3 } { 4 }   x   ^ 4 + \frac { 3 } { 4 }   y   ^ 4 \right ) +   y   ^ 4\$ \$= \frac { 5 } { 2 }   x   ^ 4 + \frac { 5 } { 2 }   y   ^ 4 = \frac { 5 } { 2 } (   x   ^ 4 +   y   ^ 4 ) .\$ |
|--------------|---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| Hence        | \$  x ^ 4 + x ^ 3 y + x ^ 2 y ^ 2 + x y ^ 3 + y ^ 4   ^ 2 \leqslant \frac { 2 5 } { 4 } (   x   ^ 4 +   y   ^ 4 ) ^ 2 .\$                                                                                                                                                                                                                                                                                                       |
|              | \$(   x   ^ 4 +   y   ^ 4 ) ^ 2 \leq 2 (   x   ^ 8 +   y   ^ 8 ) ,\$                                                                                                                                                                                                                                                                                                                                                            |
| Using we get | \$  b ( x ) - b ( y )   ^ 2 \leq \frac { 2 5 } { 2 } (   x   ^ 8 +   y   ^ 8 )   x - y   ^ 2 .\$                                                                                                                                                                                                                                                                                                                                |
| Thus         | \$  b ( x ) - b ( y )   ^ 2 \leq \frac { 2 5 } { 2 } ( 1 +   x   ^ 8 +   y   ^ 8 )   x - y   ^ 2 .\$                                                                                                                                                                                                                                                                                                                            |

Therefore (3.7) holds with  $D = \frac { 2 5 } { 2 }$  and  $q = 8$ .

Finally, we prove (3.8). Since

we have  $b ' ( x ) = - 5 x ^ 4 ,$   $| b ' ( x ) | = 5 | x | ^ 4 \leq 5 ( 1 + | x | ^ 4 ) .$ 

Thus (3.8) holds with C = 5 and c = 4.

3) For the implicit Euler method, applying (3.2) to (3.1) gives

Equivalently, if then  $Y _ { n + 1 }$  is the solution of  $Y _ { n + 1 } = Y _ n - \Delta t Y _ { n + 1 } ^ 5 + Y _ n \Delta W _ n .$   $v _ n = Y _ n + Y _ n \Delta W _ n ,$   $x + \Delta t x ^ 5 - v _ n = 0 .$ 

For the tamed Euler method, applying (3.3) gives

$$Y _ { n + 1 } = Y _ n - \frac { \Delta V _ n ^ n } { 1 + \Delta U _ { 1 } ^ n } + Y _ n \Delta W _ n .$$

## For the tamed Milstein method, we first compute

$$L ^ 1 \sigma ( x ) = \sigma ( x ) \sigma ' ( x ) = x .$$

Therefore, applying (3.4) gives

$$Y _ { n + 1 } = Y _ n - \frac { \Delta Y _ n ^ 2 } { 1 + \Delta t | Y _ n | ^ 3 } + Y _ n \Delta W _ n + \frac { 1 } { 2 } Y _ n ( ( \Delta W _ n ) ^ 2 - \Delta t ) .$$

4) The numerical results are shown in Figure 2. The implicit Euler and tamed Euler methods exhibit a root mean-square error of order approximately 1/2, while the tamed Milstein method exhibits a root mean-square error of order approximately 1.

## „„., Implicit Euler, tamed Euler and tamed Milstein methods

--Implicit Euler, rate 0.57 --Tamed Euler, rate 0.64 -Tamed Milstein, rate 1.09 --- A 12 - A 12 At 102 At 101

Figure 2: Root mean-square errors for the implicit Euler, tamed Euler, and tamed Milstein methods applied to (3.1).

## Exercise 4.

Consider the Langevin SDE on [0,1]

$$d X ( t ) = ( X ( t ) - \| X ( t ) \| ^ 2 X ( t ) ) d t + d W ( t ) , \quad ( 4 . 1 )
X ( 0 ) = 0 ,$$

where  $X ( t ) \in \mathbb { R } ^ { d }$  and  $W ( t )$  is a d-dimensional Brownian motion. This is an example of a multidimensional SDE with a drift coefficient which is superlinearly growing and non-globally Lipschitz continuous.

We recall the following numerical schemes for the multidimensional SDE

$$d X ( t ) = b ( X ( t ) ) d t + \sigma ( X ( t ) ) d W ( t ) .$$

The implicit Euler method is defined by

$$Y _ { n + 1 } = Y _ n + \Delta t b ( Y _ { n + 1 } ) + \sigma ( Y _ n ) \Delta W _ n .$$

The tamed Euler method is defined by

$$Y _ { n + 1 } = Y _ n + \frac { \Delta b ( V _ n ) } { 1 + \Delta h ( W _ n ) \| } + \sigma ( Y _ n ) \Delta W _ n . \quad ( 4 . 3 )$$

1) Show that the drift coefficient  $b ( x ) = x - \| x \| ^ 2 x$  has superlinear growth, in the sense that

(2)

Show also that b is not globally Lipschitz continuous.

2) Starting from (4.2) and (4.3), write explicitly the implicit Euler and tamed Euler schemes for (4.1). In the implicit Euler method, write the nonlinear equation that has to be solved at each time step.  
3) Set d = 10. Implement the two schemes obtained in the previous point and compare their root meansquare errors at final time. Use M = 5000 independent Brownian paths. Since the exact solution is

not available, for each path compute a reference terminal value X\_{mt}, using the tamed Euler method on the fine grid  $N _ { \mathrm { r e f } } = 2 ^ { 1 3 }$  ,  $\Delta t _ { \mathrm { r e f } } = T / N _ { \mathrm { r e f } }$ . Then, for each coarser grid  $N = 2 ^ 4 , 2 ^ 5 , . . . , 2 ^ 9$  , compute the terminal value  $Y _ N$  at time  $T = 1$  using respectively the implicit Euler and tamed Euler methods. In the implicit Euler method, solve the nonlinear equation at each time step by Newton’s method, up to a prescribed tolerance. For each method, approximate  $( \mathbb { E } [ \| X _ { \mathrm { r e f } } - Y _ { N } \| ^ { 2 } ] ) ^ { 1 / 2 }$  by Monte Carlo and plot the two errors as functions of  $\Delta t = T / N$  in logarithmic scale.

## Solution

1) Let  $b ( x ) = x - \| x \| ^ 2 x = ( 1 - \| x \| ^ 2 ) x .$  Then, for x = 0, \$10-1-1). Therefore, Moreover,  $\nabla b ( x ) = ( 1 - \| x \| ^ 2 ) I - 2 x x ^ T ,$ 

whose norm is unbounded as  $\| x \| \to \infty$ . Hence  $b$  is not globally Lipschitz continuous.

## 2) For the implicit Euler method, applying (4.2) gives

 $Y _ { n + 1 } = Y _ n + \Delta t ( Y _ { n + 1 } - \| Y _ { n + 1 } \| ^ 2 Y _ { n + 1 } ) + \Delta W _ n .$  Equivalently, if then Yn41 is the solution of  $v _ n = Y _ n + \Delta W _ n ,$   $( 1 - \Delta t ) x + \Delta t \| x \| ^ 2 x - v _ n = 0 .$ 

For the tamed Euler method, applying (4.3) gives

3) The numerical results are shown in Figure 3.

## Langevin equation

|     | -- Implicit Euler, rate 0.97 -Tamed Euler, rate 1.04 ---At |      |
|-----|------------------------------------------------------------|------|
| 102 |                                                            | 10-1 |
| At  |                                                            |      |

Figure 3: Root mean-square errors for the implicit Euler and tamed Euler methods applied to (4.1).