## Series 7 - October 28, 2026

## Exercise 1.

For an SDE in [0, T] of the form

 $d X ( t ) = f ( X ( t ) ) d t + g ( X ( t ) ) d W ( t ) ,$   $X ( 0 ) = X _ 0 ,$  -

consider the Euler–Maruyama method

$$X _ n = X _ { n - 1 } + f ( X _ { n - 1 } ) \Delta t + g ( X _ { n - 1 } ) ( W ( t _ n ) - W ( t _ { n - 1 } ) ) ,$$

and the Milstein scheme

(1)

Apply the two schemes to the SDE (1.1) setting the final time  $T = 1 ,$  the initial condition  $X _ { 0 } = 1$  and the functions  $f ( x ) = \lambda x , \, g ( x ) = \mu x$  with  $\lambda = 2 , \, \mu = 1$ . Compute numerically the strong order of convergence of the methods. Choose different step sizes  $\Delta t = 2 ^ { - i }$  with  $i = 5 , . . . , 1 0$  and approximate the expectations using  $M = 1 0 ^ { 4 }$  realizations of the Brownian motion.

## Exercise 2.

Let  $a \in \mathbb { R }$  and consider the SDE on  $[ 0 , T ]$ 

 $\mathrm { d } X ( t ) = b ( X ( t ) ) d t + \sigma ( X ( t ) ) \mathrm { d } W ( t ) ,$  - - \_ (2.1)

with  $b ( x ) = - \frac { 1 } { 2 } a ^ { 2 } x , \, \sigma ( x ) = a \sqrt { 1 - x ^ { 2 } }$  and initial condition  $X ( 0 ) = X _ { 0 }$ .

 $i )$  Assume  $X _ { 0 } \in ( - 1 , 1 ) ,$  and define

$$\tau : = \operatorname { i n f } \left \{ t \geq 0 : a W ( t ) + \operatorname { a r c s i n } ( X _ 0 ) \in \left \{ - \frac { \pi } { 2 } , \frac { \pi } { 2 } \right \} \right \} .$$

Verify that, on the interval  $[ 0 , \tau \wedge T ]$ , the Itô solution of equation (2.1) is given by  $X ( t ) = \sin ( a W ( t ) + \operatorname { a r c s i n } ( X _ 0 ) ) .$ 

ii) Write the Milstein scheme for equation (2.1) and the corresponding derivative-free scheme where  $\sigma ' ( X _ { n } )$  is replaced by

$$\frac { \sigma ( Z _ n ) - \sigma ( X _ n ) } { \dots }$$

A

Consider the following two choices for the supporting points:

 $Z _ n = \widehat { Z } _ n = X _ n + b ( X _ n ) \Delta t + \sigma ( X _ n ) \sqrt { \Delta t } ,$   $_n=Zn=X_n+(X{n} {}.$  - -

iii) Implement the schemes above and verify that they all have strong order of convergence 1. Set a = 0.5,  $X _ { 0 } = 0 , \, T \, = \, 0 . 5 . \,$  Choose different step sizes  $\Delta t \, = \, 2 ^ { - i } T$  with  $i \, = \, 2 , . . . , 8$  and approximate the expectations using  $M = 1 0 ^ 4$  realizations of the Brownian motion. What difference do you notice between the three schemes?

## Exercise 3.

Consider the SDE on [0, 1]

$$d X ( t ) = - \frac { 1 } { 2 } X ( t ) d t + X ( t ) d W _ 1 ( t ) + X ( t ) d W _ 2 ( t ) ,$$

with initial condition X(0) = 1. Does this problem have commutative noise? Give the exact solution and compute the numerical solution employing the Milstein scheme. Verify that it has strong order of convergence 1. Choose different step sizes  $\Delta t = 2 ^ { - i }$  with  $i = 2 , . . . , 8$  and approximate the expectations using  $M = 1 0 ^ 4$  realizations of the Brownian motion.

## Exercise 4.

Show that the stochastic Heun method

$$Y _ { n + 1 } = Y _ n + \frac { 1 } { 2 } ( b ( Y _ n , t _ n ) + b ( \bar { Y } _ n , t _ n ) ) \Delta t + \frac { 1 } { 2 } ( \sigma ( Y _ n , t _ n ) + \sigma ( \bar { Y } _ n , t _ n ) ) \Delta W _ n
\bar { Y } _ n = Y _ n + \bar { b } ( Y _ n , t _ n ) \Delta t + \sigma ( Y _ n , t _ n ) \Delta W _ n$$

with fixed time step  $\Delta t$  , i.e.  $t _ n = n \Delta t$  for all  $n ,$  is not consistent when applied to the SDE  $d X ( t ) = 2 X ( t ) d W ( t )$ ,  $t > 0 , \ X ( 0 ) = 1 .$ 

$$H i n t :$ show that $\mathbb { E } [ X ( t ) ] = 1$ for all $t \geqslant 0 ,$ whereas $\mathbb { E } [ Y _ { n } ] { \sqrt { 1 } }$ as $\Delta t \rightarrow 0 .$$

## Exercise 5.

Let  $b > 0 , \sigma \in \mathbb { R }$  and  $X _ { 0 } \in \mathbb { R }$  and consider the Langevin equation

- AX(t) = b(t)dt + od W (t), t€ [0, T], - 6.)  $X(t)=X_{0}.$ 

Remark. The solution X(t) is also called the Ornstein-Uhlenbeck process.

i) Solve equation (5.1).

ii) Verify that  $\lim _ { t \rightarrow \infty } \mathbb { E } [ X ( t ) ] = 0$  and  $\lim _ { t \rightarrow \infty } \text { V a r } ( X ( t ) ) = \frac { \sigma ^ 2 } { 2 b }$  and the distribution of the limit random variable  $X ( \infty )$  is  $\mathcal { N } ( 0 , \frac { \sigma ^ 2 } { 2 n } )$ .

Remark. The limit distribution is still  $\mathcal { N } ( 0 , \frac { \sigma ^ { 2 } } { \partial t } )$  if  $X _ { 0 }$  is a Gaussian random variable independent of the Brownian motion.

The stochastic  $\theta$ -method applied to the SDE

$$d X ( t ) = f ( t , X ( t ) ) d t + g ( t , X ( t ) ) d W ( t ) ,
X ( 0 ) = X _ 0 ,$$

$$X _ { n + 1 } = X _ n + f ( t _ n , X _ n ) \Delta t ( 1 - \theta ) + f ( t _ { n + 1 } , X _ { n + 1 } ) \Delta t \theta + g ( t _ n , X _ n ) ( W ( t _ { n + 1 } ) - W ( t _ n ) ) .$$

For a given  $\epsilon > 0 ,$  set  $T = 1 , \, \sigma = \sqrt { 2 / \epsilon } , \, b = 1 / \epsilon$  and  $X _ { 0 } = 1$  and apply the  $\theta$ -method to approximate the solution X(t) of (5.1).

is defined for  $\theta \in [ 0 , 1 ]$  and a partition  $P = \{ 0 = t _ 0 < t _ 1 < . . . < t _ N = T \}$  of size  $\Delta t$  as

 $i i i )$  Set  $\epsilon = 1 / 2 0 . \ \mathrm { A p p r o x i m a t e }$  the solution of equation (5.1) employing the  $\theta$ -method with  $\theta = 0 , 1 / 2 , 1$  and uniform partitions  $P _ k = \{ 0 = t _ 0 < t _ 1 < . . . < t _ { N _ k } = 1 \}$  with  $N _ k = 2 ^ k$  and  $k = 2 , 4 , 6$ . Verify that the \theta-method with \$\theta= 0 is unstable for large values of At.  $i v ) \,$  Consider a uniform partition  $P = \{ 0 = t _ { 0 } < t _ { 1 } < . . . < t _ { N } = 1 \}$  with  $N = 2 ^ { 6 }$  . For  $\epsilon = 1 / 2 0 , 1 / 4 0 , 1 / 6 0$  approximate the probability density function  $f$  of  $X _ N$  employing the  $\theta$ -method with  $\theta = 0 , 1 / 2 , 1$ . Verify that the  $\theta$ -method with  $\theta = 1 / 2$  is the only one which preserves the limit distribution  $N ( 0 , \frac { \sigma } { \partial t } )$ . Hint. In order to approximate the density function  $f$  of  $X _ { N } ,$  make a histogram of  $X _ { N }$  for  $M = 1 0 ^ { 4 }$  independent sample paths and normalize it so that  $\int _ { \text { p } } f \mathrm { d } x = 1$ .  $v ) \,$  Compute the limit distribution of  $X _ { N }$  for  $N \to \infty$  for a partition of fixed size  $\Delta t$  and verify the statement of point iv). Is there any constraint on  $\Delta t$  for  $X _ { N }$  to converge to a limit random variable ?