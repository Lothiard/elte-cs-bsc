= Lineáris rendszerek folytatása: inhomogén eset és speciális sajátértékek

Lineáris differenciálegyenletekkel foglalkoztunk; fontos eset, amikor *állandó együtthatók* vannak. Ezek voltak az elsőrendű, állandó együtthatós lineáris differenciálegyenlet-rendszerek:
$
  y'_1 (x) = y_1 (x) + 2 y_2 (x) + e^x\
  y'_2 (x) = 2 y_1 (x) + y_2 (x)
$
(Az együtthatók függvényekkel is meg lehetnének szorozva, de akkor más lenne a megközelítés.) Az egyenletrendszer vektorokra átírható:
$
  vec(y'_1 (x), y'_2 (x)) = mat(1, 2; 2, 1) dot vec(y_1 (x), y_2 (x)) + vec(e^x, 0), " tömören: " y'(x) = A y(x) + b(x)
$

== A példa megoldása

/ 1. lépés: homogén megoldás. $y'(x) = A y(x)$; a megoldáshalmaz, $cal(M)_h$, $n$-dimenziós altér. Keressük az $e^(lambda x) v$ alakú megoldásokat:
  $
    y(x) = e^(lambda x) v ==> y'(x) = lambda e^(lambda x) v = A e^(lambda x) v <==> lambda v = A v
  $
  azaz ha $lambda$ sajátérték, $v$ pedig hozzá tartozó sajátvektor, akkor $e^(lambda x) v$ megoldás. A korábbi példában (most a $lambda = 3$-at vesszük előre):
  $
    lambda_1 = 3, " " v = v_1 vec(1, 1) ==> phi_1 (x) = e^(3x) vec(1, 1)\
    lambda_2 = -1, " " v = v_1 vec(1, -1) ==> phi_2 (x) = e^(-x) vec(1, -1)
  $
  $
    Phi(x) = [phi_1 (x), phi_2 (x)] = mat(e^(3x), e^(-x); e^(3x), -e^(-x)), " " y_h (x) = Phi(x) vec(C_1, C_2), " " C_1, C_2 in RR
  $

/ 2. lépés: inhomogén partikuláris megoldás. A trükk: keressük a partikuláris megoldást $y_p (x) = Phi(x) dot C(x)$ alakban, ahol $C(x) = vec(C_1 (x), C_2 (x))$ (az állandók "variálása"). Behelyettesítve az $y'_p = A y_p + b$ egyenletbe:
  $
    Phi'(x) C(x) + Phi(x) C'(x) = A Phi(x) C(x) + vec(e^x, 0)
  $
  Mivel $Phi$ oszlopai homogén megoldások, $Phi' = A Phi$, így a megfelelő tagok kiesnek:
  $
    Phi(x) C'(x) = vec(e^x, 0) ==> C'(x) = [Phi(x)]^(-1) vec(e^x, 0)
  $
  A $Phi$ determinánsa és inverze:
  $
    det Phi(x) = e^(3x) dot (-e^(-x)) - e^(-x) dot e^(3x) = -2 e^(2x)\
    [Phi(x)]^(-1) = 1/(-2 e^(2x)) mat(-e^(-x), -e^(-x); -e^(3x), e^(3x)) = 1/2 mat(e^(-3x), e^(-3x); e^x, -e^x)
  $
  Ebből
  $
    C'(x) = 1/2 mat(e^(-3x), e^(-3x); e^x, -e^x) vec(e^x, 0) = 1/2 vec(e^(-2x), e^(2x))\
    C'_1 (x) = 1/2 e^(-2x) ==> C_1 (x) = 1/2 dot (e^(-2x))/(-2) = -1/4 e^(-2x)\
    C'_2 (x) = 1/2 e^(2x) ==> C_2 (x) = 1/4 e^(2x)
  $
  és a partikuláris megoldás:
  $
    y_p (x) = Phi(x) C(x) = -1/4 e^(3x) e^(-2x) vec(1, 1) + 1/4 e^(-x) e^(2x) vec(1, -1) = 1/4 e^x (vec(-1, -1) + vec(1, -1)) = vec(0, -1/2 e^x)
  $
  (Ellenőrzés: $y'_p = (0, -1/2 e^x)$ és $A y_p + b = (-e^x + e^x, -1/2 e^x)$ -- egyezik.)

/ 3. lépés: általános megoldás.
  $
    y(x) = y_h (x) + y_p (x) = C_1 e^(3x) vec(1, 1) + C_2 e^(-x) vec(1, -1) + vec(0, -1/2 e^x), " " C_1, C_2 in RR
  $
  Ha a kezdeti feltétel $y(0) = (1, 1/2)$:
  $
    vec(C_1 + C_2, C_1 - C_2 - 1/2) = vec(1, 1/2) ==> C_1 + C_2 = 1, " " C_1 - C_2 = 1 ==> C_1 = 1, " " C_2 = 0
  $
  $
    y(x) = vec(e^(3x), e^(3x) - 1/2 e^x)
  $

== Mi van, ha a homogén rész nem megy ilyen simán?

Eddig kihasználtuk, hogy annyi lineárisan független (valós) sajátvektorunk volt, amennyi kellett. Két dolog mehet félre: a sajátértékek lehetnek *komplexek* (ekkor $e^(lambda x) v$ nem valós megoldás), vagy egy többszörös sajátértékhez *nincs elég független sajátvektor*.

=== 1. probléma: komplex sajátértékek

$
  y'(x) = mat(3, -2; 4, -1) y(x)
$
Az $e^(lambda x)$ alakú megoldásokhoz $lambda v = A v$:
$
  det(A - lambda I) = mat(delim: "|", 3 - lambda, -2; 4, -1 - lambda) = (3 - lambda)(-1 - lambda) - (-2) dot 4 = lambda^2 - 2 lambda + 5 = 0\
  lambda_(1, 2) = (2 plus.minus sqrt(4 - 20))/2 = (2 plus.minus 4i)/2 = 1 plus.minus 2i
$
A trükk az, hogy a komplex megoldások közül megnézem, tudok-e belőlük függetlent, és utána valós megoldásokat csinálni.

A sajátvektorok: $(A - lambda I) v = 0$.

$lambda_1 = 1 + 2i$:
$
  mat(2 - 2i, -2; 4, -2 - 2i) vec(v_1, v_2) = 0\
  (2 - 2i) v_1 - 2 v_2 = 0 ==> v_2 = (1 - i) v_1\
  "a másik sor: " 4 v_1 - (2 + 2i)(1 - i) v_1 = 4 v_1 - 4 v_1 = 0 " " (0 = 0)\
  ==> v = v_1 vec(1, 1 - i), " " v_1 in CC " tetszőleges"
$

Itt ki lehetne használni, hogy a sajátvektorok egymás konjugáltjai, de azért számoljuk ki.

$lambda_2 = 1 - 2i$:
$
  mat(2 + 2i, -2; 4, -2 + 2i) vec(v_1, v_2) = 0\
  (2 + 2i) v_1 - 2 v_2 = 0 ==> v_2 = (1 + i) v_1\
  "a másik sor: " 4 v_1 + (-2 + 2i)(1 + i) v_1 = 4 v_1 - 4 v_1 = 0\
  ==> v = v_1 vec(1, 1 + i), " " v_1 in CC " tetszőleges"
$
$
  phi_1 (x) = e^((1 + 2i) x) vec(1, 1 - i), " " phi_2 (x) = e^((1 - 2i) x) vec(1, 1 + i)
$

Megjegyzések:
- a sajátvektorok egymás konjugáltjai, a sajátértékek is egymás konjugáltjai (konjugált párok, mert $A$ valós),
- Euler-formula: $e^(i z) = cos(z) + i sin(z)$ (hatványsorból azonnal adódik).

$
  e^((1 + 2i) x) = e^x e^(i 2x) = e^x (cos(2x) + i sin(2x))\
  e^((1 - 2i) x) = e^x e^(i (-2x)) = e^x (cos(-2x) + i sin(-2x)) = e^x (cos(2x) - i sin(2x))
$
Mivel $vec(1, 1 - i) = vec(1, 1) + i vec(0, -1)$, a szorzást elvégezve $phi_1$ valós és képzetes része:
$
  phi_1 (x) = e^x [(cos(2x) vec(1, 1) + sin(2x) vec(0, 1)) + i (sin(2x) vec(1, 1) - cos(2x) vec(0, 1))]
$
és $phi_2 = overline(phi_1)$. Így *független valós megoldásokat* tudok létrehozni:
$
  (phi_1 (x) + phi_2 (x))/2 = e^x [cos(2x) vec(1, 1) + sin(2x) vec(0, 1)] = e^x vec(cos(2x), cos(2x) + sin(2x))\
  (phi_1 (x) - phi_2 (x))/(2i) = e^x [sin(2x) vec(1, 1) - cos(2x) vec(0, 1)] = e^x vec(sin(2x), sin(2x) - cos(2x))
$
(Függetlenek: $x = 0$-ban az oszlopok $(1, 1)$ és $(0, -1)$, determinánsuk $-1 != 0$.) Tehát
$
  y_h (x) = C_1 e^x vec(cos(2x), cos(2x) + sin(2x)) + C_2 e^x vec(sin(2x), sin(2x) - cos(2x)) = e^x mat(cos(2x), sin(2x); cos(2x) + sin(2x), sin(2x) - cos(2x)) vec(C_1, C_2)
$

=== 2. probléma: nincs elég független sajátvektor

$
  y'(x) = mat(3, 1; -1, 1) y(x)
$
Keressük a $phi(x) = e^(lambda x) v$ alakú megoldásokat, $lambda v = A v$. A sajátértékek:
$
  det(A - lambda I) = mat(delim: "|", 3 - lambda, 1; -1, 1 - lambda) = (3 - lambda)(1 - lambda) - (-1) dot 1 = lambda^2 - 4 lambda + 4 = 0 <==> lambda_1 = lambda_2 = 2
$
A sajátvektorok:
$
  mat(1, 1; -1, -1) vec(v_1, v_2) = vec(0, 0) <==> v_1 + v_2 = 0\
  v_1 in RR " tetszőleges és " v_2 = -v_1 ==> v = v_1 vec(1, -1)\
  ==> phi_1 (x) = e^(2x) vec(1, -1) " megoldás"
$
Kellene még egy megoldás -- de csak egy sajátvektorunk van. Az ötlet a skaláris esetből ismert: kétszeres gyöknél az $e^(lambda x)$ mellé megjelenik az $x e^(lambda x)$ is. (A jegyzet szerint: ha a $P(lambda)$ karakterisztikus polinomnak $lambda = 2$ kétszeres gyöke, akkor $P'(lambda)$-nak is gyöke, és emiatt létezik $x$-szel szorzott tagot tartalmazó megoldás.) Keressük tehát a második megoldást
$
  phi_2 (x) = e^(lambda x) (p x + q), " ahol " p, q in RR^2
$
alakban. Behelyettesítve:
$
  phi_2' (x) = e^(lambda x) (lambda p x + lambda q + p), " " A phi_2 (x) = e^(lambda x) (A p x + A q)
$
Ezek akkor egyenlők minden $x$-re, ha
$
  A p = lambda p " (azaz " p " sajátvektor), " " " (A - lambda I) q = p
$
$lambda = 2$ esetén legyen $p = vec(1, -1)$ (a sajátvektor), és oldjuk meg $(A - 2I) q = p$-t:
$
  mat(1, 1; -1, -1) vec(q_1, q_2) = vec(1, -1) <==> q_1 + q_2 = 1, " pl. " q = vec(1, 0)
$
(A $q$ csak egy $p$-vel arányos taggal együtt határozódik meg, ami csak $phi_1$ egy számszorosát adja hozzá -- ezért választhatunk egyszerű $q$-t.) Így
$
  phi_2 (x) = e^(2x) vec(x + 1, -x)
$
(Ellenőrzés: $phi_2' = e^(2x) (2x + 3, -2x - 1) = A phi_2$.) Az általános homogén megoldás:
$
  y_h (x) = C_1 e^(2x) vec(1, -1) + C_2 e^(2x) vec(x + 1, -x), " " C_1, C_2 in RR
$

