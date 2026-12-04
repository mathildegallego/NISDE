## Series 7 - October 28, 2026

## Exercise 1.

For an SDE in [0, T] of the form

 $d X ( t ) = f ( X ( t ) ) d t + g ( X ( t ) ) d W ( t ) ,$   $X ( 0 ) = X _ 0 ,$  \_pan) ) consider the Euler–Maruyama method  $X _ n = X _ { n - 1 } + f ( X _ { n - 1 } ) \Delta t + g ( X _ { n - 1 } ) ( W ( t _ n ) - W ( t _ { n - 1 } ) ) ,$  and the Milstein scheme

$$X _ n = X _ { n - 1 } + f ( X _ { n - 1 } ) \Delta t + g ( X _ { n - 1 } ) ( W ( t _ n ) - W ( t _ { n - 1 } ) )$$

$$+ \frac { 1 } { 2 } g ' ( X _ { n - 1 } ) g ( X _ { n - 1 } ) ( ( W ( t _ n ) - W ( t _ { n - 1 } ) ) ^ 2 - \Delta t ) .$$

Apply the two schemes to the SDE (1.1) setting the final time  $T = 1 ,$  the initial condition  $X _ { 0 } = 1$  and the functions  $f ( x ) = \lambda x , \, g ( x ) = \mu x$  with  $\lambda = 2 , \, \mu = 1$ . Compute numerically the strong order of convergence of the methods. Choose different step sizes  $\Delta t = 2 ^ { - i }$  with  $i = 5 , . . . , 1 0$  and approximate the expectations using  $M = 1 0 ^ { 4 }$  realizations of the Brownian motion.

## Solution

The plots are given in Figure 2.

•-Euler-Maruyama »- Milstein - - -Order 1/2 - - -Order 1

Strong order

103  $\Delta \mathbf { t }$  10 2

Figure 1: Strong orders of convergence for the Euler-Maruyama and Milstein schemes.

## Exercise 2.

Let  $a \in \mathbb { R }$  and consider the SDE on  $[ 0 , T ]$   $d X ( t ) = b ( X ( t ) ) d t + \sigma ( X ( t ) ) d W ( t ) ,$  - - (2.1)

with  $b ( x ) = - \frac 1 2 a ^ 2 x$ ,  $\sigma ( x ) = a \sqrt { 1 - x ^ 2 }$  and initial condition  $X ( 0 ) = X _ 0$ .

 $i )$  Assume  $X _ { 0 } \in ( - 1 , 1 ) ,$  and define

$$\tau : = \operatorname { i n f } \left \{ t \geq 0 : a W ( t ) + \operatorname { a r c s i n } ( X _ 0 ) \in \left \{ - \frac { \pi } { 2 } , \frac { \pi } { 2 } \right \} \right \} .$$

Verify that, on the interval  $[ 0 , \tau \wedge T ]$ , the Itô solution of equation (2.1) is given by

$$X ( t ) = \sin ( a W ( t ) + \operatorname { a r c s i n } ( X _ 0 ) ) .$$

ii) Write the Milstein scheme for equation (2.1) and the corresponding derivative-free scheme where  $\sigma ' ( X _ { n } )$  is replaced by

$$c(Z{})=(X{n})$$

Consider the following two choices for the supporting points:

$$Z _ n = \widehat { Z } _ n = X _ n + b ( X _ n ) \Delta t + \sigma ( X _ n ) \sqrt { \Delta t } ,
_{n=Z_n=X{n+\sigma(X{n}) {}.$$

 $i i i )$  Implement the schemes above and verify that they all have strong order of convergence 1. Set  $a = 0 . 5 ,$   $X _ 0 = 0 , T = 0 . 5$ . Choose different step sizes  $\Delta t = 2 ^ { - i } T$  with  $i = 2 , . . . , 8$  and approximate the expectations using  $M = 1 0 ^ 4$  realizations of the Brownian motion. What difference do you notice between the three schemes?

## Solution

i) Applying Itô’s formula to X(t) yields the result. ii) The Milstein scheme is given by

$$X _ { n + 1 } = X _ n - \frac { 1 } { 2 } a ^ 2 X _ n \Delta t + a \sqrt { 1 - X _ n ^ 2 } A W _ n - \frac { 1 } { 2 } a ^ 2 \sqrt { 1 - X _ n ^ 2 } \frac { X _ n } { \sqrt { 1 - X _ n ^ 2 } } ( ( \Delta W _ n ) ^ 2 - \Delta t )
= X _ n - \frac { 1 } { 2 } a ^ 2 X _ n \Delta t + a \sqrt { 1 - X _ n ^ 2 } \Delta W _ n - \frac { 1 } { 2 } a ^ 2 X _ n ( ( A W _ n ) ^ 2 - \Delta t ) \quad ( 2 . 3 )
= X _ n + a \sqrt { 1 - X _ n ^ 2 } \Delta W _ n - \frac { 1 } { 2 } a ^ 2 X _ n ( A W _ n ) ^ 2 .$$

The supporting values are  $\tilde { Z } _ n = X _ n - \frac { 1 } { 2 } a ^ 2 X _ n \Delta t + a \sqrt { 1 - X _ n ^ 2 } \sqrt { \Delta t } , \quad ( 2 . 4 )$   $\widetilde { Z } _ n = X _ n + a \sqrt { 1 - X _ n ^ 2 } \sqrt { \Delta t } .$ 

We then replace them in the definition of the derivative-free Milstein scheme

$$X _ { n + 1 } = X _ n - \frac { 1 } { 2 } a ^ 2 X _ n \Delta t + a \sqrt { 1 - X _ n ^ 2 } \Delta W _ n + \frac { a } { 2 \sqrt { A _ 1 } } ( \sqrt { 1 - Z _ n ^ 2 } - \sqrt { 1 - X _ n ^ 2 } ) ( ( A W _ n ) ^ 2 - \Delta t ) , \quad ( 2 . 5 )$$

where  $Z _ n = \widehat { Z } _ n$  gives the first derivative-free scheme, and  $Z _ n = \widetilde { Z } _ n$  gives the second one. ii) The plot given in Figure 2 shows that the convergence rate is maintained in both the derivative free versions. Nonetheless, the constant is slightly smaller for the original version. Errors with the supporting value  $\widetilde { Z }$  and  $\tilde { Z }$  are approximately the same, even though for  $\widehat { Z }$  they are slightly lower.

## Exercise 3.

Figure 2: Order of convergence of the Milstein scheme, its derivative-free variants, and the strong order 1.5 method when applied to discretize SDE (2.1).

## Consider the SDE on [0,1]

$$d X ( t ) = - \frac { 1 } { 2 } X ( t ) d t + X ( t ) d W _ 1 ( t ) + X ( t ) d W _ 2 ( t ) ,$$

with initial condition X(0) = 1. Does this problem have commutative noise? Give the exact solution and compute the numerical solution employing the Milstein scheme. Verify that it has strong order of convergence 1. Choose different step sizes  $\Delta t = 2 ^ { - i }$  with  $i = 2 , . . . , 8$  and approximate the expectations using  $M = 1 0 ^ 4$  realizations of the Brownian motion.

## Solution

Let us write (3.1) in the general form  $d X ( t ) = b ( X ( t ) ) d t + \sigma ^ 1 ( X ( t ) ) d W _ 1 ( t ) + \sigma ^ 2 ( X ( t ) ) d W _ 2 ( t ) .$  We have  $\sigma ^ 1 ( x ) = \sigma ^ 2 ( x ) = x$  , hence  $\sigma ^ 1 ( x ) ( \sigma ^ 2 ( x ) ) ^ \prime = \sigma ^ 2 ( x ) ( \sigma ^ 1 ( x ) ) ^ \prime = x$  and the noise is commutative. In order to compute the exact solution we define

$$\overline { W } ( t ) = \frac { 1 } { \sqrt { 2 } } ( W _ 1 ( t ) + W _ 2 ( t ) ) ,$$

which is a Brownian motion. Hence, we can rewrite the equation as

whose exact solution is

$$\mathrm { d } X ( t ) = - \frac { 1 } { 2 } X ( t ) \mathrm { d } t + \sqrt { 2 } X ( t ) \mathrm { d } \overline { W } ( t ) ,
X ( t ) = e ^ { - \frac { 3 } { 2 } t + \sqrt { 2 W } ( t ) } = e ^ { - \frac { 3 } { 2 } t + W _ 1 ( t ) + W _ 2 ( t ) } .$$

The Milstein–Platen scheme for this problem is given by

$$X _ { n + 1 } = X _ n \left [ 1 - \frac { 1 } { 2 } h + I _ n ( 1 ) + I _ n ( 2 ) + I _ n ( 1 , 1 ) + I _ n ( 2 , 2 ) + ( I _ n ( 1 , 2 ) + I _ n ( 2 , 1 ) ) \right ] ,$$

where

$$I _ n ( 1 ) = \int _ 0 ^ { t _ { n + 1 } } d W _ 1 ( s _ 1 ) = \Delta _ n W _ 1 , \qquad I _ n ( 2 ) = \int _ 0 ^ { t _ { n + 1 } } d W _ 2 ( s _ 1 ) = \Delta _ n W _ 2 ,
I _ n ( 1 , 1 ) = \int _ 0 ^ { t _ n + 1 } \int _ 0 ^ { t _ n } d W _ 1 ( s _ 2 ) d W _ 1 ( s _ 2 ) = \frac { ( \Delta _ n W _ 1 ) ^ 2 - h } { 2 } ,$$

10-1

10 102 At Milstein Order 1 10-1

Figure 3: Order of convergence of the Milstein scheme applied to (3.1).

and

$$I _ n ( 1 , 2 ) + I _ n ( 2 , 1 ) = \int _ a ^ { t _ { t + 1 } } \int _ a ^ { t _ { t + 1 } } d W _ 1 ( x _ 2 ) d W _ 2 ( s _ 1 ) + \int _ 0 ^ { t _ { t - 1 } } \int _ a ^ { t _ { t - 1 } } d W _ 2 ( s _ 2 ) d W _ 1 ( s _ 2 ) } = \Delta _ 0 W _ 1 \Delta _ n W _ 2 .$$

The plot is then given in Figure 3 and shows that the strong order of convergence is 1.

## Exercise 4.

Show that the stochastic Heun method

$$Y _ { n + 1 } = Y _ n + \frac { 1 } { 2 } ( b ( Y _ n , t _ n ) + b ( \bar { Y } _ n , t _ n ) ) \Delta t + \frac { 1 } { 2 } ( \sigma ( Y _ n , t _ n ) + \sigma ( \bar { Y } _ n , t _ n ) ) \Delta W _ n
\bar { Y } _ n = Y _ n + b ( Y _ n , t _ n ) \Delta t + \sigma ( Y _ n , t _ n ) \Delta W _ n$$

with fixed time step  $\Delta t$ , i.e.  $t _ n = n \Delta t$  for all  $n$ , is not consistent when applied to the SDE  $d X ( t ) = 2 X ( t ) d W ( t )$ ,  $t > 0 , \ X ( 0 ) = 1 .$ 

Hint: show that  $\mathbb { E } [ X ( t ) ] = 1$  for all  $t \geqslant 0 ,$  whereas  $\mathbb { E } [ Y _ { n } ] { \neq } 1$  as  $\Delta t \rightarrow 0$ .

## Solution

Consider the SDE  $d X ( t ) = 2 X ( t ) d W ( t ) , \ t > 0 , \quad X ( 0 ) = 1 ,$  which we may write in integral form as

$$X ( t ) = 1 + \int _ 0 ^ t 2 X ( s ) d W ( s ) .$$

By the martingale property of the Itô integral we obtain

$$\mathbb { E } [ X ( t ) ] = 1 + \mathbb { E } \left [ \int _ 0 ^ t 2 X ( s ) d W ( s ) \right ] = 1 + 0 = 1 \quad \text { f r a l l } t \geq 0 .$$

## The stochastic Heun method applied to this SDE is

$$Y _ { n + 1 } = Y _ n + \frac { 1 } { 2 } \Delta W _ n [ 2 Y _ n + 2 ( Y _ n + 2 \Delta W _ n Y _ n ) ] = Y _ n [ 1 + 2 \Delta W _ n + 2 ( \Delta W _ n ) ^ 2 ] .$$

## Hence

$$Y _ n = \prod _ { j = 0 } ^ { n - 1 } ( 1 + 2 \Delta W _ j + 2 ( \Delta W _ j ) ^ 2 ) .$$

## Since the factors are independent, on taking expectations we have

$$\mathbb { E } [ Y _ n ] = \prod _ { j = 0 } ^ { n - 1 } \mathbb { E } [ | 1 + 2 A W _ j + 2 ( \Delta W _ j ) ^ 2 ] = \prod _ { j = 0 } ^ { n - 1 } ( 1 + 2 A t ) = ( 1 + 2 A t ) ^ n .$$

If we consider the limit  $\Delta t \rightarrow 0$  for fixed  $t _ { n } = n \Delta t$ , then

$$\mathbb { E } [ Y _ n ] = e ^ { 2 t _ n } + O ( \Delta t ) .$$

So the stochastic Heun method does not converge (neither weakly nor strongly) for this simple example. Therefore, the method is not consistent.

## Exercise 5.

Let  $b > 0 , \sigma \in \mathbb { R }$  and  $X _ 0 \in \mathbb { R }$  and consider the Langevin equation

$$d X ( t ) = - b X ( t ) d t + \sigma \mathrm { d } W ( t ) , \quad t \in [ 0 , T ] ,
X ( 0 ) = X _ 0 .$$

Remark. The solution X(t) is also called the Ornstein-Uhlenbeck process.

i) Solve equation (5.1).

 $i i$ ) Verify that  $\lim _ { t \rightarrow \infty } \mathbb { E } [ X ( t ) ] = 0$  and  $\lim _ { t \rightarrow \infty } \nabla \arctan ( X ( t ) ) = \frac { \sigma ^ 2 } { 2 b }$  and the distribution of the limit random variable  $X ( \infty )$  is  $\mathcal { N } ( 0 , \frac { \sigma ^ 2 } { 2 b } )$ .

Remark. The limit distribution is still  $\mathcal { N } ( 0 , \frac { \sigma } { 2 n } )$  if  $X _ { 0 }$  is a Gaussian random variable independent of the Brownian motion.

The stochastic  $\theta$ -method applied to the SDE

$$d X ( t ) = f ( t , X ( t ) ) d t + g ( t , X ( t ) ) d W ( t ) ,
X ( 0 ) = X _ 0 ,$$

is defined for  $\theta \in [ 0 , 1 ]$  and a partition  $P = \{ 0 = t _ 0 < t _ 1 < . . . < t _ N = T \}$  of size  $\Delta t$  as

$$X _ { n + 1 } = X _ n + f ( t _ n , X _ n ) \Delta t ( 1 - \theta ) + f ( t _ { n + 1 } , X _ { n + 1 } ) \Delta t \theta + g ( t _ n , X _ n ) ( W ( t _ { n + 1 } ) - W ( t _ n ) ) .$$

For a given  $\epsilon > 0$ , set  $T = 1 , \sigma = \sqrt { 2 / \epsilon }$ ,  $b = 1 / \epsilon$  and  $X _ 0 = 1$  and apply the  $\theta$ -method to approximate the solution X(t) of (5.1).

 $i i i )$  Set  $\epsilon = 1 / 2 0 . \,$  Approximate the solution of equation (5.1) employing the  $\theta$ -method with  $\theta = 0 , 1 / 2 , 1$  and uniform partitions  $P _ k = \{ 0 = t _ 0 < t _ 1 < . . . < t _ { N _ k } = 1 \}$  with  $N _ k = 2 ^ k$  and  $k = 2 , 4 , 6$ . Verify that the \theta-method with \$\theta = 0 is unstable for large values of At. iv) Consider a uniform partition  $P = \{ 0 = t _ 0 < t _ 1 < . . . < t _ N = 1 \}$  with  $N = 2 ^ 6$  . For  $\epsilon = 1 / 2 0 , 1 / 4 0 , 1 / 6 0$  approximate the probability density function  $f$  of  $X _ N$  employing the  $\theta$ -method with  $\theta = 0 , 1 / 2 , 1$ . Verify that the  $\theta$ -method with  $\theta = 1 / 2$  is the only one which preserves the limit distribution  $N ( 0 , \frac { \sigma } { \rightarrow } )$ . Hint. In order to approximate the density function  $f$  of  $X _ { N } ,$  make a histogram of  $X _ { N }$  for  $M = 1 0 ^ { 4 }$  independent sample paths and normalize it so that  $\int _ { \text { p } } f \mathrm { d } x = 1$ .  $v ) \,$  Compute the limit distribution of  $X _ { N }$  for  $N \to \infty$  for a partition of fixed size  $\Delta t$  and verify the statement of point iv). Is there any constraint on  $\Delta t$  for  $X _ { N }$  to converge to a limit random variable ?

## Solution

We have

$$X ( t ) = X _ 0 e ^ { - k t } + \sigma \int _ 0 ^ t e ^ { - k t ( - s ) } d W ( s ) .$$

Let us prove  $i i )$  in the case of the remark. Using the Itô integral property we have  $\mathbb { E } ( X ( t ) ) = e ^ { - b t } \mathbb { E } ( X _ { 0 } )$  and clearly  $\lim _ { t \rightarrow \infty } \mathbb { E } ( X ( t ) ) = 0$ . Now, using the independence of X0 and  $W$ , we compute

$$\mathbb { E } ( X ( t ) ^ 2 ) = e ^ { - 2 b t } \mathbb { E } ( X _ 0 ^ 2 ) + 2 \sigma e ^ { - b t } \mathbb { E } ( X _ 0 ) \mathbb { E } ( \int _ 0 ^ t e ^ { - b ( t - s ) } d W ( s ) ) + \sigma ^ 2 \mathbb { E } ( \left ( \int _ 0 ^ t e ^ { - b ( t - s ) } d W ( s ) \right ) ^ 2 ) .$$

## It integral property gives E ( e-11 - W (s) = 0 and It isometry implies

$$\mathbb { E } \left ( \left ( \int _ 0 ^ t e ^ { - t _ 1 t - s } d W ( s ) \right ) ^ 2 \right ) = \int _ 0 ^ t e ^ { - 2 h t t - s } d s = \frac { 1 } { 2 b } ( 1 - e ^ { - 2 h t } ) .$$

## Hence, we have

$$\text { V a r } ( X ( t ) ) = \mathbb { E } ( X ( t ) ^ 2 ) - \mathbb { E } ( X ( t ) ) ^ 2 = e ^ { - 2 b t } \mathbb { E } ( X _ 0 ^ 2 ) + \frac { \sigma ^ 2 } { 2 b } ( 1 - e ^ { - 2 h t } ) \frac { t \rightarrow \infty } { 2 b } \frac { o ^ 2 } { 2 b } .$$

As an  $\mathrm { L } ^ { 2 }$  limit of a Gaussian process, the distribution of the limit random variable  $X _ { \infty }$  is  $\mathcal { N } ( 0 , \frac { \sigma } { \sigma } ) .$  The plots are given in Figures 4 and 5.

| 400 | , h =0.25 | =0, h =0.0625 | \$\theta = 0 , \, h = 0 . 0 1 5 6 2 5\$ |
|-----|-----------|---------------|-----------------------------------------|
|-----|-----------|---------------|-----------------------------------------|

0.5 -0.5 0.5  $\theta = 0 . 5 , h = 0 . 0 6 2 5$  0.5 0.5  $\theta = 0 . 5 , h = 0 . 0 1 5 6 2 5$  1 ur 0.5

0.5 0.5

Figure 4: Approximation of the solution of equation (5.1) employing the  $\theta$ -method for different values of  $\theta$  and At.

| 0.4 | 0, \epsilon =0.05             | 0.4   | \theta =0, \epsilon =0.025   | 0.4  | \theta =0, \epsilon =0.016667   |
|-----|-------------------------------|-------|------------------------------|------|---------------------------------|
| 0.3 |                               | 0.3   |                              | 0.3  |                                 |
| 0.2 |                               | 0.2   |                              | 0.2  |                                 |
| 0.1 |                               | 0.1   |                              | 0.1  |                                 |
| 0   | -2 0 2 4                      | 0 0.5 |                              | o -5 |                                 |
| 0.5 | \$\theta =0.5, \epsilon =0.05 |       | \theta =0.5, \epsilon =0.025 | 0.5  | \theta =0.5, \epsilon =0.016667 |
| 0.4 |                               | 0.4   |                              | 0.4  |                                 |
| 0.3 |                               | 0.3   |                              | 0.3  |                                 |
| 0.2 |                               | 0.2   |                              | 0.2  |                                 |
| 0.1 |                               | 0.1   |                              | 0.1  |                                 |
| 0   | 4                             | 0     | 0                            | 4    |                                 |
| 0.5 | \$\theta=1,\epsilon=0.05\$    | 0.5   | \theta =1, \epsilon =0.025   | 0.5  | \$\theta =1, \epsilon =0.016667 |
| 0.4 |                               | 0.4   |                              |      |                                 |
| 0.2 |                               | 0.2   |                              |      |                                 |
| 0.1 |                               |       |                              |      |                                 |

Figure 5: Approximation of the limit distribution employing the  $\theta$ -method for different values of  $\theta$  and  $\epsilon .$ 

For the last point, consider the sequence of random variables  $\{ X _ { n } \} _ { n = 0 } ^ { N }$  obtained using a stochastic theta method. If  $X _ { 0 }$  is a Gaussian random variable independent of the Brownian increments, for all  $n$  one has that X\_{n is a sum of independent Gaussian random variables and therefore a Gaussian random variable. We know from a previous exercise that the limit distribution  $X _ { \infty }$  is also Gaussian if  $\mathbb { E } [ X _ { N } ]$  and  $\mathrm { V a r } [ X _ { N } ]$  converge to limit values. Therefore, let us compute the first two moments to completely characterize X\_. For this case we have

$$X _ { n + 1 } = X _ n - b \theta X _ { n + 1 } \Delta t - b ( 1 - \theta ) X _ n \Delta t + \sigma \Delta W _ n \quad ( 5 . 2 )$$

which is equivalent to

Taking the expectation in (5.3) one gets

if  $\left | \frac { 1 - b ( 1 - a ) \Delta t } { 1 + b \beta + 1 } \right |$  and does not converge to a finite value otherwise. The previous condition is equivalent to

N

 $\mathbb { E } [ X _ { n + 1 } ] = \mathbb { E } [ X _ n ] \frac { ( 1 - b ( 1 - \theta ) \Delta t ) } { ( 1 + b / 2 ( t ) \Delta t ) }$  (5.4)  $= \mathbb { E } [ X _ 0 ] \left ( \frac { ( 1 - b ( 1 - \theta ) \Delta t ) } { ( 1 + b \rho \Delta t ) } \right ) ^ n \rightarrow 0 , \quad n \rightarrow \infty ,$  - - - (5.5)

$$\mathbb { E } [ X _ { n + 1 } ^ 2 ] = \mathbb { E } [ X _ n ^ 2 ] \left ( \frac { ( 1 - b ( 1 - \theta ) \Delta t ) } { ( 1 + b / \lambda ) ( \lambda t ) } \right ) ^ 2 + \sigma ^ 2 \frac { \Delta t } { ( 1 + b \theta _ 0 \Delta t ) ^ 2 }$$

## ( ) (ا) (ا )

(5.6)

Therefore, for fixed At, and under condition (5.5), the limit for n →\infty is

 $\lim _ { n \rightarrow \infty } \mathbb { E } [ X _ { n + 1 } ^ 2 = \frac { 1 } { ( 1 + b \theta \Delta t + 1 - b ( 1 - \theta ) \Delta t ) ( 1 + b \theta \Delta t - 1 + b ( 1 - \theta ) \Delta t ) } ^ { \sigma ^ 2 } \Delta t .$  1 - ◦ (67) \* சாத் த

We see that for t= {y} a X{}]= {} = Var (0)], hence X {}~X () for = 0,1 this is true only asymptotically when  $\bar { \Delta } t \rightarrow 0$ .