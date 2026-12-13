import OMAReductions.R_Erdos102_erdos_102_R3
/- Four-point lines. Separate check of step 3. -/
noncomputable section
open scoped Finset
open _root_ renaming Real → R,
 Nat → N,
 abs_sub_comm → aC,
 mul_div_cancel₀ → dc,
 mul_comm → Mc,
 le_mul_of_one_le_left → lu,
 mul_div_assoc → Md,
 one_mul → om,
 mul_pos → MP,
 sub_self → bf,
 IsAlgebraic → IA,
 pow_le_pow_left₀ → Pw,
 le_rfl → LR,
 le_of_mul_le_mul_right → lr,
 lt_of_lt_of_le → lO,
 le_abs_self → LA,
 div_eq_mul_inv → DQ,
 abs_zero → aZ,
 abs_div → av,
 abs_add_le → aA,
 zero_add → za,
 mul_ne_zero → mz,
 mul_le_of_le_one_right → Mo,
 le_total → la,
 min_le_right → mH,
 mul_one → mo,
 min_le_left → mL,
 le_of_eq → lq,
 zero_lt_one → zo,
 one_ne_zero → Oz,
 add_mul → AM,
 mul_sub → Ml,
 div_lt_iff₀ → DI,
 lt_of_not_ge → ln,
 add_comm → Ad,
 le_antisymm → ly,
 exists_nat_gt → eG,
 add_nonneg → an,
 pow_succ' → pW,
 div_pos → Dv,
 mul_left_cancel₀ → ue,
 smul_smul → sS,
 div_eq_iff → dQ
open Nat renaming cast_mul → cM,
 add_le_add_right → Na,
 add_le_add_left → nA
open Finset renaming card_product → Cr,
 card_eq_sum_card_fiberwise → cq,
 card_range → Cd,
 mem_product → mm,
 single_le_sum → oS,
 filter_subset_filter → ff
open _root_ renaming mul_le_mul_of_nonneg_right → mulR,
 mul_le_mul_of_nonneg_left → mulL,
 abs_nonneg → An,
 add_le_add → Aa,
 mul_nonneg → mN,
 le_trans → Ln,
 sq_nonneg → sN,
 div_le_iff₀ → Di,
 le_add_of_nonneg_right → AR,
 le_add_of_nonneg_left → aD,
 nsmul_eq_mul → nE,
 div_mul_cancel₀ → divC,
 congrArg → cA,
 half_pos → Hp,
 abs_mul → Am,
 mul_assoc → mA,
 zero_le_one → zl,
 abs_of_pos → ao,
 mul_le_of_le_one_left → mO,
 le_of_not_gt → lN,
 div_mul_eq_mul_div → dm,
 sub_ne_zero → SZ,
 mul_left_comm → Mf,
 mul_le_mul → MM
open Nat renaming cast_nonneg → CN,
 cast_le → Cl
open Finset renaming mem_filter → mf,
 mem_image → mG,
 mem_image_of_mem → mi,
 mem_union_left → mU,
 mem_union_right → ur,
 card_le_card → CL,
 card_le_card_of_injOn → cI,
 sum_congr → Sc,
 sum_le_sum → su,
 sum_const → sK,
 filter_subset → fb
open Filter renaming eventually_ge_atTop → EG,
 eventually_all_finset → eF,
 atTop → aT
open scoped EuclideanGeometry in
private abbrev E2:=ℝ²
private abbrev FS:=Finset
private abbrev F4:=Fin 4
section
open EuclideanGeometry
namespace FL
structure FA where
 points:FS E2
 cE:FS E2
 mark:E2->F4->E2
end FL
end
section
open Finset EuclideanGeometry
section
open scoped Classical
namespace FL.FR
def port(F:FA)(r:F4)(z:E2):E2:=F.mark z r
structure Gh(F:FA)(L a:R) where
 one_le:1<=L
 pos:0<a
 small:a<=1
 labels:FS E2
 subset:labels⊆F.points
 loc:E2->R×R
 inj:Set.InjOn loc ↑F.cE
 Hz:∀z∈F.cE,|(loc z).1|<=1
 graph:E2->R->R
 SP:E2->R->R
 height_bound:∀i∈labels,∀x:R,|x|<=1->|graph i x|<=L
 sB:∀i∈labels,∀x:R,|x|<=1->|SP i x|<=L
 slope_lip:∀i∈labels,∀x y:R,|x|<=1->|y|<=1->|SP i y-SP i x|<=L*|y-x|
 taylor:∀i∈labels,∀x y:R,|x|<=1->|y|<=1->|graph i y-graph i x-SP i x*(y-x)|<=L*(y-x)^2
 tH:∀z∈F.cE,∀r:F4,port F r z∈labels∧graph (port F r z) (loc z).1=(loc z).2
 Tv:∀z∈F.cE,∀w∈F.cE,∀r s:F4,r≠s->a<=|SP (port F r z) (loc z).1-SP (port F s w) (loc w).1|
 pair:∀i∈labels,∀j∈labels,i≠j->∀T:FS R,(∀x∈T,|x|<=1∧graph i x=graph j x)->#T<=2
end FL.FR
end
open Filter Topology
open scoped Classical BigOperators
end
section
open Filter Topology
section
open Finset
open scoped Classical
namespace FL.FR
variable{St LB:Type*}{a:St->F4->LB}{X:St->ℝ×ℝ}{m h:LB->ℝ}
def weight(a:St->F4->LB)(m:LB->R)(e:St)(r:F4):=(m (a e r)-m (a e 0))/(m (a e 1)-m (a e 0))
end FL.FR
end
section
open scoped Classical
namespace FL
namespace FR
variable{St LB:Type*}
variable{a:St->F4->LB}{X:St->ℝ×ℝ}{m h u v:LB->ℝ}
def cr(a:St->F4->LB)(m:LB->R)(e:St):=weight a m e 2*(1-weight a m e 3)/(weight a m e 3*(1-weight a m e 2))
end FR
end FL
end
open Finset EuclideanGeometry
open scoped Classical
namespace FL
namespace FR
variable{F:FA}{L a δ:ℝ}
def Gh.tg(P:Gh F L a):Prop:=∀i∈P.labels,∀x:R,|x|<=1->
  P.SP i x=P.SP i 0∧P.graph i x=P.SP i 0*x+P.graph i 0
def Gh.ratio(P:Gh F L a)(z:E2):R:=cr (fun y r=>port F r y) (fun i=>P.SP i 0) z
lemma In(templates:OMA.R_Erdos102_erdos_102_R3.H1)(L a)(hd:0<δ):∃N:ℕ,∃T:FS R,(∀r∈T,IA ℚ r)∧∀F:FA,∀P:Gh F L a,P.tg->N<=#F.points->δ*(#F.points:R)^2<=#F.cE->∃z∈F.cE,P.ratio z∈T:=by
 obtain⟨n,T,hT,h⟩:=templates L a δ hd
 refine⟨n,T,hT,?_⟩
 intro F P straight hn hc
 exact h F.points F.cE P.labels F.mark P.loc P.graph P.SP
  ⟨P.one_le,P.pos,P.small,P.subset,P.inj,P.Hz,
   fun i hi x hx=>⟨P.height_bound i hi x hx,P.sB i hi x hx,straight i hi x hx⟩,
   P.tH,P.Tv,P.pair⟩ hn hc
end FR
open FR
structure ng(F:FA) where
 m:E2->R
 h:E2->R
 X:E2->R×R
 lines:Set.InjOn (fun i=>(m i,h i)) ↑F.points
 sites:Set.InjOn X ↑F.cE
 present:∀e∈F.cE,∀r,F.mark e r∈F.points
 tH:∀e∈F.cE,∀r,(X e).2=m (F.mark e r)*(X e).1+h (F.mark e r)
namespace ng
variable{F:FA}(A:ng F){L a δ:ℝ}
def TV(L a:R):Prop:=(∀i∈F.points,|A.m i|<=L)∧∀e∈F.cE,∀e'∈F.cE,∀r s,r≠s->
  a<=|A.m (F.mark e r)-A.m (F.mark e' s)|
def ratio(e:E2):R:=cr F.mark A.m e
def radius:R:=1+(∑e∈F.cE,|(A.X e).1|)+∑i∈F.points,|A.h i|
lemma radius_pos:0<A.radius:=by unfold radius;positivity
lemma RX{e}(he:e∈F.cE):|(A.X e).1/A.radius|<=1:=by
 rw[av,ao A.radius_pos,div_le_one A.radius_pos]
 unfold radius
 exact(oS (f:=fun z=>|(A.X z).1|) (fun _ _=>An _) he).t
  ((aD zl).t (AR (by positivity)))
lemma dH{i}(hi:i∈F.points):|A.h i/A.radius|<=1:=by
 rw[av,ao A.radius_pos,div_le_one A.radius_pos]
 unfold radius
 exact(oS (f:=fun z=>|A.h z|) (fun _ _=>An _) hi).t
  (aD (by positivity))
def pH(hL:0<=L)(ha:0<a)(ht:A.TV L a):Gh F (L+1) (min a 1) where
 one_le:=aD hL;pos:=lt_min ha zo;small:=mH _ _;labels:=F.points;subset:=Subset.rfl
 loc e:=((A.X e).1/A.radius,(A.X e).2/A.radius)
 inj:=by
  intro e he z hz heq;refine A.sites he hz (Prod.ext ?_ ?_)
  ·exact(div_left_inj' A.radius_pos.ne').1 (cA Prod.fst heq)
  ·exact(div_left_inj' A.radius_pos.ne').1 (cA Prod.snd heq)
 Hz _:=A.RX;graph i x:=A.m i*x+A.h i/A.radius;SP i _:=A.m i
 height_bound i hi x hx:=(aA _ _).t (Aa (by rw[Am];exact(Mo (An _) hx).t (ht.1 i hi)) (A.dH hi))
 sB i hi _ _:=(ht.1 i hi).t (AR zl)
 slope_lip:=by intro i hi x y hx hy;rw[bf,aZ];positivity
 taylor:=by
  intro i hi x y hx hy
  rw[show A.m i*y+A.h i/A.radius-(A.m i*x+A.h i/A.radius)-A.m i*(y-x)=0 by ring,aZ];positivity
 tH:=by intro e he r;refine⟨A.present e he r,?_⟩;rw[port,A.tH e he,add_div,Md]
 Tv e he z hz r s hn:=(mL _ _).t (ht.2 e he z hz r s hn)
 pair:=by
  intro i hi j hj hn T hT;refine Ln (card_le_one.2 ?_) (by decide);intro x hx y hy
  have hh:=(hT x hx).2;have hk:=(hT y hy).2;by_contra he
  have hm:A.m i=A.m j:=by apply mul_right_cancel₀ (SZ.2 he);linear_combination hh-hk
  have hb:A.h i=A.h j:=by rw[hm] at hh;exact(div_left_inj' A.radius_pos.ne').1 (add_left_cancel hh)
  exact hn (A.lines hi hj (Prod.ext hm hb))
lemma sg(hL:0<=L)(ha:0<a)(ht):(A.pH hL ha ht).tg:=by intro i hi x hx;refine⟨rfl,?_⟩;simp[pH]
end ng
end FL
end
open Finset
section
open scoped Classical
namespace FL.Bands
variable{α β:Type*}{A B C D:α->β}{E R S T:FS α}{d g K r:ℝ}
def Pair(A B:α->β)(E:FS α):Prop:=Set.InjOn (fun e=>(A e,B e)) (E:Set α)
def size(A:α->β)(E:FS α):ℝ:=#(E.image A)
def wd(A B:α->β)(E:FS α):ℝ:=size A E+size B E
def ar(A B C D:α->β)(E:FS α):ℝ:=wd A B E*wd C D E
def BT(A B C D:α->β)(E:FS α)(d:ℝ):Prop:=∀R⊆E,#R-d*ar A B C D R<=(#E:ℝ)-d*ar A B C D E
def Bound(A B C D:α->β)(E:FS α)(d K:ℝ):Prop:=∀R⊆E,(#R:ℝ)<=d*ar A B C D R+K
lemma Pair.mono(hp:Pair A B E)(h:R⊆E):Pair A B R:=Set.InjOn.mono (by grind) hp
lemma Pair.swap(hp:Pair A B E):Pair B A E:=by intro e he f hf h;aesop
lemma zm(A:α->β)(h:R⊆E):size A R<=size A E:=Cl.2 (CL (image_mono A h))
lemma zN(A:α->β)(E):0<=size A E:=CN _
lemma WM(A B:α->β)(h:R⊆E):wd A B R<=wd A B E:=Aa (zm A h) (zm B h)
lemma wN(A B:α->β)(E):0<=wd A B E:=an (zN _ _) (zN _ _)
lemma right(A B:α->β)(E):size B E<=wd A B E:=aD (zN A E)
lemma Nn(A B C D:α->β)(E):0<=ar A B C D E:=mN (wN ..) (wN ..)
section
variable(hp:Pair A B E)
include hp
lemma Pair.count{U V:FS β}(hu:∀i∈E,A i∈U)
  (hv:∀i∈E,B i∈V):(#E:ℝ)<=(#U:ℝ)*#V:=by
 have hc:#E<=#(U×ˢ V):=cI (fun e=>(A e,B e)) (fun e he=>(by grind)) hp;rw[Cr] at hc;exact_mod_cast hc
lemma Pair.bound:(#E:ℝ)<=size A E*size B E:=hp.count (by grind) (by grind)
lemma Pair.square:(#E:ℝ)<=wd A B E^2:=by
 rw[sq]
 exact hp.bound.t (MM ((AR (zN B E))) (right ..) (zN _ _) (wN ..))
lemma Pair.base(hq:Pair C D E):(#E:ℝ)<=ar A B C D E:=by
 rcases la (wd A B E) (wd C D E) with h|h
 ·exact hp.square.t (by rw[sq];exact mulL h (wN ..))
 ·exact hq.square.t (by rw[sq];exact mulR h (wN ..))
lemma Pair.wide
  (hm:d*ar A B C D E<#E):d*wd C D E<=wd A B E:=by
 have ht:=hm.te hp.square;rw[ar,Mf,sq] at ht
 exact((mul_lt_mul_iff_right₀ (lt_of_le_of_ne (wN A B E) (by
  rintro h;rw[←h,zero_mul,zero_mul] at ht
  order))).1 ht).le
lemma Pair.many
  (hm:d*ar A B C D E<#E):d*wd C D E<=size A E:=by
 have hc:(#E:ℝ)<=wd A B E*size A E:=hp.swap.bound.t (mulR (right ..) (zN _ _));have ht:=hm.te hc
 rw[ar,Mf] at ht
 exact((mul_lt_mul_iff_right₀ (lt_of_le_of_ne (wN A B E) (by
  rintro h;rw[←h,zero_mul,zero_mul] at ht
  order))).1 ht).le
end
def Full(A:α->β)(E S:FS α):Prop:=∃e∈E,∀i∈E,A i=A e->i∈S
lemma BT.thc(hb:BT A B C D E d)(hd:0<=d)
  (hp:Pair A B E)(hf:Full A E R):d*wd C D E<=wd A B R:=by
 obtain⟨e,he,h⟩:=hf
 apply((show d*wd C D E<=(#(E.filter fun i=>A i=A e):ℝ) from by
  let R:=E.filter fun i=>¬A i=A e
  have hr:R⊆E:=fb _ _
  have hx:size A R+1<=size A E:=by
   have hu:insert (A e) (R.image A)⊆E.image A:=(by grind)
   have hn:A e∉R.image A:=by grind
   have h:=CL hu;rw[card_insert_of_notMem hn] at h;unfold size;exact_mod_cast h
  have hw:wd A B R+1<=wd A B E:=by unfold wd;linarith only[hx,zm B hr]
  have hc:ar A B C D R+wd C D E<=ar A B C D E:=by
   have h:=mulL (WM C D hr) (wN A B R);unfold ar
   linarith only[h,mulR hw (wN C D E)]
  have heq:(#(E.filter fun i=>A i=A e):ℝ)+#R=#E:=by
   exact_mod_cast Finset.card_filter_add_card_filter_not (s:=E) (fun i=>A i=A e)
  linarith only[heq,hb R hr,mulL hc hd])).t
 apply Ln _ (right A B R);apply Cl.2;refine cI B ?_ ?_
 ·intro i hi
  grind
 ·intro i hi j hj h'
  obtain⟨hi,ha⟩:=mf.1 hi;obtain⟨hj,hb⟩:=mf.1 hj;exact hp hi hj (by grind)
section
variable{k:N}{U V:FS β}{c f:β->ℝ}{a b:ℝ}
lemma fy(U:FS β)(f:β->ℝ)(k)(hk:k<=#U):∃V⊆U,#V=k∧∀x∈V,∀y∈U,y∉V->f x<=f y:=by induction k generalizing U with
 |zero=>simp
 |succ k ih=>
  let⟨z,hz,hmin⟩:=exists_min_image U f (card_pos.1 (by omega));let⟨V,hV,hc,hle⟩:=ih (U.erase z) (by grind)
  refine⟨insert z V,(by grind),?_,?_⟩
  ·grind
  ·grind
lemma threshold(U:FS β)(f:β->ℝ)(hk:0<k)(hle:k<=#U):∃V⊆U,#V=k∧∃a:ℝ,(∀x∈V,f x<=a)∧(∀y∈U,f y<a->y∈V):=by
 let⟨V,hV,hc,hh⟩:=fy U f k hle;let⟨z,hz,he⟩:=exists_max_image V f (card_pos.1 (by omega))
 exact⟨V,hV,hc,f z,he,(by grind)⟩
lemma orD(hp:Pair C D E)(hs:S⊆E)
  (hu:U⊆E.image C)(hcu:#U=k)(hcv:#V=k)
  (hc:∀i∈U,c i<=a)(hf:∀j∈E.image D,f j<b->j∈V)
  (hab:a<=b)(ho:∀z∈S,f (D z)<c (C z)):∃R⊆S,(#S:ℝ)<=#R+(k:ℝ)^2∧wd C D R<=wd C D E-k:=by
 let R:=S.filter fun z=>C z∉U;have hr:R⊆S:=fb _ _
 have hb:∀z∈S \ R,C z∈U:=by grind
 have hl:∀z∈S \ R,D z∈V:=by grind
 have hcnt:=(hp.mono (by grind)).count hb hl
 have he:(#(S \ R):ℝ)+#R=#S:=by exact_mod_cast (by grind)
 refine⟨R,hr,?_,?_⟩
 ·rw[hcu,hcv] at hcnt
  grind
 ·have sub:R.image C⊆E.image C \ U:=by grind
  have hcc:size C R+(k:ℝ)<=size C E:=by
   have h:=add_le_add_left (CL sub) #U
   rw[card_sdiff_add_card_eq_card hu,hcu] at h;unfold size;exact_mod_cast h
  unfold wd;linarith only[hcc,zm D (hr.t hs)]
def Split(A B C D:α->β)(E:FS α)(r:ℝ):Prop:=∃S⊆E,∃T⊆E,(#E:ℝ)<=#S+(#T:ℝ)+r*wd C D E^2∧wd A B S+wd A B T<=wd A B E∧Full A E S∧Full A E T∧∃c f:β->ℝ,(∀e∈S,c (C e)<f (D e))∧∀e∈T,f (D e)<c (C e)
lemma SK{w}(ht:T⊆E)
  (hu:R⊆S)(hx:wd A B S+wd A B T<=wd A B E)
  (hw:w<=wd A B S)(hy:wd C D R<=wd C D E-k):ar A B C D R+ar A B C D T<=ar A B C D E-w*k:=by
 have ha:=MM (WM A B hu) hy (wN ..) (wN ..);have hb:=mulL (WM C D ht) (wN A B T);unfold ar
 linarith only[ha,hb,mulR hx (wN C D E),mulR hw (CN (α:=ℝ) k)]
lemma Split.remove(hs:Split A B C D E r)(hp:Pair A B E)(hq:Pair C D E)
  (hm:BT A B C D E d)(hd:0<=d)
  (hk:0<k)(hc:k<=#(E.image C))(hf:k<=#(E.image D)):∃S⊆E,∃T⊆E,(#E:ℝ)<=#S+(#T:ℝ)+(k:ℝ)^2+r*wd C D E^2∧ar A B C D S+ar A B C D T<=ar A B C D E-d*wd C D E*k:=by
 let⟨S,hS,T,hT,hmass,hx,hs,ht,c,f,hcs,hct⟩:=hs;let⟨U,hu,hcu,a,hca,hau⟩:=threshold _ c hk hc
 let⟨V,hv,hcv,b,hfb,hbv⟩:=threshold _ f hk hf;rcases la a b with hab|hab
 ·let⟨R,hR,hr,hw⟩:=orD hq hT hu hcu hcv hca hbv hab hct
  exact⟨R,hR.t hT,S,hS,by grind,SK hS hR (by grind) (hm.thc hd hp ht) hw⟩
 ·let⟨R,hR,hr,hw⟩:=orD hq.swap hS hv hcv hcu hfb hau hab hcs
  simp only[wd,Ad (size D _) (size C _)] at hw
  exact⟨R,hR.t hS,T,hT,by grind,SK hT hR hx (hm.thc hd hp hs) hw⟩
end
section
variable{δ:ℝ}
def Lo(δ:ℝ):ℝ:=δ^4/64
def jm(δ:ℝ):ℝ:=δ*Lo δ
def small(δ:ℝ):ℝ:=(4/δ^2)^2+1
lemma JP(h:0<δ):0<jm δ:=by unfold jm Lo;positivity
lemma sml(δ):1<=small δ:=aD (sN _)
lemma juC(hδ:0<δ)(hd:δ<=d){x y}
  (hx:0<=x)(hy:0<=y)(hw:d*x<=y):jm δ*(x*y)<=Lo δ*y^2:=by
 have hh:=(mulR hd hx).t hw;have hl:0<=Lo δ:=by unfold Lo;positivity
 unfold jm
 linarith only[mulL hh (mN hl hy)]
lemma vc(hδ:0<δ)(hd:δ<=d){y v}
  (hy:0<=y)(hl:δ^2*y/4<=v)(hu:v<=δ^2*y/2):v^2+2*(Lo δ*y^2)<=(d+jm δ)*(d*y*v):=by
 have hv:0<=v:=(by grind)
 have h1:=MM hl (show δ^2*y/2<=δ^2*y-v by linarith only[hu])
  (by positivity) hv
 have hd':=hδ.le.trans hd;have h2:=mulR (Pw hδ.le hd 2) (mN hy hv)
 have h3:=mN (JP hδ).le (show 0<=d*y*v by positivity);unfold Lo;nlinarith
lemma Tk(hδ:0<δ)(hd:δ<=d){x y z w}
  (hbig:4/δ^2<y)(hx:d*y<=x)(hz:d*x<=z)(hw:d*x<=w):∃k:N,0<k∧(k:ℝ)<=z∧(k:ℝ)<=w∧δ^2*y/4<=k∧(k:ℝ)<=δ^2*y/2:=by
 have hy:=(show 0<=4/δ^2 by positivity).t hbig.le
 have ht:4<δ^2*y:=by rw[Mc];exact(DI (by positivity)).1 hbig
 have hbound:=calc
  _<=d^2*y:=mulR (Pw hδ.le hd 2) hy
  _=d*(d*y):=by ring
  _<=_:=mulL hx (hδ.le.trans hd)
 let k:=⌊δ^2*y/2⌋₊
 have hlo:δ^2*y/4<=k:=by have:=Nat.lt_floor_add_one (δ^2*y/2);grind
 have hhi:(k:ℝ)<=δ^2*y/2:=Nat.floor_le (by positivity);have hk:0<(k:ℝ):=by grind
 exact⟨k,by exact_mod_cast hk,by grind,by grind,hlo,hhi⟩
lemma Split.es(hδ:0<δ)(hd:δ<=d)
  (hp:Pair A B E)(hq:Pair C D E)
  (hs:Split A B C D E (Lo δ))(hb:BT A B C D E d)
  (hpos:d*ar A B C D E<#E)(hbig:small δ<#E)
  (hnext:Bound A B C D E (d+jm δ) K):(#E:ℝ)<=d*ar A B C D E+2*K:=by
 have hy:=wN C D E
 have hpos':d*ar C D A B E<#E:=by rwa[ar,Mc (wd C D E)]
 have hw:4/δ^2<wd C D E:=by by_contra! h;exact hbig.neG ((hq.square.t (Pw hy h 2)).t (AR zl))
 have hflip:d*ar D C A B E<#E:=by rwa[ar,wd,Ad (size D E)]
 let⟨k,hk,hc,hf,hl,hu⟩:=Tk hδ hd hw (hp.wide hpos) (hq.many hpos')
  (hq.swap.many hflip)
 let⟨S,hS,T,hT,hcount,ha⟩:=hs.remove hp hq hb (hδ.le.trans hd) hk
  (Cl.1 hc) (Cl.1 hf)
 have hj:jm δ*ar A B C D E<=Lo δ*wd C D E^2:=juC hδ hd (wN A B E) hy (hq.wide hpos')
 linarith only[(mulL ha (an (hδ.le.trans hd) (JP hδ).le)),hcount,hj,vc hδ hd hy hl hu,hnext S hS,hnext T hT]
def nc(A B C D:α->β)(E:FS α)(r:ℝ):Prop:=∀R⊆E,1<#R->Split A B C D R r∨Split C D A B R r
lemma nc.gI(hδ:0<δ)(hd:δ<=d)(hk:small δ<=K)
  (hp:Pair A B E)(hq:Pair C D E)(hs:nc A B C D E (Lo δ))
  (hnext:Bound A B C D E (d+jm δ) K):Bound A B C D E d (2*K):=by
 intro F hF
 obtain⟨R,hR,hb,hm⟩:∃R⊆F,BT A B C D R d∧(#F:ℝ)-d*ar A B C D F<=(#R:ℝ)-d*ar A B C D R:=by
  obtain⟨R,hR,hm⟩:=exists_max_image F.powerset
   (fun s=>(#s:ℝ)-d*ar A B C D s) (powerset_nonempty _)
  have he:=mem_powerset.1 hR;exact⟨R,he,fun s hs=>(by grind),(by grind)⟩
 have he:=hR.t hF;have hK:=(sml δ).t hk;have hn:=mN (hδ.le.trans hd) (Nn A B C D R)
 suffices hh:(#R:ℝ)<=d*ar A B C D R+2*K by grind
 by_cases hh:small δ<#R
 ·by_cases hu:d*ar A B C D R<#R
  ·have hsize:1<#R:=by exact_mod_cast(sml δ).tl hh
   have hRnext:Bound A B C D R (d+jm δ) K:=fun T h=>hnext T (h.t he);rcases hs R he hsize with hu'|hu'
   ·exact hu'.es hδ hd (hp.mono he) (hq.mono he) hb hu hh hRnext
   ·have e:ar C D A B R=ar A B C D R:=Mc _ _
    rw[←e] at hu⊢
    exact hu'.es hδ hd (hq.mono he) (hp.mono he) (by
     intro R h
     simpa[ar,Mc (wd A B _) (wd C D _)] using hb R h) hu hh (by
     intro R h
     simpa[ar,Mc (wd A B _) (wd C D _)] using hRnext R h)
  ·grind
 ·grind
lemma nc.steps(hδ:0<δ)
  (hp:Pair A B E)(hq:Pair C D E)(hs:nc A B C D E (Lo δ))
  (n:N)(hd:δ<=d)(hn:1<=d+n*jm δ):Bound A B C D E d (2^n*small δ):=by
 induction n generalizing d with
 |zero=>
  simp at hn;intro R he;rw[pow_zero]
  linarith only[(mulR hn (Nn A B C D R)),((hp.mono he).base (hq.mono he)),sml δ]
 |succ n ih=>
  rw[pW,mA];apply hs.gI hδ hd (lu (zl.t (sml δ)) (by bound)) hp hq;apply ih (hd.t (AR (JP hδ).le));grind
end
variable{X Y:α->ℝ}
section
variable{a b w ε:ℝ}{N:ℕ}
lemma Ga(E:FS α)(Y:α->ℝ)
  (hn:1<=(N:ℝ)*r)(hw:0<w)(he:b-a=(N+(2:ℝ))*w):∃l:ℝ,a+w<=l∧l+w<=b-w∧(#(E.filter fun i=>l<Y i∧Y i<l+w):ℝ)<=r*#E:=by
 let L (n:ℕ):=a+(n+(1:ℝ))*w;let U (n:ℕ):=E.filter fun i=>L n<Y i∧Y i<L n+w
 have hh {m n}(hmn:m<n):L m+w<=L n:=by
  have hl:(m:ℝ)+1<=n:=by exact_mod_cast hmn
  nlinarith
 have hdis:∀{m n},m<n->Disjoint (U m) (U n):=by intro m n hm;apply disjoint_left.2;grind
 have hd:(↑(range N):Set ℕ).PairwiseDisjoint U:=by
  intro m _ n _ he';rcases lt_or_gt_of_ne he' with h|h
  ·exact hdis h
  ·grind
 have hc:∑i∈range N,#(U i)<=#E:=by rw[←card_biUnion hd];apply CL;grind
 have ht:∑i∈range N,(#(U i):ℝ)<=∑ _∈range N,r*#E:=by
  rw[sK,Cd,nE,←mA]
  exact(show ∑i∈range N,(#(U i):ℝ)<=#E by exact_mod_cast hc).t
   (lu (CN _) hn)
 have hn':0<N:=by by_contra! h;norm_num[Nat.eq_zero_of_le_zero h] at hn
 obtain⟨i,hi,h⟩:=exists_le_of_sum_le (by grind) ht;have hi':(i:ℝ)+1<=N:=by exact_mod_cast mem_range.1 hi
 refine⟨L i,?_,?_,h⟩
 ·nlinarith
 ·grind
lemma spS{A:α->β}(hs:S⊆E)(ht:T⊆E)
  (hx:∀i∈S,∀j∈T,A i≠A j):size A S+size A T<=size A E:=by
 have hc:=CL (union_subset (image_mono A hs) (image_mono A ht))
 rw[card_union_of_disjoint (by apply disjoint_left.2;grind)] at hc
 unfold size;exact_mod_cast hc
def TH(A:α->β)(E:FS α)(X Y:α->ℝ)(ε:ℝ):Prop:=∀i∈E,∀j∈E,A i=A j->|Y i-Y j|<=ε*|X i-X j|
def OR(C D:α->β)(E:FS α)(Y:α->ℝ):Prop:=∀t:ℝ,∃c f:β->ℝ,∀i∈E,(Y i<t->c (C i)<f (D i))∧(t<Y i->f (D i)<c (C i))
lemma TH.mono(h:TH A E X Y ε)(hs:S⊆E):TH A S X Y ε:=fun i hi j hj=>h i (hs hi) j (hs hj)
lemma OR.mono(h:OR C D E Y)(hs:S⊆E):OR C D S Y:=by intro t;let⟨c,f,hf⟩:=h t;tauto
lemma Hg(h:TH A E X Y ε)(ha:0<=ε)
  (hw:ε*(b-a)<w)(hx:∀i∈E,∀j∈E,|X i-X j|<=b-a)
  {i j}(hi:i∈E)(hj:j∈E)(he:A i=A j):Y i-Y j<w:=(LA _).tl ((h i hi j hj he).tl
  ((mulL (hx i hi j hj) ha).tl hw))
lemma orS(hr:0<=r)(hn:1<=(N:ℝ)*r)(ha:0<=ε)
  (he:ε*(N+(2:ℝ))<1)
  (hA:TH A E X Y ε)(hB:TH B E X Y ε)
  (hp:Pair C D E)(ho:OR C D E Y)
  {i j}(hi:i∈E)(hj:j∈E)(hij:Y i<Y j)
  (hx:∀s∈E,∀t∈E,|X s-X t|<=Y j-Y i):Split A B C D E r:=by
 let w:=(Y j-Y i)/(N+(2:ℝ));have hw:0<w:=Dv (sub_pos.2 hij) (by positivity)
 have heq:Y j-Y i=(N+(2:ℝ))*w:=(dc _ (by positivity)).s
 have hh:ε*(Y j-Y i)<w:=by rw[heq,←mA];exact mul_lt_of_lt_one_left hw he
 let⟨l,hlo,hhi,hgap⟩:=Ga E Y hn hw heq;let S:=E.filter fun s=>Y s<=l;let T:=E.filter fun t=>l+w<=Y t
 have hs:S⊆E:=fb _ _;have ht:T⊆E:=fb _ _
 have sep {P:α->β}(h:TH P E X Y ε):size P S+size P T<=size P E:=by
  apply spS hs ht;intro s h1 t h2 hf
  linarith only[(Hg h ha hh hx (ht h2) (hs h1) hf.s),(mf.1 h1).2,(mf.1 h2).2]
 refine⟨S,hs,T,ht,?_,?_,⟨i,hi,?_⟩,⟨j,hj,?_⟩,?_⟩
 ·have hc:(#E:ℝ)<=#S+(#T:ℝ)+#(E.filter fun i=>l<Y i∧Y i<l+w):=by
   exact_mod_cast(CL (by
    intro z hz;by_cases h:Y z<=l
    ·exact mU _ (mU _ (mf.2 ⟨hz,h⟩))
    by_cases k:l+w<=Y z
    ·exact mU _ (ur _ (mf.2 ⟨hz,k⟩))
    exact ur _ (mf.2 ⟨hz,ln h,ln k⟩))).t
    ((card_union_le _ _).t (Na (card_union_le S T) _))
  exact hc.t (by gcongr;exact hgap.t (mulL hp.square hr))
 ·unfold wd
  linarith only[sep hA,sep hB]
 ·intro z hz h
  exact mf.2 ⟨hz,by linarith only[hlo,Hg hA ha hh hx hz hi h]⟩
 ·intro z hz h
  exact mf.2 ⟨hz,by linarith only[hhi,Hg hA ha hh hx hj hz h.s]⟩
 ·let⟨c,f,hf⟩:=ho (l+w/2)
  exact⟨c,f,fun s h=>(hf s (hs h)).1 (by linarith only[hw,(mf.1 h).2]),fun t h=>(hf t (ht h)).2 (by linarith only[hw,(mf.1 h).2])⟩
end
variable{a b w ε δ:ℝ}{N:ℕ}
lemma extent(X:α->ℝ)(hne:E.Nonempty):∃i∈E,∃j∈E,∀s∈E,∀t∈E,|X s-X t|<=X j-X i:=by
 let⟨i,hi,h⟩:=E.exists_min_image X hne;let⟨j,hj,k⟩:=E.exists_max_image X hne;exact⟨i,hi,j,hj,(by grind)⟩
lemma di(h:1<#E)(hi:Set.InjOn (fun i=>(X i,Y i)) ↑E)
  (hx:∀i∈E,∀j∈E,|X i-X j|<=b-a)
  (hy:∀i∈E,∀j∈E,|Y i-Y j|<=b-a):a<b:=by
 by_contra! h';apply h.neG;apply card_le_one.2;intro i h1 j h2;have hh:=sub_nonpos.2 h'
 exact hi h1 h2 (by grind)
structure GR(A B C D:α->β)(E:FS α)(X Y:α->ℝ)(ε:ℝ):Prop where
 sites:Set.InjOn (fun i=>(X i,Y i)) ↑E
 Hz:Pair A B E
 vert:Pair C D E
 thinA:TH A E X Y ε
 thinB:TH B E X Y ε
 thinC:TH C E Y X ε
 thinD:TH D E Y X ε
 across:OR C D E Y
 vi:OR A B E X
lemma GR.cnC(p:GR A B C D E X Y ε)
  (hr:0<=r)(hn:1<=(N:ℝ)*r)(ha:0<=ε)
  (he:ε*(N+(2:ℝ))<1):nc A B C D E r:=by
 intro R hR h;have hi:=p.sites.mono (coe_subset.2 hR);have hn':=card_pos.1 (Nat.zero_lt_of_lt h)
 let⟨i,hi',j,hj,hx⟩:=extent X hn';let⟨k,hk,l,hl,hy⟩:=extent Y hn';rcases la (X j-X i) (Y l-Y k) with hh|hh
 ·have hx' s hs t ht:=(hx s hs t ht).t hh
  exact .inl (orS hr hn ha he (p.thinA.mono hR) (p.thinB.mono hR)
   (p.vert.mono hR) (p.across.mono hR) hk hl (di h hi hx' hy) hx')
 ·have hy' s hs t ht:=(hy s hs t ht).t hh
  exact .inr (orS hr hn ha he (p.thinC.mono hR) (p.thinD.mono hR)
   (p.Hz.mono hR) (p.vi.mono hR) hi' hj (di h hi hx hy') hy')
lemma grB(δ)(hδ:0<δ):∃ε:ℝ,0<ε∧∃K:ℝ,1<=K∧∀(A B C D:α->β)(E:FS α)(X Y:α->ℝ),GR A B C D E X Y ε->(#E:ℝ)<=δ*ar A B C D E+K:=by
 obtain⟨K,hK,hh⟩:∃K:ℝ,1<=K∧∀(A B C D:α->β)(E:FS α),Pair A B E->Pair C D E->nc A B C D E (Lo δ)->Bound A B C D E δ K:=by
  obtain⟨n,hn⟩:=eG (1/jm δ)
  have he:1<=δ+n*jm δ:=by linarith only[(DI (JP hδ)).1 hn,hδ]
  have hk:small δ<=2^n*small δ:=lu (zl.t (sml δ)) (by bound)
  exact⟨_,(sml δ).t hk,fun _ _ _ _ _ hp hq hs=>hs.steps hδ hp hq n LR he⟩
 have hr:0<Lo δ:=by unfold Lo;positivity
 obtain⟨N,hN⟩:=eG (1/Lo δ);have hn:=((DI hr).1 hN).le
 let ε:=1/(2*(N+(2:ℝ)));have ha:0<ε:=by positivity
 have he:ε*(N+(2:ℝ))<1:=by grind
 exact⟨ε,ha,K,hK,fun _ _ _ _ E _ _ p=>hh _ _ _ _ _ p.Hz p.vert
  (p.cnC hr.le hn ha.le he) E Subset.rfl⟩
def Fo(A:α->β)(E:FS α)(X Y:α->ℝ)
  (u a:β->ℝ)(ε:ℝ):Prop:=∀i∈E,Y i=u (A i)*X i+a (A i)∧|u (A i)|<=ε
lemma Fo.thin{u a}(h:Fo A E X Y u a ε):TH A E X Y ε:=by
 intro i hi j hj he
 rw[(h i hi).1,(h j hj).1,←he,add_sub_add_right_eq_sub,←Ml,Am];exact mulR (h i hi).2 (An _)
lemma Fo.order{u a}(h:Fo A E X Y u a ε)
  (hb:Fo B E X Y u a ε)
  (ho:(∀i∈E,u (A i)<u (B i))∨∀i∈E,u (B i)<u (A i)):OR A B E X:=by
 intro t;let f (z:β):=u z*t+a z
 have he (i)(hi:i∈E):f (B i)-f (A i)=(u (B i)-u (A i))*(t-X i):=by
  unfold f
  linear_combination (h i hi).1-(hb i hi).1
 rcases ho with ho|ho
 ·refine⟨f,f,fun i hi=>?_⟩
  have hu:=sub_pos.2 (ho i hi);constructor
  ·intro he'
   exact sub_pos.1 (by simp_all)
  ·intro he'
   exact sub_neg.1 (by rw[he i hi];nlinarith)
 ·refine⟨fun z=>-f z,fun z=>-f z,fun i hi=>?_⟩
  have hu:=sub_neg.2 (ho i hi);constructor
  ·intro he'
   exact neg_lt_neg (sub_neg.1 (by rw[he i hi];nlinarith))
  ·intro he'
   exact neg_lt_neg (sub_pos.1 (by rw[he i hi];nlinarith))
lemma grS(δ)(hδ:0<δ):∃ε:ℝ,0<ε∧∃N:ℕ,∀n:ℕ,N<=n->∀(A B C D:α->β)(E:FS α)(X Y:α->ℝ),GR A B C D E X Y ε->size A E<=n->size B E<=n->size C E<=n->size D E<=n->(#E:ℝ)<δ*(n:ℝ)^2:=by
 obtain⟨ε,hε,K,hK,hg⟩:=grB (α:=α) (β:=β) (δ/8) (by positivity);obtain⟨N,hN⟩:=eG (K/(δ/2));refine⟨ε,hε,N,?_⟩
 intro n hn A B C D E X Y hp h1 h2 h3 h4
 have hh:=(DI (by positivity)).1
  (hN.te (Cl.2 hn))
 have hnn:=pos_of_mul_pos_left ((zero_lt_one.te hK).trans hh)
  (by positivity)
 have hn':1<=n:=Nat.succ_le_of_lt (by exact_mod_cast hnn)
 have ht:=le_self_pow₀ (show(1:ℝ)<=n by exact_mod_cast hn') (show 2≠(0:ℕ) by decide)
 have hx:ar A B C D E<=(n+(n:ℝ))*(n+(n:ℝ)):=MM (Aa h1 h2) (Aa h3 h4) (wN _ _ _) (by positivity)
 linarith only[hg A B C D E X Y hp,hh,mulR ht (show 0<=δ/2 by positivity),mulL hx (show 0<=δ/8 by positivity)]
end FL.Bands
end
section
open EuclideanGeometry
open scoped Classical
namespace FL.Bands
variable{A B C D:E2->E2}{E R S T:FS E2}{n:N}{d δ η ε p q t K:ℝ}
structure Br where
 labels:FS E2
 X:E2->ℝ
 Y:E2->ℝ
 m:E2->ℝ
 h:E2->ℝ
 unique:Set.InjOn (fun i=>(m i,h i)) ↑labels
namespace Br
variable{P:Br}
def LN(P:Br)(E:FS E2)(A:E2->E2):=∀i∈E,A i∈P.labels∧P.Y i=P.m (A i)*P.X i+P.h (A i)
def Si(P:Br)(E:FS E2):Prop:=Set.InjOn (fun i=>(P.X i,P.Y i)) ↑E
def Bf(P:Br)(E:FS E2)(A B:E2->E2):=∀i∈E,P.m (A i)<P.m (B i)
structure Mk(P:Br)(E:FS E2)(A B C D:E2->E2):Prop where
 sites:P.Si E
 a:P.LN E A
 b:P.LN E B
 c:P.LN E C
 d:P.LN E D
 ab:P.Bf E A B
 bc:P.Bf E B C
 cd:P.Bf E C D
lemma LN.mono(h:P.LN E A)(hs:S⊆E):P.LN S A:=fun i hi=>h i (hs hi)
lemma Bf.mono(h:P.Bf E A B)(hs:S⊆E):P.Bf S A B:=fun i hi=>h i (hs hi)
lemma Bf.trans(h:P.Bf E A B)(hk:P.Bf E B C):P.Bf E A C:=fun i hi=>(h i hi).trans (hk i hi)
lemma Mk.mono(h:P.Mk E A B C D)(hs:S⊆E):P.Mk S A B C D:=⟨h.sites.mono (by grind),h.a.mono hs,h.b.mono hs,h.c.mono hs,h.d.mono hs,h.ab.mono hs,h.bc.mono hs,h.cd.mono hs⟩
lemma size_map{α β:Type*}{A}{E:FS α}{L:FS β}
  (h:∀i∈E,A i∈L):size A E<=#L:=by
 apply Cl.2;apply CL;grind
abbrev LN.bound(h:P.LN E A):=size_map (fun i hi=>(h i hi).1)
lemma Si.pair(hs:P.Si E)(ha:P.LN E A)(hb:P.LN E B)
  (h:P.Bf E A B):Pair A B E:=by
 intro i hi j hj he;have he1:A i=A j:=cA Prod.fst he;have he2:B i=B j:=cA Prod.snd he;have ha':=(ha j hj).2
 have hb':=(hb j hj).2;rw[←he1] at ha';rw[←he2] at hb'
 have hx:P.X i=P.X j:=by apply ue (SZ.2 (h i hi).ne);linear_combination-(ha i hi).2+(hb i hi).2+ha'-hb'
 exact hs hi hj (Prod.ext hx (show P.Y i=P.Y j by rw[(ha i hi).2,hx,←ha']))
def reflect(P:Br):Br where
 labels:=P.labels;X i:=-P.X i;Y:=P.Y;m i:=-P.m i;h:=P.h
 unique:=by
  intro i hi j hj he
  exact P.unique hi hj (Prod.ext (neg_injective (cA Prod.fst he)) (show P.h i=P.h j from cA Prod.snd he))
lemma LN.reflect(h:P.LN E A):P.reflect.LN E A:=by intro i hi;simpa[Br.reflect,neg_mul_neg] using h i hi
lemma Bf.reflect(h:P.Bf E A B):P.reflect.Bf E B A:=fun i hi=>neg_lt_neg (h i hi)
lemma Mk.reflect(h:P.Mk E A B C D):P.reflect.Mk E D C B A:=by
 refine⟨?_,h.d.reflect,h.c.reflect,h.b.reflect,h.a.reflect,h.cd.reflect,h.bc.reflect,h.ab.reflect⟩
 intro i hi j hj he
 exact h.sites hi hj (Prod.ext (neg_injective (cA Prod.fst he)) (show P.Y i=P.Y j from cA Prod.snd he))
def ratio(P:Br)(A B C D:E2->E2)(i:E2):=((P.m (B i)-P.m (A i))*(P.m (D i)-P.m (C i)))/
 ((P.m (C i)-P.m (A i))*(P.m (D i)-P.m (B i)))
lemma rtR(P:Br)(A B C D)(i:E2):P.reflect.ratio D C B A i=P.ratio A B C D i:=by
 unfold ratio;simp[reflect]
 ring
end Br
end FL.Bands
end
section
open scoped Classical
namespace FL.Bands
variable{α β:Type*}{A B C D:α->β}{E R S T:FS α}{d g K r:ℝ}
section
variable{f g:β->ℝ}{n:N}{δ:ℝ}
def tw(B:α->β)(E:FS α):=(E×ˢ E).filter fun z=>B z.1=B z.2
def ordered(A B:α->β)(E:FS α)(f:β->ℝ):=(tw B E).filter fun z=>f (A z.1)<=f (A z.2)
def Ht(A B:α->β)(E:FS α)(f g:β->ℝ)(t:ℝ):=E.filter fun i=>f (A i)<=t∧t<g (B i)
lemma twC(B:α->β)(E):(#E:ℝ)^2<=size B E*#(tw B E):=by
 let G (j):=E.filter fun i=>B i=j
 have he:=by have hc:#E=∑j∈E.image B,#(G j):=cq (f:=B) (fun _ hi=>mi _ hi);exact hc
 have ht:(#(tw B E):ℝ)=∑j∈E.image B,(#(G j):ℝ)^2:=by
  have h:Set.MapsTo (fun z:α×α=>B z.1) (↑(tw B E)) ↑(E.image B):=fun z hz=>mi _ (mem_product.1 (mf.1 hz).1).1
  rw[cq h,Nat.cast_sum];apply Sc rfl;intro j _
  have hj:(tw B E).filter (fun z=>B z.1=j)=G j×ˢ G j:=by ext z;simp[tw,G,mf,mm];grind
  rw[hj,Cr,cM,sq]
 rw[ht,he]
 simpa[om,one_pow,sK,nE,mo,size] using
  sum_mul_sq_le_sq_mul_sq (E.image B) (fun _=>(1:ℝ)) (fun j=>(#(G j):ℝ))
lemma Pair.cover(hp:Pair A B E)(ho:∀i∈E,f (A i)<g (B i)):(#(ordered A B E f):ℝ)<=∑j∈E.image A,(#(Ht A B E f g (f j)):ℝ):=by
 let H:=ordered A B E f
 have h:Set.MapsTo (fun z:α×α=>A z.2) (↑H) ↑(E.image A):=fun z hz=>mi _ (mem_product.1 (mf.1 (mf.1 hz).1).1).2
 rw[cq h,Nat.cast_sum];apply su;intro j _;apply Cl.2;refine cI Prod.fst ?_ ?_
 ·rintro⟨x,y⟩ hz
  have⟨hz,hj⟩:=mf.1 hz;have⟨hz,hf⟩:=mf.1 hz;have⟨hz,hb⟩:=mf.1 hz;have⟨hx,hy⟩:=mem_product.1 hz;subst j
  exact mf.2 (by grind)
 ·rintro⟨x,y⟩ hz ⟨s,t⟩ hs he
  have⟨hz,hj⟩:=mf.1 hz;have⟨hs,hj'⟩:=mf.1 hs;have⟨hz,hb⟩:=mf.1 (mf.1 hz).1;have⟨hs,hb'⟩:=mf.1 (mf.1 hs).1
  exact Prod.ext he (hp (by grind) (by grind)
   (by grind))
def MY(n:N)(δ:ℝ)(E:FS α):Prop:=δ*(n:ℝ)^2<=#E
def trim(δ:ℝ):ℝ:=δ^2/2
lemma Tm(hd:0<δ):0<trim δ:=by unfold trim;positivity
variable(h:MY n δ E)
include h
lemma MY.weaken(hd:d<=δ):MY n d E:=Ln (mulR hd (sN _)) h
abbrev MY.nonempty(hd:0<δ)(hn:0<n):=by
 have hh:=lO (by positivity) h
 exact card_pos.1 (by exact_mod_cast hh)
lemma MY.pivot(hd:0<δ)(hn:0<n)
  (hp:Pair A B E)(ha:size A E<=n)(hb:size B E<=n)
  (ho:∀i∈E,f (A i)<g (B i)):∃S⊆E,MY n (trim δ) S∧∃t:ℝ,∀i∈S,f (A i)<=t∧t<g (B i):=by
 let L j:=(#(Ht A B E f g (f j)):ℝ)
 obtain⟨j,hj,hmax⟩:=exists_max_image (E.image A) L ((h.nonempty hd hn).image _)
 have he:(#(ordered A B E f):ℝ)<=n*L j:=by
  refine(hp.cover ho).t ?_
  have hl:=sum_le_card_nsmul (E.image A) L (L j) hmax;rw[nE] at hl;exact hl.t (mulR ha (CN _))
 have hh:(#(tw B E):ℝ)<=2*n*L j:=by
  have hu:(#(tw B E):ℝ)<=2*#(ordered A B E f):=by
   exact_mod_cast(by
    let H:=ordered A B E f
    have he:tw B E⊆H∪H.image Prod.swap:=by
     rintro⟨i,j⟩ h;rcases la (f (A i)) (f (A j)) with hle|hle
     ·exact mU _ (mf.2 ⟨h,hle⟩)
     obtain⟨h,hb⟩:=mf.1 h;obtain⟨hi,hj⟩:=mem_product.1 h
     refine ur _ (mG.2 ⟨(j,i),?_,rfl⟩);exact mf.2 ⟨mf.2 (by grind),hle⟩
    rw[two_mul];exact(CL he).t (by grind))
  grind
 have hl:=(Pw (by bound) h 2).t
  ((twC B E).t (MM hb hh (CN _) (CN _)))
 refine⟨Ht A B E f g (f j),fb _ _,?_,f j,fun i hi=>(mf.1 hi).2⟩;change δ^2/2*(n:ℝ)^2<=L j
 apply lr _ (show 0<(n:ℝ)^2 by positivity);grind
lemma MY.eh(p:α->Prop):∃S⊆E,MY n (δ/2) S∧((∀i∈S,p i)∨∀i∈S,¬p i):=by
 by_cases hh:MY n (δ/2) (E.filter p)
 ·grind
 refine⟨E.filter (fun i=>¬p i),fb _ _,?_,(by simp)⟩
 have he:(#(E.filter p):ℝ)+#(E.filter fun i=>¬p i)=#E:=by
  exact_mod_cast Finset.card_filter_add_card_filter_not (s:=E) p
 unfold MY at*;grind
end
variable{n:N}{δ:ℝ}{a b c f:β->ℝ}
def Tw(δ:ℝ):=trim (trim δ)
lemma tP(hd:0<δ):0<Tw δ:=Tm (Tm hd)
variable(h:MY n δ E)(hd:0<δ)(hn:0<n)(hp:Pair A C E)
include h hd hn hp
lemma MY.before(hq:Pair A D E)(ha:size A E<=n)
  (hc:size C E<=n)(hf:size D E<=n)
  (ho:∀i∈E,a (A i)<c (C i)∧a (A i)<c (D i)):∃S⊆E,MY n (Tw δ) S∧∃t:ℝ,∀i∈S,a (A i)<=t∧t<c (C i)∧t<c (D i):=by
 let⟨U,hu,h1,x,hx⟩:=h.pivot hd hn hp ha hc (fun i hi=>(ho i hi).1)
 let⟨S,hs,h2,y,hy⟩:=h1.pivot (Tm hd) hn (hq.mono hu)
  ((zm A hu).t ha) ((zm D hu).t hf) (fun i hi=>(ho i (hu hi)).2)
 exact⟨S,hs.t hu,h2,min x y,(by grind)⟩
lemma MY.between(hq:Pair A D E)(hj:Pair B C E)(hk:Pair B D E)
  (ha:size A E<=n)(hb:size B E<=n)(hc:size C E<=n)(hf:size D E<=n)
  (ho:∀i∈E,(a (A i)<c (C i)∧a (A i)<c (D i))∧(a (B i)<c (C i)∧a (B i)<c (D i))):∃S⊆E,MY n (Tw (Tw δ)) S∧∃t:ℝ,∀i∈S,a (A i)<=t∧a (B i)<=t∧t<c (C i)∧t<c (D i):=by
 let⟨U,hu,h1,x,hx⟩:=h.before hd hn hp hq ha hc hf (fun i hi=>(ho i hi).1)
 let⟨S,hs,h2,y,hy⟩:=h1.before (tP hd) hn (hj.mono hu) (hk.mono hu)
  ((zm B hu).t hb) ((zm C hu).t hc) ((zm D hu).t hf)
  (fun i hi=>(ho i (hu hi)).2)
 refine⟨S,hs.t hu,h2,max x y,?_⟩;grind
lemma MY.comparable(ha:size A E<=n)(hc:size C E<=n)
  (ho:∀i∈E,0<a (A i)∧a (A i)<K*c (C i)∧c (C i)<K*a (A i)):∃S⊆E,MY n (trim δ) S∧∃t:ℝ,0<t∧∀i∈S,a (A i)<=t∧t<K*c (C i)∧c (C i)<K*a (A i):=by
 let⟨S,hs,h1,t,ht⟩:=h.pivot (g:=fun j=>K*c j) hd hn hp ha hc
  (fun i hi=>(ho i hi).2.1)
 let⟨i,hi⟩:=h1.nonempty (Tm hd) hn;exact⟨S,hs,h1,t,(by grind),(by grind)⟩
end FL.Bands
end
section
open EuclideanGeometry
section
open scoped Classical
namespace FL.Bands
variable{A B C D:E2->E2}{E R S T:FS E2}{n:N}{d δ η ε p q t K:ℝ}
namespace Br
variable{P:Br}
structure Pr(P:Br)(E:FS E2)(A B C D:E2->E2):Prop where
 sites:P.Si E
 a:P.LN E A
 b:P.LN E B
 c:P.LN E C
 d:P.LN E D
 ab:P.Bf E A B
 cd:P.Bf E C D
 ac:Pair A C E
 ad:Pair A D E
 bc:Pair B C E
 bd:Pair B D E
lemma Pr.mono(h:P.Pr E A B C D)(hs:S⊆E):P.Pr S A B C D:=⟨h.sites.mono (by grind),h.a.mono hs,h.b.mono hs,h.c.mono hs,h.d.mono hs,h.ab.mono hs,h.cd.mono hs,h.ac.mono hs,h.ad.mono hs,h.bc.mono hs,h.bd.mono hs⟩
lemma Mk.outer(h:P.Mk E A B C D):P.Pr E A B C D:=⟨h.sites,h.a,h.b,h.c,h.d,h.ab,h.cd,h.sites.pair h.a h.c (h.ab.trans h.bc),h.sites.pair h.a h.d (h.ab.trans (h.bc.trans h.cd)),h.sites.pair h.b h.c h.bc,h.sites.pair h.b h.d (h.bc.trans h.cd)⟩
lemma Mk.inner(h:P.Mk E A B C D):P.Pr E B C A D:=⟨h.sites,h.b,h.c,h.a,h.d,h.bc,h.ab.trans (h.bc.trans h.cd),(h.sites.pair h.a h.b h.ab).swap,h.outer.bd,h.outer.ac.swap,h.sites.pair h.c h.d h.cd⟩
def Y'(P:Br)(p t:ℝ)(i:E2):=(P.Y i-p*P.X i)/t
def u(P:Br)(p t:ℝ)(i:E2):=(P.m i-p)/t
def w(P:Br)(p t:ℝ)(i:E2):=t/(P.m i-p)
lemma LN.Hz(h:P.LN E A)(he:0<ε)(ht:0<t)
  (hu:∀i∈E,|P.m (A i)-p|<=ε^2*t):Fo A E P.X (P.Y' p (ε*t)) (P.u p (ε*t)) (fun l=>P.h l/(ε*t)) ε:=by
 intro i hi;constructor
 ·rw[Y',(h i hi).2,u]
  ring
 ·rw[u,av,ao (MP he ht),Di (MP he ht)]
  grind
lemma LN.vert(h:P.LN E A)(he:0<ε)(ht:0<t)
  (hu:∀i∈E,t< |P.m (A i)-p|):Fo A E (P.Y' p (ε*t)) P.X (P.w p (ε*t)) (fun l=>-P.h l/(P.m l-p)) ε:=by
 intro i hi;have hh:=ht.trans (hu i hi);constructor
 ·have hn:=abs_pos.1 hh
  rw[Y',(h i hi).2,w];field_simp;ring
 ·rw[w,av,ao (MP he ht),Di hh]
  exact mulL (hu i hi).le he.le
lemma Pr.grd(h:P.Pr E A B C D)(he:0<ε)(ht:0<t)
  (hs:∀i∈E,|P.m (A i)-p|<=ε^2*t∧|P.m (B i)-p|<=ε^2*t∧t< |P.m (C i)-p|∧t< |P.m (D i)-p|)
  (ho:(∀i∈E,P.w p (ε*t) (C i)<P.w p (ε*t) (D i))∨∀i∈E,P.w p (ε*t) (D i)<P.w p (ε*t) (C i)):GR A B C D E P.X (P.Y' p (ε*t)) ε:=by
 have ha:=h.a.Hz he ht (fun i hi=>(hs i hi).1);have hb:=h.b.Hz he ht (fun i hi=>(hs i hi).2.1)
 have hc:=h.c.vert he ht (fun i hi=>(hs i hi).2.2.1);have hf:=h.d.vert he ht (fun i hi=>(hs i hi).2.2.2)
 refine⟨?_,h.sites.pair h.a h.b h.ab,h.sites.pair h.c h.d h.cd,ha.thin,hb.thin,hc.thin,hf.thin,hc.order hf ho,ha.order hb (.inl ?_)⟩
 ·intro i hi j hj hq
  have h1:P.X i=P.X j:=cA Prod.fst hq;have h2:P.Y' p (ε*t) i=P.Y' p (ε*t) j:=cA Prod.snd hq
  rw[Y',Y',h1,div_left_inj' (MP he ht).ne'] at h2;exact h.sites hi hj (by grind)
 ·intro i hi
  exact div_lt_div_of_pos_right (show P.m (A i)-p<P.m (B i)-p by linarith only[h.ab i hi]) (MP he ht)
def Nw(P:Br)(A B C D:E2->E2)(η:ℝ)(i:E2):=∀p:ℝ,P.m (A i)<=p->p<P.m (B i)->
  P.m (B i)-P.m (A i)<η*|P.m (C i)-p|∧P.m (B i)-P.m (A i)<η*|P.m (D i)-p|
def mass(δ:ℝ):ℝ:=Tw (Tw (trim δ))/2
lemma maP(hd:0<δ):0< mass δ:=Hp (tP (tP (Tm hd)))
lemma Ex(δ)(hd:0<δ):∃η:ℝ,0<η∧η<=1∧∃N:ℕ,∀P:Br,N<=#P.labels->∀(E:FS E2)(A B C D:E2->E2),P.Pr E A B C D->MY #P.labels δ E->¬∀i∈E,P.Nw A B C D η i:=by
 let⟨ε,he,N,hN⟩:=grS (α:=E2) (β:=E2) (mass δ) (maP hd);refine⟨min (ε^2) 1,by positivity,mH _ _,N+1,?_⟩
 intro P hn E A B C D h hm hu
 have hs:∀i∈E,P.Nw A B C D (ε^2) i:=by
  intro i hi p ha hb;let⟨h1,h2⟩:=hu i hi p ha hb
  exact⟨h1.te (mulR (mL _ _) (An _)),h2.te (mulR (mL _ _) (An _))⟩
 obtain⟨S,hS,h1,X,Y,hg⟩:∃S⊆E,MY #P.labels (mass δ) S∧∃X Y,GR A B C D S X Y ε:=by
  let⟨U,hu,h1,p,hp⟩:=hm.pivot (f:=P.m) (g:=P.m) hd (by omega)
   (h.sites.pair h.a h.b h.ab) h.a.bound h.b.bound h.ab
  have g:=h.mono hu;let a (j):=|P.m j-p|/ε^2;let c (j):=|P.m j-p|
  have ho:∀i∈U,(a (A i)<c (C i)∧a (A i)<c (D i))∧(a (B i)<c (C i)∧a (B i)<c (D i)):=by
   intro i hi
   let⟨hA,hB⟩:=hp i hi;let⟨hC,hD⟩:=hs i (hu hi) p hA hB;dsimp only[a,c]
   rw[abs_of_nonpos (by grind),ao (sub_pos.2 hB)];have he':0<ε^2:=by positivity
   rw[DI he',DI he',DI he',DI he'];grind
  let⟨V,hv,h2,t,ht⟩:=h1.between (Tm hd) (by omega) g.ac g.ad g.bc g.bd g.a.bound
   g.b.bound g.c.bound g.d.bound ho
  have hpos:0<t:=by
   let⟨i,hi⟩:=h2.nonempty (tP (tP (Tm hd))) (by omega)
   exact lO (Dv (abs_pos.2 (SZ.2 (hp i (hv hi)).2.ne'))
    (by positivity)) (ht i hi).2.1
  let⟨S,hs,h3,habs⟩:=h2.eh
   (fun i=>P.w p (ε*t) (C i)<P.w p (ε*t) (D i))
  have hs':=hs.t (hv.t hu);refine⟨S,hs',h3,P.X,P.Y' p (ε*t),(h.mono hs').grd (p:=p) he hpos ?_ ?_⟩
  ·intro i hi
   let⟨hl,hr,hc,hf⟩:=ht i (hs hi);have hε:0<ε^2:=by positivity
   rw[Mc (ε^2)]
   exact⟨(Di hε).1 hl,(Di hε).1 hr,hc,hf⟩
  ·rcases habs with h'|h'
   ·exact .inl h'
   refine .inr (fun i hi=>lt_of_le_of_ne (lN (h' i hi)) ?_);intro hx;rw[w,w,DQ,DQ] at hx
   exact(h.cd i (hs' hi)).ne (sub_left_inj.1 (inv_injective
    (ue (MP he hpos).ne' hx.s)))
 have g:=h.mono hS;exact(hN _ (by omega) A B C D S X Y hg g.a.bound g.b.bound g.c.bound g.d.bound).neG h1
def Ga(P:Br)(A B:E2->E2)(i:E2):=P.m (B i)-P.m (A i)
def Rgn(P:Br)(A B C D:E2->E2)(η:ℝ)(i:E2):=η*P.Ga B C i<=P.Ga A B i∧η*P.Ga B C i<=P.Ga C D i∧(η*P.Ga A B i<=P.Ga B C i∨η*P.Ga C D i<=P.Ga B C i)
def Balanced(P:Br)(A B C D:E2->E2)(η:ℝ)(i:E2):=η*P.Ga B C i<=P.Ga A B i∧η*P.Ga B C i<=P.Ga C D i∧η*P.Ga A B i<=P.Ga B C i
lemma flp(P:Br)(A B)(i:E2):P.reflect.Ga A B i=P.Ga B A i:=by simp[Ga,reflect];ring
lemma Mk.sma(h:P.Mk E A B C D)(he:0<η){i}
  (hi:i∈E)(hh:P.Ga A B i<η*P.Ga B C i):P.Nw A B C D η i:=by
 intro p ha hb;have hc:P.Ga B C i<=|P.m (C i)-p|:=Ln (by unfold Ga;grind) (LA _)
 have hd:P.Ga B C i<=|P.m (D i)-p|:=Ln (by unfold Ga;linarith only[hb,h.cd i hi]) (LA _)
 exact⟨hh.te (mulL hc he.le),hh.te (mulL hd he.le)⟩
def pR(δ:ℝ):ℝ:=δ/2/2/2
lemma PA(hd:0<δ):0<pR δ:=Hp (by grind)
lemma region(δ)(hd:0<δ):∃η:ℝ,0<η∧η<=1∧∃N:ℕ,∀P:Br,N<=#P.labels->∀(E:FS E2)(A B C D:E2->E2),P.Mk E A B C D->MY #P.labels δ E->∃S⊆E,MY #P.labels (pR δ) S∧∀i∈S,P.Rgn A B C D η i:=by
 let⟨η,he,hη,N,g⟩:=Ex _ (PA hd);refine⟨η,he,hη,N,?_⟩;intro P hn E A B C D h hm
 let⟨R,hr,h0,hr'⟩:=hm.eh (P.Nw A B C D η)
 have r:=hr'.resolve_left (g P hn R _ _ _ _ (h.outer.mono hr)
  (h0.weaken (by unfold pR;linarith)))
 let⟨T,ht,h1,ht'⟩:=h0.eh (P.reflect.Nw D C B A η)
 have t:=ht'.resolve_left (g P.reflect hn T _ _ _ _ (h.reflect.outer.mono (ht.t hr))
  (h1.weaken (by unfold pR;linarith)))
 let⟨S,hs,h2,hs'⟩:=h1.eh (P.Nw B C A D η);have sub:=hs.t (ht.t hr)
 have s:=hs'.resolve_left (g P hn S _ _ _ _ (h.inner.mono sub) h2);refine⟨S,sub,h2,?_⟩;intro i hi
 refine⟨lN (fun hl=>r i (ht (hs hi)) (h.sma he (sub hi) hl)),?_,?_⟩
 ·have hu:=lN (fun hl=>t i (hs hi) (h.reflect.sma he (sub hi) hl))
  simpa[flp] using hu
 ·by_contra! hh
  exact s i hi ((by
   intro p ha hb;have hc:P.Ga A B i<=|P.m (A i)-p|:=Ln (by unfold Ga;grind) (neg_le_abs _)
   have hd:P.Ga C D i<=|P.m (D i)-p|:=Ln (by unfold Ga;grind) (LA _)
   exact⟨hh.1.te (mulL hc he.le),hh.2.te (mulL hd he.le)⟩))
lemma balanced(h:∀i∈E,P.Rgn A B C D η i)(hm:MY n δ E):∃S⊆E,MY n (δ/2) S∧((∀i∈S,P.Balanced A B C D η i)∨∀i∈S,P.reflect.Balanced D C B A η i):=by
 let⟨S,hs,h0,h1⟩:=hm.eh (fun i=>η*P.Ga A B i<=P.Ga B C i);refine⟨S,hs,h0,?_⟩;rcases h1 with hr|hr
 ·exact .inl (fun i hi=>⟨(h i (hs hi)).1,(h i (hs hi)).2.1,hr i hi⟩)
 ·refine .inr ?_
  intro i hi;let⟨h1,h2,h3⟩:=h i (hs hi);simp only[Balanced,flp];tauto
def factor(η:ℝ):=1+2/η
lemma fp(he:0<η):0<factor η:=zero_lt_one.trans ((by
 unfold factor
 exact lt_add_of_pos_right _ (by positivity)))
lemma GA(he:0<η){x y}(hh:η*x<=y)(hy:0<y):x+y<factor η*y:=by
 unfold factor;rw[AM,om,dm]
 have hl:x<2*y/η:=by rw[lt_div_iff₀ he];linarith
 linarith
def Scl(P:Br)(A B C D:E2->E2)(η p t:ℝ)(i:E2):=p-t<=P.m (A i)∧P.m (C i)<=p+factor η*t∧η*t/(factor η)^2<=P.Ga A B i∧η*t/(factor η)^2<=P.Ga B C i∧η*t/(factor η)^2<=P.Ga C D i
lemma Se{i}(he:0<η)(hη:η<=1)
  (hu:0<P.Ga B C i)(h:P.Balanced A B C D η i)
  (hp:P.m (A i)<=p)(hq:p<P.m (B i))(hr:P.m (B i)<=q)
  (ha:q-P.m (A i)<=t)(hb:t<factor η*(P.m (C i)-p))
  (hc:P.m (C i)-p<factor η*(q-P.m (A i))):P.Scl A B C D η p t i:=by
 have hf:=fp he
 have h1:P.m (C i)-p<=P.Ga A B i+P.Ga B C i:=by unfold Ga;linarith
 have hd:η*t/(factor η)^2<=η*P.Ga B C i:=by
  rw[Di (by positivity)]
  linarith only[mulL (hb.trans (mul_lt_mul_of_pos_left (h1.tl (GA he h.2.2 hu)) hf)).le he.le]
 exact⟨by grind,by linarith only[hc,mulL ha hf.le],hd.t h.1,hd.t (mO hu.le hη),hd.t h.2.1⟩
lemma Mk.slS(h:P.Mk E A B C D)
  (he:0<η)(hη:η<=1)(hd:0<δ)(hn:0<#P.labels)
  (hm:MY #P.labels δ E)(ho:∀i∈E,P.Balanced A B C D η i):∃S⊆E,MY #P.labels (trim (Tw δ)) S∧∃p t:ℝ,0<t∧∀i∈S,P.Scl A B C D η p t i:=by
 let⟨U,hu,h1,p,hp⟩:=hm.pivot (f:=P.m) (g:=P.m) hd hn
  (h.sites.pair h.a h.b h.ab) h.a.bound h.b.bound h.ab
 have u:=h.mono hu
 obtain⟨V,hv,h2,q,hq⟩:=h1.pivot (f:=P.m) (g:=P.m) (Tm hd) hn
  u.outer.bc u.b.bound u.c.bound u.bc
 have v:=u.mono hv
 have hh (i)(hi:i∈V):0<q-P.m (A i)∧q-P.m (A i)<factor η*(P.m (C i)-p)∧P.m (C i)-p<factor η*(q-P.m (A i)):=by
  obtain⟨hA,hB⟩:=hp i (hv hi);obtain⟨hB',hC⟩:=hq i hi;have hu0:=sub_pos.2 (v.ab i hi)
  have hw:=sub_pos.2 (v.bc i hi);obtain⟨h3,_,h4⟩:=ho i (hu (hv hi));have h5:=GA he h3 hu0
  have h6:=GA he h4 hw;have hf:=(fp he).le;have h7:=mulL hB.le hf;have h8:=mulL hB' hf;unfold Ga at h5 h6
  grind
 obtain⟨S,hs,h3,t,ht,h4⟩:=h2.comparable (a:=fun j=>q-P.m j)
  (c:=fun j=>P.m j-p) (K:=factor η) (tP hd) hn v.outer.ac v.a.bound v.c.bound hh
 have sub:=hs.t (hv.t hu);refine⟨S,sub,h3,p,t,ht,?_⟩;intro i hi;obtain⟨h5,h6,h7⟩:=h4 i hi
 exact Se he hη (sub_pos.2 (h.bc i (sub hi))) (ho i (sub hi))
  (hp i (hv (hs hi))).1 (hp i (hv (hs hi))).2 (hq i (hs hi)).1 h5 h6 h7
def ch(P:Br)(p:ℝ){t:ℝ}(ht:0<t):Br where
 labels:=P.labels.filter fun i=>t<=P.m i-p;X i:=p*P.X i-P.Y i;Y i:=t*P.X i;m i:=-t/(P.m i-p)
 h i:=-t*P.h i/(P.m i-p)
 unique:=by
  intro i hi j hj he;obtain⟨hi,h₁⟩:=mf.1 hi;obtain⟨hj,h₂⟩:=mf.1 hj
  have hm:-t/(P.m i-p)=-t/(P.m j-p):=cA Prod.fst he;rw[DQ,DQ] at hm
  have heq:P.m i=P.m j:=sub_left_inj.1 (inv_injective (ue (neg_ne_zero.2 ht.ne') hm))
  have hh:-t*P.h i/(P.m i-p)=-t*P.h j/(P.m j-p):=cA Prod.snd he;rw[heq,div_left_inj' (ht.te h₂).ne'] at hh
  exact P.unique hi hj (Prod.ext heq (ue (neg_ne_zero.2 ht.ne') hh))
lemma HB(P:Br)(p)(ht:0<t):#(P.ch p ht).labels<=#P.labels:=card_filter_le _ _
lemma chS(P:Br)(p)(ht:0<t):∀i∈(P.ch p ht).labels,|(P.ch p ht).m i|<=1:=by
 intro i hi;have hh:=(mf.1 hi).2
 simp[ch,av,abs_neg,ao (ht.te hh),ao ht];bound
lemma Si.ch(h:P.Si E)(p)(ht:0<t):(P.ch p ht).Si E:=by
 intro i hi j hj he
 have hy:p*P.X i-P.Y i=p*P.X j-P.Y j:=cA Prod.fst he;have hh:=ue ht.ne' (cA Prod.snd he);rw[hh] at hy
 exact h hi hj (by grind)
lemma LN.ch(h:P.LN E A)(ht:0<t)
  (ha:∀i∈E,t<=P.m (A i)-p):(P.ch p ht).LN E A:=by
 intro i hi;refine⟨mf.2 ⟨(h i hi).1,ha i hi⟩,?_⟩;have hh:=(ht.te (ha i hi)).ne';simp[Br.ch,(h i hi).2];grind
def step(η:ℝ):=η/(factor η)^2
def Mg(η:ℝ):=step η/((factor η+2)*(factor η+2+step η))
lemma step_pos(he:0<η):0<step η:=Dv he (pow_pos (fp he) _)
lemma gP(he:0<η):0< Mg η:=by have hf:=fp he;have hs:=step_pos he;unfold Mg;positivity
lemma gI{z w}(he:0<η)(ht:0<t)
  (hz:0<z)(hu:z<=(factor η+2)*t)(hw:z+step η*t<=w):Mg η<=-t/w- -t/z:=by
 have hf:=fp he;have hs:=step_pos he;have hl:0<z+step η*t:=by positivity
 calc
  Mg η=step η*t^2/(((factor η+2)*t)*((factor η+2+step η)*t)):=by unfold Mg;field_simp
  _<=step η*t^2/(z*(z+step η*t)):=by
   apply div_le_div_of_nonneg_left (by positivity) (by positivity)
   exact (by bound)
  _=-t/(z+step η*t)- -t/z:=by field_simp;ring
  _<=-t/w- -t/z:=by simp only[neg_div];bound
lemma rH{a b c d}(ht:0<t)
  (ha:0<a-p)(hb:0<b-p)(hc:0<c-p)(hd:0<d-p):((-t/(b-p)- -t/(a-p))*(-t/(d-p)- -t/(c-p)))/
   ((-t/(c-p)- -t/(a-p))*(-t/(d-p)- -t/(b-p)))=((b-a)*(d-c))/((c-a)*(d-b)):=by field_simp;ring
structure Gp(P:Br)(E:FS E2)(A B C D:E2->E2)(d:ℝ):Prop where
 bound:∀i∈P.labels,|P.m i|<=1
 ab:∀i∈E,d<=P.Ga A B i
 bc:∀i∈E,d<=P.Ga B C i
 cd:∀i∈E,d<=P.Ga C D i
lemma Mk.change(h:P.Mk E A B C D)(he:0<η)(ht:0<t)
  (hu:∀i∈E,P.Scl A B C D η p t i):let Q:=P.ch (p-2*t) ht
  Q.Mk E A B C D∧Q.Gp E A B C D (Mg η)∧∀i∈E,Q.ratio A B C D i=P.ratio A B C D i:=by
 have h0 (i)(hi:i∈E):t<=P.m (A i)-(p-2*t):=by linarith only[(hu i hi).1]
 have h1 (i)(hi:i∈E):t<=P.m (B i)-(p-2*t):=by linarith only[h0 i hi,h.ab i hi]
 have h2 (i)(hi:i∈E):t<=P.m (C i)-(p-2*t):=by linarith only[h1 i hi,h.bc i hi]
 have h3 (i)(hi:i∈E):t<=P.m (D i)-(p-2*t):=by linarith only[h2 i hi,h.cd i hi]
 let Q:=P.ch (p-2*t) ht
 have hg:Q.Gp E A B C D (Mg η):=by
  have hu2 (i)(hi:i∈E):P.m (C i)-(p-2*t)<=(factor η+2)*t:=by linarith only[(hu i hi).2.1]
  have hi0:step η*t=η*t/(factor η)^2:=by rw[step,dm]
  refine⟨chS _ _ _,?_,?_,?_⟩
  ·intro i hi
   apply gI he ht (by grind)
   ·linarith only[hu2 i hi,(h.ab.trans h.bc) i hi]
   ·rw[hi0]
    have:=(hu i hi).2.2.1;unfold Ga at this;grind
  ·intro i hi
   apply gI he ht (by grind)
   ·linarith only[hu2 i hi,h.bc i hi]
   ·rw[hi0]
    have:=(hu i hi).2.2.2.1;unfold Ga at this;grind
  ·intro i hi
   apply gI he ht (by grind) (hu2 i hi);rw[hi0];have:=(hu i hi).2.2.2.2;unfold Ga at this;grind
 have hm:=gP he
 refine⟨⟨h.sites.ch _ ht,h.a.ch ht h0,h.b.ch ht h1,h.c.ch ht h2,h.d.ch ht h3,fun i hi=>sub_pos.1 (hm.te (hg.ab i hi)),fun i hi=>sub_pos.1 (hm.te (hg.bc i hi)),fun i hi=>sub_pos.1 (hm.te (hg.cd i hi))⟩,hg,?_⟩
 intro i hi
 exact rH ht (by grind) (by grind)
  (by grind) (by grind)
def Ap(P:Br)(E:FS E2)(A B:E2->E2)(d:ℝ):=∀i∈E,∀j∈E,d<=P.m (B j)-P.m (A i)
section
variable(h:P.Ap E A B d)
include h
lemma Ap.mono(hs:S⊆E):P.Ap S A B d:=fun i hi j hj=>h i (hs hi) j (hs hj)
lemma Ap.next(hb:P.Bf E B C):P.Ap E A C d:=by intro i hi j hj;linarith only[h i hi j hj,hb j hj]
lemma Ap.abs{i j}(hi:i∈E)(hj:j∈E):d<=|P.m (B j)-P.m (A i)|:=(h i hi j hj).t (LA _)
lemma Ap.rev{i j}(hi:i∈E)(hj:j∈E):d<=|P.m (A i)-P.m (B j)|:=by rw[aC];exact h.abs hi hj
end
lemma Si.select(h:P.Si E)(ha:P.LN E A)(hb:P.LN E B)
  (ho:P.Bf E A B)(hd:0<δ)(hg:0<d)(hn:0<n)
  (hc:#P.labels<=n)(hm:MY n δ E)
  (hh:∀i∈E,d<=P.Ga A B i):∃S⊆E,MY n (trim δ) S∧P.Ap S A B (d/2):=by
 have hh' (i)(hi:i∈E):P.m (A i)+d/2<P.m (B i):=by have:=hh i hi;unfold Ga at this;grind
 let⟨S,hs,h1,x,hx⟩:=hm.pivot (f:=fun a=>P.m a+d/2) (g:=P.m)
  hd hn (h.pair ha hb ho) (ha.bound.t (Cl.2 hc))
  (hb.bound.t (Cl.2 hc)) hh'
 exact⟨S,hs,h1,fun i hi j hj=>by grind⟩
lemma Mk.select(h:P.Mk E A B C D)(hd:0<δ)(hg:0<d)
  (hn:0<n)(hc:#P.labels<=n)(hm:MY n δ E)
  (hh:P.Gp E A B C D d):∃S⊆E,MY n (trim (Tw δ)) S∧P.Ap S A B (d/2)∧P.Ap S B C (d/2)∧P.Ap S C D (d/2):=by
 let⟨U,hu,h1,hab⟩:=h.sites.select h.a h.b h.ab hd hg hn hc hm hh.ab;have u:=h.mono hu
 let⟨V,hv,h2,hbc⟩:=u.sites.select u.b u.c u.bc (Tm hd) hg hn hc h1
  (fun i hi=>hh.bc i (hu hi))
 have v:=u.mono hv
 let⟨S,hs,h3,hcd⟩:=v.sites.select v.c v.d v.cd (tP hd) hg hn hc h2
  (fun i hi=>hh.cd i (hu (hv hi)))
 exact⟨S,(by order),h3,hab.mono (hs.t hv),hbc.mono hs,hcd⟩
def family(P:Br)(E:FS E2)(A B C D:E2->E2):FA where
 points:=P.labels;cE:=E;mark i:=![A i,D i,B i,C i]
def Mk.Ag(h:P.Mk E A B C D):ng (P.family E A B C D) where
 m:=P.m;h:=P.h;X i:=(P.X i,P.Y i);lines:=P.unique;sites:=h.sites
 present:=by
  intro i hi j;fin_cases j
  ·exact(h.a i hi).1
  ·exact(h.d i hi).1
  ·exact(h.b i hi).1
  ·exact(h.c i hi).1
 tH:=by
  intro i hi j;fin_cases j
  ·exact(h.a i hi).2
  ·exact(h.d i hi).2
  ·exact(h.b i hi).2
  ·exact(h.c i hi).2
lemma Mk.Tv(h:P.Mk E A B C D)
  (hh:∀i∈P.labels,|P.m i|<=1)(hab:P.Ap E A B d)
  (hbc:P.Ap E B C d)(hcd:P.Ap E C D d):h.Ag.TV 1 d:=by
 refine⟨hh,?_⟩;have hac:=hab.next h.bc;have had:=hac.next h.cd;have hbd:=hbc.next h.cd
 intro i hi j hj r s hr;fin_cases r<;>fin_cases s
 ·grind
 ·exact had.rev hi hj
 ·exact hab.rev hi hj
 ·exact hac.rev hi hj
 ·exact had.abs hj hi
 ·grind
 ·exact hbd.abs hj hi
 ·exact hcd.abs hj hi
 ·exact hab.abs hj hi
 ·exact hbd.rev hi hj
 ·grind
 ·exact hbc.rev hi hj
 ·exact hac.abs hj hi
 ·exact hcd.rev hi hj
 ·exact hbc.abs hj hi
 ·grind
lemma rm{a b c d:ℝ}(hd:a<d):((b-a)/(d-a)*(1-(c-a)/(d-a)))/((c-a)/(d-a)*(1-(b-a)/(d-a)))=((b-a)*(d-c))/((c-a)*(d-b)):=by
 have hn:=(sub_pos.2 hd).ne'
 have hu (x:ℝ):1-(x-a)/(d-a)=(d-x)/(d-a):=by grind
 rw[hu,hu];field_simp
lemma Mk.ratio(h:P.Mk E A B C D){i}(hi:i∈E):h.Ag.ratio i=P.ratio A B C D i:=rm ((h.ab.trans (h.bc.trans h.cd)) i hi)
lemma Mk.count(h:P.Mk E A B C D):(#E:ℝ)<=(#P.labels:ℝ)^2:=by
 rw[sq]
 exact(h.sites.pair h.a h.b h.ab).bound.t
  (MM h.a.bound h.b.bound (zN _ _) (CN _))
def Hit(n:N)(d δ:ℝ)(T:FS ℝ):Prop:=∀(P:Br),#P.labels<=n->∀E A B C D,P.Mk E A B C D->
  P.Gp E A B C D d->MY n δ E->∃z∈E,P.ratio A B C D z∈T
lemma htG(templates:OMA.R_Erdos102_erdos_102_R3.H1)(d δ)(hg:0<d)(hd:0<δ):∃T:FS ℝ,(∀r∈T,IA ℚ r)∧∀ᶠ n:ℕ in aT,Hit n d δ T:=by
 let β:=trim (Tw δ)
 have hβ:0<β:=Tm (tP hd);have⟨N,T,hT,hh⟩:=FR.In templates (1+1) (min (d/2) 1) hβ;have⟨M,hm⟩:=eG ((N:ℝ)^2/β)
 refine⟨T,hT,?_⟩;filter_upwards[EG (M+1)] with n hn;intro P hc E A B C D h hgap hm';have hn0:0<n:=by omega
 have⟨S,hs,hS,h1,h2,h3⟩:=h.select hd hg hn0 hc hm' hgap;have u:=h.mono hs;have hv:=u.Tv hgap.bound h1 h2 h3
 have he:N<=#P.labels:=by
  have hl:(N:ℝ)^2<=β*(n:ℝ)^2:=by
   have hh:=(DI hβ).1 hm;have hmn:(M:ℝ)<=n:=Cl.2 (by omega)
   have hn':1<=(n:ℝ):=by exact_mod_cast(by omega)
   linarith only[hh,mulR
    (hmn.t (le_self_pow₀ hn' (show 2≠(0:ℕ) by decide))) hβ.le]
  have hu:=hl.t (Ln hS u.count);by_contra! hne
  exact hu.not_gt (pow_lt_pow_left₀ (Nat.cast_lt.2 hne) (CN _) (by simp))
 have hd':=Ln (mulL (Pw (CN _)
   (Cl.2 hc) 2) hβ.le) hS
 have hg':=Hp hg
 have⟨z,hz,hz'⟩:=hh (P.family S A B C D) (u.Ag.pH zl hg' hv)
  (u.Ag.sg zl hg' hv) he hd'
 change u.Ag.ratio z∈T at hz';exact⟨z,hs hz,by rw[←u.ratio hz];exact hz'⟩
lemma Mk.baH(h:P.Mk E A B C D)
  (he:0<η)(hη:η<=1)(hd:0<δ)(hn:0<#P.labels)
  (hm:MY #P.labels δ E)(ho:∀i∈E,P.Balanced A B C D η i)
  {U}(hh:Hit #P.labels (Mg η) (trim (Tw δ)) U):∃i∈E,P.ratio A B C D i∈U:=by
 let⟨S,hs,hS,p,t,ht,hg⟩:=h.slS he hη hd hn hm ho;let⟨h1,h2,h3⟩:=(h.mono hs).change he ht hg
 let⟨z,hz,hz'⟩:=hh _ (P.HB _ ht) S _ _ _ _ h1 h2 hS;exact⟨z,hs hz,by grind⟩
lemma fnH(templates:OMA.R_Erdos102_erdos_102_R3.H1)(δ)(hd:0<δ):∃U:FS ℝ,(∀r∈U,IA ℚ r)∧∀ᶠ n:ℕ in aT,∀P:Br,#P.labels=n->∀E A B C D,P.Mk E A B C D->MY n δ E->∃i∈E,P.ratio A B C D i∈U:=by
 let⟨η,he,hη,N,g⟩:=region δ hd;have hf:=Hp (PA hd);let⟨U,hU,hh⟩:=htG templates _ _ (gP he) (Tm (tP hf))
 refine⟨U,hU,?_⟩;filter_upwards[hh,EG (N+1)] with n hH hn;intro P hc E A B C D h hm;subst n
 have hn0:0<#P.labels:=by omega
 let⟨R,hr,h0,h1⟩:=g P (by omega) _ _ _ _ _ h hm
 let⟨S,hs,h2,h3⟩:=balanced h1 h0;have sub:=hs.t hr;rcases h3 with ho|ho
 ·let⟨i,hi,hu⟩:=(h.mono sub).baH he hη hf hn0 h2 ho hH
  exact⟨i,sub hi,hu⟩
 ·let⟨i,hi,hu⟩:=(h.mono sub).reflect.baH he hη hf hn0 h2 ho hH
  exact⟨i,sub hi,by rwa[rtR] at hu⟩
end Br
end FL.Bands
end
open Filter Erdos102
open scoped Classical
namespace FL.Pl
open Bands
variable{P:FS E2}{L:AffineSubspace ℝ E2}{a b c d z:E2}{t u v:ℝ}
def SP(t:R)(a:E2):R:=a 0+t*a 1
lemma Pq(hx:a 0=b 0)(hy:a 1=b 1):a=b:=by
 ext i;fin_cases i
 ·exact hx
 ·exact hy
lemma lQ(hh:SP t a=SP t b)(hy:a 1=b 1):a=b:=Pq (by rwa[SP,SP,hy,add_left_inj] at hh) hy
lemma gen(P:FS E2):∃t:R,Set.InjOn (SP t) ↑P:=by
 let D:=(P×ˢ P).image (fun z=>(z.2 0-z.1 0)/(z.1 1-z.2 1))
 let⟨t,ht⟩:=Infinite.exists_notMem_finset D;refine⟨t,?_⟩;intro a ha b hb h;by_cases e:a 1=b 1
 ·exact lQ h e
 apply False.elim;apply ht;refine mG.2 ⟨(a,b),mem_product.2 ⟨ha,hb⟩,?_⟩;apply(dQ (SZ.2 e)).2
 unfold SP at h;linarith
def dual(P:FS E2)(t:R):Br where
 labels:=P;X i:=i 0;Y i:=i 1;m:=SP t;h i:=i 1
 unique:=by intro i _ j _ he;exact lQ (t:=t) (cA Prod.fst he) (cA Prod.snd he)
lemma lnq(h:IsLine L)(ha:a∈L)(hb:b∈L)(hn:a≠b):L=line[R,a,b]:=by
 apply ly
 ·intro p hp
  exact((collinear_iff_finrank_le_one.2 (by rw[←AffineSubspace.direction_eq_vectorSpan];exact lq h))).mem_affineSpan_of_mem_of_ne ha hb hp hn
 ·apply affineSpan_le.2
  intro x hx;aesop
lemma SI(t u)(a b):SP t (AffineMap.lineMap a b u)=(1-u)*SP t a+u*SP t b:=by
 rw[AffineMap.lineMap_apply_module];simp[SP];ring
lemma snI(u:R)(a b:E2):AffineMap.lineMap a b u 1=(1-u)*a 1+u*b 1:=by simp[AffineMap.lineMap_apply_module]
def pa(t:R)(z a:E2):Prop:=z 1=SP t a*z 0+a 1
lemma PI(ha:pa t z a)(hb:pa t z b)(u:R):pa t z (AffineMap.lineMap a b u):=by
 unfold pa at*;rw[SI,snI]
 linear_combination (1-u)*ha+u*hb
lemma paU(ha:pa t z a)(hb:pa t z b)
  (he:SP t a=SP t b):a=b:=by
 unfold pa at*;apply lQ he;grind
def rN(t:R)(L:AffineSubspace R E2)(z:E2):=∀c,c∈L↔pa t z c
lemma rN.exists(h:IsLine L)(ha:a∈L)(hb:b∈L)
  (hn:SP t a≠SP t b):∃z,rN t L z:=by
 let x:=(b 1-a 1)/(SP t a-SP t b);let y:=SP t a*x+a 1;let z:E2:=WithLp.toLp 2 ![x,y];have h1:pa t z a:=rfl
 have h2:pa t z b:=by
  change SP t a*x+a 1=SP t b*x+b 1;have hh:x*(SP t a-SP t b)=b 1-a 1:=divC _ (SZ.2 hn)
  linarith
 rw[lnq h ha hb (by grind)]
 exact⟨z,fun c=>(by
  rw[mem_affineSpan_pair_iff_exists_lineMap_eq];constructor
  ·rintro⟨u,rfl⟩
   exact PI h1 h2 u
  intro hc;let u:=(SP t c-SP t a)/(SP t b-SP t a);refine⟨u,paU (PI h1 h2 u) hc ?_⟩;rw[SI];grind)⟩
lemma interpolate(h:IsLine L)(ha:a∈L)(hb:b∈L)(hc:c∈L)
  (hn:SP t a≠SP t b):AffineMap.lineMap a b ((SP t c-SP t a)/(SP t b-SP t a))=c:=by
 let⟨z,hz⟩:=rN.exists h ha hb hn;apply paU (PI ((hz a).1 ha) ((hz b).1 hb) _) ((hz c).1 hc);rw[SI];grind
def value(u v:R):R:=u*(1-v)/(v*(1-u))
def HR(P:FS E2)(L:AffineSubspace R E2)(r:R):Prop:=IsLine L∧∃a∈P,∃d∈P,a∈L∧d∈L∧a≠d∧∃u v:R,0<u∧u<v∧v<1∧AffineMap.lineMap a d u∈P∧AffineMap.lineMap a d v∈P∧r=value u v
lemma HR.interval{r}(h:HR P L r):0<r∧r<1:=by
 obtain⟨_,_,_,_,_,_,_,_,u,v,hu,hv,hw,_,_,rfl⟩:=h
 have hp:=hu.trans hv;have h1:=sub_pos.2 hw;have h2:=sub_pos.2 (hv.trans hw);unfold value;bound
def cross(t:R)(a b c d:E2):R:=(SP t b-SP t a)*(SP t d-SP t c)/
  ((SP t c-SP t a)*(SP t d-SP t b))
lemma crF(h:SP t a≠SP t d)
  (hu:AffineMap.lineMap a d u=b)(hv:AffineMap.lineMap a d v=c):cross t a b c d=value u v:=by
 subst b c;have hn:=SZ.2 h.symm
 have hh (x:R):SP t (AffineMap.lineMap a d x)-SP t a=x*(SP t d-SP t a):=by rw[SI];ring
 have hg (x:R):SP t d-SP t (AffineMap.lineMap a d x)=(1-x)*(SP t d-SP t a):=by rw[SI];ring
 rw[cross,hh,hh,hg,hg,value];field_simp
lemma ov(t)(a b c d):cross t d c b a=cross t a b c d:=by unfold cross;ring
def RW(t:R)(P:FS E2)(z:E2)(r:R):Prop:=∃a b c d:E2,(a∈P∧pa t z a)∧(b∈P∧pa t z b)∧(c∈P∧pa t z c)∧(d∈P∧pa t z d)∧SP t a<SP t b∧SP t b<SP t c∧SP t c<SP t d∧cross t a b c d=r
lemma HR.row{r}(ht:Set.InjOn (SP t) ↑P)(h:HR P L r):∃z,rN t L z∧RW t P z r:=by
 obtain⟨hL,a,ha,d,hd,ha',hd',hne,u,v,hu,hv,hw,hb,hc,rfl⟩:=h;have hn:=ht.ne ha hd hne
 let⟨z,hz⟩:=rN.exists hL ha' hd' hn;have hat:=(hz a).1 ha';have hdt:=(hz d).1 hd';have hbt:=PI hat hdt u
 have hct:=PI hat hdt v;have ht1:=crF (u:=u) (v:=v) hn rfl rfl;refine⟨z,hz,?_⟩
 rcases lt_or_gt_of_ne hn with h₀|h₀
 ·have hs:=sub_pos.2 h₀
  refine⟨_,_,_,_,⟨ha,hat⟩,⟨hb,hbt⟩,⟨hc,hct⟩,⟨hd,hdt⟩,?_,?_,?_,ht1⟩
  ·rw[SI]
   linarith only[MP hu hs]
  ·rw[SI,SI]
   nlinarith
  ·rw[SI]
   nlinarith
 ·have hs:=sub_pos.2 h₀
  refine⟨_,_,_,_,⟨hd,hdt⟩,⟨hc,hct⟩,⟨hb,hbt⟩,⟨ha,hat⟩,?_,?_,?_,(ov ..).t ht1⟩
  ·rw[SI]
   nlinarith
  ·rw[SI,SI]
   nlinarith
  ·rw[SI]
   linarith only[MP hu hs]
section
variable{E:FS E2}{F:FS (AffineSubspace ℝ E2)}{p:ℝ->Prop}
lemma roO(ht:Set.InjOn (SP t) ↑P)
  (h:∀L∈F,∃r,HR P L r∧p r):∃E:FS E2,#E=#F∧∀z∈E,∃r,RW t P z r∧p r:=by
 have hh:∀L∈F,∃z,rN t L z∧∃r,RW t P z r∧p r:=by
  intro L hL;let⟨r,hr,hp⟩:=h L hL;let⟨z,hz,hz'⟩:=hr.row ht
  tauto
 choose! f hf using hh;refine⟨F.image f,card_image_of_injOn ?_,?_⟩
 ·intro L hl M hm he
  have hu:=(hf L hl).1;rw[he] at hu;exact(AffineSubspace.ext (fun c=>(hu c).trans ((hf M hm).1 c).symm))
 ·aesop
lemma mOR(h:∀z∈E,∃r,RW t P z r∧p r):∃A B C D,(dual P t).Mk E A B C D∧∀z∈E,p ((dual P t).ratio A B C D z):=by
 have hh:∀z∈E,∃a b c d,(a∈P∧pa t z a)∧(b∈P∧pa t z b)∧(c∈P∧pa t z c)∧(d∈P∧pa t z d)∧SP t a<SP t b∧SP t b<SP t c∧SP t c<SP t d∧p (cross t a b c d):=by
  intro z hz;let⟨_,⟨a,b,c,d,ha,hb,hc,hd,h1,h2,h3,rfl⟩,hp⟩:=h z hz;exact⟨a,b,c,d,ha,hb,hc,hd,h1,h2,h3,hp⟩
 choose! A B C D hg using hh
 exact⟨A,B,C,D,⟨(by
  intro i _ j _ he
  exact Pq (cA Prod.fst he) (cA Prod.snd he)),fun i hi=>(hg i hi).1,fun i hi=>(hg i hi).2.1,fun i hi=>(hg i hi).2.2.1,fun i hi=>(hg i hi).2.2.2.1,fun i hi=>(hg i hi).2.2.2.2.1,fun i hi=>(hg i hi).2.2.2.2.2.1,fun i hi=>(hg i hi).2.2.2.2.2.2.1⟩,fun i hi=>(hg i hi).2.2.2.2.2.2.2⟩
def ot(P:FS E2)(U:FS R):Set (AffineSubspace R E2):={L|∃r,HR P L r∧r∉U}
def jn(P:FS E2):FS (AffineSubspace R E2):=(P×ˢ P).image (fun x=>line[R,x.1,x.2])
lemma HR.mj{r}(h:HR P L r):L∈jn P:=by
 let⟨hl,a,ha,d,hd,ha',hd',hne,_⟩:=h
 exact mG.2 ⟨(a,d),mem_product.2 ⟨ha,hd⟩,(lnq hl ha' hd' hne).s⟩
lemma fU(P)(U):(ot P U).Finite:=(jn P).finite_toSet.subset (by rintro L ⟨_,h,_⟩;exact h.mj)
lemma fCR(templates:OMA.R_Erdos102_erdos_102_R3.H1)(δ)(hd:0<δ):∃U:FS R,(∀r∈U,IA ℚ r∧0<r∧r<1)∧∀ᶠ n:N in aT,∀P:FS E2,#P=n->
    ((ot P U).ncard:R)<δ*(n:R)^2:=by
 obtain⟨U,hU,hh⟩:∃U:FS R,(∀r∈U,IA ℚ r∧0<r∧r<1)∧∀ᶠ n:N in aT,∀P:FS E2,#P=n->∀F:FS (AffineSubspace R E2),(∀L∈F,∃r,HR P L r∧r∉U)->(#F:R)<δ*(n:R)^2:=by
  let⟨V,hV,hh⟩:=Br.fnH templates δ hd;let U:=V.filter fun r=>0<r∧r<1;refine⟨U,(by grind),?_⟩
  filter_upwards[hh] with n hn;intro P hc F h
  have h' (L)(hl:L∈F):∃r,HR P L r∧r∉V:=by let⟨r,hr,hu⟩:=h L hl;exact⟨r,hr,fun h=>hu (mf.2 ⟨h,hr.interval⟩)⟩
  let⟨t,ht⟩:=gen P;let⟨E,he,hg⟩:=roO (p:=fun r=>r∉V) ht h';let⟨A,B,C,D,hm,hf⟩:=mOR hg;rw[←he]
  by_contra! hmass;let⟨i,hi,hu⟩:=hn (dual P t) hc E A B C D hm hmass;grind
 refine⟨U,hU,?_⟩;filter_upwards[hh] with n hn;intro P hc;have hf:=fU P U
 have hu:=hn P hc hf.toFinset (fun _ hl=>hf.mem_toFinset.1 hl);rwa[Set.ncard_eq_toFinset_card _ hf]
end
def RH(P:FS E2):Set (AffineSubspace R E2):={L|IsLine L∧3<pointsOn P L}
lemma riR(h:L∈RH P):∃r,HR P L r:=by
 obtain⟨t,ht⟩:=gen P
 obtain⟨a,b,c,d,ha,hb,hc,hd,h1,h2,h3⟩:∃a b c d,(a∈P∧a∈L)∧(b∈P∧b∈L)∧(c∈P∧c∈L)∧(d∈P∧d∈L)∧SP t a<SP t b∧SP t b<SP t c∧SP t c<SP t d:=by
  let S:=P.filter (·∈L);let V:=S.image (SP t)
  have hc:4<=#V:=by rw[show V=S.image (SP t) from rfl,card_image_of_injOn (ht.mono (by grind))];exact h.2
  obtain⟨W,hw,he⟩:=exists_subset_card_eq hc;let f:=W.orderEmbOfFin he
  have hh (i:F4):∃a,(a∈P∧a∈L)∧SP t a=f i:=by
   obtain⟨a,ha,ha'⟩:=mG.1 (hw (orderEmbOfFin_mem W he i))
   exact⟨a,mf.1 ha,ha'⟩
  choose x hx using hh
  have hs:StrictMono (fun i=>SP t (x i)):=by intro i j hij;simp_all
  exact⟨x 0,x 1,x 2,x 3,(hx _).1,(hx _).1,(hx _).1,(hx _).1,hs (by simp),hs (by simp),hs (show(2:F4)<3 by decide)⟩
 have h0:=h1.trans (h2.trans h3);have hp:=sub_pos.2 h0;let u:=(SP t b-SP t a)/(SP t d-SP t a)
 let v:=(SP t c-SP t a)/(SP t d-SP t a)
 refine⟨value u v,h.1,a,ha.1,d,hd.1,ha.2,hd.2,ne_of_apply_ne _ h0.ne,u,v,Dv (sub_pos.2 h1) hp,(by bound),(by bound),?_,?_,rfl⟩
 ·rw[show AffineMap.lineMap a d u=b from interpolate h.1 ha.2 hd.2 hb.2 h0.ne]
  exact hb.1
 ·rw[show AffineMap.lineMap a d v=c from interpolate h.1 ha.2 hd.2 hc.2 h0.ne]
  exact hc.1
abbrev fh(P):=(jn P).finite_toSet.subset fun _ hl=>(riR hl).choose_spec.mj
def uO(P:FS E2)(r:R):FS (AffineSubspace R E2):=(jn P).filter fun L=>HR P L r
lemma MS{r}:L∈uO P r↔HR P L r:=⟨fun h=>(mf.1 h).2,fun h=>mf.2 ⟨h.mj,h⟩⟩
lemma cover(P:FS E2)(U):(richLineCount P:R)<=((ot P U).ncard:R)+∑r∈U,(#(uO P r):R):=by
 change((RH P).ncard:R)<=_;rw[Set.ncard_eq_toFinset_card _ (fh P),Set.ncard_eq_toFinset_card _ (fU P U)]
 exact_mod_cast(CL (by
  intro L hL;let⟨r,h⟩:=riR ((fh P).mem_toFinset.1 hL);by_cases hr:r∈U
  ·exact ur _ (mem_biUnion.2 ⟨r,hr,MS.2 h⟩)
  exact mU _ ((fU P U).mem_toFinset.2 ⟨r,h,hr⟩))).t
  ((card_union_le _ _).t (nA card_biUnion_le _))
def SingleRatio:Prop:=∀(K:N)(r:R),IA ℚ r->0<r->r<1->∀η:R,0<η->
  ∀ᶠ n:N in aT,∀P:FS E2,#P=n->maxCollinear P<=K->
   (#(uO P r):R)<η*(n:R)^2
def Sparse:Prop:=∀K:N,∀δ:R,0<δ->∀ᶠ n:N in aT,∀P:FS E2,#P=n->maxCollinear P<=K->(richLineCount P:R)<δ*(n:R)^2
lemma SingleRatio.sparse(h:SingleRatio)(templates:OMA.R_Erdos102_erdos_102_R3.H1):Sparse:=by
 intro K δ hd
 obtain⟨η,he,U,hU,hh⟩:∃η:R,0<η∧∃U:FS R,(∀r∈U,IA ℚ r∧0<r∧r<1)∧∀ᶠ n:N in aT,∀P:FS E2,#P=n->δ*(n:R)^2<=richLineCount P->∃r∈U,η*(n:R)^2<=#(uO P r):=by
  obtain⟨U,hU,hh⟩:=fCR templates _ (Hp hd);let η:=δ/2/((#U:R)+1);have he:0<η:=by positivity
  have heq:η*((#U:R)+1)=δ/2:=divC _ (by positivity);refine⟨η,he,U,hU,?_⟩;filter_upwards[hh] with n hn
  intro P hc hmass;by_contra! h
  have hs:=sum_le_card_nsmul U (fun r=>(#(uO P r):R))
   (η*(n:R)^2) (fun r hr=>(h r hr).le)
  rw[nE] at hs;have hl:=cA (fun x:R=>x*(n:R)^2) heq
  linarith only[cover P U,hs,hmass,hn P hc,hl,mN he.le (sN (n:R))]
 have hg:∀ᶠ n:N in aT,∀r∈U,∀P:FS E2,#P=n->
   maxCollinear P<=K->(#(uO P r):R)<η*(n:R)^2:=by
  refine(eF U).2 ?_;intro r hr;obtain⟨ha,hb,hc⟩:=hU r hr;tauto
 filter_upwards[hh,hg] with n hn hg;grind
end FL.Pl
end
open Filter
section
open EuclideanGeometry Erdos102
section
open scoped Classical Pointwise
namespace FL.Hm
abbrev V:=R×E2
def Rp(w:R)(p:E2):V:=(w,w•p)
section
variable{a b c d:V}{s t:ℝ}{P:FS E2}{X:FS V}{k:N}
lemma rpS(t)(s)(p):t•Rp s p=Rp (t*s) p:=by simp[Rp,Prod.smul_mk,sS]
end
variable{ι:Type*}{x y z:ι->V}{E:FS ι}{t u:ℝ}{k n:N}{δ:ℝ}
end FL.Hm
end
open scoped Classical
namespace FL
open Hm FR
def ReL(L:FS E2)(m h:E2->R):=∃x y z:V,∀i∈L,∃t:R,t≠0∧Rp t i=x+m i•y+h i•z
section
variable{F:FA}{k:N}{a L δ:ℝ}
structure FR.Gh.Real(P:Gh F L a)(k:N):Prop where
 sg:P.tg
 Cp:maxCollinear F.points<=k
 Pj:ReL P.labels (fun i=>P.SP i 0) (fun i=>P.graph i 0)
lemma cL{P R:FS E2}(h:R⊆P):maxCollinear R<=maxCollinear P:=by
 let⟨L,hl,hh⟩:=(le_maxCollinear_iff R _).1 (le_refl _)
 exact(le_maxCollinear_iff P _).2 ⟨L,hl,hh.t (CL (ff _ h))⟩
namespace Bands.Br
variable{P:Br}{p t:ℝ}
structure Real(P:Br)(k:N):Prop where
 Cp:maxCollinear P.labels<=k
 Pj:ReL P.labels P.m P.h
lemma Real.ch(h:P.Real k)(p)(ht:0<t):(P.ch p ht).Real k:=by
 have⟨x,y,z,hh⟩:=h.Pj
 refine⟨(cL (fb _ _)).t h.Cp,(-t)•y,x+p•y,z,?_⟩;intro i hi;have⟨hi',h0⟩:=mf.1 hi;have⟨w,hw,he⟩:=hh _ hi'
 let u:=-t/(P.m i-p);have hn:=(ht.te h0).ne';have hu:u≠0:=(by grind);refine⟨u*w,mz hu hw,?_⟩;rw[←rpS,he]
 have hm:u*P.m i=-t+u*p:=by grind
 have hh':(P.ch p ht).h i=u*P.h i:=(dm ..).s;change _=_+u•_+_•_
 rw[hh',smul_add,smul_add,sS,sS,hm];module
end Bands.Br
end
def Ec(k:N)(r:R):Prop:=∀(L a δ:ℝ),0<δ->∃N:ℕ,∀F:FA,∀P:Gh F L a,P.Real k->(∀e∈F.cE,P.ratio e=r)->N<=#F.points->δ*(#F.points:R)^2<=#F.cE->False
section
variable{k n:N}{r L a δ:ℝ}
lemma Ec.bD(h:Ec k r)(L a)(hd:0<δ):∃N:ℕ,∀F:FA,∀P:Gh F L a,P.Real k->(∀e∈F.cE,P.ratio e=r)->N<=#F.points->δ*(#F.points:R)^2<=#F.cE->False:=h L a δ hd
namespace Bands.Br
variable{A B C D:E2->E2}{E R S T:FS E2}{d η ε:ℝ}{P:Br}
def TDn(n:N)(d δ:ℝ)(k:N)(r:ℝ):Prop:=∀(P:Br),P.Real k->#P.labels<=n->∀E A B C D,P.Mk E A B C D->
  P.Gp E A B C D d->MY n δ E->(∀e∈E,P.ratio A B C D e=r)->False
lemma gps(h0:Ec k r)(d δ)(hg:0<d)(hd:0<δ):∀ᶠ n:ℕ in aT,TDn n d δ k r:=by
 let β:=trim (Tw δ)
 have hβ:0<β:=Tm (tP hd);have⟨N,hh⟩:=h0.bD (1+1) (min (d/2) 1) hβ;have⟨M,hm⟩:=eG ((N:ℝ)^2/β)
 filter_upwards[EG (M+1)] with n hn;intro P hp hc E A B C D h hgap hm' hq;have hn0:0<n:=by omega
 have⟨S,hs,hS,h1,h2,h3⟩:=h.select hd hg hn0 hc hm' hgap;have u:=h.mono hs;have hv:=u.Tv hgap.bound h1 h2 h3
 have he:N<=#P.labels:=by
  have hl:(N:ℝ)^2<=β*(n:ℝ)^2:=by
   have hh:=(DI hβ).1 hm;have hmn:(M:ℝ)<=n:=Cl.2 (by omega)
   have hn':1<=(n:ℝ):=by exact_mod_cast(by omega)
   linarith only[hh,mulR
    (hmn.t (le_self_pow₀ hn' (show 2≠(0:ℕ) by decide))) hβ.le]
  have hu:=hl.t (Ln hS u.count);by_contra! hne
  exact hu.not_gt (pow_lt_pow_left₀ (Nat.cast_lt.2 hne) (CN _) (by simp))
 have hd':=Ln (mulL (Pw (CN _)
   (Cl.2 hc) 2) hβ.le) hS
 have hg':=Hp hg
 exact hh (P.family S A B C D) (u.Ag.pH zl hg' hv)
  (by
   let⟨x,y,z,hh⟩:=hp.Pj;refine⟨u.Ag.sg zero_le_one hg' hv,hp.Cp,x,y,u.Ag.radius•z,?_⟩;intro i hi
   let⟨w,hw,he⟩:=hh _ hi;refine⟨w,hw,?_⟩
   change _=x+P.m i•y+(P.m i*0+P.h i/u.Ag.radius)•
    u.Ag.radius•z
   rw[mul_zero,za,sS,divC _ u.Ag.radius_pos.ne',he]) (fun z hz=>(u.ratio hz).t (hq _ (hs hz))) he hd'
lemma Mk.bln(h:P.Mk E A B C D)(hp:P.Real k)
  (he:0<η)(hη:η<=1)(hd:0<δ)(hn:0<#P.labels)
  (hm:MY #P.labels δ E)(ho:∀i∈E,P.Balanced A B C D η i)
  (hq:∀i∈E,P.ratio A B C D i=r)
  (hh:TDn #P.labels (Mg η) (trim (Tw δ)) k r):False:=by
 let⟨S,hs,hS,p,t,ht,hg⟩:=h.slS he hη hd hn hm ho;let⟨h1,h2,h3⟩:=(h.mono hs).change he ht hg
 exact hh _ (hp.ch _ ht) (P.HB _ ht) S _ _ _ _ h1 h2 hS
  (fun z hz=>(h3 z hz).t (hq _ (hs hz)))
lemma xc(h0:Ec k r)(δ)(hd:0<δ):∀ᶠ n:ℕ in aT,∀P:Br,P.Real k->#P.labels=n->∀E A B C D,P.Mk E A B C D->MY n δ E->(∀i∈E,P.ratio A B C D i=r)->False:=by
 let⟨η,he,hη,N,g⟩:=region δ hd;have hf:=Hp (PA hd);have hh:=gps h0 _ _ (gP he) (Tm (tP hf))
 filter_upwards[hh,EG (N+1)] with n hH hn;intro P hp hc E A B C D h hm hq;subst n
 have hn0:0<#P.labels:=by omega
 let⟨R,hr,h₀,h1⟩:=g P (by omega) _ _ _ _ _ h hm
 let⟨S,hs,h2,h3⟩:=balanced h1 h₀;have sub:=hs.t hr;rcases h3 with ho|ho
 ·exact(h.mono sub).bln hp he hη hf hn0 h2 ho
   (fun z hz=>hq _ (sub hz)) hH
 ·exact(h.mono sub).reflect.bln (by
  let⟨x,y,z,hh⟩:=hp.Pj;refine⟨hp.Cp,x,-y,z,?_⟩;intro i hi
  let⟨w,hw,he⟩:=hh _ hi;refine⟨w,hw,?_⟩
  simp only[Br.reflect,neg_smul,smul_neg,neg_neg,he]) he hη hf hn0 h2 ho
   (fun z hz=>(rtR ..).t (hq _ (sub hz))) hH
end Bands.Br
lemma FH(h:∀(k:N)(r:R),IA ℚ r->0<r->r<1->Ec k r):Pl.SingleRatio:=by
 intro k r ha hb hc δ hd
 filter_upwards[Bands.Br.xc (h k r ha hb hc) δ hd] with n hn;intro P hp hk;by_contra! hm;let⟨t,ht⟩:=Pl.gen P
 let⟨E,he,hg⟩:=Pl.roO (p:=fun s=>s=r)
  (F:=Pl.uO P r) ht (fun L hL=>⟨r,Pl.MS.1 hL,rfl⟩)
 let⟨A,B,C,D,hM,hq⟩:=Pl.mOR hg
 exact hn (Pl.dual P t) ((by
  refine⟨hk,(1,0),(0,EuclideanSpace.single 0 1),(0,EuclideanSpace.single 1 1-t•EuclideanSpace.single 0 1),?_⟩
  intro i _;refine⟨1,Oz,Prod.ext ?_ ?_⟩
  ·simp[Rp]
  apply Pl.Pq
  ·simp[Rp,Pl.dual,Pl.SP]
   ring
  ·simp[Rp,Pl.dual,Pl.SP])) hp E A B C D hM (by unfold Bands.MY;rwa[he]) hq
end
end FL
end
open Topology EuclideanGeometry
open scoped Classical
end
theorem OMA.solution : OMA.R_Erdos102_erdos_102_R3.H3:=by
 intro templates fixed
 apply FL.Pl.SingleRatio.sparse _ (show OMA.R_Erdos102_erdos_102_R3.H1 from templates)
 apply FL.FH
 intro k r ha hb hc L a δ hd
 obtain⟨n,h⟩:=fixed k r ha hb hc L a δ hd
 refine⟨n,?_⟩
 intro F P hr he hn hd
 have straight:=hr.sg
 exact h F.points F.cE P.labels F.mark P.loc P.graph P.SP
  ⟨P.one_le,P.pos,P.small,P.subset,P.inj,P.Hz,
   fun i hi x hx=>⟨P.height_bound i hi x hx,P.sB i hi x hx,straight i hi x hx⟩,
   P.tH,P.Tv,P.pair⟩ hr.Cp hr.Pj he hn hd
