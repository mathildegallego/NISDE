## Series 1 - September 9, 2026

## Exercise 1.

Let  $( \Omega , \mathcal { F } , P )$  be a probability space and let  $\{ F _ { n } \} _ { n \geq 1 } \subset \mathcal { F }$  be a countable sequence in  $\mathcal { F } .$  Show that:

i) if  $F _ n \subseteq F _ { n + 1 }$  for all  $n \geq 1$  then  $P \left ( \bigcup F _ n \right ) = \lim _ { n \rightarrow \infty } P ( F _ n )$ ,  $i i )$  if  $F _ n \geq F _ { n + 1 }$  for all  $n \geq 1$  then  $P \left ( \int \limits _ { 1 } ^ { \infty } F _ n \right ) = \lim _ { n \rightarrow \infty } P ( F _ n )$ .

Moreover, show that there exists a sequence  $\{ F _ { n } ^ { \prime } \} _ { n \geq 1 }$  such that  $F _ { i } ^ { \prime } \cap F _ { j } ^ { \prime } = \emptyset$  if  $i \neq j$  and

ប៉ុន-រមិន

## Exercise 2.

Let  $( \Omega , \mathcal { F } , P )$  be a probability space and  $\{ A _ { i } \} _ { i \geq 1 }$  be a sequence of events, i.e.,  $A _ { i } \in \mathcal { F } .$   $i )$  Show that the event  $E = \{ { } ^ { \mathrm { c i n f i n i t e l y } }$  many  $A _ { i }$  occur”), denoted lim  $\operatorname { s u p } _ { i \rightarrow \infty } A _ { i }$  , can be written

\*- กิပန

 $R e m a r k .$  The set  $E$  is often called  $^ { e } A _ { i }$  i.o.”, which means  $^ { e } A _ { i }$  infinitely often’. ii) Describe the event  $H = \bigcup _ { n = 1 } ^ { \infty } \cap \Big | _ { i = n } ^ { \infty } A _ i$ .  $i i i )$  Show that if  $\sum _ { i = 1 } ^ { \infty } P ( A _ { i } ) < \infty$  then  $P ( A _ { i }$  i.o.)  $= 0$  (Borel-Cantelli lemma).

## Exercise 3.

Let  $( \Omega , \mathcal { F } , P )$  be a probability space and  $X \colon \Omega \to \mathbb { R } ^ { n }$  be an  $n$ -dimensional random variable. Show that  $\mathcal { F } ( X ) = \{ X ^ { - 1 } ( B ) \colon B \in \mathcal { B } \} ,$  where  $\mathcal { B }$  is the Borel  $\sigma$ -algebra on  $\mathbb { R } ^ { n } ,$  is a  $\sigma$ -algebra. Observe that  $\mathcal { F } ( X )$  is the smallest  $\sigma$ -algebra with respect to which  $X$  is measurable.

## Exercise 4.

Let  $( \Omega , \mathcal { F } , P )$  be a probability space,  $\{ X _ { n } \} _ { n \geq 1 }$  be a sequence of real-valued random variables  $X _ { n } \colon \Omega \to \mathbb { R }$  and  $X \colon \Omega \to \mathbb { R }$  be another real-valued random variable. Denote by  $F _ { n }$  and  $F$  the distribution function of  $X _ { n }$  and X, respectively, and recall the following notions of convergence of random variables:

•  $X _ n \rightarrow X$  in  $L ^ 2$  if  $\mathbb { E } [ | X _ n - X | ^ 2 ] \rightarrow 0$  as  $n \rightarrow \infty$ ,  
•  $X _ n \rightarrow X$  in probability if for all  $\epsilon > 0$  it holds  $P ( | X _ n - X | > \epsilon ) \rightarrow 0$  as  $n \rightarrow \infty ,$   
•  $X _ n \rightarrow X$  in distribution if  $\mathbb { E } [ g ( X _ n ) ] \rightarrow \mathbb { E } [ g ( X ) ]$  as  $n \rightarrow \infty$ , for any  $g \in C _ b ^ 0 ( \mathbb { R } )$ .

 $i )$  Prove that  $X _ { n } \to X$  in  $\mathrm { L } ^ { 2 }$  implies  $X _ { n } \to X$  in probability.  $i i )$  Show that if  $X _ { n } \to X$  in probability, then one can extract a subsequence from  $X _ { n }$  a.s converging to  $X .$  (Hint. Use Borel-Cantelli) Prove also the following implication:  $X _ n \rightarrow X$  in probability if and only if for every subsequence  $X _ { n _ { k } }$  one can extract a further subsequence  $X _ { n _ { k _ { k } } }$  a.s converging to  $X$   $i i i )$  Prove that  $X _ { n } \to X$  in probability implies  $X _ { n } \to X$  in distribution. iv) Show that if  $X _ { n } \to X$  in distribution, then  $\lim _ { n \rightarrow \infty } F _ { n } ( x ) = F ( x )$  for all  $x$  such that  $F$  is continuous  $H i n t$ . Let  $\epsilon > 0$  and show that for all  $n \geqslant 1$   $F ( x - \epsilon ) - P ( | X _ n - X | > \epsilon ) \leqslant F _ n ( x ) \leqslant F ( x + \epsilon ) + P ( | X _ n - X | > \epsilon ) .$ 

 $v ) \,$  By providing a counterexample show that  $X _ { n } \to X$  in probability does not imply  $X _ { n } \to X$  in  $\mathrm { L } ^ { 2 } .$   $v i )$  By providing a counterexample show that  $X _ { n } \to X$  in distribution does not imply  $X _ { n } \to X$  in probability.

## Exercise 5.

Let  $( \Omega , \mathcal { F } , P )$  be a probability space and  $\{ X _ { n } \} _ { n }$  a sequence of  $\mathbb { R } ^ { d }$  valued random variables with Gaussian distribution  $\mu _ { X _ { n } } = \mathcal { N } ( m _ { n } , \Sigma _ { n } )$  on  $( \mathbb { R } ^ { d } , \mathcal { B } ( \mathbb { R } ^ { d } ) )$  for all  $n .$ 

 $i )$  Show that if  $m _ { n } \to m$  and  $\Sigma _ { n } \to \Sigma$  for  $n \to \infty ,$  then  $X _ { n } \to X$  in distribution, where  $X$  has distribution  $\mathcal { N } ( m , \Sigma ) .$   $i i )$  Show that if  $X _ { n } \to X$  in  $L ^ { 2 } ,$  then  $\mu _ { X }$  is Gaussian.  $i i i )$  Show that if  $X _ { n } \to X$  in distribution, then  $\mu _ { X }$  is Gaussian. Hint. Recall that a family of probability measure  $\{ \mu _ { n } \} _ { n }$  is called tight if for any  $\epsilon > 0 ,$  there exists a compact set  $K _ { \epsilon }$  such that for all  $\mu _ { n }$  one has  $\mu _ { n } ( K _ { \epsilon } ) > 1 - \epsilon$ . Moreover, for  $\mathbb { R } ^ { d }$  valued random variables, one has that a sequence of weakly convergent probability measures is tight (Prokhorov’s Theorem). Use this information to prove by contradiction that both  $m _ { n } , \Sigma _ { n }$  are bounded sequences and contain converging subsequences.

Remark. If  $X \colon \Omega \to \mathbb { R } ^ { d }$  has Gaussian distribution  $\mu _ { X } = \mathcal { N } ( m , \Sigma )$  , then its characteristic function is

$$\hat { \mu } ( t ) : = \mathbb { E } [ e ^ { i X ^ { \top } t } ] = \exp \{ i m ^ { \top } t - \frac { 1 } { 2 } t ^ { \top } \Sigma t \} , \quad \text { f o r } t \in \mathbb { R } ^ { d } .$$

## Moreover, one has that

• if  $\mu _ n \rightarrow \mu$ , (equivalently  $X _ n \rightarrow X$  in distribution), then  $\hat { \mu } _ n ( t ) \rightarrow \hat { \mu } ( t ) , \quad \forall t \in \mathbb { R } ^ d$   
• if  $\hat { \mu } _ n ( t ) \to \psi ( t ) , \quad \forall t \in \mathbb { R } ^ d$  and  $\psi ( t )$  is continuous at  $t = 0$ , then  $\psi$  is the characteristic function of a probability distribution  $\mu$ , and  $\mu _ n \rightarrow \mu$ .

## Exercise 6.

Let  $( \Omega , \mathcal { F } , P )$  be a probability space and  $\mathcal { G } \subseteq \mathcal { F }$  be a  $\sigma$ -algebra. Let  $X , Y \colon \Omega \to \mathbb { R }$  be integrable random variables on Q. Using the definition of conditional expectation of random variables given a \sigma-algebra, prove the following statements.

$$i ) \ \mathbb { E } ( a X + b Y | \mathcal { G } ) = a \mathbb { E } ( X | \mathcal { G } ) + b \mathbb { E } ( Y | \mathcal { G } ) \text { a . s . } \ \text { f o r } a , b \in \mathbb { R } .$$

ii) If  $X$  is  $\mathcal { G }$ -measurable then  $\mathbb { E } ( X | \mathcal { G } ) = X$  a.s.

 $i i i )$  If  $X$  is  $\mathcal { G }$ -measurable and  $X Y$  is integrable then  $\mathbb { E } ( X Y | \mathcal { G } ) = X \mathbb { E } ( Y | \mathcal { G } )$  a.s.

 $i v )$  If  $X$  is independent of  $\mathcal { G }$  then  $\mathbb { E } ( X | \mathcal { G } ) = \mathbb { E } ( X )$  a.s.  $v )$  If  $\mathcal { H }$  is a  $\sigma$ -algebra such that  $\mathcal { H } \subseteq \mathcal { G }$  then

 $\mathbb { E } ( X | \mathcal { H } ) = \mathbb { E } ( \mathbb { E } ( X | \mathcal { G } ) | \mathcal { H } ) = \mathbb { E } ( \mathbb { E } ( X | \mathcal { H } ) | \mathcal { G } )$  a.s.

vi) If  $X \leqslant Y$  a.s. then  $\mathbb { E } ( X | \mathcal { G } ) \leqslant \mathbb { E } ( Y | \mathcal { G } )$  a.s.