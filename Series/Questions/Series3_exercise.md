## Series 3 - September 23, 2026

## Exercise 1.

Consider two independent Brownian motions  $B , W$  on a filtered probability space  $\left ( \Omega , \mathcal { F } , P , ( \mathcal { F } _ { t } ) _ { t > 0 } \right )$  with the usual condition.

1) Show that  $B _ { t } ^ { 2 } - t$  is a martingale.  
2) Show that  $B _ t W _ t$  is a martingale.  
3) Show that  $B _ t ^ 4 - 6 t B _ t ^ 2 + 3 t ^ 2$  is a martingale.

## Exercise 2.

Let  $\{ W ( t ) \} _ { t \geq 0 }$  be a Brownian motion with respect to a filtration  $\{ \mathcal { F } _ t \} _ { t \geq 0 }$ . Consider the quantity  $I ( P , \lambda ) = \sum _ { j = 1 } ^ m W ( t _ j ^ \lambda ) ( W ( t _ j ) - W ( t _ { j - 1 } ) ) ,$ 

where  $P = \{ 0 = t _ 0 < t _ 1 < . . . < t _ m = t \}$  is a partition of  $[ 0 , t ]$  of size  $\Delta = \frac { t } { m } ,$  i.e.,  $t _ j = j \Delta$  for  $j = 0 , . . . , m$ , and  $t _ j ^ \lambda = t _ { j - 1 } + \lambda ( t _ j - t _ { j - 1 } )$  with  $\lambda \in [ 0 , 1 ]$  for  $j = 1 , . . . , m$  are intermediate points. Define the quantity  $I _ \lambda ( t ) = \frac { 1 } { 2 } W ( t ) ^ 2 + \left ( \lambda - \frac { 1 } { 2 } \right ) t .$ 

1) Show that  $I ( P , \lambda ) \to I _ { \lambda } ( t )$  in  $\mathrm { L } ^ { 2 }$  as  $m \rightarrow \infty$  and  $\Delta = { \frac { t } { - } } \rightarrow 0$ .

2) Show that  $I _ \lambda ( t )$  is a martingale with respect to the natural filtration if and only if  $\lambda = 0$ .

## Exercise 3.

Let  $G \in \mathrm { M } ^ 2 ( 0 , T )$  with  $t \mapsto G ( t , \omega )$  continuous for almost every  $\omega$  and consider a partition  $P _ { \Delta } = \{ 0 = t _ 0 <$   $t _ 1 < . . . < t _ { m _ { \Delta } } = T \}$  of  $[ 0 , T ]$  of size  $\Delta \in \{ \frac { T } { k } , k \in \mathbb { N } \}$ , i.e.,  $t _ j = j \Delta$  for  $j = 0 , \dots , m _ { \Delta } = \frac { T } { \Delta }$ .

1) Assume that there exists K > 0 such that  $| G ( t , \omega ) | \leqslant K \quad \text { f o r a l l } t \in [ 0 , T ]$  and for a.e.  $\omega \in \Omega$ . (3.1) Show that  $\lim _ { \Delta \rightarrow 0 } \sum _ { j = 1 } ^ { n _ 0 } C ( t _ { j - 1 } ) ( W ( t _ j ) - W ( t _ { j - 1 } ) ) = \int _ 0 ^ T G ( t ) \, d W ( t ) \quad \ln L ^ 2 .$   
2) Consider  $A ^ 2 ( 0 , T )$  the space of real value progressively measurable processes  $\{ X _ t \} _ { t \in [ 0 , T ] }$  such that  $\int _ { 0 } ^ { T } X _ { s } ^ { 2 } \mathrm { d } s < \infty$  a.s. and assume  $G \in A ^ { 2 } ( 0 , T ) .$  Without assuming (3.1), show that  $\lim _ { \Delta \rightarrow 0 } \sum _ { j = 1 } ^ { n _ k } C ( t _ { j - 1 } ) ( W ( t _ j ) - W ( t _ { j - 1 } ) ) = \int _ 0 ^ T G ( t ) \, d W ( t ) \quad \text { i n p o b a b i t i v } .$ 

## Hint: Use the following result:

Let  $G \in A ^ { 2 } ( 0 , T ) ,$  then  $\forall \epsilon > 0 , ~ \rho > 0$ 

$$\mathbb { P } \left ( \int _ { 0 } ^ T G ( t ) \mathrm { d } W ( t ) \right ) \leq \mathbb { P } \left ( \int _ 0 ^ T G ^ 2 ( t ) d t > \rho \right ) + \frac { \rho } { \epsilon ^ 2 } .$$

## Exercise 4.

(Itô product rule) Consider for 0 <t <T the stochastic differentials

$$d X _ 1 = F _ 1 d t + G _ 1 d W ,$$

$$d X _ 2 = F _ 2 d t + G _ 2 d W ,$$

where  $F _ 1 , F _ 2 \in \mathrm { M } ^ 1 ( 0 , T )$  and  $G _ 1 , G _ 2 \in \mathrm { M } ^ 2 ( 0 , T )$ . Assume that  $X _ 1 ( 0 ) = X _ 2 ( 0 ) = 0$  and let  $F _ 1 , F _ 2 , G _ 1 , G _ 2$  be time independent F(0)-measurable random variables. Without using the Itô formula, show that

$$\mathrm { d } ( X _ 1 X _ 2 ) = X _ 2 \mathrm { d } X _ 1 + X _ 1 \mathrm { d } X _ 2 + G _ 1 G _ 2 \mathrm { d } t .$$

## Exercise 5.

Compute  $\mathbb { E } [ W ( s ) \int _ 0 ^ t W ( u ) \mathrm { d } W ( u ) ]$  and  $\mathbb { E } [ W ^ 2 ( s ) ( \int _ s ^ t W ( u ) \mathrm { d } W ( u ) ) ^ 2 \Big ]$  for  $0 \leqslant s \leqslant t$ . Recall: If  $\xi \sim \mathcal { N } ( 0 , 1 )$ , then  $\mathbb { E } [ \xi ^ 4 ] = 3$ .

## Exercise 6.

Let  $F : [ a , b ] \times \mathbb { R } \to \mathbb { R }$  be a continuous function with continuous partial derivatives  $\partial F / \partial t , \partial F / \partial x , \partial ^ 2 F / \partial x ^ 2$  and let  $( 0 F / 0 x ) ( t , x ) = f ( t , x )$ . Show the following analogue of the fundamental theorem of the Leibniz- Newton calculus for the Itô calculus

$$\int _ 0 ^ b f ( t , W ( t ) ) d W ( t ) = F ( t , W ( t ) ) _ 0 ^ b - \int _ 0 ^ b \left ( \frac { \partial F } { \partial t } ( t , W ( t ) ) + \frac { 1 } { 2 } \frac { \partial f } { \partial x } ( t , W ( t ) ) \right ) d t .$$

In particular, when  $F ( t , x ) = F ( x )$  is independent of  $t ,$  it reads

$$\int _ 0 ^ b f ( W ( t ) ) d W ( t ) = F ( W ( t ) ) \Big | _ 0 ^ b - \frac { 1 } { 2 } \int _ a ^ b f ( W ( t ) ) d t .$$

Then, use this formula to compute  $\int _ 0 ^ t W ( s ) e ^ { 1 V ( s ) } d W ( s ) .$ 

## Exercise 7.

Let  $X \in M ^ p ( [ 0 , T ] )$  with  $p \geqslant 2$  and consider the stochastic integral  $I _ t = \int _ 0 ^ { t } X _ s d W _ s$ .

1) Use Itô’s formula to show that  $| I _ t | ^ p = p \int _ 0 ^ t [ I _ s | ^ { ( p - 1 ) } \sec ( I _ x ) X _ s d W _ s + \frac { 1 } { 2 } p ( p - 1 ) \int _ 0 ^ t I _ s | ^ { p - 2 } X _ s ^ 2 d s .$ 

2) Assume  $| I _ t | \leqslant K$  a.s. for some  $K > 0$ . Deduce that there exists  $c _ p = C ( T , p )$  such that

## s(ef sandf) can (finate) | carte (incre)

for some constant  $c _ p > 0$ .

Hint. Use Doob’s martingale and Holder inequalities.

3) Show that 2) works without asking for  $| I _ t | \leqslant K$  a.s. .

Hint. Take  $\tau _ { n } = \mathrm { i n f } \{ t \leqslant T ; | I _ { t } | \geqslant n \}$  and consider the martingale  $I _ { t \wedge \tau _ { n } } .$  Then take the limit for  $n \rightarrow \infty$  and conclude by Fatou’s lemma.