## Series 5 - October 14, 2026

## Exercise 1.

(The maximum principle) Consider a d-dimensional SDE driven by an m-dimensional Brownian motion with  $m \geqslant d$ .

$$d X _ t = b ( X _ t ) d t + \sigma ( X _ t ) d B _ t , \quad t \geqslant 0$$

and its corresponding generator

$$L = \frac { 1 } { 2 } \sum _ { k = 1 } ^ { M } a _ { i j } ( x ) \frac { 0 ^ 2 } { 0 . 5 0 ^ 2 x _ j } + \sum _ { i = 1 } ^ { d / 2 } b _ i ( x ) \frac { 0 } { 0 . 2 x _ i }$$

with  $a _ { i j } = \sum _ { l = 1 } ^ { m } \sigma _ { i l } \sigma _ { j l }$ . Let  $D \subset \mathbb { R } ^ { d }$  be a bounded domain and suppose  $b , \sigma$  are globally Lipschitz and satisfy the linear growth bound. Assume moreover  $a$  uniformly elliptic on  $\bar { D }$  (i.e.  $\exists \lambda > 0$  such that  $v ^ { T } a ( x ) v \geqslant \lambda | v | ^ { 2 }$  for all  $x \in \overline { D } , v \in \mathbb { R } ^ d$  ). Let  $u \in C ^ 2 ( D ) \cap C ( \bar { D } )$ . Using the Feynman-Kac formula, show the maximum principle, i.e.

• if  $L u \geqslant 0$ , then  $u ( x ) \leqslant \max u$  for all  $x \in D$   
• if Lu = 0, then minu\leq u\left(x)\leq maxu for all x\in\mathbb D

Hint. Use the following characterization of the Feynman-Kac formula: let  $\tau = \operatorname { i n f } \{ t \geqslant 0 : \; X _ { t } ^ { x , 0 } \notin D \} ,$  where  $X _ { t } ^ { x , 0 }$  is the process that starts in  $x$  at time zero,  $D$  is a bounded domanin, and let  $f = L u$  and  $g = u | _ { 0 D } ;$  then  $u ( x ) = \mathbb { E } \left [ g \left ( X _ r ^ { x , 0 } \right ) \right ] - \mathbb { E } \left [ \int _ 0 ^ T f \left ( X _ s ^ { x , 0 } \right ) d s \right ] .$ 

Solution

Hence, if  $f \geqslant 0$  , we have If  $f = 0 ,$  then  $f \geqslant 0$  and  $f \leqslant 0 ,$  hence

u(x){E}|(X{})\_u,\$ min u = u(z) E me u.

## Exercise 2.

Consider a d-dimensional SDE driven by an m-dimensional Brownian motion with  $m \geqslant d$ .

 $d X _ t = b ( X _ t ) d t + \sigma ( X _ t ) d B _ t , \quad t \geqslant 0$  (21)

and its corresponding generator

$$L = \frac { 1 } { 2 } \sum _ { i = 1 } ^ M a _ { i j } ( x ) \frac { \partial ^ 2 } { \partial x _ i \partial x _ j } + \sum _ { i = 1 } ^ d b _ i ( x ) \frac { \partial } { \partial x _ i }$$

with  $a _ { i j } = \sum _ { i = 1 } ^ { m } \sigma _ { i l } \sigma _ { j l }$ . Let  $D \subset \mathbb { R } ^ { d }$  be a bounded open domain and suppose  $b , \sigma$  are globally Lipschitz and satisfy the linear growth bound. Moreover assume  $a$  uniformly elliptic on  $\bar { D }$  (i.e.  $\exists \lambda > 0$  such that  $v ^ { T } a ( x ) v \geqslant \lambda | v | ^ { 2 }$  for all  $x \in \bar { D } , \ v \in \mathbb { R } ^ { d } )$ .

1) Show that if  $u \in C ^ { 2 } ( D ) \cap C ( \bar { D } )$  is the solution of

L== D

then u has the characterization  $u ( x ) = \mathbb { E } ^ x ( \tau )$  where  $\tau = \operatorname { i n f } \{ t \geqslant 0 \quad : \quad X _ t \notin D \}$  and  $\mathbb { E } ^ x$  denotes expectation when the process (2.1) starts in x at time zero.

2) Let  $\{ B _ t \} _ t$  be a one-dimensional Brownian motion and  $\tau = \mathrm { i n f } \{ t \geqslant 0 \; : \; B _ t \notin ( - 1 , 1 ) \}$ . Compute  $\mathbb { E } [ \tau ]$ .

3) Let

 $d X _ t = \sigma ( X _ t ) d B _ t$   $X _ 0 = x$  - - (2.3)

with  $\sigma$  globally Lipschitz on  $\mathbb { R }$  and strictly positive in  $[ 0 , 1 ]$ . Let  $\tau = \mathrm { i n f } \{ t \geqslant 0 \; : \; X _ { t } \notin ( 0 , 1 ) \}$  be the exit time from  $( 0 , 1 )$ . Show that  $\tau < \infty$  a.s. and compute  $P ( X _ \tau = 1 )$  (notice that this probability does not depend on  $\sigma$ ).

## Solution

1) Just apply the Feynman-Kac formula, recalling that here  $g = u | _ { 0 D } = 0 , c = 0$  and  $f = - 1 .$   
2) Let  $d = 1$  and  $\mathrm { d } X _ t = \mathrm { d } B _ t$  then (2.2) becomes

and has the solution  $u ( x ) = 1 - x ^ 2$ . Hence  $\mathbb { E } [ \tau ] = u ( 0 ) = 1$ .  
3) Under the assumptions on  $\sigma$ , (2.2) in  $( 0 , 1 )$  has a unique solution  $u \in C ^ 2 ( ( 0 , 1 ) ) \cap C ( [ 0 , 1 ] )$  and is non negative from maximum principle. From point 1) we have that  $\mathbb { E } ^ x [ \tau ] = u ( x ) < \infty$  for all  $x \in D$ , hence  $\tau$  is a.s. bounded. To compute  $P ( X _ \tau = 1 )$  one has two possibilities. The former consists to see that  $u ( x ) = P ( X _ { \tau } = 1 )$  is solution of

As  $\sigma ^ { 2 } ( x )$  is always strictly positive, the problem is equivalent to  $u ^ { \prime \prime } = 0$  with the above boundary condition and, hence, its solution does not depend on the diffusion. Therefore, the solution is u(x) =  $P ( X _ { \tau } = 1 ) = x .$ 

Otherwise, one could have noticed that

\$X{t=+0^(X{}),

is a martingale. Therefore  $\mathbb { E } ^ x [ X _ { t \wedge \tau } ] = x$ . As  $| X _ { t \wedge \tau } | \leqslant 1$  , then we can use Lebesgue’s theorem and, passing to the limit as  $t \to + \infty ,$  one gets  $x = \mathbb { E } ^ { x } [ X _ { \tau } ] .$  As  $X _ { \tau }$  can have values 0 or 1, we get  $P ( X _ { \tau } = 1 ) = x .$ 

## Exercise 3.

Consider a d-dimensional Ornstein-Uhlenbeck (OU) process

AX{1} ={1} (toditi, te (0.7) - - (3.1)

where  $\sigma > 0 , T > 0 , x _ 0 \in \mathbb { R } ^ d$  , and  $B _ t$  is a d-dimensional Brownian motion.

1) Derive the Fokker-Planck partial differential equation satisfied by the probability density function  $\rho ( x , t | x _ 0 , 0 )$  of the process  $X _ t$  in (3.1).

Given that the PDE admits, for all  $x , x _ 0 \in \mathbb { R } ^ d$ ,  $t \in [ 0 , T ]$ , the following analytical solution

$$\rho ( x , t | x _ 0 , 0 ) = \frac { 1 } { ( 2 \pi \alpha _ 0 ) ^ { d / 2 } } \exp \left ( - \frac { | x - \cos t _ 0 | ^ 2 } { 2 \alpha _ t } \right ) , \quad \alpha _ t = \frac { \sigma ^ 2 } { 2 } ( 1 - e ^ { - 2 t } ) ,$$

conclude that

$$X _ t | X _ 0 = x _ 0 \sim \mathcal { N } ( e ^ { - t } x _ 0 , \alpha _ t I _ d ) .$$

(a)

2) Perform the following time change in the Fokker-Planck equation: t → T - t. Show that this time change yields a reversed Fokker-Planck equation.

## 3) Propose an SDE

 $d \overline { X } _ t = \overline { b } ( t , \overline { X } _ t ) d t + \sigma d \overline { B } _ t , \quad t \in ( 0 , T ] , \quad ( 3 . 4 )$  with  $\overline { B } _ { t }$  a d-dimensional Brownian motion and suitable drift function  $\bar { b } : [ 0 , T ] \times \mathbb { R } ^ { d } \to \mathbb { R } ^ { d }$  and initial condition  $\overline { X } _ 0$ , so that the solution  $\overline { \rho } ( x , t )$  of the Fokker-Planck equation satisfied by the probability density function of X\_{t} is such that

$$\overline { \rho } ( x , t ) = \rho ( x , T - t | x _ 0 , 0 ) .$$

We call  $\overline { X } _ t$  a reversed process associated with (3.1) because  $\overline { X } _ t$  has the same law of  $X _ { T - t }$ .

## Solution

1) We start by observing that the deterministic initial position of the SDE  $X _ { 0 } = x _ { 0 }$  translates into a Diracdelta initial condition in the Fokker-Planck equation. For this reason, the solution of the Fokker-Planck equation coincides with the transition probability density function of the process (3.1), which we denote by  $\rho ( x , t | x _ { 0 } , 0 )$ .

The adjoint operator of the infinitesimal generator of (3.1) is

Thus  $\rho ( x , t | x _ 0 , 0 )$  satisfies the Fokker-Planck equation

By direct substitution one can easily verify that (3.2) is a solution of (3.5) (actually, the only one). By (3.2),  $\rho ( \cdot , t | x _ { 0 } , 0 )$  is Gaussian with mean  $\mathrm { e } ^ { - t } x _ { 0 }$  and covariance  $\alpha _ { t } I _ { d }$  , whence it immediately follows that  $X _ t | X _ 0 = x _ 0 \sim \mathcal { N } ( e ^ { - t } x _ 0 , \alpha _ t I _ d ) .$ 

## 2) We perform the suggested time change in (3.5). Define

$$\overline { \rho } ( x , t ) : = \rho ( x , T - t | x _ 0 , 0 ) , \quad t \in [ 0 , T ] .$$

Then, by the chain rule,

$$\partial _ t \overline { \rho } ( x , t ) = - \partial _ t \rho ( x , T - t | x _ 0 , 0 ) .$$

Using (3.5), evaluated at time T - t, we obtain

070.0) = - IP -(orict – 14.0) + f etc.7 - (0) = -  $\overline { V } \cdot ( x \overline { \rho } ( x , t ) ) - \frac { \sigma ^ { 2 } } { 2 } \Delta \overline { \rho } ( x , t )$  = -9 -(20.0) – 24xtc.) +  $\frac { \sigma ^ 2 } { 2 } A \overline { \rho } ( x , t )$  ) = 7 - (-40.0) – ePrion.0) + మ్మో .)

$$= \nabla \cdot \{ [ - x - \sigma ^ 2 \nabla \log ( \overline { \rho } ( x , t ) ) ] \overline { \rho } ( x , t ) \} + \frac { \sigma ^ 2 } { 2 } \Delta \overline { \rho } ( x , t ) .$$

Hence  $\overline { \rho }$  satisfies the reversed Fokker-Planck equation

The term  $\nabla \log ( \overline { \rho } ( x , t ) )$  is known as the score function and, for this specific OU process, can be computed explicitly. Since

$$\overline { \rho } ( x , t ) = \rho ( x , T - t | x _ 0 , 0 ) = \frac { 1 } { ( 2 \pi \alpha _ { T - t } ) ^ { d / 2 } } \exp \left ( - \frac { | x - e ^ { - t ^ 2 } | x _ 0 | ^ 2 } { 2 \alpha x _ { T - t } } \right ) ,$$

we have

$$\log \overline { p } ( x , t ) = - \frac { d } { 2 } \log ( 2 \pi \alpha _ { T - t } ) - \frac { | x - \cos ^ 2 t ^ 2 | ^ 2 } { 2 \alpha x + t } ,$$

and therefore

## an

Therefore the time reversal  $t \mapsto T - t$  transforms the forward Fokker-Planck equation into another Fokker-Planck equation with the same diffusion coefficient  $\sigma ^ { 2 }$  and drift coefficient given by -  $- x - \sigma ^ 2 \nabla \log ( \overline { \rho } ( x , t ) ) = - x + \frac { \sigma ^ 2 } { \alpha \pi + t } ( x - e ^ { - ( T - t ) } x _ 0 ) . \quad ( 3 . 8 )$ 

Notice that  $\alpha _ { T - t } \rightarrow 0$  as  $t \rightarrow T$ , hence the drift degenerates when  $t \rightarrow T$ . Precisely, by (3.7) and for t\to T,

$$\nabla \log \overline { \rho } ( x , t ) \sim - \frac { x _ 0 - x _ 0 } { \sigma ^ 2 ( T - t ) } .$$

For this reason, the score function forces the process toward  $x _ 0$ .

3) From point 2), by setting  $\bar { b } ( t , x ) = - x - \sigma ^ 2 \nabla \log ( \overline { \rho } ( x , t ) )$  and  $\overline { X } _ 0 \sim \mathcal { N } ( \mathbf { e } ^ { - T } x _ 0 , \alpha _ T I _ d )$ , we have {} {to lo (PAN\_tit) at to Bitte (0,1). (39)

The measure associated with the reversed process coincides with that of the forward process, with time reversed:

$$\mu _ { \bar { X } _ t } = \mu _ { X _ { T - t } } = \mathcal { N } ( e ^ { - ( T - t ) } x _ 0 , \alpha _ { T - t } I _ d ) , \quad t \in [ 0 , T ] .$$

By definition, each of these measures admits the density

$$\overline { \rho } ( x , t ) = \rho ( x , T - t | x _ 0 , 0 ) .$$

## Exercise 4.

Let us consider the stochastic basis  $( \Omega , \mathcal { A } , \mathbb { P } ; ( \mathcal { F } _ { t } ) _ { t \geq 0 } )$  and the following  $1 D$  autonomous SDE  $\int d X _ t = b ( X _ t ) d t + \sigma ( X _ t ) d W _ t , \quad t \in [ 0 , T ] ,$  {X(0)=\eta\mathbb{}(Q). (4.0)

The stochastic \theta-method applied to (4.1) reads

$$Y _ { n + 1 } = Y _ n + \theta \Delta t b ( Y _ { n + 1 } ) + ( 1 - \theta ) \Delta t b ( Y _ n ) + \sigma ( Y _ n ) \Delta W _ n$$

Assume  $b , \sigma$  to satisfy a global Lipschitz condition with constant  $L$  and a linear growth bound. Moreover, assume when  $\theta > 0$  , that

$$\theta L \Delta t < 1 .$$

(4.3)

1) Show that  $\exists C > 0$  independent of  $N$  and  $\Delta t : { }$  sup  $\mathbb { E } [ | Y _ n | ^ p ] \leqslant C$ , for  $p > 2$ .

-  $on<$ 

2) Assume further that  $b \in C ^ { 2 } ( \mathbb { R } )$  with bounded first and second derivatives. Prove that, for  $\theta \in [ 0 , 1 ] ,$  the stochastic  $\theta$ -method achieves strong order  $1 / 2$  in  $L ^ p$  norm., i.e.

## Solution

1) Let and let  $\theta \in [ 0 , 1 ]$ . Define  $0 = t _ 0 < t _ 1 < \cdots < t _ N = T , \quad \Delta t = \frac { T } { N } ,$   $F _ { \Delta t } ( x ) = x - \theta \Delta t \, b ( x ) .$  (3) )

For  $x , y \in \mathbb { R }$  , by Lipschitzianity of the absolute value  $| F _ { \Delta t } ( x ) - F _ { \Delta t } ( y ) | = | x - y - \theta \Delta t ( b ( x ) - b ( y ) ) |$   $\geqslant ( 1 - \theta L \Delta t ) | x - y | .$ 

Consequently, under (4.3),  $F _ { \Delta t }$  is invertible. Denoting its inverse by  $G _ { \Delta t } = F _ { \Delta t } ^ { - 1 }$  , we have

$$| G _ { A L } ( x ) - G _ { A t } ( y ) | \leq \frac { 1 } { 1 - \theta L \Delta t } | x - y | .$$

Moreover, and therefore  $F _ { \Delta t } ( 0 ) = - \theta \Delta t \, b ( 0 ) ,$   $| G _ { \Delta t } ( z ) | \leqslant C ( 1 + | z | ) ,$  where  $C$  can be chosen independently of  $\Delta t$  provided, for instance, - (4.7)

$$\theta L \Delta t \leq \frac { 1 } { 2 } .$$

Introduce

$$Z _ n = F _ { \Delta t } ( Y _ n ) .$$

From (4.2),  $Z _ { n + 1 } = Y _ { n + 1 } - \theta \Delta t b ( Y _ { n + 1 } )$   $= Y _ n + ( 1 - \theta ) \Delta t \, b ( Y _ n ) + \sigma ( Y _ n ) \Delta W _ n$   $= Z _ n + \Delta t \, b ( Y _ n ) + \sigma ( Y _ n ) \Delta W _ n .$ 

Since we obtain where  $Y _ n = G _ { \Delta t } ( Z _ n ) ,$   $Z _ { n + 1 } = Z _ n + \Delta t \beta _ { \Delta t } ( Z _ n ) + \gamma _ { \Delta t } ( Z _ n ) \Delta W _ n ,$  - (4.8)  $\beta _ { \Delta t } ( z ) = b ( G _ { \Delta t } ( z ) ) , \qquad \gamma _ { \Delta t } ( z ) = \sigma ( G _ { \Delta t } ( z ) ) .$  By Lipschitzianity the linear growth bound, and (4.7), there is a constant  $C ,$  independent of  $\Delta t ,$  such that  $| \beta _ { \Delta t } ( z ) | + | \gamma _ { \Delta t } ( z ) | \leqslant C ( 1 + | z | ) .$ 

Equation (4.8) is therefore an Euler-Maruyama recursion with coefficients having a uniform linear-growth bound. The standard discrete Burkholder-Davis-Gundy inequality followed by the discrete Gronwall lemma yields  $\mathbb { E } \left [ \max _ { 0 \leq m \leq N } | Z _ n | ^ p \right ] \leq C ( 1 + \mathbb { E } | \eta | ^ p ) .$ 

Indeed,

$$Z _ { n } = Z _ { 0 } + \sum _ { j = 0 } ^ { n - 1 } \beta _ { A i } ( Z _ j ) \Delta t + \sum _ { j = 0 } ^ { n - 1 } \gamma _ { \Delta i } ( Z _ j ) \Delta W _ j ,$$

and hence

By Hölder’s inequality,

$$\mathbb { E } \left ( \sum _ { j = 0 } ^ { n - 1 } | \beta _ { \Delta i } ( Z _ j ) | \Delta t \right ) ^ n \leq C \Delta t \sum _ { j = 0 } ^ { n - 1 } \left ( 1 + \mathbb { E } _ { 1 \leq i \leq j } | Z _ i | ^ { p } \right ) ,$$

while the discrete BDG inequality gives

cca (1 gr).

The discrete Gronwall lemma proves (4.9).

Using (4.7), we consequently obtain

E n. 1, p < 1+).

(4.10)

2) Let us first estimate one numerical local increment. From (4.2),

$$Y _ { n + 1 } - Y _ n = \theta \Delta t ( b ( Y _ { n + 1 } ) - b ( Y _ n ) ) + \Delta t \, b ( Y _ n ) + \sigma ( Y _ n ) \Delta W _ n .$$

Therefore, Hence, using  $( 1 - \theta L \Delta t ) | Y _ { n + 1 } - Y _ n | \leqslant \Delta t | b ( Y _ n ) | + | \sigma ( Y _ n ) | | \Delta W _ n | .$   $| a + b | ^ p \leqslant C _ p ( | a | ^ p + | b | ^ p ) ,$ 

## the linear-growth condition, and the p-th moments of the Brownian motion,

 $\mathbb { E } | \Delta W _ n | ^ p = C _ p ( \Delta t ) ^ { p / 2 } ,$  we obtain In view of (4.10),  $\mathbb { E } | Y _ { n + 1 } - Y _ n | ^ p \leqslant C ( \Delta t ) ^ { p / 2 } ( 1 + \mathbb { E } | Y _ n | ^ p ) .$  (4.11) an Enti in (0) ^ 2 (4.12) )

Now, let us consider a continuous interpolation of the numerical solution. For  $t \in [ t _ { n } , t _ { n + 1 } ] ,$  define  $\tilde { Y } _ t = Y _ n + ( t - t _ n ) [ ( 1 - \theta ) b ( Y _ n ) + \theta b ( Y _ { n + 1 } ) ] + \sigma ( Y _ n ) ( W _ t - W _ { t _ n } ) .$  In particular,  $\tilde { Y } _ { t _ n } = Y _ n , \quad \tilde { Y } _ { t _ { n + 1 } } = Y _ { n + 1 } .$  Using the linear-growth condition, (4.10), and (4.12), we have, for  $t \in [ t _ n , t _ { n + 1 } ]$ , \$\$  $\mathbb { E } | \tilde { Y } _ t - Y _ n | ^ p \leqslant C ( \Delta t ) ^ { p / 2 } . \quad ( 4 . 1 4 )$  Indeed, Let  $\kappa ( t ) = \max \{ n : t _ n \leqslant t \} .$ 

Then the interpolation can equivalently be written as

$$\tilde { Y } _ k = \eta + \int _ 0 ^ t [ ( 1 - \theta ) b ( Y _ { p ( s ) } ) + \theta b ( Y _ { p ( s ) + 1 } ) ] d s + \int _ 0 ^ t \sigma ( Y _ { \kappa ( s ) } ) d W _ { s ( s ) } ,$$

with the obvious convention at s = T.

On the other hand, the exact solution satisfies  $X _ t = \eta + \int _ 0 ^ t b ( X _ s ) d s + \int _ 0 ^ t \sigma ( X _ s ) d W _ s .$ 

Subtracting (4.15), we obtain

Set  $e _ t = X _ t - \tilde { Y } _ t$ , by  $| a + b | ^ p \leqslant C _ p ( | a | ^ p + | b | ^ p ) ,$ 

Hölder’s inequality and the Burkholder–Davis-Gundy inequality, for  $t \leqslant T$ ,

 $X _ t - \tilde { Y } _ t = \int _ 0 ^ t \left ( b ( X _ s ) - ( 1 - \theta ) b ( Y _ { \kappa ( s ) } ) - \theta b ( Y _ { \kappa ( s ) + 1 } ) \right ) d s$  - (4.10) (417)  $+ C \int _ 0 ^ d W ( \sigma ( X _ s ) - \sigma ( Y _ { R ( s ) } ) | ^ p d s .$ 

## For the drift term, the Lipschitz property gives

Moreover, Consequently,  $| b ( X _ s ) - ( 1 - \theta ) b ( Y _ { \kappa ( s ) } ) - \theta b ( Y _ { \kappa ( s ) + 1 } ) |$   $\leq | b ( X _ s ) - b ( Y _ { \kappa ( s ) } ) | + \theta | b ( Y _ { \kappa ( s ) + 1 } ) - b ( Y _ { \kappa ( s ) } ) |$   $\leq L | X _ s - Y _ { \kappa ( s ) } | + \theta L | Y _ { \kappa ( s ) + 1 } - Y _ { \kappa ( s ) } | .$   $X _ s - Y _ { \kappa ( s ) } = e _ s + \tilde { Y } _ s - Y _ { \kappa ( s ) } .$   $\mathbb { E } [ b ( X _ s ) - ( 1 - \theta ) b ( Y _ { \kappa ( s ) } ) - \theta b ( Y _ { \kappa ( s ) + 1 } ) ] ^ p \leqslant C \mathbb { E } \left [ \frac { \kappa _ { \mathrm { r } } } { s _ { \mathrm { r } } ( s ) } \right ] + C \mathbb { E } [ \tilde { Y } _ s - Y _ { \kappa ( s ) } ] ^ p$  + CENY\_i\_1\_nin <C% p JeP + C(Area. - (4.8)

Similarly,  $\mathbb { E } | \sigma ( X _ s ) - \sigma ( Y _ { \kappa ( s ) } ) | ^ p \leq C \mathbb { E } | X _ s - Y _ { \kappa ( s ) } | ^ p$ 

Substituting (4.18) and (4.19) into (4.17) yields

The continuous Gronwall lemma therefore gives

Finally, since we obtain 8fno Xi -SP| Clao9  $\tilde { Y } _ { t _ n } = Y _ n ,$ 

\_(420

Taking the p-th root gives

(ജ(ഇg. K., – r)” <ctanta.