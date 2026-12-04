## Series 9 - November 11, 2026

## Exercise 1.

Let  $\{ X _ n \} _ { n \geq 0 }$  be the approximation of SDE

$$d X ( t ) = \lambda X ( t ) d t + \mu X ( t ) d W _ t , \quad t \in [ 0 , T ] ,
X ( 0 ) = X _ 0 ,$$

(a)

obtained employing the \theta-method with time step h. Given h and \theta, we say that the sequence {X\_{n}}{n\_0 is mean-square stable if

 $\lim \mathbb { E } [ X _ n ^ 2 ] = 0$ . n

We define the stability domain as

$$S _ \theta = \left \{ ( p , q ) \in \mathbb { R } ^ 2 : p = h \lambda , \quad q = \sqrt { h } \mu , \quad \lim _ { n \rightarrow \infty } \mathbb { E } [ X _ n ^ 2 ] = 0 \right \} .$$

 $i )$  Compute the stability domain  $S _ { \theta }$  for all  $\theta \in [ 0 , 1 ]$  and plot it for  $\theta = 0 , 1 / 2 , 1$  choosing the axes  $x = h \lambda$  and  $y = h \mu ^ 2$ .

ii) Find a condition on h such that the \theta-method is mean-square stable.

iii) Show that  $S _ \theta \subset S \quad \text { f o r } 0 \leq \theta < \frac { 1 } { 2 } ,$   $S_{0}=Sor={},$  \$S\_0>Sor{1}{}1,

where S is defined as the region of asymptotic stability of (3.1). iv) Show that if the  $\theta$ -method is mean-square stable then  $\lim _ { n \rightarrow \infty } X _ { n } = 0$  in probability.

## Solution

i) The \theta-method applied to (3.1) reads  $X _ { n + 1 } = ( 1 - \lambda h \theta ) ^ { - 1 } ( 1 + \lambda h ( 1 - \theta ) + \mu \Delta W _ n ) X _ n ,$  where  $\Delta W _ n = W ( t _ { n + 1 } ) - W ( t _ n ) \sim N ( 0 , h )$  (we recall that  $h < \frac { 1 } { \sqrt { a } }$  for the well-posedness of the  $\theta$ -method). Since  $X _ n$  and  $\Delta W _ n$  are independent, we have  $\mathbb { E } ( X _ { n + 1 } ^ { 2 } ) = ( 1 - \lambda h \theta ) ^ { - 2 } ( ( 1 + \lambda h ( 1 - \theta ) ) ^ { 2 } + \mu ^ { 2 } h ) \mathbb { E } ( X _ n ^ 2 ) .$  Therefore, we can write  $\mathbb { E } ( X _ n ^ 2 ) = r _ \theta ^ n \mathbb { E } ( X _ 0 ^ 2 )$  , where  $r _ \theta = \frac { ( 1 + \lambda h ( 1 - \theta ) ^ 2 + \mu ^ 2 h } { ( 1 - \lambda b \theta ) ^ 2 } = \frac { ( 1 + p ( 1 - \theta ) ) ^ 2 + q ^ 2 } { ( 1 - \theta ) ^ 2 } .$ 

We conclude that the  $\theta$ -method is mean-square stable if and only if  $| r _ \theta | = r _ \theta < 1$  , which is equivalent to  $2 p + ( 1 - 2 \theta ) p ^ 2 + q ^ 2 < 0 .$ 

Hence, we have  $S _ \theta = \{ ( p , q ) \in \mathbb { R } ^ 2 : 2 p + ( 1 - 2 \theta ) p ^ 2 + q ^ 2 < 0 \} .$ 

ii) Given  $\lambda , \mu$  , we want to find a condition on  $h$  such that  $( p = h \lambda , q = \sqrt { h } \mu ) \in S _ \theta$ . If  $\theta < 1 / 2$  we obtain the constraint (using that  $1 - 2 \theta > 0$ 

$$h < \frac { - ( 2 \lambda + \mu ^ 2 ) } { ( 1 - 2 \theta ) \lambda ^ 2 } ,$$

where we recall that  $- ( 2 \lambda + \mu ^ { 2 } ) > 0$  for  $( \lambda , \mu ) \in S$  and therefore the constraint on  $h$  makes sense. On the other hand, if  $\theta \geqslant 1 / 2$  then no condition on  $h$  is necessary and the  $\theta$ -method is mean-square stable for any value of h.

## iii) First, notice that S can be written as

$$S = \{ ( p , q ) \in \mathbb { R } ^ 2 : 2 p + q ^ 2 < 0 \} .$$

If  $\theta < \frac { 1 } { 2 }$  then  $1 - 2 \theta > 0$ , which implies

$$2 p + q ^ 2 < 2 p + ( 1 - 2 \theta ) p ^ 2 + q ^ 2 < 0 ,$$

and  $S _ \theta \subset S$ . If  $\theta = \frac { 1 } { 2 }$  then  $1 - 2 \theta = 0$  and clearly  $S _ \theta = S$ . Finally, if  $\theta > \frac { 1 } { 2 }$  then  $1 - 2 \theta < 0$  which implies

$$2 p + ( 1 - 2 \theta ) p ^ 2 + q ^ 2 < 2 p + q ^ 2 < 0 ,$$

and  $S _ { \theta } \supset S .$  These inclusions are clearly visible in Figure 1.

 $i v ) \,$  Using Markov inequality, for any  $\epsilon > 0$  we have

$$P ( | X _ n | \geqslant \epsilon ) \leq \frac { 1 } { \epsilon ^ 2 } E ( | X _ n | ^ 2 ) \quad \frac { n \rightarrow \infty } { r } 0 ,$$

and hence  $\lim _ { n \rightarrow \infty } | X _ n | = 0$  in probability. This reflects the fact that mean-square stability is stronger than asymptotic stability in probability.

## Exercise 2.

Consider the linear SDE in R^d:

$$d X _ t = F X _ t d t + G X _ t d B _ t , \quad t > 0 , \quad X _ 0 = x _ 0 , \quad ( 2 . 1 )$$

where  $B _ t$  is a one-dimensional Brownian motion,  $F , G \in \mathbb { R } ^ { d \times d }$  are commuting, diagonalizable matrices (i.e., they are simultaneously diagonalizable, i.e.  $\exists V \in \mathbb { C } ^ { d \times d }$  invertible s.t.  $F = V D _ F V ^ { - 1 } , G = V D _ G V ^ { - 1 }$  , with  $D _ F$ ,  $D _ { G }$  diagonal ).

1) Show that the solution of (2.1) is given by:

$$X _ t = \exp \left ( ( F - \frac { 1 } { 2 } G ^ 2 ) t + G B _ t \right ) x _ 0$$

Hint: Make a change of variables  $Y _ { t } = V ^ { - 1 } X _ { t }$  and show asymptotic stability for  $Y _ { t } .$ 

2) Assume that all the eigenvalues of  $F - \frac { 1 } { 2 } G ^ 2$  have negative real parts. Show that the solution is exponentially asymptotically stable.  
3) Find the condition on F and G under which the solution is exponentially mean square stable.  
4) Analyze the mean square stability of the stochastic \theta-scheme for the SDE (2.1). Use complex numbers for the eigenvalues.

## Solution

Figure 1: Stability domain  $S$  of equation (3.1) and stability regions  $S _ { \theta }$  for the  $\theta$ -method with  $\theta = 0 , 1 / 2 , 1 .$ 

1) Since the coefficients of (2.1) are linear, they are globally Lipschitz and satisfy the linear growth condition. Hence, by the standard existence and uniqueness theorem for SDEs, (2.1) admits a unique strong solution.

Let  $Y _ t = V ^ { - 1 } X _ t$ . Since  $X _ t = V Y _ t$ , multiplying (2.1) by  $V ^ { - 1 }$  gives

$$d Y _ t = V ^ { - 1 } F V Y _ t d t + V ^ { - 1 } G V Y _ t d B _ t = D _ F Y _ t d t + D _ G Y _ t d B _ t ,$$

with  $Y _ 0 = V ^ { - 1 } x _ 0$ . Let  $\mu _ i$  be the eigenvalues of  $F$  in the basis  $V ,$  and  $\sigma _ i$  the eigenvalues of  $G$  in the same basis. For each i = 1, ..., d, we have the scalar SDE

$$d Y _ { i , t } = \mu _ i Y _ { i , t } d t + \sigma _ i Y _ { i , t } d B _ t .$$

(2.2) is a complex-valued scalar linear SDE. Since its coefficients are linear, it admits a unique strong solution, given by

(2)  $Y _ { i , t } = \exp \left \{ \left ( \mu _ i - \frac { 1 } { 2 } \sigma _ i ^ 2 \right ) t + \sigma _ i B _ t \right \} Y _ { i , 0 } , \quad \text { f o r a l l } i = 1 , \dots , d .$  Hence  $Y _ t = D ( t ) y _ 0 , \quad y _ 0 = V ^ { - 1 } x _ 0 ,$  where  $D ( t ) = \text { d i a g } ( \exp \{ \lambda _ 1 ( t ) \} , \dots , \exp \{ \lambda _ d ( t ) \} ) , \quad \lambda _ i ( t ) = \left ( \mu _ i - \frac { 1 } { 2 } \sigma _ i ^ 2 \right ) t + \sigma _ i B _ t .$  Thus  $X _ t = V Y _ t = V D ( t ) V ^ { - 1 } x _ 0 .$  Since  $D ( t ) = \exp \left [ \left ( D _ F - \frac { 1 } { 2 } D _ C ^ 2 \right ) t + D _ G B _ t \right ] ,$ 

we get

$$X _ t = V \exp \left [ \left ( D _ F - \frac { 1 } { 2 } D _ C ^ 2 \right ) t + D _ G B _ t \right ] V ^ { - 1 } x _ 0 .$$

Since F and G are simultaneously diagonalizable, this is equivalent to

$$X _ t = \exp \left [ \left ( F - \frac { 1 } { 2 } G ^ 2 \right ) t + G B _ t \right ] x _ 0 .$$

## By uniqueness, this is the unique solution of (2.1).

2) As all the eigenvalues of  $F - \frac { 1 } { 2 } G ^ 2$  have negative real parts, there exists two positive constants  $C$  and  $\lambda$  such that

$$\left [ \exp \left [ \left ( F - \frac { 1 } { 2 } G ^ 2 \right ) t \right ] \right ] \leq C e ^ { - \lambda t } .$$

Then, it follows that  $| Y _ t | \leqslant C | x _ 0 | \exp [ - \lambda t + \| G \| | B _ t | ]$  and using the property that  $\lim _ { t \rightarrow \infty } \frac { | P _ t | } { t } = 0$  a.s, we have

$$\lim _ { t \rightarrow \infty } \frac { 1 } { t } \log | Y _ t | \leqslant - \lambda .$$

3) Let  $Y _ t = V ^ { - 1 } X _ t$ . Let  $\mu _ i$  be the eigenvalues of  $F$  in the basis  $V$ , and  $\sigma _ i$  the eigenvalues of  $G$  in the same basis, then  $Y _ t = D y _ 0$ ,  $y _ 0 = V ^ { - 1 } x _ 0$ , with  $D = \text { d i a g } ( \exp \{ \lambda _ 1 \} , \dots , \exp \{ \lambda _ d \} )$ , where  $\lambda _ i = \left ( \mu _ i - \frac { 1 } { 2 } | \sigma _ i | ^ 2 \right ) t + \sigma _ i B _ t$  and  $\| Y _ t \| ^ 2 = \sum _ t \exp \{ 2 \operatorname { R e } ( \lambda _ i ) \} V _ { 0 , i } \| ^ 2 = \sum _ t \exp \{ 2 \operatorname { R e } \left ( \mu _ i - \frac { 1 } { 2 } \sigma _ i ^ 2 \right ) t + \operatorname { R e } ( \sigma _ i ) B _ t \} ^ 2 .$ 

## Therefore,

$$\mathbb { E } [ \| Y _ t \| ^ 2 ] = \sum _ { i = 1 } \exp \left ( 2 \operatorname { R e } \left ( \mu _ i - \frac { 1 } { 2 } \sigma _ i ^ 2 \right ) t \right ) \mathbb { E } [ \exp \{ 2 \operatorname { R e } ( \sigma _ i ) B _ i \} ] [ \| y _ { 0 , i } \| ^ 2 ]
= \sum \exp \left ( 2 \left ( \operatorname { R e } ( \mu _ i ) + \frac { 1 } { 2 } \mathrm { R e } ( \sigma _ i ) ^ 2 + \frac { 1 } { 2 } \ln ( \sigma _ i ) ^ 2 \right ) t \right ) [ \| y _ { 0 , i } \| ^ 2 ]
= \sum _ i \exp \left ( 2 \left ( \operatorname { R e } ( \mu _ i ) + \frac { 1 } { 2 } | \sigma _ i | ^ 2 \right ) t \right ) [ | y _ { 0 , i } | ^ 2 ]$$

hence  $\mathbb { E } [ \| Y _ { t } \| ^ 2 ] \to 0$  if and only if  $\operatorname { R e } ( \mu _ { i } ) + \frac { 1 } { 2 } | \sigma _ { i } | ^ { 2 } < 0$  for all i.

## 4) The stochastic $\theta$ -method for (2.1) reads as

F. FAV AR The scheme is well-defined if  $\text { R e } ( \mu _ i ) < 0$  for all i. Indeed,  $[ I _ { d \times d } - \theta F \Delta t ] = [ V V ^ { - 1 } - \theta V D _ F V ^ { - 1 } \Delta t ] = V [ I _ { d \times d } - \theta D _ F \Delta t ] V ^ { - 1 } .$  Hence  $[ I _ { d \times d } - \theta F \Delta t ]$  is invertible if and only if  $1 - \theta \mu _ i \Delta t \neq 0 , \quad \forall i .$ 

Under the assumption  $\mathrm { R e } ( \mu _ { i } ) < 0$  , we have  $\mathrm { R e } ( 1 - \theta \mu _ i \Delta t ) = 1 - \theta \Delta t \, \mathrm { R e } ( \mu _ i ) > 0 ,$ 

so in particular  $1 - \theta \mu _ i \Delta t \neq 0$  for all i, and therefore  $[ I _ { d \times d } - \theta F \Delta t ]$  is invertible. Let  $Z _ { n } = V ^ { - 1 } Y _ { n }$ . Since  $F$  and  $G$  are simultaneously diagonalizable,  $F = V D _ F V ^ { - 1 } , \qquad G = V D _ G V ^ { - 1 } ,$ 

with  $D _ F = \dim ( \mu _ 1 , . . . , \mu _ d )$  and  $D _ G = \dim ( \sigma _ 1 , . . . , \sigma _ d )$ . Multiplying (2.4) by  $V ^ { - 1 }$  yields  $Z _ { n + 1 } = [ I _ { d \times d } - \theta D _ F \Delta t ] ^ { - 1 } [ I _ { d \times d } + ( 1 - \theta ) D _ F \Delta t + D _ G \Delta B _ n ] Z _ n .$  Hence the components evolve independently and for each i  $Z _ { n + 1 , i } = \frac { 1 + ( 1 - \theta ) \mu \Lambda + \sigma _ i \Delta B _ n } { 1 - \theta _ { n , i } \Delta t } Z _ { n , i } .$ 

Squaring and conditioning on  $Z _ n$ , we obtain

Since  $\Delta B _ n \sim \mathcal { N } ( 0 , \Delta t )$  with  $\mathbb { E } [ \Delta B _ n ] = 0$  and  $\mathbb { E } [ ( \Delta B _ n ) ^ 2 ] = \Delta t$  , we obtain  $\mathbb { E } [ | 1 + ( 1 - \theta ) \mu _ i \Delta t + \sigma _ i \Delta B _ n | ^ 2 ] = | 1 + ( 1 - \theta ) \mu _ i \Delta t | ^ 2 + | \sigma _ i | ^ 2 \Delta t .$  Therefore  $\mathbb { E } [ | Z _ { n + 1 , 1 } | ^ 2 ] = \frac { | 1 + ( 1 - \theta ) | \Delta t | ^ 2 + | \sigma _ 1 | ^ 2 \Delta t } { | | | \cdot \theta | \mu _ 2 | \Delta t | ^ 2 } \mathbb { A } t | Z _ { n , 1 } | ^ 2 ] .$ 

Summing over i gives

Hence the stochastic \theta-method is mean-square stable if and only if

Since  $Y _ n = V Z _ n$  and  $V$  is invertible, the mean-square stability of  $Z _ n$  and  $Y _ n$  are equivalent.

## Exercise 3.

Let  $\{ X _ n \} _ { n \geq 0 }$  be the approximation of SDE  $d X ( t ) = \lambda X ( t ) d t + \mu X ( t ) d W _ t , \quad t \in [ 0 , T ] ,$  (0.0)  $X ( 0 ) = X _ 0 ,$ 

obtained employing the stochastic \theta-method with time step \Delta t. Consider T = 500, X\_{0} = 1, \lambda = -1.1, \$\mu = 1. For  $\theta = 0 , 1 / 2 , 1 ,$  simulate  $\mathbb { E } [ X _ { n } ^ { 2 } ]$  for  $\Delta t = 2$  and comment the results.

## Solution

For the given data, the stochastic theta method with  $\theta = 0 ,$  i.e. the Euler-Maruyama method, is not mean-square stable. In fact, to satisfy this stability definition, the following condition has to be fulfilled  $A t < \frac { - ( 2 \lambda + \mu ^ 2 ) } { ( 1 - 2 \theta ) \lambda ^ 2 } = 0 . 9 9 ,$ 

which is not the case for  $\Delta t = 2$ . The numerical results are illustrated in Figure 2.

## Exercise 4.

10100 10 Sol.  $\theta = 0$   $\theta = 1 / 2$   $\theta = 1$ 

10.20 10-300 0 100 200 300 400 500

Figure 2: Semilog plot of the mean-square stability of the stochastic theta method applied to (3.1).

Study the mean-square and asymptotic stability of the simplified weak \theta-scheme:

$$Y _ { n + 1 } = Y _ n + \theta \mu Y _ { n + 1 } \Delta t + ( 1 - \theta ) \mu Y _ n \Delta t + \sigma Y _ n \Delta \hat { W } _ n$$

where  $\Delta \hat { W } _ n$  is a r.v. such that  $\mathbb { P } ( \Delta \hat { W } _ n = \pm \sqrt { \Delta t } ) = \frac { 1 } { 2 }$ .

## Solution

We can rewrite (4.1) as

i.e.

 $Y _ { n + 1 } ( 1 - \theta \mu \Delta t ) = Y _ n \left ( 1 + ( 1 - \theta ) \mu \Delta t + \sigma \Delta \hat { W } _ n \right ) \quad ( 4 . 2 )$  - (a)

$$Y _ { n + 1 } = Y _ n ( a + b \hat { V } _ n ) ,$$

with

 $a : = \frac { 1 + ( 1 - \theta ) \mu \Delta t } { ( 1 - \theta \mu \Delta t ) } , \quad b : = \frac { \sigma \sqrt { A t } } { ( 1 - \theta \mu \Delta t ) } , \quad ( 4 . 4 )$  and  $\mathbb { P } ( \widetilde { V } _ n = \pm 1 ) = \frac { 1 } { 2 }$ . The relations (4.4) give us the same conditions as the stochastic theta method for the mean-square stability; in fact

{E}\_\_E\_\_(2 (2),

as  $\mathbb { E } [ \tilde { V _ { n } } ] = 0$  and  $\mathbb { E } [ \widehat { V } _ { n } ^ { 2 } ] = 1 .$  Therefore, the method (4.1) is mean-square stable if and only if  $\frac { | 1 + ( 1 - \theta ) \mu \Delta t | ^ 2 + | \sigma | ^ 2 \Delta t } { | | a | a | } < 1 .$ 

Instead, to consider asymptotic stability for (4.1) we rewrite  $Y _ { n }$  as a recurrence

$$Y _ n = \left ( \prod _ { i = 0 } ^ { n - 1 } ( a + b \bar { V } _ i ) \right ) X _ { i 0 } = \left ( \prod _ { i = 0 } ^ { n - 1 } V _ i \right ) X _ { i n }$$

with  $V _ { i } = a + b \widehat { V } _ { i }$  for  $i = 0 , . . . , n - 1 ,$  and assuming  $X _ { 0 } \geqslant 0$  and  $X _ { 0 } \neq 0$  with probability 1. Taking logarithms in (4.6) one gets  $\log | Y _ n | = \log | X _ 0 | + \sum _ { i = 0 } ^ { n - 1 } \log | V _ i |$ . Let  $Z _ i = \log | V _ i |$  , the sequence  $( Z _ i ) _ i$  satisfies the hypothesis of the law of large numbers, thus

$$\frac { 1 } { n } \sum _ { i = 0 } ^ { n - 1 } Z _ i \rightarrow \mathbb { E } [ Z _ 1 ] , \quad \text { a s } n \rightarrow \infty$$

with probability 1. The weak  $\theta$ -scheme (4.1) is asymptotically stable if and only if  $\mathbb { E } [ Z _ { 1 } ] < 0$ . Therefore

 $\mathbb { E } [ Z _ 1 ] = \mathbb { E } [ \log | a + b \hat { V } _ 1 | ]$  = ++ - -

Therefore (4.1) is asymptotically stable if and only if  $| a ^ 2 - b ^ 2 | < 1$ .