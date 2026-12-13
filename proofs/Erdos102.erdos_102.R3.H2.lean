import OMAReductions.R_Erdos102_erdos_102_R3
/- Four-point lines. Separate check of step 2. -/
noncomputable section
open scoped Finset
open _root_ renaming Real → R,
 Nat → N,
 abs_sub_comm → aC,
 abs_sub_le → aL,
 mul_div_cancel₀ → dc,
 sub_zero → bZ,
 mul_comm → Mc,
 le_mul_of_one_le_left → lu,
 mul_div_assoc → Md,
 one_mul → om,
 mul_pos → MP,
 sub_self → bf,
 IsAlgebraic → IA,
 pow_le_pow_left₀ → Pw,
 le_rfl → LR,
 sub_add_cancel → ub,
 dist_zero_right → dz,
 le_of_mul_le_mul_right → lr,
 lt_of_lt_of_le → lO,
 continuous_const → Cc,
 le_abs_self → LA,
 le_of_tendsto → Lt,
 tendsto_nhds_unique → lU,
 div_eq_mul_inv → DQ,
 abs_zero → aZ,
 abs_div → av,
 abs_add_le → aA,
 zero_add → za,
 mul_ne_zero → mz,
 mul_le_of_le_one_right → Mo,
 dist_eq_norm → de,
 ge_of_tendsto → gf,
 congrFun → CF,
 le_of_mul_le_mul_left → LM,
 add_sub_cancel_left → af,
 le_total → la,
 le_of_sq_le_sq → LQ,
 min_le_right → mH,
 mul_one → mo,
 abs_sub → AS,
 pi_norm_le_iff_of_nonneg → PN,
 if_pos → ip,
 if_neg → iG,
 tendsto_finsetSum → tF,
 min_le_left → mL,
 le_of_eq → lq,
 inv_mul_eq_div → iq,
 map_smul → Mp,
 zero_lt_one → zo,
 sub_div → SD,
 one_ne_zero → Oz,
 add_mul → AM,
 smul_sub → Ss,
 mul_sub → Ml,
 div_lt_iff₀ → DI,
 dif_pos → Dp,
 add_sub_cancel_right → au,
 squeeze_zero → Sq,
 lt_of_not_ge → ln,
 one_pos → oP,
 div_le_div_iff₀ → dD,
 sq_abs → sa,
 le_of_tendsto_of_tendsto' → LO,
 le_of_lt → lF,
 le_of_tendsto_of_tendsto → lL,
 add_comm → Ad,
 zero_ne_one → zO,
 map_sub → mS,
 le_antisymm → ly,
 continuous_apply → nY,
 pos_of_mul_pos_right → pg,
 norm_smul → nr,
 mul_add → MD,
 exists_nat_gt → eG,
 mul_right_comm → uL,
 add_nonneg → an,
 pow_succ' → pW,
 div_pos → Dv,
 tendsto_nhdsWithin_of_tendsto_nhds → tW,
 div_nonneg → dn,
 half_lt_self → Hl,
 pow_succ → pw,
 sq_pos_of_ne_zero → pz,
 mul_self_nonneg → mn,
 mul_pow → mw,
 squeeze_zero' → Sz,
 dist_triangle → dG,
 norm_sub_norm_le → nN,
 inv_smul_smul₀ → iV,
 sub_eq_add_neg → sE,
 mul_inv_cancel → ic,
 le_mul_of_one_le_right → lR,
 zero_div → zd,
 zpow_natCast → zn,
 norm_nonneg → Nm,
 max_eq_left → mq,
 mul_inv_cancel₀ → mZ,
 nonneg_of_mul_nonneg_right → nO,
 inv_ne_zero → iz,
 smul_smul → sS,
 mul_div_cancel_left₀ → Dc,
 sub_mul → sM,
 div_eq_iff → dQ
open Nat renaming mul_le_mul_right → NM,
 cast_mul → cM,
 mul_le_mul_left → ml,
 le_of_lt_succ → nL,
 le_ceil → lC,
 lt_succ_of_le → nS,
 le_mul_of_pos_left → np,
 cast_add → CA,
 add_le_add → aa,
 succ_pos → SU,
 cast_zero → cz,
 add_le_add_left → nA
open Real renaming dist_eq → Dq,
 sq_sqrt → qs
open Metric renaming mem_closedBall → mB,
 closedBall → cB
open Finset renaming mul_sum → Mu,
 mem_insert_self → ei,
 expect_add_distrib → ED,
 abs_sum_le_sum_abs → AB,
 card_le_mul_card_image_of_maps_to → Rm,
 sum_apply → sY,
 card_product → Cr,
 induction_on → iO,
 sum_filter → sf,
 expect_congr → ec,
 sum_mul → SM,
 card_range → Cd,
 mem_product → mm,
 single_le_sum → oS,
 expect_nonneg → En,
 abs_expect_le → AE,
 mul_expect → mx,
 filter_subset_filter → ff
open Function renaming comp_apply → ca,
 iterate_succ_apply' → ia,
 comp_def → CD,
 uncurry → uc
open Set renaming mem_univ → MU,
 finite_Iic → fI
open Fintype renaming card_fin → cf,
 expect_const → eK,
 card_prod → rd,
 card_coe → cD,
 sum_prod_type → Sy
open MeasureTheory renaming integral_pos_of_integrable_nonneg_nonzero → iP
open Filter renaming tendsto_atTop_mono' → TA
open _root_ renaming mul_le_mul_of_nonneg_right → mulR,
 mul_le_mul_of_nonneg_left → mulL,
 abs_nonneg → An,
 add_le_add → Aa,
 tendsto_const_nhds → Tc,
 smul_eq_mul → sQ,
 mul_nonneg → mN,
 div_le_div_of_nonneg_right → dd,
 le_trans → Ln,
 sq_nonneg → sN,
 div_le_iff₀ → Di,
 le_div_iff₀ → Li,
 le_add_of_nonneg_right → AR,
 le_add_of_nonneg_left → aD,
 nsmul_eq_mul → nE,
 div_mul_cancel₀ → divC,
 tendsto_order → TO,
 abs_of_nonneg → Ao,
 tendsto_nhds_unique_of_eventuallyEq → Tu,
 congrArg → cA,
 tendsto_natCast_atTop_atTop → NL,
 NormedAddCommGroup → NA,
 le_max_left → Lx,
 le_max_right → lX,
 sub_sub_sub_cancel_right → uu,
 half_pos → Hp,
 abs_mul → Am,
 mul_assoc → mA,
 FiniteDimensional → FD,
 zero_le_one → zl,
 abs_of_pos → ao,
 lt_of_le_of_lt → LL,
 mul_le_of_le_one_left → mO,
 le_of_not_gt → lN,
 div_mul_eq_mul_div → dm,
 sub_ne_zero → SZ,
 gt_mem_nhds → gx,
 mul_left_comm → Mf,
 isCompact_closedBall → iC,
 mul_le_mul → MM
open Function renaming Injective → Ij,
 Surjective → SJ,
 Bijective → Bj
open Real renaming norm_eq_abs → na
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
 expect_le_expect → EE,
 expect_eq_sum_div_card → ee,
 sum_const → sK,
 sum_sub_distrib → Sd,
 sum_add_distrib → Sa,
 sum_le_sum_of_subset_of_nonneg → Sl,
 filter_subset → fb
open Filter renaming eventually_gt_atTop → eg,
 eventually_ge_atTop → EG,
 eventually_all_finite → ef,
 eventually_all → Ea,
 eventually_all_finset → eF,
 atTop → aT
open MeasureTheory renaming Integrable → IG
open scoped EuclideanGeometry in
private abbrev E2:=ℝ²
private abbrev RP:=Polynomial R
private abbrev MR(σ:Type*):=MvPolynomial σ R
private abbrev FS:=Finset
private abbrev fT:=Fintype
private abbrev Lf:=@Filter.Tendsto
private abbrev CT:=@Continuous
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
open scoped Classical BigOperators
namespace FL.FR.Average
variable{α:Type*}
def shift(π:Equiv.Perm α)(m:N)(f:α->R)(x:α):R:=𝔼 k∈range m,f ((π^k) x)
def maximal(π:Equiv.Perm α)(K:N)(f:α->R)(x:α):R:=(range (K+1)).sup' (nonempty_range_iff.2 (by omega)) (fun m=>shift π m f x)
lemma lx:∀(π:Equiv.Perm α){m K:ℕ}(_:m<=K)(f:α->ℝ)(x:α),shift π m f x<=maximal π K f x:=(Planar.Average.timeAverages α).2.1.1.1
lemma mxm:∀[Fintype α](π:Equiv.Perm α)(K:ℕ){f:α->ℝ}(_:∀x,0<=f x){t:ℝ}(_:0<t),(𝔼 x,if t< maximal π K f x then t else 0)<=𝔼 x,f x:=(Planar.Average.timeAverages α).2.1.2.1
end FL.FR.Average
end
section
open Filter Topology
open scoped Classical BigOperators
namespace FL.FR.Ay
abbrev U:Filter N:=↑(Ultrafilter.of (aT:Filter N))
def limit{X:Type*}[TopologicalSpace X][Nonempty X](f:N->X):X:=U.limUnder f
lemma Lc{X:Type*}[TopologicalSpace X][T2Space X][Nonempty X]
  {f}{s:Set X}(hs:IsCompact s)(h:∀ᶠ n in U,f n∈s):Lf f U (𝓝 (limit f)):=by
 let⟨x,_,hx⟩:=hs.ultrafilter_le_nhds' ((Ultrafilter.of aT).map f) h;rw[Ultrafilter.coe_map] at hx
 have ht:Lf f U (𝓝 x):=hx;rwa[limit,ht.limUnder_eq]
lemma lI{f}{M:R}(h:∀ᶠ n in U,|f n|<=M):Lf f U (𝓝 (limit f)):=Lc (isCompact_Icc (a:=-M) (b:=M)) (by grind)
lemma Im{f}{M:R}(h:∀n,0<=f n)(hb:∀n,f n<=M):Lf f U (𝓝 (limit f)):=Lc (isCompact_Icc (a:=0) (b:=M)) (.fa (by grind))
section
variable{Ω:N->Type*}[∀n,fT (Ω n)]
abbrev Vl(Ω:N->Type*):=∀n,Ω n->R
abbrev PE(Ω:N->Type*):=∀n,Equiv.Perm (Ω n)
def BD(f:Vl Ω)(M:R):Prop:=∀n x,|f n x|<=M
def mean(f:Vl Ω)(n:N):R:=𝔼 x,f n x
def mass(f:Vl Ω)(n:N):R:=𝔼 x,|f n x|
def diff(f g:Vl Ω)(n:N):R:=𝔼 x,|f n x-g n x|
def NR(f g:Vl Ω):Prop:=Lf (diff f g) U (𝓝 0)
def Ah(F:N->Vl Ω)(g:Vl Ω):Prop:=∀ε:R,0<ε->∀ᶠ j in aT,∀ᶠ n in U,diff (F j) g n<=ε
lemma aN(f:Vl Ω)(n):0<=mass f n:=En fun _ _=>An _
lemma DN(f g:Vl Ω)(n):0<=diff f g n:=En fun _ _=>An _
section
variable[∀n,Nonempty (Ω n)]
lemma BD.Lm{f:Vl Ω}{M}(hf:BD f M):Lf (mean f) U (𝓝 (limit (mean f))):=lI (.fa fun n=>(AE _ _).t ((expect_le univ_nonempty fun x _=>hf n x)))
end
lemma NR.refl(f:Vl Ω):NR f f:=by
 have e:diff f f=fun _=>0:=by funext n;simp[diff]
 rw[NR,e];exact Tc
end
open Average
variable{Ω:N->Type*}[∀n,fT (Ω n)]
def act(π:PE Ω)(f:Vl Ω):Vl Ω:=fun n x=>f n (π n x)
def inv(π:PE Ω):PE Ω:=fun n=>(π n)⁻¹
def Sh(π:PE Ω)(f:Vl Ω)(m:N):Vl Ω:=fun n=>shift (π n) m (f n)
def Inv(π:PE Ω)(f:Vl Ω):Prop:=NR (act π f) f
def PJ(π:PE Ω)(f g:Vl Ω):Prop:=Ah (Sh π f) g
section
variable{f g h:Vl Ω}{π σ:PE Ω}
lemma NR.sZ{r}(h:NR f g):Lf (fun n=>r*diff f g n) U (𝓝 0):=by simpa using Filter.Tendsto.const_mul r h
section
variable[∀n,Nonempty (Ω n)]{M:ℝ}
lemma PJ.invariant(hp:PJ π f g)(hf:BD f M):Inv π g:=(Planar.finiteProjection Ω).2.1 hp hf
end
end
variable{π σ:PE Ω}{f g h:Vl Ω}{M:ℝ}
def gate(p:Prop):R:=if p then 1 else 0
def Fq{α:Type*}[fT α](p:α->Prop):R:=𝔼 x,gate (p x)
lemma gA(p):0<=gate p:=by unfold gate;grind
lemma gl(p):gate p<=1:=by unfold gate;grind
lemma gO{p}(hp:p):gate p=1:=ip hp
lemma Go{p}(hp:¬p):gate p=0:=iG hp
section
variable{α ι:Type*}[fT α]{p q:α->Prop}
lemma fN(p:α->Prop):0<=Fq p:=En fun _ _=>gA _
lemma fm{f:α->R}{t}(ht:0<t)
  (hf:∀x,0<=f x)(h:∀x,p x->t<=f x):Fq p<=(𝔼 x,f x)/t:=by
 rw[Li ht,Fq,expect_mul];apply EE;intro x _;by_cases hp:p x
 ·rw[gO hp,om]
  exact h x hp
 ·rw[Go hp,zero_mul]
  exact hf x
lemma frM(π)(K){f:α->R}{t}(ht:0<t)
  (hf:∀x,0<=f x):Fq (fun x=>t< maximal π K f x)<=(𝔼 x,f x)/t:=by
 rw[Li ht,Fq,expect_mul];simpa[gate,ite_mul,om,zero_mul] using mxm π K hf ht
end
def Profile(F:N->Vl Ω)(g:Vl Ω):Prop:=∀ε:R,0<ε->∀δ:R,0<δ->∃m:N,∀k:N,∀ᶠ n in U,Fq (fun x=>∃j:N,m<=j∧j<=k∧ε< |F j n x-g n x|)<=δ
end FL.FR.Ay
end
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
def step(x:R):R:=if x<0 then 0 else if x=0 then 1/2 else 1
def cH(u v p q:R×R):R:=(v.1-u.1)*(q.1-p.1)+(v.2-u.2)*(q.2-p.2)
def Ga(p q:R×R):R:=|q.1-p.1|+|q.2-p.2|
lemma gN(p q):0<=Ga p q:=by unfold Ga;positivity
def DF(L:R):R:=5*(L+1)^2
def sep(L a:R):R:=a/(4*(L+2))
namespace Gh
variable{F:FA}{L a:ℝ}(P:Gh F L a)
def n:R:=#P.labels
lemma NN:0<=P.n:=CN _
include P in
lemma LP:0<L:=lO zo P.one_le
include P in
lemma pP:0<sep L a:=by have:=P.pos;have:=P.LP;unfold sep;positivity
def residual(i:E2)(p:R×R):=p.2-P.graph i p.1
def alpha(i:E2)(p:R×R):=step (P.residual i p)
def rank(p:R×R):R×R:=(DF L*P.n*p.1-∑i∈P.labels,P.alpha i p*P.SP i p.1,P.n*p.2+∑i∈P.labels,P.alpha i p)
abbrev estimates:=Planar.graphRanks L a P.labels F.cE (port F) P.loc P.graph P.SP
 P.one_le P.pos P.small P.inj P.Hz P.height_bound P.sB P.slope_lip P.taylor P.tH P.Tv P.pair
section
variable(p q:ℝ×ℝ)(hp:|p.1|<=1)(hq:|q.1|<=1)
include p q hp hq
lemma Tg:P.n*((q.1-p.1)^2+(q.2-p.2)^2)<=cH (P.rank p) (P.rank q) p q:=P.estimates.1.1.1 p q hp hq
lemma inL:P.n*Ga p q<=2*Ga (P.rank p) (P.rank q):=P.estimates.1.1.2 p q hp hq
end
lemma NO{z}(hz:z∈F.cE):1<=P.n:=by
 unfold n
 exact_mod_cast(card_pos.2 (show P.labels.Nonempty from⟨_,(P.tH z hz 0).1⟩))
section
variable{z:E2}(hz:z∈F.cE)(q:ℝ×ℝ)(hq:|q.1|<=1)
include z hz q hq
lemma kS:sep L a*Ga (P.loc z) q+(DF L-3*L)*P.n*(q.1-(P.loc z).1)^2<=cH (P.rank (P.loc z)) (P.rank q) (P.loc z) q:=P.estimates.1.2.1 hz q hq
end
lemma separated{z w}(hz:z∈F.cE)(hw:w∈F.cE)
  (hne:z≠w):sep L a<=Ga (P.rank (P.loc z)) (P.rank (P.loc w)):=P.estimates.1.2.2 hz hw hne
lemma lH{z}(hz:z∈F.cE):|(P.loc z).2|<=L:=by
 let⟨hi,h⟩:=P.tH z hz 0;rw[←h]
 exact P.height_bound _ hi _ (P.Hz z hz)
lemma Ry{p}(hp:|p.2|<=L):|(P.rank p).2|<=(L+1)*P.n:=P.estimates.2.1.1 hp
lemma rXB{p}(hp:|p.1|<=1):|(P.rank p).1|<=(DF L+L)*P.n:=P.estimates.2.1.2 hp
def vi(i:E2)(p:R×R):R:=(P.rank p).1+P.SP i p.1*(P.rank p).2
variable(i:E2)(hi:i∈P.labels)
include i hi
lemma vSt{z w}
  (hz:z∈F.cE)(hw:w∈F.cE)
  (h:P.graph i (P.loc z).1=(P.loc z).2)
  (h':P.graph i (P.loc w).1=(P.loc w).2)
  (hx:(P.loc z).1<(P.loc w).1):sep L a<=P.vi i (P.loc w)-P.vi i (P.loc z):=P.estimates.2.2.1 i hi hz hw h h' hx
lemma vLp
  (p q)(hp:|p.1|<=1)(hq:|q.1|<=1)(hy:|q.2|<=L):|P.vi i q-P.vi i p|<=(L+2*L*(L+1))*Ga (P.rank p) (P.rank q):=P.estimates.2.2.2.1 i hi p q hp hq hy
end Gh
namespace Gh
variable{F:FA}{L a:ℝ}(P:Gh F L a)
def site(i:E2)(x:R):R×R:=(x,P.graph i x)
def tc(i:E2)(x:R):=P.rank (P.site i x)
lemma stP{z}(hz:z∈F.cE)(r):P.site (port F r z) (P.loc z).1=P.loc z:=Prod.ext rfl (P.tH z hz r).2
def bg(i:E2)(x:R):R:=Classical.choose (P.estimates.2.2.2.2) i x
lemma aK{i}(hi:i∈P.labels)
  {x y}(hx:|x|<=1)(hy:|y|<=1)(hxy:x<=y):Ga (P.tc i x) (P.tc i y)<=P.bg i y-P.bg i x:=(Classical.choose_spec (P.estimates.2.2.2.2)).1 hi hx hy hxy
lemma bud(i)(x)(hx:|x|<=1):|P.bg i x|<=(DF L+8*L+4)*P.n:=(Classical.choose_spec (P.estimates.2.2.2.2)).2 i x hx
end Gh
abbrev Index:=ℤ×ℤ
def box(p:Index)(k:N):FS Index:=Icc (p.1-k) (p.1+k)×ˢ Icc (p.2-k) (p.2+k)
lemma mem_box{p q}{k}:q∈box p k↔(p.1-↑k<=q.1∧q.1<=p.1+↑k)∧(p.2-↑k<=q.2∧q.2<=p.2+↑k):=by simp[box,mm,mem_Icc]
lemma cx(p)(k):p∈box p k:=by simp[mem_box]
lemma mX{p q}{k}:p∈box q k↔q∈box p k:=by rw[mem_box,mem_box];omega
lemma ma{p q r}{j k}(h:p∈box q j)(h':q∈box r k):p∈box r (j+k):=by rw[mem_box] at h h'⊢;omega
lemma bm{p}{j k}(h:j<=k):box p j⊆box p k:=by intro q hq;rw[mem_box] at hq⊢;omega
lemma card_box(p)(k):#(box p k)=(2*k+1)^2:=by rw[box,Cr,Int.card_Icc,Int.card_Icc,sq];congr 1<;>omega
lemma GC(p q):Ga p q=Ga q p:=by rw[Ga,Ga,aC q.1,aC q.2]
lemma ga(p q r):Ga p r<=Ga p q+Ga q r:=by unfold Ga;grind
lemma gF(p q):|q.1-p.1|<=Ga p q:=AR (An _)
lemma gS(p q):|q.2-p.2|<=Ga p q:=aD (An _)
def La(h:R)(p:Index):R×R:=(h*p.1,h*p.2)
def cell(h:R)(p:R×R):Index:=(⌊p.1/h⌋,⌊p.2/h⌋)
lemma cG{h}(hh:0<h){p q}(he:cell h p=cell h q):Ga p q<2*h:=by
 let⟨h1,h2⟩:=Prod.mk.inj he;unfold Ga
 linarith only[fC hh h1,fC hh h2]
lemma eE{h}(hh:0<h)(p):Ga (La h (cell h p)) p<2*h:=by
 apply cG hh
 simp[La,cell,Dc _ hh.ne',Int.floor_intCast]
abbrev BO{h}(hh:0<h){p q}{r}
  (hn:Ga (La h p) (La h q)<=r):=by
 have aux (i j:ℤ)(he:|h*j-h*i|<=r):i-(⌈r/h⌉₊:ℤ)<=j∧j<=i+(⌈r/h⌉₊:ℤ):=by
  rw[←Ml,Am,ao hh] at he
  let⟨h₁,h₂⟩:=abs_le.1 (((le_div_iff₀' hh).2 he).t (lC _))
  exact⟨by exact_mod_cast(show(i:R)-↑⌈r/h⌉₊<=↑j by linarith),by exact_mod_cast(show(j:R)<=↑i+↑⌈r/h⌉₊ by linarith)⟩
 exact mem_box.2 ⟨aux _ _ ((gF _ _).t hn),aux _ _ ((gS _ _).t hn)⟩
namespace Gh
variable{F:FA}{L a:ℝ}(P:Gh F L a)
def sI(z:E2):Index:=cell (sep L a/2) (P.rank (P.loc z))
lemma Ii:Set.InjOn P.sI ↑F.cE:=by
 intro x hx y hy he;by_contra hne;have hlt:=cG (Hp P.pP) he
 rw[dc _ (by norm_num:(2:R)≠0)] at hlt;exact(P.separated hx hy hne).not_gt hlt
def outer(L a:R):N:=⌈(DF L+2*L+1)/(sep L a/2)⌉₊+2
lemma IM{z}(hz:z∈F.cE):P.sI z∈box (0,0) (outer L a*#P.labels):=by
 let h:=sep L a/2;have hh:0<h:=Hp P.pP
 let u:=P.rank (P.loc z);have he:=eE hh u;rw[GC] at he;have h0:La h (0,0)=(0,0):=by simp[La]
 have hb:Ga (La h (0,0)) (La h (P.sI z))<=(DF L+2*L+1)*P.n+2*h:=by
  rw[h0]
  exact(ga _ u _).t (Aa ((by
   simp only[Ga,bZ]
   linarith only[P.rXB (p:=P.loc z) (P.Hz z hz),P.Ry (p:=P.loc z) (P.lH hz)])) he.le)
 apply bm _ (BO hh hb);apply Nat.ceil_le.2;rw[Di hh];have h1:=(Di hh).1 (lC ((DF L+2*L+1)/h))
 have h2:=mulR h1 P.NN;have h3:=mulR (P.NO hz) hh.le;unfold outer;push_cast
 change _<=(↑⌈(DF L+2*L+1)/h⌉₊+2)*P.n*h;grind
def Nr(h r:R)(i:E2)(q:Index):Prop:=∃x:R,|x|<=1∧Ga (La h q) (P.tc i x)<=r
def Cp(L:R):N:=⌈DF L+8*L+4⌉₊
def nB(L h r:R):N:=(2*Cp L+1)*(2*⌈(2*r+1)/h⌉₊+1)^2
lemma neC{h}(hh:0<h)(r:R)(i:E2)(hi:i∈P.labels)
  (T:FS Index):#(T.filter (P.Nr h r i))<=nB L h r*#P.labels:=Planar.squareCounts.2.2.2 #P.labels (DF L+8*L+4) h r (P.tc i) (P.bg i)
 (card_pos.2 ⟨i,hi⟩) hh (P.bud i) (fun _ _ hx hy hxy=>P.aK hi hx hy hxy) T
def vb(h r:R)(q:Index):N:=#(P.labels.filter fun i=>P.Nr h r i q)
lemma sv{h}(hh:0<h)(r:R)(T:FS Index):∑q∈T,P.vb h r q<=nB L h r*#P.labels^2:=by
 simp only[vb,card_filter]
 rw[sum_comm]
 calc
  _<=∑ _i∈P.labels,nB L h r*#P.labels:=by apply su;intro i hi;simpa using P.neC hh r i hi T
  _=_:=by rw[sK,sQ];ring
end Gh
abbrev Flag(F:FA):=↥F.cE×F4
def label{F:FA}(f:Flag F):E2:=port F f.2 f.1
lemma dg(F):Fintype.card (Flag F)=#F.cE*4:=by simp
namespace Gh
variable{F:FA}{L a:ℝ}(P:Gh F L a)
def aX(f:Flag F):R:=(P.loc f.1).1
def fR(f:Flag F):R×R:=P.rank (P.loc f.1)
lemma fl(f:Flag F):label f∈P.labels:=(P.tH _ f.1.2 f.2).1
lemma fH(f):P.graph (label f) (P.aX f)=(P.loc f.1).2:=(P.tH _ f.1.2 f.2).2
lemma fB(f):|P.aX f|<=1:=P.Hz _ f.1.2
lemma flT(f):P.tc (label f) (P.aX f)=P.fR f:=by
 change P.rank (P.site (port F f.2 f.1) (P.loc f.1).1)=_
 rw[P.stP f.1.2];rfl
lemma flE{f g}(he:label f=label g)(hx:P.aX f=P.aX g):f=g:=by
 have ht:=P.fH f;rw[he,hx] at ht
 apply Prod.ext (Subtype.ext (P.inj f.1.2 g.1.2 (Prod.ext hx (ht.s.t (P.fH g)))));by_contra hn
 have h:=P.Tv _ f.1.2 _ g.1.2 f.2 g.2 hn;change a<=|P.SP (label f) (P.aX f)-P.SP (label g) (P.aX g)|at h
 rw[he,hx,bf,aZ] at h;exact P.pos.neG h
def xs(i:E2):FS R:=(univ.filter fun f:Flag F=>label f=i).image P.aX
lemma MX{i}{x}:x∈P.xs i↔∃f:Flag F,label f=i∧P.aX f=x:=by simp[xs]
abbrev aXM(f):=P.MX.2 ⟨f,rfl,rfl⟩
abbrev Slot:=Σ i:↥P.labels,Fin #(P.xs i)
def TX(s:P.Slot):R:=((P.xs s.1).orderEmbOfFin rfl) s.2
def lf(f:Flag F):P.Slot:=⟨⟨label f,P.fl f⟩,((P.xs (label f)).orderIsoOfFin rfl).symm ⟨P.aX f,P.aXM f⟩⟩
lemma sltL(f):(P.lf f).1.1=label f:=rfl
lemma AX(f):P.TX (P.lf f)=P.aX f:=by exact cA Subtype.val (((P.xs (label f)).orderIsoOfFin rfl).apply_symm_apply
  ⟨P.aX f,P.aXM f⟩)
lemma SX{s t}(hi:s.1.1=t.1.1)(hx:P.TX s=P.TX t):s=t:=by
 rcases s with⟨i,s⟩;rcases t with⟨j,t⟩
 have he:i=j:=Subtype.ext hi;subst j;have:=((P.xs i).orderEmbOfFin rfl).injective hx;grind
lemma slB:Bj P.lf:=by
 constructor
 ·intro f g h
  apply P.flE
  ·exact cA (fun s:P.Slot=>s.1.1) h
  ·rw[←P.AX f,←P.AX g,h]
 ·intro s
  let⟨f,hi,hx⟩:=P.MX.1 ((P.xs s.1).orderEmbOfFin_mem rfl s.2);exact⟨f,P.SX hi ((P.AX f).t hx)⟩
def ow:Flag F≃P.Slot:=Equiv.ofBijective P.lf P.slB
def Hs:Equiv.Perm P.Slot:=Equiv.sigmaCongrRight
 (fun i:↥P.labels=>finRotate #(P.xs i))
def SF:Equiv.Perm (Flag F):=P.ow.trans (P.Hs.trans P.ow.symm)
lemma suS(f):P.lf (P.SF f)=P.Hs (P.lf f):=P.ow.apply_symm_apply (P.Hs (P.ow f))
lemma ua(f):label (P.SF f)=label f:=by rw[←P.sltL,P.suS];rfl
def ordinal(f:Flag F):N:=(P.lf f).2.1
lemma oi{f g}(he:label f=label g):P.ordinal f<P.ordinal g↔P.aX f<P.aX g:=by
 rw[←P.AX f,←P.AX g]
 have h:(P.lf f).1=(P.lf g).1:=Subtype.ext he;unfold ordinal;generalize P.lf f=a₁ at h⊢
 generalize P.lf g=a2 at h⊢;rcases a₁ with⟨i,k⟩;rcases a2 with⟨j,l⟩;change i=j at h;subst j
 exact((P.xs i).orderEmbOfFin rfl).lt_iff_lt.symm
lemma ordinal_inj{f g}(he:label f=label g)
  (hx:P.ordinal f=P.ordinal g):f=g:=by
 apply P.flE he
 exact ly (not_lt.1 (((P.oi he.s).not).1 (by omega))) (not_lt.1 (((P.oi he).not).1 (by omega)))
def CI:FS (Flag F):=univ.filter fun f=>P.ordinal f+1=#(P.xs (label f))
lemma mc{f}:f∈P.CI↔P.ordinal f+1=#(P.xs (label f)):=by simp[CI]
abbrev clB:=by
 apply cI label (fun f _=>P.fl f)
 intro f hf g hg he
 have h₁:=P.mc.1 hf
 have h₂:=P.mc.1 hg
 rw[he] at h₁
 exact P.ordinal_inj he (by omega)
lemma Nx{f}(h:f∉P.CI):P.ordinal (P.SF f)=P.ordinal f+1:=by
 rw[P.mc] at h;unfold ordinal;rw[P.suS]
 exact Ni (P.lf f).2 h
lemma nx{f}(h:f∉P.CI):P.aX f<P.aX (P.SF f):=by rw[←P.oi (P.ua f).s,P.Nx h];omega
def rE(f:Flag F):R:=P.bg (label f) (P.aX f)
lemma dB(f):|P.rE f|<=(DF L+8*L+4)*P.n:=P.bud _ _ (P.fB f)
lemma gG{f g}(he:label f=label g)(hx:P.aX f<=P.aX g):Ga (P.fR f) (P.fR g)<=P.rE g-P.rE f:=by
 rw[←P.flT f,←P.flT g,rE,rE,he];exact P.aK (P.fl g) (P.fB _) (P.fB _) hx
lemma gD{f g}(he:label f=label g):Ga (P.fR f) (P.fR g)<=2*(DF L+8*L+4)*P.n:=by
 rcases la (P.aX f) (P.aX g) with h|h
 ·have hb:=(P.gG he h).t (LA _)
  linarith only[hb,AS (P.rE g) (P.rE f),P.dB g,P.dB f]
 ·rw[GC]
  have hb:=(P.gG he.s h).t (LA _);linarith only[hb,AS (P.rE f) (P.rE g),P.dB f,P.dB g]
def NK(f:Flag F):R:=Ga (P.fR f) (P.fR (P.SF f))
lemma sLC:∑f:Flag F,P.NK f<=4*(DF L+8*L+4)*P.n^2:=by
 apply(su (s:=univ) (fun f _=>(show P.NK f<=P.rE (P.SF f)-P.rE f+if f∈P.CI then 4*(DF L+8*L+4)*P.n else 0 from by
  unfold NK;split;next=>linarith only[P.gD (P.ua f).s,(abs_le.1 (P.dB f)).2,(abs_le.1 (P.dB (P.SF f))).1]
  next h=>
   rw[add_zero];exact P.gG (P.ua f).s (P.nx h).le))).t
 rw[Sa,Sd,Equiv.sum_comp P.SF P.rE,bf,za,←sf];simp;have hl:=P.LP;have hd:0<=DF L:=by unfold DF;positivity
 have hn:=P.NN;have hc:(#P.CI:R)<=P.n:=Cl.2 P.clB;apply(mulR hc (by positivity)).t;grind
def pJ(f:Flag F):R:=P.vi (label f) (P.loc f.1)
lemma walk(f)(k)(hk:P.ordinal f+k<#(P.xs (label f))):let g:=(P.SF^k) f
  label g=label f∧P.ordinal g=P.ordinal f+k∧k*sep L a<=P.pJ g-P.pJ f:=by
 induction k with
 |zero=>simp
 |succ k ih=>
  let g:=(P.SF^k) f;let⟨hl,ho,hp⟩:=ih (by omega)
  have h:g∉P.CI:=by rw[P.mc,hl,ho];omega
  rw[pW,Equiv.Perm.mul_apply];refine⟨(P.ua _).t hl,?_,?_⟩
  ·rw[P.Nx h,ho]
   omega
  ·rw[Nat.cast_succ]
   have hs:sep L a<=P.pJ (P.SF g)-P.pJ g:=by
    have he:=P.fH (P.SF g);rw[P.ua] at he;rw[pJ,pJ,P.ua]
    exact P.vSt _ (P.fl g) g.1.2 (P.SF g).1.2 (P.fH g) he (P.nx h)
   linarith
variable{f g:Flag F}(he:label f=label g)
include f g he
lemma wlk(ho:P.ordinal f<=P.ordinal g):(P.SF^(P.ordinal g-P.ordinal f)) f=g∧((P.ordinal g-P.ordinal f:N):R)*sep L a<=P.pJ g-P.pJ f:=by
 have hk:P.ordinal g<#(P.xs (label g)):=(P.lf g).2.2;rw[←he] at hk
 let⟨hl,hi,hstep⟩:=P.walk f (P.ordinal g-P.ordinal f) (by omega)
 have he':=P.ordinal_inj (hl.t he) (by omega);aesop
lemma orB:((P.ordinal g-P.ordinal f:N):R)*sep L a<=(L+2*L*(L+1))*Ga (P.fR f) (P.fR g):=by
 rcases la (P.ordinal f) (P.ordinal g) with ho|ho
 ·apply(P.wlk he ho).2.t
  apply(LA _).t;rw[pJ,pJ,he]
  exact P.vLp _ (P.fl g) _ _ (P.Hz _ f.1.2)
   (P.Hz _ g.1.2) (P.lH g.1.2)
 ·rw[Nat.sub_eq_zero_of_le ho,cz,zero_mul]
  have:=P.LP;exact mN (by positivity) (gN _ _)
lemma drc
  (hx:P.aX f<P.aX g):
  sep L a<=(P.fR g).1-(P.fR f).1+
   P.SP (label f) (P.aX f)*((P.fR g).2-(P.fR f).2):=by
 have hl:=P.LP;have hm:=P.kS f.1.2 _ (P.Hz _ g.1.2)
 have h0:|(P.fR g).2-(P.fR f).2|<=2*((L+1)*P.n):=
  (AS _ _).t (by
   have h1:=P.Ry (p:=P.loc f.1) (P.lH f.1.2);have h2:=P.Ry (p:=P.loc g.1) (P.lH g.1.2)
   unfold fR;grind)
 have ht:=by
  have hh:=P.fH g;rw[←he] at hh;have hb:=P.taylor _ (P.fl f) _ _ (P.fB f) (P.fB g)
  rwa[P.fH f,hh] at hb
 have hp:=MM h0 ht (An _) (by grind);rw[←Am] at hp
 have hd:0<=DF L-3*L-2*(L+1)*L:=by unfold DF;nlinarith[sN L]
 have hg:=mulL ((LA _).t
  (gF (P.loc f.1) (P.loc g.1))) P.pP.le
 have he':=mN (mN hd P.NN) (sN (P.aX g-P.aX f));apply lr _ (sub_pos.2 hx);unfold cH at hm
 unfold fR aX at hp he'⊢;linarith only [hm,(abs_le.1 hp).2,hg,he']
end Gh
end FL.FR
end
open Filter Topology
open scoped Classical BigOperators
namespace FL.FR
namespace Ay
section
open Average
variable{Ω:N->Type*}[∀n,fT (Ω n)]{π:PE Ω}{f g:Vl Ω}{M:ℝ}
structure Spd(π:PE Ω)(f w:Vl Ω):Prop where
 constant:Inv π w
 forward:Profile (Sh π f) w
 backward:Profile (fun j=>act (inv π) (Sh (inv π) f j)) w
lemma spE[∀n,Nonempty (Ω n)](π)(hf:∀n,mass f n<=M):∃w:Vl Ω,Spd π f w∧∀n,mass w n<=M:=by
 let⟨w,⟨hi,hf,hb⟩,hM⟩:=(Planar.finiteProjection Ω).2.2.2.2.1 π hf
 exact ⟨w,⟨hi,hf,hb⟩,hM⟩
def increment(π:PE Ω)(u:Vl Ω):Vl Ω:=fun n x=>u n (π n x)-u n x
def fW(π:PE Ω)(u:Vl Ω)(j:N):Vl Ω:=fun n x=>(u n (((π n)^j) x)-u n x)/j
def bK(π:PE Ω)(u:Vl Ω)(j:N):Vl Ω:=fun n x=>(u n x-u n ((((π n)⁻¹)^j) x))/j
omit [∀n,fT (Ω n)] in
lemma foT(π:PE Ω)(u):Sh π (increment π u)=fW π u:=(Planar.coboundary π u).1
omit [∀n,fT (Ω n)] in
lemma bac(π:PE Ω)(u):(fun j=>act (inv π) (Sh (inv π) (increment π u) j))=bK π u:=(Planar.coboundary π u).2
lemma Spd.plus{u w}(h:Spd π (increment π u) w):Profile (fW π u) w:=by rw[←foT];exact h.forward
lemma Spd.minus{u w}(h:Spd π (increment π u) w):Profile (bK π u) w:=by rw[←bac];exact h.backward
end
section
variable{Ω:N->Type*}[∀n,fT (Ω n)]{π:PE Ω}
abbrev Mask(Ω:N->Type*):=∀n,Ω n->Prop
def gh(A:Mask Ω):Vl Ω:=fun n x=>gate (A n x)
def Stable(π:PE Ω)(A:Mask Ω):Prop:=Inv π (gh A)
omit [∀n,fT (Ω n)] in
lemma lh(A:Mask Ω):BD (gh A) 1:=fun _ _=>(Ao (gA _)).le.trans (gl _)
section
variable{f:Vl Ω}(h:Inv π f)
include f h
lemma Inv.lipschitz{c}(φ:R->R)
  (hφ:∀x y,|φ x-φ y|<=c*|x-y|):Inv π (fun n x=>φ (f n x)):=by
 apply Sq (DN _ _) _ (NR.sZ (r:=c) h);intro n;unfold diff;rw[mx];exact EE fun _ _=>hφ _ _
lemma Inv.abs:Inv π (fun n x=>|f n x|):=h.lipschitz (c:=1) _ (by grind)
end
lemma Inv.add{f g}(h:Inv π f)(h':Inv π g):Inv π (fun n x=>f n x+g n x):=by
 have hh:=Filter.Tendsto.add h h'
 rw[add_zero] at hh;apply Sq (DN _ _) _ hh;intro n;unfold diff;rw[←ED];apply EE;intro x _;unfold act;grind
end
abbrev Ro(Ω:N->Type*):=∀n,Ω n
section
variable{Ω:N->Type*}[∀n,fT (Ω n)]
def sample(r:Ro Ω)(f:Vl Ω):N->R:=fun n=>f n (r n)
def Hr(r:Ro Ω)(f:Vl Ω):R:=limit (sample r f)
def move(π:PE Ω)(r:Ro Ω):Ro Ω:=fun n=>π n (r n)
def TY(P:Ro Ω->Prop):Prop:=∀ε:R,0<ε->∃A:Mask Ω,(∀ᶠ n in U,Fq (A n)<=ε)∧∀r:Ro Ω,(∀ᶠ n in U,¬A n (r n))->P r
def dY(j:N):R:=(1/(2:R))^j
lemma dP(j):0<dY j:=by unfold dY;positivity
lemma dZ:Lf dY aT (𝓝 0):=tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) (by norm_num)
variable{P Q:Ro Ω->Prop}
lemma TY.of_forall(h:∀r,P r):TY P:=by
 intro ε hε;refine⟨fun _ _=>False,.fa ?_,fun r _=>h r⟩;intro n
 simp[Fq,gate,Finset.expect,hε.le]
lemma TY.mono(h:TY P)(h':∀r,P r->Q r):TY Q:=by intro ε hε;let⟨A,hA,hp⟩:=h _ hε;tauto
lemma TY.and(hp:TY P)(hq:TY Q):TY (fun r=>P r∧Q r):=(Planar.regularSamples.{_,0} Ω).1.1.1 hp hq
lemma TY.move(h:TY P)(π):TY (fun r=>P (Ay.move π r)):=(Planar.regularSamples.{_,0} Ω).1.2.2.1 h π
lemma TY.nat{T:N->Ro Ω->Prop}(h:∀j,TY (T j)):TY (fun r=>∀j,T j r):=(Planar.regularSamples.{_,0} Ω).1.2.1 h
lemma TY.all{ι:Type*}[Countable ι]{T:ι->Ro Ω->Prop}
  (h:∀i,TY (T i)):TY (fun r=>∀i,T i r):=(Planar.regularSamples Ω).1.2.1 h
lemma TY.exists[∀n,Nonempty (Ω n)](h:TY P)(A:Mask Ω){δ}
  (hδ:0<δ)(hA:∀ᶠ n in U,δ<=Fq (A n)):∃r:Ro Ω,P r∧∀ᶠ n in U,A n (r n):=(Planar.regularSamples.{_,0} Ω).1.1.2 h A hδ hA
lemma TY.tail{A:N->Mask Ω}{C}(hC:0<=C)
  (h:∀j,∀ᶠ n in U,Fq (A j n)<=C*dY j):TY (fun r=>∀ᶠ j in aT,∀ᶠ n in U,¬A j n (r n)):=(Planar.regularSamples.{_,0} Ω).1.2.2.2 hC h
lemma TY.rR{A:Mask Ω}(h:Lf (fun n=>Fq (A n)) U (𝓝 0)):TY (fun r=>∀ᶠ n in U,¬A n (r n)):=by
 intro ε hε
 exact⟨A,((TO.1 h).2 _ hε).m fun _ hn=>hn.le,fun _ hr=>hr⟩
omit [∀n,fT (Ω n)] in
lemma BD.sL{f}{M}(hf:BD f M)(r:Ro Ω):Lf (sample r f) U (𝓝 (Hr r f)):=lI (.fa fun n=>hf n (r n))
omit [∀n,fT (Ω n)] in
lemma BD.HL{f}{M}(hf:BD f M)(r:Ro Ω):|Hr r f|<=M:=Lt (hf.sL r).abs (.fa fun n=>hf n _)
lemma TY.finite{f:Vl Ω}{M}(h:∀ᶠ n in U,mass f n<=M):TY (fun r=>Lf (sample r f) U (𝓝 (Hr r f))):=(Planar.regularSamples.{_,0} Ω).2.1.1 h
lemma NR.Ty{f g:Vl Ω}(h:NR f g):TY (fun r=>Lf (fun n=>f n (r n)-g n (r n)) U (𝓝 0)):=(Planar.regularSamples.{_,0} Ω).2.1.2.1 h
def Lg(F:N->Vl Ω)(g:Vl Ω)(r:Ro Ω):Prop:=∀ε:R,0<ε->∀ᶠ j in aT,∀ᶠ n in U,|F j n (r n)-g n (r n)|<ε
lemma Profile.Ty{F}{g:Vl Ω}(h:Profile F g):TY (Lg F g):=(Planar.regularSamples.{_,0} Ω).2.2.1 h
end
section
open Average
variable{Ω:N->Type*}[∀n,fT (Ω n)]
structure Pl(Ω:N->Type*) where
 x:PE Ω
 y:PE Ω
 commute:∀n,Commute (x n) (y n)
def sn(b:Bool)(i:N):ℤ:=if b then i else-(i:ℤ)
def Rg(f:ℤ×ℤ->R)(u v:Bool)(i j:N):R:=𝔼 b∈range j,𝔼 a∈range i,f (sn u a,sn v b)
def RM(f:ℤ×ℤ->R)(c:R):Prop:=∀u v:Bool,∀ε:R,0<ε->∃m:N,∀i≥m,∀j≥m,|Rg f u v i j-c|<ε
def rf(f:ℤ×ℤ->R)(k:N)(p:ℤ×ℤ):R:=Rg (fun q=>f (q+p)) true true k k
def Hm(f:ℤ×ℤ->R)(c:R):Prop:=RM f c∧∀ε:R,0<ε->∃k:N,0<k∧∃d:R,|d|<ε∧RM (fun p=>|rf f k p-c|) d
namespace Pl
variable(T:Pl Ω)
def translate(p:ℤ×ℤ):PE Ω:=fun n=>T.x n^p.1*T.y n^p.2
def field(r:Ro Ω)(f:Vl Ω)(p:ℤ×ℤ):R:=Hr (move (T.translate p) r) f
omit [∀n,fT (Ω n)] in
lemma translate_add(p q)(n):T.translate (p+q) n=T.translate p n*T.translate q n:=by
 simp[translate,Prod.fst_add,Prod.snd_add,zpow_add]
 rw[mA,←mA (T.x n^q.1),((T.commute n).zpow_zpow q.1 p.2).eq];group
omit [∀n,fT (Ω n)] in
lemma translate_zero(n):T.translate (0,0) n=1:=by trivial
end Pl
variable{f g h:Vl Ω}{M:ℝ}{T:Pl Ω}
structure Pred(T:Pl Ω)(f g:Vl Ω)(M:R):Prop where
 input:BD f M
 output:BD g M
 witness:∃h:Vl Ω,BD h M∧PJ T.x f h∧PJ T.y h g
lemma Pc[∀n,Nonempty (Ω n)](T)(hf:BD f M):∃g,Pred T f g M:=by
 let⟨g,hg⟩:=(Planar.fieldMeans Ω T.x T.y T.commute).1 hf
 exact ⟨g,hg.1,hg.2.1,hg.2.2⟩
end
variable{Ω:N->Type*}[∀n,fT (Ω n)]{π:PE Ω}{f g:Vl Ω}{T:Pl Ω}{M:ℝ}
lemma Pred.Bd[∀n,Nonempty (Ω n)](h:Pred T f g M){ε}(hε:0<ε):∀ᶠ n in U,mass g n<=mass f n+ε:=((Planar.fieldMeans Ω T.x T.y T.commute).2 (f:=f) (g:=g) (M:=M) ⟨h.input,h.output,h.witness⟩).1 hε
namespace Pred
variable[∀n,Nonempty (Ω n)]
lemma homogeneous(h:Pred T f g M):TY (fun r=>Hm (T.field r f) (Hr r g)):=((Planar.fieldMeans Ω T.x T.y T.commute).2 (f:=f) (g:=g) (M:=M) ⟨h.input,h.output,h.witness⟩).2.2.1
end Pred
variable[∀n,Nonempty (Ω n)](h:Pred T f g M)
include h
lemma Pred.psD(hf:∀n x,0<=f n x):TY (fun r=>Hm (T.field r f) (Hr r g)∧∀p:ℤ×ℤ,0<T.field r f p->0<Hr r g):=((Planar.fieldMeans Ω T.x T.y T.commute).2 (f:=f) (g:=g) (M:=M) ⟨h.input,h.output,h.witness⟩).2.2.2.2 hf
end Ay
section
open Ay
variable{F:FA}{L a δ:ℝ}
lemma Gh.ctrB(P:Gh F L a):#F.cE<=(2*(Gh.outer L a*#P.labels)+1)^2:=by
 rw[←card_box (0,0)]
 exact cI P.sI (fun _ hx=>P.IM hx) P.Ii
structure PH(L a δ:R) where
 fam:N->FA
 pH:∀n,Gh (fam n) L a
 dense:∀n,δ*(pH n).n^2<=#(fam n).cE
 nonempty:∀n,(fam n).cE.Nonempty
 positive:0<δ
 grow:Lf (fun n=>#(pH n).labels) aT aT
lemma pOA(Q:∀{F:FA},Gh F L a->Prop)(hδ:0<δ)
  (h:∀m:N,∃F:FA,∃P:Gh F L a,Q P∧m<=#F.points∧δ*(#F.points:R)^2<=#F.cE):∃S:PH L a δ,∀n,Q (S.pH n):=by
 choose F P hQ hP using fun n=>h (n+1);have hc (n:N):(n:R)+1<=#(F n).points:=by exact_mod_cast(hP n).1
 have hd (n):=(hP n).2
 have ht:Lf (fun n=>(#(F n).points:R)) aT aT:=by apply TA aT _ NL;exact .fa (by grind)
 refine⟨⟨F,P,?_,?_,hδ,?_⟩,hQ⟩
 ·intro n
  exact Ln (by unfold Gh.n;gcongr;exact(P n).subset) (hd n)
 ·intro n
  have hp:(0:R)<#(F n).points:=by grind
  have hpos:=lO (by positivity) (hd n)
  exact card_pos.1 (by exact_mod_cast hpos)
 ·apply tendsto_atTop.2
  intro m;let B:=(2*(Gh.outer L a*m)+1)^2
  have hlarge:=((tendsto_pow_atTop (by decide:2≠0)).cp ht).const_mul_atTop hδ
  filter_upwards[hlarge.ev (eg (B:R))] with n hn;by_contra! hlt
  have hub:#(F n).cE<=B:=(P n).ctrB.t (by unfold B;gcongr);exact(hn.te (hd n)).neG (by exact_mod_cast hub)
namespace PH
variable(S:PH L a δ)
abbrev Fg(n:N):=Flag (S.fam n)
abbrev Si(n:N):=↥(S.fam n).cE
instance sitesNe(n:N):Nonempty (S.Si n):=(S.nonempty n).to_subtype
instance flgsNe(n:N):Nonempty (S.Fg n):=⟨(Classical.arbitrary (S.Si n),0)⟩
def shift:PE S.Fg:=fun n=>(S.pH n).SF
def first:Vl S.Fg:=fun n f=>((S.pH n).fR f).1
def second:Vl S.Fg:=fun n f=>((S.pH n).fR f).2
def SP:Vl S.Fg:=fun n f=>(S.pH n).SP (label f) ((S.pH n).aX f)
def length:Vl S.Fg:=fun n f=>(S.pH n).NK f
def bg(L δ:R):=4*(DF L+8*L+4)/δ
lemma size_one(n):1<=(S.pH n).n:=by let⟨x,hx⟩:=S.nonempty n;exact(S.pH n).NO hx
lemma size_pos(n):0<(S.pH n).n:=zero_lt_one.te (S.size_one n)
lemma sizes:Lf (fun n=>(S.pH n).n) U aT:=(NL.cp S.grow).mono_left UL
lemma flD(n):δ*(S.pH n).n^2<=Fintype.card (S.Fg n):=by
 apply(S.dense n).t
 change(#(S.fam n).cE:R)<=(Fintype.card (Flag (S.fam n)):R);rw[dg];grind
lemma flP(n):(0:R)<Fintype.card (S.Fg n):=by positivity
lemma oT(n):mean S.length n<=bg L δ:=by
 have hL:=(S.pH n).LP;have hδ:=S.positive
 have hd:0<=DF L:=by unfold DF;positivity
 rw[mean,ee,card_univ,bg,dD (S.flP n) hδ]
 apply(mulR (S.pH n).sLC hδ.le).t
 exact Ln (lq (by ring)) (mulL (S.flD n)
  (by grind))
lemma fsB(n):mass (increment S.shift S.first) n<=bg L δ:=by
 apply Ln _ (S.oT n)
 exact EE fun f _=>gF ((S.pH n).fR f)
  ((S.pH n).fR ((S.pH n).SF f))
lemma snB(n):mass (increment S.shift S.second) n<=bg L δ:=by
 apply Ln _ (S.oT n)
 exact EE fun f _=>gS ((S.pH n).fR f)
  ((S.pH n).fR ((S.pH n).SF f))
lemma sB:BD S.SP L:=fun n f=>(S.pH n).sB _ ((S.pH n).fl f) _ ((S.pH n).fB f)
end PH
end
namespace Ay
abbrev Th(Ω:N->Type*):=fun n=>Ω n×F4
section
variable{α:Type*}
def complete(A:α×F4->Prop)(x:α×F4):Prop:=∀i,A (x.1,i)
end
variable{Ω:N->Type*}[∀n,fT (Ω n)][∀n,Nonempty (Ω n)]
def el(A:Mask (Th Ω)):Mask (Th Ω):=fun n=>complete (A n)
variable{π:PE (Th Ω)}{W p:Vl (Th Ω)}{A R:Mask (Th Ω)}{b K:ℝ}
structure Ri(π:PE (Th Ω))(W:Vl (Th Ω))(b:ℝ) where
 mask:Mask (Th Ω)
 p:Vl (Th Ω)
 st:Stable π mask
 bD:BD p 1
 nonnegative:∀n x,0<=p n x
 Pj:PJ π (gh (el mask)) p
 dense:1/2<=limit (mean (gh (el mask)))
 lower:∀n x,mask n x->b*W n x<=p n x
lemma prune(hi:Inv π W)(hW:∀n x,1<=W n x)
  (hK:∀n,mean W n<=K)(hb:0<b)(hbK:12*b*K<=1/2):Nonempty (Ri π W b):=by
 obtain⟨A,p,hs,hb,hn,hp,hd,hl⟩:=Planar.regularFlags Ω hi hW hK hb hbK
 exact ⟨⟨A,p,hs,hb,hn,hp,hd,hl⟩⟩
namespace Ri
variable(R:Ri π W b)
abbrev constant:=R.Pj.invariant (lh _)
end Ri
end Ay
namespace PH
open Ay
variable{L a δ:ℝ}(S:PH L a δ)
def threshold(L δ:R):R:=1/(24*(1+2*bg L δ))
def weight{Ω:N->Type*}(w z:Vl Ω):Vl Ω:=fun n x=>1+|w n x|+|z n x|
structure Data where
 w:Vl S.Fg
 z:Vl S.Fg
 sX:Spd S.shift (increment S.shift S.first) w
 spdY:Spd S.shift (increment S.shift S.second) z
 meanX:∀n,mass w n<=bg L δ
 meanY:∀n,mass z n<=bg L δ
 keep:Ri (Ω:=S.Si) S.shift (weight w z) (threshold L δ)
include S in
lemma buN:0<=bg L δ:=(aN (increment S.shift S.first) 0).t (S.fsB 0)
include S in
lemma th:0<threshold L δ:=by have h:=S.buN;unfold threshold;positivity
lemma dtx:Nonempty S.Data:=by
 let⟨w,hw,hw'⟩:=spE S.shift S.fsB;let⟨z,hz,hz'⟩:=spE S.shift S.snB
 have hi:=(((show Inv S.shift (fun _ _=>1) from NR.refl (fun _ _=>1))).add hw.constant.abs).add hz.constant.abs
 have hW (n x):1<=weight w z n x:=(AR (An _)).t (AR (An _))
 have hm (n):mean (weight w z) n<=1+2*bg L δ:=by
  unfold mean weight;rw[ED,ED,eK];have h1:=hw' n
  have h2:=hz' n;unfold mass at h1 h2;linarith
 have hb:12*threshold L δ*(1+2*bg L δ)<=1/2:=by have h:=S.buN;unfold threshold;grind
 let⟨R⟩:=prune (Ω:=S.Si) hi hW hm S.th hb;exact⟨⟨w,z,hw,hz,hw',hz',R⟩⟩
namespace Data
variable{S}(D:S.Data)
def se(n:N)(x:S.Si n):Prop:=∀i,D.keep.mask n (x,i)
def mr:Vl S.Fg:=gh (el D.keep.mask)
lemma cw:Profile (Sh S.shift D.mr) D.keep.p:=((Planar.finiteProjection S.Fg).2.2.2.2.2.1 D.keep.Pj (lh _) D.keep.bD).1
lemma cnB:Profile (fun j=>act (inv S.shift) (Sh (inv S.shift) D.mr j)) D.keep.p:=((Planar.finiteProjection S.Fg).2.2.2.2.2.1 D.keep.Pj (lh _) D.keep.bD).2
end Data
end PH
open Ay
abbrev Tr(d:N):=ZMod (2*d+1)×ZMod (2*d+1)
def tl(d:N)(p:Index):Tr d:=(p.1,p.2)
lemma iD(d)(p q):tl d (p+q)=tl d p+tl d q:=by simp[tl,Prod.mk_add_mk]
lemma tJ(d):Set.InjOn (tl d) ↑(box (0,0) d):=by
 intro p hp q hq he;have hp':=mem_box.1 hp
 have hq':=mem_box.1 hq
 have e1:=Int.eq_zero_of_dvd_of_natAbs_lt_natAbs ((ZMod.intCast_eq_intCast_iff_dvd_sub p.1 q.1 (2*d+1)).1 (cA Prod.fst he)) (by omega)
 have e2:=Int.eq_zero_of_dvd_of_natAbs_lt_natAbs ((ZMod.intCast_eq_intCast_iff_dvd_sub p.2 q.2 (2*d+1)).1 (cA Prod.snd he)) (by omega)
 grind
def Ou(d:N->N):Pl (fun n=>Tr (d n)) where
 x _:=Equiv.addRight (1,0);y _:=Equiv.addRight (0,1)
 commute n:=by apply Equiv.ext;intro x;change x+(0,1)+(1,0)=x+(1,0)+(0,1);exact add_right_comm _ _ _
lemma oU(d:N->N)(p:Index)(n:N)(x):(Ou d).translate p n x=x+tl (d n) p:=by
 rw[Pl.translate,Equiv.Perm.mul_apply];change(Equiv.addRight (1,0)^p.1) ((Equiv.addRight (0,1)^p.2) x)=_
 rw[TP,TP];ext<;>simp[tl,zsmul_eq_mul]
namespace PH
variable{L a δ:ℝ}(S:PH L a δ)
def radius(n:N):N:=(Gh.outer L a+1)*#(S.pH n).labels
abbrev CS(n:N):=Tr (S.radius n)
def pl:Pl S.CS:=Ou S.radius
def key(n:N)(s:S.Si n):S.CS n:=tl (S.radius n) ((S.pH n).sI s)
def read(n:N):S.CS n->S.Si n:=Function.invFun (S.key n)
def oc(n:N)(x:S.CS n):Prop:=S.key n (S.read n x)=x
lemma kI(n):Ij (S.key n):=by
 intro x y he
 have hb:Gh.outer L a*#(S.pH n).labels<=S.radius n:=by unfold radius;gcongr;omega
 apply Subtype.ext
 exact(S.pH n).Ii x.2 y.2
  (tJ _ (bm hb ((S.pH n).IM x.2))
   (bm hb ((S.pH n).IM y.2)) he)
lemma RK(n)(s):S.read n (S.key n s)=s:=Function.leftInverse_invFun (S.kI n) s
lemma ocK(n)(s):S.oc n (S.key n s):=cA _ (S.RK n s)
lemma trK(p:Index):∀ᶠ n in U,∀s t:S.Si n,S.pl.translate p n (S.key n s)=S.key n t↔(S.pH n).sI s+p=(S.pH n).sI t:=by
 filter_upwards[(S.grow.mono_left UL).ev (EG (p.1.natAbs+p.2.natAbs))] with n hn;intro s t
 rw[pl,oU,key,key,←iD];refine⟨?_,cA _⟩;apply tJ (S.radius n)
 ·have hs:=mem_box.1 ((S.pH n).IM s.2)
  rw[mem_coe,mem_box,radius,AM,om];simp;omega
 ·have ht:=mem_box.1 ((S.pH n).IM t.2)
  rw[mem_coe,mem_box,radius,AM,om];omega
def lift(f:Vl S.Si):Vl S.CS:=fun n x=>if S.oc n x then f n (S.read n x) else 0
def Lk(A:Mask S.Si):Mask S.CS:=fun n x=>S.oc n x∧A n (S.read n x)
def fraction(n:N):R:=(Fintype.card (S.Si n):R)/Fintype.card (S.CS n)
lemma frcN(n):0<=S.fraction n:=by unfold fraction;positivity
lemma fra(n):S.fraction n<=1:=by
 apply(Di (by positivity:0<(Fintype.card (S.CS n):R))).2;rw[om]
 exact_mod_cast Fintype.card_le_of_injective (S.key n) (S.kI n)
def fF(L a δ:R):R:=δ/(2*(Gh.outer L a+(1:R))+1)^2
lemma frG(n):fF L a δ<=S.fraction n:=by
 have hn:=S.size_one n
 rw[fF,fraction,dD (by positivity) (by positivity)];rw[(cD _),car]
 have hh:(2*(S.radius n:R)+1)<=(2*(Gh.outer L a+(1:R))+1)*(S.pH n).n:=by
  unfold radius Gh.n;push_cast
  unfold Gh.n at hn;linarith
 push_cast;apply(mulL (Pw (by positivity) hh 2) S.positive.le).t;rw[mw]
 exact Ln (lq (by ring))
  (mulR (S.dense n) (sN _))
lemma liK(f)(n)(s):S.lift f n (S.key n s)=f n s:=by rw[lift,ip (S.ocK n s),S.RK]
lemma sumLift(f)(n):∑x,S.lift f n x=∑s,f n s:=by
 have he:(∑x∈univ.image (S.key n),S.lift f n x)=∑x,S.lift f n x:=by
  apply sum_subset (subset_univ _)
  intro x _ hx;have hh:¬S.oc n x:=fun h=>hx (mG.2 ⟨S.read n x,mem_univ _,h⟩);rw[lift,iG hh]
 rw[←he,sum_image (S.kI n).injOn];simp[S.liK]
lemma mea(f)(n):mean (S.lift f) n=S.fraction n*mean f n:=by
 rw[mean,mean,Fintype.expect_eq_sum_div_card,Fintype.expect_eq_sum_div_card,S.sumLift,fraction]
 have h:(0:R)<Fintype.card (S.Si n):=by positivity
 field_simp
lemma fk(A)(n):Fq (S.Lk A n)=S.fraction n*Fq (A n):=by
 change mean (gh (S.Lk A)) n=S.fraction n*mean (gh A) n
 rw[(show gh (S.Lk A)=S.lift (gh A) from by funext n x;by_cases h:S.oc n x<;>simp[gh,Lk,lift,h,gate]),mea]
lemma rX(n)(g:S.Si n->R):(𝔼 f:S.Fg n,g f.1)=𝔼 s,g s:=by
 rw[Fintype.expect_eq_sum_div_card,Fintype.expect_eq_sum_div_card,Sy,rd,cf]
 simp only[sK,card_univ,cf,nE,←Mu];push_cast;ring
lemma rlL(n)(i){f:S.Fg n->R}(hf:∀x,0<=f x):(𝔼 s:S.Si n,f (s,i))<=4*𝔼 x,f x:=by
 rw[←S.rX,←rU f]
 exact EE fun x _=>oS (f:=fun j=>f (x.1,j)) (fun _ _=>hf _) (mem_univ i)
def oF(i:F4)(r:Ro S.CS):Ro S.Fg:=fun n=>(S.read n (r n),i)
def aV(r:Ro S.CS):Prop:=∀ᶠ n in U,S.oc n (r n)
def atIdx(r:Ro S.CS)(p:Index):Ro S.CS:=move (S.pl.translate p) r
lemma Te{P}(h:TY P):TY (fun r=>∀p:Index,P (S.atIdx r p)):=TY.all fun p=>h.move (S.pl.translate p)
lemma tE{P}(h:TY P):TY (fun r=>∀p:Index,S.aV (S.atIdx r p)->
   ∀i,P (S.oF i (S.atIdx r p))):=by
 apply S.Te (P:=fun r=>S.aV r->∀i,P (S.oF i r))
 apply(TY.all fun i=>(show TY (fun r:Ro S.CS=>S.aV r->P (S.oF i r)) from by
  intro ε hε
  let⟨A,hA,hp⟩:=h (ε/4) (by positivity);let B:=fun n s=>A n (s,i);refine⟨S.Lk B,?_,?_⟩
  ·filter_upwards[hA] with n hn
   rw[S.fk];apply(mO (fN _) (S.fra n)).t;apply(S.rlL n i (f:=fun x=>gate (A n x)) (fun _=>gA _)).t
   change 4*Fq (A n)<=ε;linarith
  ·intro r hr hr'
   apply hp;filter_upwards[hr,hr'] with n hn hn';tauto)).mono
 tauto
namespace Data
variable{S}(D:S.Data)
def mC:Mask S.CS:=S.Lk D.se
lemma mkM(n):Fq (D.mC n)=S.fraction n*mean D.mr n:=by
 rw[mC,S.fk,mean]
 exact cA (S.fraction n*·) (S.rX n (fun s=>gate (D.se n s))).s
lemma many:∀ᶠ n in U,fF L a δ/4<=Fq (D.mC n):=by
 filter_upwards[(((TO.1 (lh (el D.keep.mask)).Lm).1 (1/4)
   (lO (by norm_num) D.keep.dense)).m fun _ hn=>hn.le)] with n hn
 rw[D.mkM,div_eq_mul_one_div];exact MM (S.frG n) hn (by norm_num) (S.frcN n)
lemma root{P}(h:TY P):∃r:Ro S.CS,P r∧S.aV r∧∀ᶠ n in U,D.se n (S.read n (r n)):=by
 let⟨r,hr,h'⟩:=h.exists D.mC (Dv (by have hd:=S.positive;unfold fF;positivity) (by norm_num)) D.many
 exact⟨r,hr,h'.m fun _ hn=>hn.1,h'.m fun _ hn=>hn.2⟩
end Data
end PH
section
variable{L a δ:ℝ}{St LB:Type*}
def my(o:R×R)(s:R)(x:R×R):R×R:=((x.1-o.1)/s,(x.2-o.2)/s)
structure Bl(S:PH L a δ)(ra:St->F4->LB)
  (X:St->R×R)(m:LB->R) where
 scale:N->R
 positive:∀n,0<scale n
 shrink:Lf scale U (𝓝 0)
 origin:N->R×R
 Hz:∀n,|(origin n).1|<=1
 vert:∀n,|(origin n).2|<=L
 z:St->N->E2
 i:LB->N->E2
 site:∀s,∀ᶠ n in U,z s n∈(S.fam n).cE
 label:∀l,∀ᶠ n in U,i l n∈(S.pH n).labels
 sepSite:∀s t,s≠t->∀ᶠ n in U,z s n≠z t n
 sepLabel:∀l k,l≠k->∀ᶠ n in U,i l n≠i k n
 tH:∀s r,∀ᶠ n in U,port (S.fam n) r (z s n)=i (ra s r) n
 loc:∀s,Lf (fun n=>my (origin n) (scale n) ((S.pH n).loc (z s n))) U (𝓝 (X s))
 SP:∀s r,Lf (fun n=>(S.pH n).SP (i (ra s r) n)
  ((S.pH n).loc (z s n)).1) U (𝓝 (m (ra s r)))
namespace Bl
variable{S:PH L a δ}{ra:St->F4->LB}{X:St->ℝ×ℝ}{m:LB->ℝ}
section
variable(B:Bl S ra X m)
include B
lemma LX(s):Lf (fun n=>(((S.pH n).loc (B.z s n)).1-(B.origin n).1)/B.scale n)
   U (𝓝 (X s).1):=(B.loc s).fst_nhds
lemma lY(s):Lf (fun n=>(((S.pH n).loc (B.z s n)).2-(B.origin n).2)/B.scale n)
   U (𝓝 (X s).2):=(B.loc s).snd_nhds
lemma Tv(s t){r q}(hr:r≠q):a<=|m (ra s r)-m (ra t q)|:=by
 apply gf ((B.SP s r).sub (B.SP t q)).abs
 filter_upwards[B.site s,B.site t,B.tH s r,B.tH t q] with n hs ht hs' ht';rw[←hs',←ht']
 exact(S.pH n).Tv _ hs _ ht _ _ hr
lemma Ic{s t}{r q}
  (h:ra s r=ra t q):(X t).2-(X s).2=m (ra s r)*((X t).1-(X s).1):=by
 let U1:=fun s n=>((S.pH n).loc (B.z s n)).1;let U2:=fun s n=>((S.pH n).loc (B.z s n)).2
 let a:=fun n=>(S.pH n).SP (B.i (ra s r) n) (U1 s n);let dx:=fun n=>(U1 t n-U1 s n)/B.scale n
 let dy:=fun n=>(U2 t n-U2 s n)/B.scale n
 have hx:Lf dx U (𝓝 ((X t).1-(X s).1)):=by simpa[←SD,uu] using(B.LX t).sub (B.LX s)
 have hy:Lf dy U (𝓝 ((X t).2-(X s).2)):=by simpa[←SD,uu] using(B.lY t).sub (B.lY s)
 have ha:Lf a U (𝓝 (m (ra s r))):=B.SP _ _;have hb:=(B.shrink.cm L).mul (hx.pow 2)
 rw[mul_zero,zero_mul] at hb;apply sub_eq_zero.1;apply abs_eq_zero.1;apply ly _ (An _)
 apply lL (hy.sub (ha.mul hx)).abs hb
 filter_upwards[B.site s,B.site t,B.tH s r,B.tH t q,B.label (ra s r)]
  with n hs ht hs' ht' hl
 have ht'':(S.pH n).graph (B.i (ra s r) n) (U1 t n)=U2 t n:=by rw[h,←ht'];exact((S.pH n).tH _ ht q).2
 have hs'':(S.pH n).graph (B.i (ra s r) n) (U1 s n)=U2 s n:=by rw[←hs'];exact((S.pH n).tH _ hs r).2
 have he:=(S.pH n).taylor _ hl (U1 s n) (U1 t n)
  ((S.pH n).Hz _ hs) ((S.pH n).Hz _ ht)
 rw[ht'',hs''] at he;have hn:=B.positive n;unfold dy dx a;rw[←Md,←SD,av,ao hn]
 exact(dd he hn.le).t (lq (by field_simp))
end
def restrict(B:Bl S ra X m){Site' Label':Type*}
  (u:Site' ↪ St)(v:Label' ↪ LB)(atRole':Site'->F4->Label')
  (huv:∀s r,ra (u s) r=v (atRole' s r)):Bl S atRole' (X∘u) (m∘v) where
 scale:=B.scale;positive:=B.positive;shrink:=B.shrink;origin:=B.origin;Hz:=B.Hz;vert:=B.vert;z:=B.z∘u
 i:=B.i∘v;site s:=B.site (u s);label l:=B.label (v l);sepSite _ _ h:=B.sepSite _ _ (u.injective.ne h)
 sepLabel _ _ h:=B.sepLabel _ _ (v.injective.ne h);tH s r:=by simpa only[ca,huv] using B.tH (u s) r
 loc s:=B.loc (u s);SP s r:=by simpa only[ca,huv] using B.SP (u s) r
end Bl
end
lemma lmG{p q}{a b}
  (hp:Lf p U (𝓝 a))(hq:Lf q U (𝓝 b)):Lf (fun n=>Ga (p n) (q n)) U (𝓝 (Ga a b)):=(hq.fst_nhds.sub hp.fst_nhds).abs.add (hq.snd_nhds.sub hp.snd_nhds).abs
lemma gSR(p q z):Ga (p-z) (q-z)=Ga p q:=by simp[Ga,Prod.fst_sub,Prod.snd_sub,uu]
lemma ltd(h)(p q):La h (p+q)=La h p+La h q:=by simp[La,MD]
section
variable{L a δ:ℝ}{S:PH L a δ}
structure RD(S:PH L a δ) where
 root:Ro S.CS
 oc:S.aV root
namespace RD
variable(B:RD S)
abbrev Nd:={p:Index//S.aV (S.atIdx B.root p)}
abbrev Inc:=B.Nd×F4
def center:B.Nd:=by
 refine⟨(0,0),?_⟩
 have he:S.atIdx B.root (0,0)=B.root:=by funext n;rw[PH.atIdx,move,S.pl.translate_zero,Equiv.Perm.one_apply]
 rw[he];exact B.oc
instance nodeNe:Nonempty B.Nd:=⟨B.center⟩
def site(p:B.Nd):Ro S.Si:=fun n=>S.read n (S.atIdx B.root p n)
def flag(i:B.Inc):Ro S.Fg:=fun n=>(B.site i.1 n,i.2)
def z(p:B.Nd)(n:N):E2:=B.site p n
def raw(p:B.Nd)(n:N):=(S.pH n).loc (B.z p n)
def rank(p:B.Nd)(n:N):=(S.pH n).rank (B.raw p n)
def base(n:N):=(S.pH n).sI (S.read n (B.root n))
def MH(L a:R):=sep L a/2
def lK(p:B.Nd)(n:N):=B.rank p n-La (MH L a) (B.base n)
def u(p:B.Nd):R×R:=limit (B.lK p)
lemma mP(S:PH L a δ):0< MH L a:=Hp (S.pH 0).pP
lemma zM(p)(n):B.z p n∈(S.fam n).cE:=(B.site p n).2
lemma record(p):∀ᶠ n in U,B.base n+p.1=(S.pH n).sI (B.z p n):=by
 filter_upwards[B.oc,p.2,S.trK p] with n hn hn' ht;apply(ht _ _).1
 rw[show S.key n (S.read n (B.root n))=B.root n from hn];exact hn'.s
lemma distinct{p q}(h:p≠q):∀ᶠ n in U,B.z p n≠B.z q n:=by
 filter_upwards[B.record p,B.record q] with n hp hq
 grind
lemma OD(p:B.Nd):∀ᶠ n in U,Ga (La (MH L a) p) (B.lK p n)<2*MH L a:=by
 filter_upwards[B.record p] with n hn
 have h:=eE (mP S) (B.rank p n);change Ga (La (MH L a) ((S.pH n).sI (B.z p n))) (B.rank p n)<_ at h
 rw[←hn,ltd,Ad] at h;rw[←gSR _ _ (La (MH L a) (B.base n)),au] at h;exact h
lemma Rk(p):Lf (B.lK p) U (𝓝 (B.u p)):=by
 let c:=La (MH L a) p;let K:=2*MH L a
 apply Lc (isCompact_Icc (a:=(c.1-K,c.2-K)) (b:=(c.1+K,c.2+K)));filter_upwards[B.OD p] with n hn
 change Ga c (B.lK p n)<K at hn;have h1:=abs_le.1 ((gF _ _).t hn.le);have h2:=abs_le.1 ((gS _ _).t hn.le)
 exact⟨⟨by grind,by grind⟩,⟨by grind,by grind⟩⟩
lemma uC(p:B.Nd):Ga (La (MH L a) p) (B.u p)<=2*MH L a:=Lt (lmG Tc (B.Rk p))
  ((B.OD p).m fun _ hn=>hn.le)
lemma Ds(p q):Lf (fun n=>B.rank q n-B.rank p n) U (𝓝 (B.u q-B.u p)):=by simpa[lK,uu] using(B.Rk q).sub (B.Rk p)
abbrev distance(p q):=by simpa[lK,gSR] using lmG (B.Rk p) (B.Rk q)
lemma raC(p q):Lf (fun n=>Ga (B.raw p n) (B.raw q n)) U (𝓝 0):=by
 apply Sq (fun _=>gN _ _) _
  (((B.distance p q).cm 2).div_atTop S.sizes)
 intro n;rw[Li (S.size_pos n),Mc]
 exact(S.pH n).inL _ _ ((S.pH n).Hz _ (B.zM p n))
  ((S.pH n).Hz _ (B.zM q n))
lemma FU{i j}(h:∀ᶠ n in U,B.flag i n=B.flag j n):i=j:=by
 refine Prod.ext ((by
  by_contra hp
  let⟨n,hn,hn'⟩:=((h.m fun _ hn=>cA Prod.fst hn).and (B.distinct hp)).exists
  exact hn' (cA Subtype.val hn))) ?_
 let⟨n,hn⟩:=h.exists;exact cA (fun f:S.Fg n=>f.2) hn
lemma caF(p)(f:Ro S.Fg){K:R}
  (h:∀ᶠ n in U,Ga (B.rank p n) ((S.pH n).fR (f n))<=K):∃j:B.Inc,∀ᶠ n in U,B.flag j n=f n:=by
 let⟨q,hq⟩:=(show ∃q:B.Nd,∀ᶠ n in U,B.site q n=(fun n => (f n).1) n from by
  let s:=fun n => (f n).1
  let d:=fun n=>(S.pH n).sI (s n)-(S.pH n).sI (B.z p n);let t:=MH L a;have ht:=mP S
  have hd:∀ᶠ n in U,d n∈box (0,0) ⌈(K+4*t)/t⌉₊:=by
   filter_upwards[h] with n hn;let P:=S.pH n
   let x:=B.rank p n;let y:=P.rank (P.loc (s n));let i:=P.sI (B.z p n);let j:=P.sI (s n)
   have hx:Ga (La t i) x<2*t:=eE ht x;have hy:Ga (La t j) y<2*t:=eE ht y
   have he:Ga (La t i) (La t j)<=K+4*t:=by
    rw[GC] at hy;change Ga x y<=K at hn
    linarith only[hx,hy,hn,ga (La t i) x (La t j),ga x y (La t j)]
   have hb:=mem_box.1 (BO ht he);change j-i∈_;rw[mem_box];simp only[Prod.fst_sub,Prod.snd_sub];grind
  obtain⟨q,hq⟩:=sT d hd
  have he:∀ᶠ n in U,S.key n (s n)=S.atIdx B.root (p.1+q) n:=by
   filter_upwards[hq,B.record p,B.oc] with n hn hp ho
   have he:(S.pH n).sI (s n)=B.base n+(p.1+q):=by grind
   rw[PH.key,he,iD,PH.atIdx,move,PH.pl,oU];tauto
  have ha:S.aV (S.atIdx B.root (p.1+q)):=by filter_upwards[he] with n hn;rw[←hn];exact S.ocK _ _
  refine⟨⟨p.1+q,ha⟩,?_⟩;filter_upwards[he] with n hn;change S.read n (S.atIdx B.root (p.1+q) n)=s n
  rw[←hn,S.RK])
 let⟨i,hi⟩:=sT (fun n=>(f n).2) (.fa fun _=>mem_univ _)
 exact⟨(q,i),(hq.and hi).m fun _ hn=>Prod.ext hn.1 hn.2.s⟩
end RD
end
namespace RD
variable{L a δ:ℝ}{S:PH L a δ}(B:RD S)
def lA(i:B.Inc)(n:N):=label (B.flag i n)
def aE(i j:B.Inc):Prop:=∀ᶠ n in U,B.lA i n=B.lA j n
def bS:Setoid B.Inc where
 r:=B.aE
 iseqv:=⟨fun _=>.fa fun _=>rfl,fun h=>h.m fun _ hn=>hn.s,fun h h'=>(h.and h').m fun _ hn=>hn.1.t hn.2⟩
abbrev Ca:=Quotient B.bS
def carrier(i:B.Inc):B.Ca:=Quotient.mk B.bS i
def ra(s:B.Nd)(r:F4):B.Ca:=B.carrier (s,r)
def rep(l:B.Ca):B.Inc:=l.out
def role(l:B.Ca):=(B.rep l).2
def Lq(l:B.Ca):=B.lA (B.rep l)
def SP(l:B.Ca):R:=Hr (B.flag (B.rep l)) S.SP
lemma cR(l):B.carrier (B.rep l)=l:=Quotient.out_eq _
lemma si{i j}:B.aE i j↔B.carrier i=B.carrier j:=(@Quotient.eq _ B.bS i j).symm
lemma Lz(i):∀ᶠ n in U,B.lA i n=B.Lq (B.carrier i) n:=B.si.2 (B.cR _).s
lemma lb{l k}(h:l≠k):∀ᶠ n in U,B.Lq l n≠B.Lq k n:=by
 apply Ultrafilter.eventually_not.2;intro he
 exact h ((B.cR l).s.t ((B.si.1 he).t (B.cR k)))
lemma BM(l)(n):B.Lq l n∈(S.pH n).labels:=(S.pH n).fl _
lemma slL(i):Lf (sample (B.flag i) S.SP) U (𝓝 (B.SP (B.carrier i))):=by
 let j:=B.rep (B.carrier i)
 have hlim:Lf (fun n=>|S.SP n (B.flag i n)-S.SP n (B.flag j n)|)
   U (𝓝 0):=by
  have hh:=(B.raC j.1 i.1).cm L;rw[mul_zero] at hh;apply Sz (by simp) _ hh
  filter_upwards[(B.Lz i)] with n hn;let P:=S.pH n;change B.lA i n=B.lA j n at hn
  change|P.SP (B.lA i n) _-P.SP (B.lA j n) _|<=_;rw[hn]
  apply(P.slope_lip _ (P.fl (B.flag j n)) _ _
   (P.fB (B.flag j n)) (P.fB (B.flag i n))).t
  exact mulL (gF (B.raw j.1 n) (B.raw i.1 n)) P.LP.le
 change Lf _ _ (𝓝 (Hr (B.flag j) S.SP))
 rw[←(sub_eq_zero.1 (abs_eq_zero.1 (lU
  ((S.sB.sL (B.flag i)).sub (S.sB.sL (B.flag j))).abs hlim)))]
 exact S.sB.sL (B.flag i)
lemma sB(l):|B.SP l|<=L:=S.sB.HL _
lemma cross{i j}(h:i.2≠j.2):a<=|B.SP (B.carrier i)-B.SP (B.carrier j)|:=by
 apply gf ((B.slL i).sub (B.slL j)).abs;exact .fa fun n=>(S.pH n).Tv _ (B.zM _ n) _ (B.zM _ n) _ _ h
lemma SR{i j}(h:B.carrier i=B.carrier j):i.2=j.2:=by
 by_contra he;have hs:=B.cross he;rw[h,bf,aZ] at hs
 exact(S.pH 0).pos.neG hs
lemma rA(p)(r):B.role (B.ra p r)=r:=B.SR (B.cR _)
lemma rln(p):Ij (B.ra p):=fun r s h=>B.SR (i:=(p,r)) (j:=(p,s)) h
lemma laS(p)(r):Lf (fun n=>(S.pH n).SP (B.Lq (B.ra p r) n) (B.raw p n).1)
   U (𝓝 (B.SP (B.ra p r))):=by
 apply(B.slL (p,r)).congr';filter_upwards[B.Lz (p,r)] with n hn
 exact cA (fun l=>(S.pH n).SP l (B.raw p n).1) hn
def inc(l:B.Ca)(p:B.Nd):Prop:=∃i:F4,B.ra p i=l
lemma iA(p)(i):B.inc (B.ra p i) p:=⟨i,rfl⟩
lemma Np(l):B.inc l (B.rep l).1:=⟨(B.rep l).2,B.cR l⟩
lemma ir{l}{p}(h:B.inc l p):B.ra p (B.role l)=l:=by obtain⟨i,rfl⟩:=h;rw[B.rA]
lemma iI{l}{p}(h:B.inc l p):∀ᶠ n in U,(S.pH n).graph (B.Lq l n) (B.raw p n).1=(B.raw p n).2:=by
 obtain⟨i,rfl⟩:=h;filter_upwards[B.Lz (p,i)] with n hn;change B.lA (p,i) n=B.Lq (B.ra p i) n at hn;rw[←hn]
 exact((S.pH n).tH _ (B.zM p n) i).2
lemma Ia{l k}(hne:l≠k)(T:FS B.Nd)
  (hT:∀p∈T,B.inc l p∧B.inc k p):#T<=2:=by
 have h:=by exact(ef T.finite_toSet).2 fun p hp=>(B.iI (hT p hp).1).and (B.iI (hT p hp).2)
 let⟨n,hn,hd,he⟩:=(h.and ((B.lb hne).and ((show ∀ᶠ n in U,Set.InjOn (fun p=>B.z p n) ↑T from by
  have he:∀ᶠ n in U,∀p∈(T:Set B.Nd),∀q∈(T:Set B.Nd),p≠q->B.z p n≠B.z q n:=by
   refine(ef T.finite_toSet).2 fun p _=>(ef T.finite_toSet).2 fun q _=>?_;by_cases h:p=q
   ·aesop
   ·exact(B.distinct h).m fun _ hn _=>hn
  exact he.m fun _ hn p hp q hq h=>(by grind))))).exists
 let x:=fun p=>(B.raw p n).1
 have hx:Set.InjOn x ↑T:=by
  intro p hp q hq h';have hh:=(hn p hp).1;change(B.raw p n).1=(B.raw q n).1 at h'
  rw[h',(hn q hq).1] at hh;exact he hp hq ((S.pH n).inj (B.zM p n) (B.zM q n) (Prod.ext h' hh.s))
 rw[←card_image_of_injOn hx];apply(S.pH n).pair _ (B.BM l n) _ (B.BM k n) hd;intro y hy
 obtain⟨p,hp,rfl⟩:=mG.1 hy;exact⟨(S.pH n).Hz _ (B.zM p n),(by grind)⟩
end RD
section
variable{L a δ:ℝ}{S:PH L a δ}
namespace PH
variable(S)
def traversable(f:Ro S.Fg):Prop:=Lf (sample f S.length) U (𝓝 (Hr f S.length))∧Lf (sample (move (inv S.shift) f) S.length) U
  (𝓝 (Hr (move (inv S.shift) f) S.length))∧∀ᶠ n in U,f n∉(S.pH n).CI
lemma tyW:TY S.traversable:=by
 have h:=TY.finite (.fa (by
  intro n;have he:mass S.length n=mean S.length n:=ec rfl fun x _=>Ao ((gN _ _))
  exact he.le.trans (S.oT n)))
 exact h.and ((h.move (inv S.shift)).and (TY.rR (by
  have ht:=S.sizes.const_div_atTop (1/δ)
  apply Sq (fun _=>fN _) _ ht;intro n;let P:=S.pH n;have hδ:=S.positive;have hn:=S.size_pos n
  rw[Fq,ee,card_univ,show(1:R)/δ/(S.pH n).n=1/(δ*(S.pH n).n) by ring,dD (S.flP n) (by positivity)]
  have he:(∑f:S.Fg n,gate (f∈P.CI))=(#P.CI:R):=by
   calc
    _=∑f:S.Fg n,if f∈P.CI then(1:R) else 0:=by
     apply Sc rfl;intro f _;by_cases h:f∈P.CI
     ·rw[gO h,ip h]
     ·rw[Go h,iG h]
    _=_:=by simp
  rw[he];have hc:(#P.CI:R)<=P.n:=Cl.2 P.clB;have h:=mulR hc (MP hδ hn).le
  exact h.t (by linarith only[S.flD n]))))
end PH
namespace RD
variable(B:RD S)
structure RT where
 next:Equiv.Perm B.Inc
 follows:∀i,∀ᶠ n in U,B.flag (next i) n=S.shift n (B.flag i n)
 internal:∀i,∀ᶠ n in U,B.flag i n∉(S.pH n).CI
namespace RT
variable{B}(R:B.RT)
lemma fol(i)(k:N):∀ᶠ n in U,B.flag ((R.next^k) i) n=(S.shift n^k) (B.flag i n):=by induction k with
 |zero=>simp
 |succ k ih=>
  filter_upwards[ih,R.follows ((R.next^k) i)] with n hn hn'
  rw[pW,pW,Equiv.Perm.mul_apply,Equiv.Perm.mul_apply,hn',hn]
lemma fZ(i)(k:ℤ):∀ᶠ n in U,B.flag ((R.next^k) i) n=(S.shift n^k) (B.flag i n):=by
 induction k using Int.induction_on generalizing i with
 |zero=>simp
 |succ k ih=>
  filter_upwards[ih (R.next i),R.follows i] with n hn hn'
  rw[zpow_add_one,zpow_add_one,Equiv.Perm.mul_apply,Equiv.Perm.mul_apply,hn,hn']
 |pred k ih=>
  filter_upwards[ih (R.next⁻¹ i),(show ∀ᶠ n in U,B.flag (R.next⁻¹ i) n=(S.shift n)⁻¹ (B.flag i n) from by
   filter_upwards[R.follows (R.next⁻¹ i)] with n hn;simp_all)] with n hn hn'
  rw[zpow_sub_one,zpow_sub_one,Equiv.Perm.mul_apply,Equiv.Perm.mul_apply,hn,hn']
lemma cX(i):B.carrier (R.next i)=B.carrier i:=by
 apply B.si.1;filter_upwards[R.follows i] with n hn
 unfold lA;rw[hn];exact(S.pH n).ua _
lemma cZ(i)(k:ℤ):B.carrier ((R.next^k) i)=B.carrier i:=by induction k using Int.induction_on generalizing i with
 |zero=>simp
 |succ k ih=>rw[zpow_add_one,Equiv.Perm.mul_apply,ih,R.cX]
 |pred k ih=>
  have h:=R.cX (R.next⁻¹ i);rw[←Equiv.Perm.mul_apply,ic,Equiv.Perm.one_apply] at h
  rw[zpow_sub_one,Equiv.Perm.mul_apply,ih,←h]
include R in
lemma foR{i j}(he:B.carrier i=B.carrier j)
  (ho:∀ᶠ n in U,(S.pH n).ordinal (B.flag i n)<=(S.pH n).ordinal (B.flag j n)):∃k:N,(R.next^k) i=j:=by
 let d:=fun n=>(S.pH n).ordinal (B.flag j n)-(S.pH n).ordinal (B.flag i n);let c:=L+2*L*(L+1)
 have hc:0<=c:=by unfold c;have:=(S.pH 0).LP;positivity
 let K:=⌈c*(Ga (B.u i.1) (B.u j.1)+1)/sep L a⌉₊
 have hs:=B.si.2 he
 have hd:∀ᶠ n in U,d n∈Finset.Iic K:=by
  filter_upwards[hs,(TO.1 (B.distance i.1 j.1)).2 _ (lt_add_one _)] with n hn hn';apply Finset.mem_Iic.2
  apply Cl (α:=ℝ)|>.mp;apply Ln _ (lC _);rw[Li (S.pH n).pP]
  exact((S.pH n).orB (f:=B.flag i n) (g:=B.flag j n) hn).t
   (mulL hn'.le hc)
 let⟨k,hk⟩:=sT d hd;refine⟨k,B.FU ?_⟩;filter_upwards[hs,ho,hk,R.fol i k] with n hn ho' hk' hf;rw[hf,←hk']
 exact((S.pH n).wlk (f:=B.flag i n) (g:=B.flag j n) hn ho').1
lemma So{i j}(he:B.carrier i=B.carrier j):∃k:ℤ,(R.next^k) i=j:=by
 have h:∀ᶠ n in U,(S.pH n).ordinal (B.flag i n)<=(S.pH n).ordinal (B.flag j n)∨(S.pH n).ordinal (B.flag j n)<=(S.pH n).ordinal (B.flag i n):=.fa fun _=>la _ _
 rcases Ultrafilter.eventually_or.1 h with h|h
 ·let⟨k,hk⟩:=R.foR he h
  tauto
 ·let⟨k,hk⟩:=R.foR he.s h
  exact⟨-(k:ℤ),by rw[zpow_neg,zn,←hk,←Equiv.Perm.mul_apply,inv_mul_cancel,Equiv.Perm.one_apply]⟩
lemma Co{α:Type*}(v:B.Inc->α)
  (h:∀i,v (R.next i)=v i){i j}(he:B.carrier i=B.carrier j):v i=v j:=by
 obtain⟨k,rfl⟩:=R.So he;clear he;induction k using Int.induction_on generalizing i with
 |zero=>simp
 |succ k ih=>rw[zpow_add_one,Equiv.Perm.mul_apply,←ih,h]
 |pred k ih=>
  have hh:=h (R.next⁻¹ i);rw[←Equiv.Perm.mul_apply,ic,Equiv.Perm.one_apply] at hh
  rw[zpow_sub_one,Equiv.Perm.mul_apply,←ih,←hh]
lemma directed(i):sep L a<=(B.u (R.next i).1).1-(B.u i.1).1+B.SP (B.carrier i)*((B.u (R.next i).1).2-(B.u i.1).2):=by
 let j:=R.next i;apply gf (((B.Ds i.1 j.1).fst_nhds).add ((B.slL i).mul ((B.Ds i.1 j.1).snd_nhds)))
 filter_upwards[R.follows i,R.internal i] with n hn hn';let P:=S.pH n;let f:=B.flag i n
 have hl:label f=label (B.flag j n):=by rw[show B.flag j n=P.SF f from hn];exact(P.ua f).s
 have hx:P.aX f<P.aX (B.flag j n):=by rw[show B.flag j n=P.SF f from hn];exact P.nx hn'
 exact P.drc hl hx
def phase(B:RD S)(i:B.Inc):ℝ:=(B.u i.1).1+B.SP (B.carrier i)*(B.u i.1).2
lemma phS(i):phase B i+sep L a<=phase B (R.next i):=by unfold phase;rw[R.cX];linarith only[R.directed i]
lemma pha(i)(k:N):phase B i+k*sep L a<=phase B ((R.next^k) i):=by induction k with
 |zero=>simp
 |succ k ih=>
  rw[pW,Equiv.Perm.mul_apply,Nat.cast_succ];linarith only[ih,R.phS ((R.next^k) i)]
lemma Ha(i)(k l)(h:k<=l):phase B ((R.next^k) i)+(l-k:ℤ)*sep L a<=phase B ((R.next^l) i):=by
 let d:=(l-k).toNat;have hd:=Int.toNat_of_nonneg (sub_nonneg.2 h)
 have he:(R.next^d) ((R.next^k) i)=(R.next^l) i:=by rw[←zn,←Equiv.Perm.mul_apply,←zpow_add,hd,ub]
 have hh:=R.pha ((R.next^k) i) d;rw[he] at hh;rw[←hd,Int.cast_natCast];exact hh
lemma orbit_injective(i):Ij (fun k:ℤ=>(R.next^k) i):=by
 have hlt:StrictMono (fun k:ℤ=>phase B ((R.next^k) i)):=by
  intro k l hkl
  have hd:(0:ℝ)<((l-k:ℤ):ℝ):=by positivity
  exact(lt_add_of_pos_right _ (MP hd (S.pH 0).pP)).te (R.Ha i k l hkl.le)
 exact fun _ _ he=>hlt.injective (by grind)
lemma Sj(i):Ij (fun k:ℤ=>((R.next^k) i).1):=by
 intro k l he
 exact R.orbit_injective i
  (Prod.ext he (B.SR ((R.cZ i k).t (R.cZ i l).s)))
lemma phG{i j}(he:B.carrier i=B.carrier j):|phase B j-phase B i|<=L*Ga (B.u i.1) (B.u j.1):=by
 unfold phase
 rw[←he,add_sub_add_comm,←Ml];apply(aA _ _).t;rw[Am,Ga,MD]
 exact Aa (lu (An _) ((S.pH 0).one_le))
  (mulR (B.sB _) (An _))
lemma TL(i)(k l):|((l-k:ℤ):ℝ)| *sep L a<=L*Ga (B.u ((R.next^k) i).1) (B.u ((R.next^l) i).1):=by
 have he:=(R.cZ i k).t (R.cZ i l).s;apply Ln _ (phG he);rcases la k l with h|h
 ·rw[Ao (by positivity:(0:ℝ)<=((l-k:ℤ):ℝ))]
  apply Ln _ (LA _);linarith only[R.Ha i k l h]
 ·rw[abs_of_nonpos (by exact_mod_cast sub_nonpos.2 h:((l-k:ℤ):ℝ)<=(0:ℝ))]
  apply Ln _ (neg_le_abs _);have hh:=R.Ha i l k h;grind
end RT
end RD
end
namespace Ay
variable{Ω:N->Type*}[∀n,fT (Ω n)]{π:PE Ω}
def et(π:PE Ω)(v:Vl Ω)(r:Ro Ω):Prop:=Lf (sample r v) U (𝓝 (Hr r v))∧Lf (fun n=>v n (π n (r n))-v n (r n)) U (𝓝 0)
lemma Inv.ed{v}(h:Inv π v){M}
  (hv:∀n,mass v n<=M):TY (et π v):=(TY.finite (.fa hv)).and (NR.Ty h)
lemma Inv.Sb{v}(h:Inv π v){M}
  (hv:BD v M):TY (et π v):=(TY.of_forall hv.sL).and (NR.Ty h)
lemma gL(P:N->Prop):Lf (fun n=>gate (P n)) U (𝓝 (gate (∀ᶠ n in U,P n))):=by
 by_cases hp:∀ᶠ n in U,P n
 ·rw[gO hp]
  exact Tc.congr' (hp.m fun _ hn=>(gO hn).s)
 ·rw[Go hp]
  exact Tc.congr'
   ((Ultrafilter.eventually_not.2 hp).m fun _ hn=>(Go hn).s)
lemma Gi{p q}(h:gate p=gate q):p↔q:=by by_cases hp:p<;>by_cases hq:q<;>simp[gate,hp,hq] at h⊢
end Ay
section
variable{L a δ:ℝ}{S:PH L a δ}
namespace PH.Data
variable(D:S.Data)
structure Gdt(r:Ro S.Fg):Prop where
 walk:S.traversable r
 w:et S.shift D.w r
 z:et S.shift D.z r
 p:et S.shift D.keep.p r
 lV:et S.shift (gh D.keep.mask) r
 xp:Lg (fW S.shift S.first) D.w r
 xm:Lg (bK S.shift S.first) D.w r
 yp:Lg (fW S.shift S.second) D.z r
 ym:Lg (bK S.shift S.second) D.z r
 cp:Lg (Sh S.shift D.mr) D.keep.p r
 cm:Lg (fun j=>act (inv S.shift) (Sh (inv S.shift) D.mr j)) D.keep.p r
lemma TG:TY D.Gdt:=by
 apply(S.tyW.and ((((D.sX.constant.ed D.meanX).and (D.spdY.constant.ed D.meanY)).and ((D.keep.constant.Sb D.keep.bD).and (Inv.Sb D.keep.st (lh _)))).and ((((D.sX.plus.Ty.and D.sX.minus.Ty)).and ((D.spdY.plus.Ty.and D.spdY.minus.Ty))).and ((D.cw.Ty.and D.cnB.Ty))))).mono
 rintro r ⟨h1,⟨⟨h2,h3⟩,h4,h5⟩,⟨⟨h6,h7⟩,h8,h9⟩,h10,h11⟩;exact⟨h1,h2,h3,h4,h5,h6,h7,h8,h9,h10,h11⟩
end PH.Data
namespace RD
variable(B:RD S)(D:S.Data)
def value(v:Vl S.Fg)(l:B.Ca):=Hr (B.flag (B.rep l)) v
def wx(l:B.Ca):=B.value D.w l
def wy(l:B.Ca):=B.value D.z l
def vl(l:B.Ca):=(B.wx D l,B.wy D l)
def rt(l:B.Ca):=B.value D.keep.p l
def lV(l:B.Ca):=∀ᶠ n in U,D.keep.mask n (B.flag (B.rep l) n)
def se(p:B.Nd):=∀ᶠ n in U,D.se n (B.site p n)
structure GD:Prop where
 all:∀i,D.Gdt (B.flag i)
 origin:B.se D B.center
lemma GD.Ru{B:RD S}{D}(h:B.GD D):Nonempty B.RT:=by
 let h:=fun i => (h.all i).walk
 have hs (i:B.Inc):∃j,∀ᶠ n in U,B.flag j n=S.shift n (B.flag i n):=by
  exact B.caF i.1 _ (((TO.1 ((h i).1)).2 _ (lt_add_one _)).m fun _ hn=>hn.le)
 have ht (i:B.Inc):∃j,∀ᶠ n in U,B.flag j n=(S.shift n)⁻¹ (B.flag i n):=by
  apply B.caF i.1 _ (K:=Hr (move (inv S.shift) (B.flag i)) S.length+1)
  filter_upwards[((TO.1 ((h i).2.1)).2 _ (lt_add_one _))] with n hn;let j:=(S.shift n)⁻¹ (B.flag i n)
  change Ga ((S.pH n).fR j) ((S.pH n).fR (S.shift n j))<_ at hn
  have hj:S.shift n j=B.flag i n:=by unfold j;simp
  rw[hj,GC] at hn;exact hn.le
 choose s hs' using hs;choose t ht' using ht
 have hst (i):s (t i)=i:=by apply B.FU;filter_upwards[hs' (t i),ht' i] with n hn hn';simp_all
 have hts (i):t (s i)=i:=by apply B.FU;filter_upwards[ht' (s i),hs' i] with n hn hn';simp_all
 exact⟨⟨⟨s,t,hts,hst⟩,hs',fun i=>(h i).2.2⟩⟩
lemma value_const{v}(R:B.RT)
  (h:∀i,et S.shift v (B.flag i))(i):Hr (B.flag i) v=B.value v (B.carrier i):=by
 let V:=fun j=>Hr (B.flag j) v
 have he (j):V (R.next j)=V j:=by
  apply sub_eq_zero.1;apply Tu (((h (R.next j)).1.sub (h j).1)) ((h j).2)
  filter_upwards[R.follows j] with n hn;simp[sample,hn]
 exact R.Co V he (B.cR _).s
lemma lvG(l):gate (B.lV D l)=B.value (gh D.keep.mask) l:=(Filter.Tendsto.limUnder_eq (gL (fun n=>D.keep.mask n (B.flag (B.rep l) n)))).s
namespace GD
variable{B D}(h:B.GD D)
include h
lemma wL(i):Lf (sample (B.flag i) D.w) U (𝓝 (B.wx D (B.carrier i))):=by
 let⟨R⟩:=h.Ru
 rw[wx,←B.value_const R (fun j=>(h.all j).w) i];exact(h.all i).w.1
lemma WL(i):Lf (sample (B.flag i) D.z) U (𝓝 (B.wy D (B.carrier i))):=by
 let⟨R⟩:=h.Ru
 rw[wy,←B.value_const R (fun j=>(h.all j).z) i];exact(h.all i).z.1
lemma RL(i):Lf (sample (B.flag i) D.keep.p) U (𝓝 (B.rt D (B.carrier i))):=by
 let⟨R⟩:=h.Ru
 rw[rt,←B.value_const R (fun j=>(h.all j).p) i];exact(h.all i).p.1
lemma vf(i):B.lV D (B.carrier i)↔∀ᶠ n in U,D.keep.mask n (B.flag i n):=by
 let⟨R⟩:=h.Ru;apply Gi
 rw[B.lvG,←B.value_const R (fun j=>(h.all j).lV) i]
 exact(gL (fun n=>D.keep.mask n (B.flag i n))).limUnder_eq
lemma CV{p}(hp:B.se D p)(r):B.lV D (B.ra p r):=(h.vf (p,r)).2 (hp.m fun _ hn=>hn r)
lemma Lr{l}(hl:B.lV D l):PH.threshold L δ*(1+|B.wx D l|+|B.wy D l|)<=B.rt D l:=by
 let i:=B.rep l
 apply lL (((((h.all i).w.1).abs.const_add 1).add ((h.all i).z.1).abs).cm _) ((h.all i).p.1)
 exact hl.m fun n hn=>D.keep.lower n _ hn
lemma lB{l}(hl:B.lV D l):1+|B.wx D l|+|B.wy D l|<=1/PH.threshold L δ:=by
 rw[Li S.th,Mc]
 exact(h.Lr hl).t ((LA _).t ((D.keep.bD.HL _)))
end GD
end RD
end
lemma Ay.Lg.transfer{Ω:N->Type*}{F:N->Vl Ω}{g}{r}
  {a:N->R}{c}(h:Lg F g r)
  (hf:∀j,Lf (sample r (F j)) U (𝓝 (a j)))(hg:Lf (sample r g) U (𝓝 c)):Lf a aT (𝓝 c):=by
 apply Metric.tendsto_nhds.2;intro ε hε;filter_upwards[h _ (Hp hε)] with j hj;rw[Dq]
 exact(Lt ((hf j).sub hg).abs (hj.m fun _ hn=>hn.le)).tl (Hl hε)
namespace RD.RT
variable{L a δ:ℝ}{S:PH L a δ}{B:RD S}{D:S.Data}(R:B.RT)
def pt(i:B.Inc)(k:ℤ):B.Nd:=((R.next^k) i).1
def At(i:B.Inc)(k:ℤ):ℝ×ℝ:=B.u (R.pt i k)
def SA(i:B.Inc)(k:ℤ):ℝ×ℝ:=(((R.At i k).1-(B.u i.1).1)/k,((R.At i k).2-(B.u i.1).2)/k)
def Nu(D:S.Data)(i:B.Inc)(k:N):ℝ:=𝔼 j∈range k,gate (B.se D (R.pt i j))
def nU(D:S.Data)(i:B.Inc)(k:N):ℝ:=𝔼 j∈range k,gate (B.se D (R.pt i (-(j:ℤ)-1)))
lemma ptZ(i):R.pt i 0=i.1:=by simp[pt]
lemma pT(i)(k):B.ra (R.pt i k) i.2=B.carrier i:=by
 have he:=R.cZ i k;unfold pt ra;rw[←(B.SR he),Prod.mk.eta]
 exact he
lemma oW(i)(k):Lf (fun n=>(fW S.shift S.first k n (B.flag i n),fW S.shift S.second k n (B.flag i n))) U (𝓝 (R.SA i k)):=by
 have hd:=B.Ds i.1 (R.pt i k)
 apply((hd.fst_nhds.div_const (k:ℝ)).prodMk_nhds
  (hd.snd_nhds.div_const (k:ℝ))).congr'
 filter_upwards[R.fZ i k] with n hn;rw[zn (S.shift n)] at hn;simp only[fW,←hn];rfl
lemma baL(i)(k):Lf (fun n=>(bK S.shift S.first k n (B.flag i n),bK S.shift S.second k n (B.flag i n))) U (𝓝 (R.SA i (-(k:ℤ)))):=by
 have hd:=B.Ds (R.pt i (-(k:ℤ))) i.1;unfold SA At
 rw[Int.cast_neg,Int.cast_natCast,div_neg,div_neg,←neg_div,←neg_div,neg_sub,neg_sub]
 apply((hd.fst_nhds.div_const (k:ℝ)).prodMk_nhds
  (hd.snd_nhds.div_const (k:ℝ))).congr'
 filter_upwards[R.fZ i (-(k:ℤ))] with n hn
 rw[zpow_neg (S.shift n),zn (S.shift n),←inv_pow (S.shift n)] at hn;simp only[bK,←hn];rfl
lemma mks(D)(i)(k):Lf (fun n=>D.mr n ((S.shift n^k) (B.flag i n))) U
   (𝓝 (gate (B.se D (R.pt i k)))):=by
 apply((gL (fun n=>D.se n (B.site (R.pt i k) n)))).congr';filter_upwards[R.fZ i k] with n hn;rw[←hn];rfl
lemma cPL(D)(i)(k):Lf (sample (B.flag i) (Sh S.shift D.mr k)) U (𝓝 (R.Nu D i k)):=by
 change Lf (fun n=>𝔼 j∈range k,D.mr n ((S.shift n^j) (B.flag i n))) _ _;apply ta;intro j
 simpa using R.mks D i j
lemma mot(h:B.GD D)(i):Lf (fun k:N=>R.SA i k) aT (𝓝 (B.vl D (B.carrier i))):=by exact((h.all i).xp.transfer (fun j=>(R.oW i j).fst_nhds) (h.wL i)).prodMk_nhds ((h.all i).yp.transfer (fun j=>(R.oW i j).snd_nhds) (h.WL i))
include R in
lemma vlP(h:B.GD D)(l):sep L a<=B.wx D l+B.SP l*B.wy D l:=by
 let i:=B.rep l;have hm:=R.mot h i
 have he:B.carrier i=l:=B.cR _;rw[he] at hm;apply gf (hm.fst_nhds.add (hm.snd_nhds.cm (B.SP l)))
 filter_upwards[eg 0] with k hk;rw[←he]
 exact(by
  have hh:=R.pha i k;have hc:=R.cZ i k;rw[zn] at hc;unfold phase at hh;rw[hc] at hh;unfold SA At pt
  rw[Int.cast_natCast,zn];simp[←Md,←add_div];rw[Li (by positivity:0<(k:ℝ))];grind)
include R in
lemma vlL(h:B.GD D)(l):sep L a<=L*(|B.wx D l|+|B.wy D l|):=by
 apply(R.vlP h l).t;rw[MD];apply Aa
 ·exact(LA _).t (lu (An _) (S.pH 0).one_le)
 ·apply(LA _).t
  rw[Am];exact mulR (B.sB _) (An _)
end RD.RT
namespace Ay
abbrev Ts(Ω:N->Type*):=N->N->Mask Ω
variable{Ω:N->Type*}[∀n,fT (Ω n)]
def Fu(T:Ts Ω)(j m k:N):Mask Ω:=fun n x=>∃a:N,m<=a∧a<=k∧¬T j a n x
def Valid(T:Ts Ω):Prop:=∀j:N,∀δ:R,0<δ->∃m:N,∀k:N,∀ᶠ n in U,Fq (Fu T j m k n)<=δ
structure SH(T:Ts Ω) where
 start:N->N
 stop:N->N
 lG:Lf stop U aT
 rR:∀j,∀ᶠ n in U,Fq (Fu T j (start j) (stop n) n)<=(dY j)^2
lemma Profile.valid{F}{g:Vl Ω}(h:Profile F g):Valid (fun j k n x=>|F k n x-g n x|<=dY j):=by
 intro j δ hδ
 unfold Fu;simpa using h _ (dP j) δ hδ
lemma Valid.and{A B:Ts Ω}(h:Valid A)(h':Valid B):Valid (fun j k n x=>A j k n x∧B j k n x):=(Planar.combineTails (Ω:=Ω)).1 h h'
lemma Valid.Su{T:Ts Ω}(h:Valid T):Nonempty (SH T):=by
 let⟨m,ν,hν,hv⟩:=(Planar.combineTails (Ω:=Ω)).2 h
 exact ⟨⟨m,ν,hν,hv⟩⟩
lemma dO(j):dY j<=1:=pow_le_one₀ (by norm_num) (by norm_num)
end Ay
section
variable{L a δ:ℝ}{S:PH L a δ}
namespace PH.Data
variable(D:S.Data)
def tS:Ts S.Fg:=fun j k n f=>(|fW S.shift S.first k n f-D.w n f|<=dY j∧|bK S.shift S.first k n f-D.w n f|<=dY j)∧(|fW S.shift S.second k n f-D.z n f|<=dY j∧|bK S.shift S.second k n f-D.z n f|<=dY j)∧(|Sh S.shift D.mr k n f-D.keep.p n f|<=dY j∧|act (inv S.shift) (Sh (inv S.shift) D.mr k) n f-D.keep.p n f|<=dY j)
lemma teV:Valid D.tS:=(D.sX.plus.valid.and D.sX.minus.valid).and
  ((D.spdY.plus.valid.and D.spdY.minus.valid).and
   (D.cw.valid.and D.cnB.valid))
variable{D}(G:SH D.tS)
def bF(j:N):Mask S.Fg:=fun n=>Fu D.tS j (G.start j) (G.stop n) n
def BS(j:N):Mask S.Si:=fun n s=>∃i,bF G j n (s,i)
def BC(j:N):Mask S.CS:=S.Lk (BS G j)
lemma bdB(j):∀ᶠ n in U,Fq (BC G j n)<=4*(dY j)^2:=by
 filter_upwards[G.rR j] with n hn;rw[BC,S.fk]
 apply(mO (fN _) (S.fra n)).t;apply Ln _ (mulL hn (show(0:R)<=4 by norm_num))
 let f:=fun x=>gate (bF G j n x);change Fq (BS G j n)<=4*𝔼 x,f x;rw[←rU f,Fq,←S.rX];apply EE;intro x _
 have hf (i:F4)(_:i∈univ):0<=f (x.1,i):=gA _;by_cases h:BS G j n x.1
 ·rw[gO h]
  let⟨i,hi⟩:=h;exact(gO hi).ge.t (oS hf (mem_univ i))
 ·rw[Go h]
  exact sum_nonneg hf
end PH.Data
namespace Ay
variable{Ω:N->Type*}[∀n,fT (Ω n)][∀n,Nonempty (Ω n)]
def os(T:Pl Ω)(r:Ro Ω)(A:Mask Ω)(p:Index):Prop:=∀ᶠ n in U,A n (move (T.translate p) r n)
omit [∀n,fT (Ω n)][∀n,Nonempty (Ω n)] in
lemma obG(T:Pl Ω)(r)(A:Mask Ω):T.field r (gh A)=fun p=>gate (os T r A p):=by
 funext p
 exact(gL (fun n=>A n (move (T.translate p) r n))).limUnder_eq
def Eu(T:Pl Ω)(r:Ro Ω)(A:Mask Ω):Prop:=∃c:R,Hm (fun p=>gate (os T r A p)) c∧∀p:Index,os T r A p->0<c
lemma tyM(T:Pl Ω)(A):TY (fun r=>Eu T r A):=by
 let⟨g,hg⟩:=Pc T (lh A);apply(hg.psD (fun _ _=>gA _)).mono
 rintro r ⟨hr,hr'⟩;rw[obG] at hr hr';exact⟨_,hr,fun p hp=>hr' p (zero_lt_one.trans_eq (gO hp).s)⟩
lemma spr(T)(A:N->Mask Ω){C}(hC:0<=C)
  (h:∀j,∀ᶠ n in U,Fq (A j n)<=C*(dY j)^2):TY (fun r=>∀ᶠ j in aT,∃c:R,|c|<=dY j∧Hm (fun p=>gate (os T r (A j) p)) c):=by
 choose g hg using fun j=>Pc T (lh (A j));let E:=fun j n (x:Ω n)=>dY j< |g j n x|
 have he (j):∀ᶠ n in U,Fq (E j n)<=(C+1)*dY j:=by
  have hj:=dP j
  filter_upwards[h j,(hg j).Bd (pow_pos hj 2)] with n hn hn'
  have hm:mass (gh (A j)) n=Fq (A j n):=ec rfl fun _ _=>Ao (gA _);rw[hm] at hn'
  apply(fm hj (by simp) (fun _ hx=>hx.le)).t;rw[Di hj];change mass (g j) n<=_;grind
 apply((TY.tail (A:=E) (C:=C+1) (by linarith) he).and (TY.nat (fun j=>(hg j).homogeneous))).mono
 rintro r ⟨hr,hh⟩;filter_upwards[hr] with j hj;refine⟨Hr r (g j),?_,?_⟩
 ·exact Lt ((hg j).output.sL r).abs
   (hj.m fun _ hn=>lN hn)
 ·rw[←obG]
  exact hh j
end Ay
namespace RD
open PH.Data
variable(B:RD S){D:S.Data}(G:SH D.tS)
def bA(j:N)(p:Index):Prop:=os S.pl B.root (BC G j) p
structure AU(R:B.RT)(i:B.Inc)(j k:N):Prop where
 xp:|(R.SA i k).1-B.wx D (B.carrier i)|<=dY j
 xm:|(R.SA i (-(k:ℤ))).1-B.wx D (B.carrier i)|<=dY j
 yp:|(R.SA i k).2-B.wy D (B.carrier i)|<=dY j
 ym:|(R.SA i (-(k:ℤ))).2-B.wy D (B.carrier i)|<=dY j
 cp:|R.Nu D i k-B.rt D (B.carrier i)|<=dY j
 cm:|R.nU D i k-B.rt D (B.carrier i)|<=dY j
lemma Ae(h:B.GD D)(R:B.RT){i}{j k}
  (hn:¬B.bA G j i.1.1)(hk:G.start j<=k):B.AU (D:=D) R i j k:=by
 have ht:∀ᶠ n in U,D.tS j k n (B.flag i n):=by
  have hh:=Ultrafilter.eventually_not.2 hn
  filter_upwards[hh,i.1.2,G.lG.ev (EG k)] with n hn ho hk';by_contra ht;exact hn ⟨ho,i.2,k,hk,hk',ht⟩
 have hu:=R.oW i k;have hv:=R.baL i k
 exact⟨Lt (hu.fst_nhds.sub (h.wL i)).abs (ht.m fun _ he=>he.1.1),Lt (hv.fst_nhds.sub (h.wL i)).abs (ht.m fun _ he=>he.1.2),Lt (hu.snd_nhds.sub (h.WL i)).abs (ht.m fun _ he=>he.2.1.1),Lt (hv.snd_nhds.sub (h.WL i)).abs (ht.m fun _ he=>he.2.1.2),Lt ((R.cPL D i k).sub (h.RL i)).abs
   (ht.m fun _ he=>he.2.2.1),Lt ((show Lf (sample (B.flag i) (act (inv S.shift) (Sh (inv S.shift) D.mr k))) U (𝓝 (R.nU D i k)) from by
    change Lf (fun n=>𝔼 j∈range k,D.mr n (((S.shift n)⁻¹^j) ((S.shift n)⁻¹ (B.flag i n)))) _ _;apply ta
    intro j
    simpa[zpow_sub_one,zpow_neg,zn,inv_pow,Equiv.Perm.mul_apply] using
     R.mks D i (-(j:ℤ)-1)).sub (h.RL i)).abs
   (ht.m fun _ he=>he.2.2.2)⟩
end RD
end
abbrev Attributes:=F4->Fin 3->R
abbrev QA:=F4->Fin 3->ℚ
section
variable{L a δ:ℝ}{S:PH L a δ}{D:S.Data}
namespace PH.Data
variable(D)
def attrs(n:N)(s:S.Si n):Attributes:=fun i=>![S.SP n (s,i),D.w n (s,i),D.z n (s,i)]
variable{D}(G:SH D.tS)
def pattern(q:QA)(k j:N):Mask S.CS:=S.Lk (fun n s=>D.se n s∧¬BS G j n s∧∀i c,|D.attrs n s i c-(q i c:R)|<dY k)
end PH.Data
namespace RD
open PH.Data
variable(B:RD S)
def attr(D:S.Data)(p:B.Nd):Attributes:=fun i=>![B.SP (B.ra p i),B.wx D (B.ra p i),B.wy D (B.ra p i)]
lemma GD.Al{B:RD S}(h:B.GD D)(p)(i)(c):Lf (fun n=>D.attrs n (B.site p n) i c) U (𝓝 (B.attr D p i c)):=by
 fin_cases c
 ·exact B.slL (p,i)
 ·exact h.wL (p,i)
 ·exact h.WL (p,i)
lemma OS{A}{p}
  (h:os S.pl B.root (S.Lk A) p):∃q:B.Nd,q.1=p∧∀ᶠ n in U,A n (B.site q n):=⟨⟨p,h.m fun _ hn=>hn.1⟩,rfl,h.m fun _ hn=>hn.2⟩
lemma oA(A)(p:B.Nd):os S.pl B.root (S.Lk A) p↔∀ᶠ n in U,A n (B.site p n):=⟨fun h=>h.m fun _ hn=>hn.2,fun h=>(p.2.and h).m fun _ hn=>hn⟩
variable(G:SH D.tS)
lemma ntB(p:B.Nd)(j):¬B.bA G j p↔∀ᶠ n in U,¬BS G j n (B.site p n):=by rw[bA,BC,B.oA,Ultrafilter.eventually_not]
structure RH:Prop where
 good:B.GD D
 marks:Eu S.pl B.root D.mC
 localPattern:∀q k j,Eu S.pl B.root (pattern G q k j)
 tail:∀p:Index,∀ᶠ j in aT,¬B.bA G j p
 sparse:∀ᶠ j in aT,∃c:R,|c|<=dY j∧Hm (fun p=>gate (B.bA G j p)) c
def similar(D:S.Data)(p q:B.Nd)(ε:R):Prop:=∀i c,|B.attr D p i c-B.attr D q i c|<ε
lemma Tx(v:Attributes)(k):∃q:QA,∀i c,|v i c-(q i c:R)|<dY k:=by
 have hh (i c):∃q:ℚ,|v i c-(q:R)|<dY k:=by
  let⟨q,hq,hq'⟩:=exists_rat_btwn (lt_add_of_pos_right (v i c) (dP k));grind
 choose q hq using hh;exact⟨q,hq⟩
namespace RH
variable{B G}(h:B.RH G)
include h
lemma density:∃c:R,0<c∧Hm (fun p=>gate (os S.pl B.root D.mC p)) c:=by
 let⟨c,hc,hc'⟩:=h.marks
 exact⟨c,hc' _ (((B.oA D.se B.center).2 h.good.origin)),hc⟩
lemma support{p}(hp:B.se D p){ε}(hε:0<ε):∀ᶠ j in aT,∃E:Index->Prop,∃c:R,0<c∧Hm (fun x=>gate (E x)) c∧∀x,E x->∃q:B.Nd,q.1=x∧B.se D q∧¬B.bA G j x∧B.similar D q p ε:=by
 let⟨k,hk⟩:=((TO.1 dZ).2 _ (Hp hε)).exists;let⟨q,hq⟩:=Tx (B.attr D p) k;filter_upwards[h.tail p] with j hj
 let⟨c,hc,hc'⟩:=h.localPattern q k j
 have he:=hc' p ((by
  rw[pattern,B.oA];refine hp.and (((B.ntB G p j).1 hj).and ?_)
  exact Ea.2 fun i=>Ea.2 fun c=>(TO.1 ((h.good.Al p i c).sc _).abs).2 _ (hq i c)))
 refine⟨_,c,he,hc,?_⟩;intro x hx
 obtain⟨r,hr,hm,hb,ha⟩:∃r:B.Nd,r.1=x∧B.se D r∧¬B.bA G j x∧∀i c,|B.attr D r i c-(q i c:R)|<=dY k:=by
  obtain⟨r,rfl,hr⟩:=B.OS hx;refine⟨r,rfl,hr.m (fun _ hn=>hn.1),(B.ntB G r j).2 ?_,?_⟩
  ·exact hr.m fun _ hn=>hn.2.1
  ·intro i c
   apply Lt ((h.good.Al r i c).sc _).abs;exact hr.m (by grind)
 refine⟨r,hr,hm,hb,?_⟩;intro i s;grind
end RH
end RD
end
def initial(n:N):FS ℤ:=(range n).image (fun i:N=>(i:ℤ))
def corner(i j:N):FS Index:=initial i×ˢ initial j
def vs(A:Index->Prop)(i j:N):=(corner i j).filter A
lemma MV{A}{p}{i j}:p∈vs A i j↔p∈corner i j∧A p:=mf
lemma MI{x}{n}:x∈initial n↔0<=x∧x<n:=by
 rw[initial,mG];constructor
 ·grind
 ·intro hx
  exact⟨x.toNat,(by grind),by omega⟩
lemma me{p}{i j}:p∈corner i j↔(0<=p.1∧p.1< i)∧(0<=p.2∧p.2<j):=by simp[corner,mm,MI]
lemma Rb(n):corner n n⊆box (0,0) n:=by intro p hp;rw[me] at hp;rw[mem_box];omega
lemma gs{α:Type*}(A)(X:FS α):∑x∈X,gate (A x)=(#(X.filter A):R):=by unfold gate;simp
lemma ini(f:ℤ->R)(i):∑x∈initial i,f x=∑j∈range i,f j:=by simp[initial,sum_image]
lemma NU(f:Index->R)(i j):∑x∈corner i j,f x=∑b∈range j,∑a∈range i,f (a,b):=by simp[corner,sum_product_right,ini]
lemma crnR(f:Index->R){i j}(hi:0< i)(hj:0<j):∑x∈corner i j,f x=Rg f true true i j*i*j:=by
 rw[NU]
 simp only[Rg,sn,if_true,ee,Cd,←sum_div];field_simp
lemma voS(A B)(n):(#(vs A n n):R)-#(vs B n n)<=#(vs (fun x=>A x∧¬B x) n n):=by
 unfold vs;rw[←gs,←gs,←gs,←Sd]
 apply su;intro x _;by_cases hb:B x
 ·rw[gO hb]
  exact(sub_nonpos.2 (gl _)).t (gA _)
 ·rw[Go hb,bZ,show(A x∧¬B x)↔A x by simp[hb]]
lemma RM.vn{A}{c}
  (h:RM (fun p=>gate (A p)) c){ε}(hε:0<ε):∀ᶠ n:N in aT,(c-ε)*(n:R)^2<=#(vs A n n)∧(#(vs A n n):R)<=(c+ε)*(n:R)^2:=by
 let⟨m,hm⟩:=h true true ε hε;filter_upwards[EG m,eg 0] with n hn hn'
 rw[(show(#(vs A n n):R)=Rg (fun x=>gate (A x)) true true n n*(n:R)^2 from by
  rw[vs,←gs,crnR _ hn' hn']
  ring)]
 let⟨h1,h2⟩:=abs_lt.1 (hm n hn n hn);bound
namespace RD
variable{L a δ:ℝ}{S:PH L a δ}{D:S.Data}{G:SH D.tS}{B:RD S}
lemma RH.ppl(h:B.RH G):∃c:R,0<c∧∀ᶠ j in aT,∀ᶠ n:N in aT,∃T:FS B.Nd,c*(n:R)^2<=#T∧∀p∈T,p.1∈box (0,0) n∧B.se D p∧¬B.bA G j p:=by
 let⟨c,hc,hm⟩:=h.density;have he:0<c/4:=by positivity
 refine⟨c/4,he,?_⟩
 filter_upwards[h.sparse,(TO.1 dZ).2 _ he] with j hj hj';obtain⟨d,hd,hs⟩:=hj;let A:=os S.pl B.root D.mC
 let E:=B.bA G j;filter_upwards[RM.vn hm.1 he,RM.vn hs.1 he] with n hn hn';let V:=vs (fun p=>A p∧¬E p) n n
 have hv (p)(hp:p∈V):S.aV (S.atIdx B.root p):=(MV.1 hp).2.1.m fun _ hr=>hr.1
 obtain⟨T,ht,hT⟩:∃T:FS B.Nd,#T=#V∧∀p∈T,p.1∈V:=by
  let f:↥V->B.Nd:=fun p=>⟨p.1,hv p p.2⟩
  have hf:Ij f:=fun _ _ he=>(by grind);refine⟨univ.image f,?_,?_⟩
  ·rw[card_image_of_injective _ hf,card_univ,cD]
  ·grind
 refine⟨T,?_,?_⟩
 ·rw[ht]
  apply Ln _ (voS A E n);apply Ln _ (sub_le_sub hn.1 hn'.2);rw[←sM];exact mulR (by grind) (sN _)
 ·intro p hp
  obtain⟨hp',hA,hE⟩:=MV.1 (hT p hp);exact⟨Rb n hp',(B.oA D.se p).1 hA,hE⟩
end RD
end FL.FR
end
section
open Filter Topology Finset
open scoped Classical
namespace FL.FR
open Ay
abbrev Τ:=N×N×Index
def Ty(K:N):Filter Τ where
 sets:={s|∀ε:ℝ,0<ε->∀ᶠ T:N in aT,∀ᶠ R in U,(#((box 0 (K*R)).filter (fun q=>(T,R,q)∉s)):ℝ)<ε*(R:ℝ)^2}
 univ_sets:=by
  intro ε hε;refine .fa fun T=>?_;filter_upwards[(eg 0).fm UL] with R hR
  simp only[MU,not_true_eq_false,filter_false,card_empty,cz];positivity
 sets_of_superset:=by
  intro s t hs hst ε hε;filter_upwards[hs ε hε] with T ht;filter_upwards[ht] with R hR
  apply LL _ hR;exact Cl.2 (CL (monotone_filter_right _ fun _ _ ht=>fun hs'=>ht (hst hs')))
 inter_sets:=by
  intro s t hs ht ε hε;filter_upwards[hs _ (Hp hε),ht _ (Hp hε)] with T hs' ht'
  filter_upwards[hs',ht'] with R a b;let B:=box 0 (K*R)
  refine LL (b:=((#(B.filter (fun q=>(T,R,q)∉s))+#(B.filter (fun q=>(T,R,q)∉t)):N):ℝ)) ?_ ?_
  ·apply Cl.2
   refine Ln (CL ?_) (card_union_le _ _);intro q hq;simp only[mf,Set.mem_inter_iff,mem_union] at hq⊢;tauto
  rw[CA];linarith
lemma Et{K}{P:Τ->Prop}:(∀ᶠ x in Ty K,P x)↔∀ε:ℝ,0<ε->∀ᶠ T:N in aT,∀ᶠ R in U,(#((box 0 (K*R)).filter (fun q=>¬P (T,R,q))):ℝ)<ε*(R:ℝ)^2:=Iff.rfl
lemma tG(K):Lf (fun x:Τ=>x.2.1) (Ty K) U:=by
 refine tendsto_def.2 fun s hs=>Et.2 fun ε hε=>?_
 refine .fa fun _=>?_;filter_upwards[hs,(eg 0).fm UL] with R hr hR;simp_all
lemma tY(K):Lf (fun x:Τ=>x.1) (Ty K) aT:=by
 refine tendsto_def.2 fun s hs=>Et.2 fun ε hε=>?_
 filter_upwards[hs] with T ht;filter_upwards[(eg 0).fm UL] with R hR;simp_all
lemma yC(K):∀ᶠ x in Ty K,x.2.2∈box 0 (K*x.2.1):=by
 refine Et.2 fun ε hε=>.fa fun T=>?_
 filter_upwards[(eg 0).fm UL] with R hR;simp_all
end FL.FR
end
section
open Finset EuclideanGeometry Filter Topology
open scoped Classical BigOperators
namespace FL.FR
open Ay
def l1(p:R×R):R:=|p.1|+|p.2|
def dot(p q:R×R):R:=p.1*q.1+p.2*q.2
def det(p q:R×R):R:=p.1*q.2-p.2*q.1
def fa(p q:R×R):R×R:=(dot p q,det p q)
lemma l1Nn(p):0<=l1 p:=an (An _) (An _)
lemma l1Sub(p q):l1 (q-p)=Ga p q:=rfl
lemma l1X(p):|p.1|<=l1 p:=AR (An _)
lemma l1Y(p):|p.2|<=l1 p:=aD (An _)
lemma l1Scl(r)(p):l1 (r•p)=|r| *l1 p:=by simp[l1,Prod.smul_fst,Prod.smul_snd,sQ,Am,MD]
lemma l1Add(p q):l1 (p+q)<=l1 p+l1 q:=by simp only[l1,Prod.fst_add,Prod.snd_add];grind
lemma DB(p q):|dot p q|<=l1 p*l1 q:=by
 apply(aA _ _).t;rw[Am,Am,l1,AM]
 exact Aa (mulL (l1X _) (An _))
  (mulL (l1Y _) (An _))
def TE(h:R)(p o x:R×R):Index:=cell h (fa p (x-o))
lemma cdC{h}(hh:0<h){p o x y}
  (he:TE h p o x=TE h p o y):l1 p*Ga x y<4*h:=Planar.transverseCells.1.1 hh he
def tR(h A u:R):FS ℤ:=Icc (-(⌈A*u/h⌉₊:ℤ)) (⌈A*u/h⌉₊:ℤ)
def Tp(h K ε r:R):FS Index:=tR h (K*(2*(2*K+4))) r×ˢ tR h (8*K) (ε*r)
def tO(h K:R):R:=(2*(K*(2*(2*K+4)))/h+3)*(2*(8*K)/h+3)
lemma sCC{h K ε r}(hh:0<h)(hK:0<=K)(hr:1<=r)
  (he:1<=ε*r):(#(Tp h K ε r):R)<=tO h K*ε*r^2:=Planar.transverseCells.1.2 hh hK hr he
def Fr(o v x:R×R)(t ε:R):Prop:=l1 (x-o-t•v)<=2*ε*t
lemma Fy{o v x}{t ε}(ht:0<t)
  (hx:|(x.1-o.1)/t-v.1|<=ε)(hy:|(x.2-o.2)/t-v.2|<=ε):Fr o v x t ε:=Planar.transverseCells.2.1 ht hx hy
lemma Fr.TL{o v x}{t ε K r}(h:Fr o v x t ε)
  (hv:l1 v<=K)(ht:0<=t)(htr:t<=2*r)(he:ε<=1):Ga o x<=(2*K+4)*r:=Planar.transverseCells.2.2.1 h hv ht htr he
lemma prdS{o u v x y}{s t ε K r h}(hh:0<h)
  (hu:l1 u<=K)(hv:l1 v<=K)(hp:det u v=0)
  (hs:0<=s)(ht:0<=t)(hsr:s<=2*r)(htr:t<=2*r)
  (he:0<=ε)(he':ε<=1)
  (hx:Fr o u x s ε)(hy:Fr o v y t ε):TE h u x y∈Tp h K ε r:=Planar.transverseCells.2.2.2 hh hu hv hp hs ht hsr htr he he' hx hy
namespace RD.RT
variable{L a δ:ℝ}{S:PH L a δ}{B:RD S}{D:S.Data}(R:B.RT)
abbrev TR(B:RD S):=B.Nd×N×N
def tA(i:F4)(t:TR B):B.Nd:=R.pt (t.1,i) t.2.1
def tB(j:F4)(t:TR B):B.Nd:=R.pt (t.1,j) t.2.2
def wd(L a:ℝ):ℝ:=sep L a^2/(8*L)
lemma wP(S:PH L a δ):0<wd L a:=by have hs:=(S.pH 0).pP;have hl:=(S.pH 0).LP;unfold wd;positivity
def TC(D:S.Data)(i j:F4)(t:TR B):Index×Index:=((R.tA i t).1,TE (wd L a) (B.vl D (B.ra t.1 i))
   (B.u (R.tA i t)) (B.u (R.tB j t)))
lemma RB(i)(t):B.ra (R.tA i t) i=B.ra t.1 i:=R.pT (t.1,i) _
lemma tBL(j)(t):B.ra (R.tB j t) j=B.ra t.1 j:=R.pT (t.1,j) _
section
variable(h:B.GD D){i j:F4}{t u:TR B}(he:R.TC D i j t=R.TC D i j u)
include h i j t u he
lemma trC:R.tA i t=R.tA i u∧R.tB j t=R.tB j u:=by
 have⟨h1,h2⟩:=Prod.mk.inj he;have hA:=Subtype.ext h1
 refine⟨hA,?_⟩;rw[←R.RB i t,hA,R.RB] at h2;let p:=R.tB j t;let q:=R.tB j u;by_contra hp
 have hh:=cdC (wP S) h2;have hv:sep L a<=L*l1 (B.vl D (B.ra u.1 i)):=R.vlL h _;have hs:=(S.pH 0).pP
 have hL:=(S.pH 0).LP
 have hu:=MM hv ((by
  apply gf (B.distance p q);filter_upwards[B.distinct hp] with n hn
  exact(S.pH n).separated (B.zM p n) (B.zM q n) hn)) hs.le (hs.le.trans hv)
 have he':L*(4*wd L a)=sep L a^2/2:=by unfold wd;field_simp;ring
 nlinarith
lemma tSI(hs:t.1=u.1):t=u:=by
 let⟨hA,hB⟩:=R.trC h he;unfold tA at hA;unfold tB at hB;rw[hs] at hA hB
 exact Prod.ext hs (Prod.ext (Int.ofNat_inj.1 (R.Sj (u.1,i) hA)) (Int.ofNat_inj.1 (R.Sj (u.1,j) hB)))
end
lemma tria(h:B.GD D){i j}(hij:i≠j)(Z:FS (TR B))
  (he:∀t∈Z,∀u∈Z,R.TC D i j t=R.TC D i j u):#Z<=2:=by
 rcases Z.eq_empty_or_nonempty with hZ| ⟨t,ht⟩
 ·simp[hZ]
 rw[←card_image_of_injOn (fun _ hu _ hv=>R.tSI h (he _ hu _ hv))]
 apply B.Ia (l:=B.ra t.1 i) (k:=B.ra t.1 j) ((B.rln _).ne hij);intro p hp;obtain⟨u,hu,rfl⟩:=mG.1 hp
 let⟨ha,hb⟩:=R.trC h (he u hu t ht);refine⟨⟨i,?_⟩,⟨j,?_⟩⟩
 ·rw[←R.RB i u,ha,R.RB]
 ·rw[←R.tBL j u,hb,R.tBL]
def pd(L δ:ℝ):=1/PH.threshold L δ
lemma sP(S:PH L a δ):0<pd L δ:=Dv zo S.th
lemma seS(h:B.GD D){p}(hp:B.se D p)(i):l1 (B.vl D (B.ra p i))<=pd L δ:=by
 have hh:=h.lB (h.CV hp i)
 unfold vl l1 pd;grind
lemma prc{G:SH D.tS}(h:B.GD D){p:B.Nd}
  {d k:N}(hg:¬B.bA G d p)(hk:G.start d<=k)(hk':0<k)(i):Fr (B.u p) (B.vl D (B.ra p i)) (B.u (R.pt (p,i) k)) k (dY d):=by
 have hh:=B.Ae G h R (i:=(p,i)) hg hk;apply Fy (by positivity)
 ·simpa[SA,Int.cast_natCast,At,RD.vl,RD.ra] using hh.xp
 ·simpa[SA,Int.cast_natCast,At,RD.vl,RD.ra] using hh.yp
def Mg(L a δ:ℝ)(r:N):=⌈((2*pd L δ+4)*r+4*MH L a)/MH L a⌉₊
lemma nrC{p q}{n r:N}(hp:p.1∈box (0,0) n)
  (hq:Ga (B.u p) (B.u q)<=(2*pd L δ+4)*r)
  (hn:Mg L a δ r<=n):q.1∈box (0,0) (2*n):=by
 have h1:=B.uC p;have h2:=B.uC q;rw[GC] at h2;let h:=MH L a
 have hh:Ga (La h p) (La h q)<=(2*pd L δ+4)*r+4*h:=by
  have hu:=ga (La h p) (B.u p) (La h q)
  have hv:=ga (B.u p) (B.u q) (La h q);grind
 have hx:=BO (mP S) hh;exact bm (by omega:Mg L a δ r+n<=2*n) (ma hx hp)
def Ti(T:FS B.Nd)(r:N):FS (TR B):=T×ˢ (Ico r (2*r)×ˢ Ico r (2*r))
lemma trlC(T:FS B.Nd)(r):#(Ti T r)=#T*r^2:=by rw[Ti,Cr,Cr,Nat.card_Ico,show 2*r-r=r by omega,sq]
def AI(D:S.Data)(p:B.Nd)(i j:F4):Prop:=det (B.vl D (B.ra p i)) (B.vl D (B.ra p j))=0
def oD(L a δ:ℝ)(d n r:N):FS (Index×Index):=box (0,0) (2*n)×ˢ Tp (wd L a) (pd L δ) (dY d) r
def nF(L a δ:ℝ):ℝ:=tO (wd L a) (pd L δ)
lemma cdS(S:PH L a δ){d n r:N}(hn:0<n)(hr:0<r)
  (he:1<=dY d*r):(#(oD L a δ d n r):ℝ)<=25*nF L a δ*dY d*(n:ℝ)^2*(r:ℝ)^2:=by
 have hn':(1:ℝ)<=n:=by exact_mod_cast hn
 have hr':(1:ℝ)<=r:=by exact_mod_cast hr
 have hb:(#(box (0,0) (2*n)):ℝ)<=25*(n:ℝ)^2:=by
  rw[card_box];push_cast
  calc
   _<=(5*(n:ℝ))^2:=Pw (by positivity) (by linarith) _
   _=_:=by ring
 rw[oD,Cr,cM];apply(MM hb (sCC (wP S) (sP S).le hr' he) (CN _) (by positivity)).t
 exact lq (by unfold nF;ring)
lemma Ac{G:SH D.tS}(h:B.GD D){i j:F4}(hij:i≠j)
  {T:FS B.Nd}{d n r:N}(ht:∀p∈T,p.1∈box (0,0) n∧B.se D p∧¬B.bA G d p∧AI D p i j)
  (hr:G.start d<=r)(hr':0<r)(he:1<=dY d*r)
  (hn:Mg L a δ r<=n)(hn':0<n):(#T:ℝ)<=50*nF L a δ*dY d*(n:ℝ)^2:=by
 obtain⟨R⟩:=h.Ru
 have ht':#(Ti T r)<=2*#(oD L a δ d n r):=by
  apply Rm ((show ∀t∈Ti T r,R.TC D i j t∈oD L a δ d n r from by
   rintro⟨p,s,t⟩ hst
   obtain⟨hp,hs,hs',ht',ht''⟩:p∈T∧r<=s∧s<2*r∧r<=t∧t<2*r:=by simp only[Ti,mm,mem_Ico] at hst;tauto
   obtain⟨h1,h2,h3,h4⟩:=ht p hp;have hx:=R.prc h h3 (hr.t hs) (hr'.te hs) i
   have hy:=R.prc h h3 (hr.t ht') (by order) j;have hs'R:(s:ℝ)<=2*r:=by exact_mod_cast hs'.le
   have ht'R:(t:ℝ)<=2*r:=by exact_mod_cast ht''.le
   have hu:=seS h h2 i;have hv:=seS h h2 j;rw[oD,mm]
   exact⟨nrC h1 (hx.TL hu (CN _) hs'R (dO _)) hn,prdS (wP S) hu hv h4 (CN _) (CN _) hs'R ht'R
     (dP _).le (dO _) hx hy⟩))
  intro x _;apply R.tria h hij;grind
 rw[trlC] at ht';have hcast:(#T:ℝ)*(r:ℝ)^2<=2*(#(oD L a δ d n r):ℝ):=by exact_mod_cast ht'
 apply lr _ (by positivity:0<(r:ℝ)^2);linarith only[hcast,cdS S hn' hr' he]
lemma trE{G:SH D.tS}(h:B.RH G):∃p:B.Nd,B.se D p∧∀i j:F4,i≠j->¬AI D p i j:=by
 obtain⟨c,hc,hp⟩:=h.ppl
 have hd:=dZ.cm (800*nF L a δ);rw[mul_zero] at hd;obtain⟨d,hpop,hsmall⟩:=(hp.and ((TO.1 hd).2 _ hc)).exists
 obtain⟨r,hr,hr',hr''⟩:=((EG (G.start d)).and
  ((eg 0).and
   ((NL.const_mul_atTop (dP d)).ev
    (EG 1)))).exists
 obtain⟨n,⟨T,ht,ht'⟩,hn,hn'⟩:=(hpop.and
  ((EG (Mg L a δ r)).and (eg 0))).exists
 by_contra! h';have hh (p)(hp:p∈T):=h' p (ht' p hp).2.1
 have hb:(#T:ℝ)<=800*nF L a δ*dY d*(n:ℝ)^2:=by
  let F:=fun s:F4×F4=>T.filter (fun p=>s.1≠s.2∧AI D p s.1 s.2)
  have hc:T⊆univ.biUnion F:=by
   intro p hp;obtain⟨i,j,hij,hh⟩:=hh p hp
   exact mem_biUnion.2 ⟨(i,j),mem_univ _,(by grind)⟩
  have hc':(#T:ℝ)<=∑s,(#(F s):ℝ):=by exact_mod_cast(CL hc).t card_biUnion_le
  have hf (s:F4×F4):(#(F s):ℝ)<=50*nF L a δ*dY d*(n:ℝ)^2:=by
   rcases(F s).eq_empty_or_nonempty with h'| ⟨p,hp⟩
   ·have h1:=wP S
    have h2:=sP S;have h3:=dP d;rw[h',card_empty,cz];unfold nF tO;positivity
   ·have hij:s.1≠s.2:=(mf.1 hp).2.1
    apply Ac h.good hij _ hr hr' hr'' hn hn';grind
  apply hc'.t;apply(su (s:=univ) (fun s _=>hf s)).t;rw[sK,card_univ,rd,cf,nE];grind
 exact hsmall.neG (lr (ht.t hb) (by positivity:0<(n:ℝ)^2))
end RD.RT
def iR(p:Index):R×R:=((p.1:R),(p.2:R))
lemma iRA(p q):iR (p+q)=iR p+iR q:=by simp[iR]
lemma iS(p q):iR (p-q)=iR p-iR q:=by simp[iR]
namespace RD
variable{L a δ:ℝ}{S:PH L a δ}(B:RD S)(D:S.Data)
def cells(f:B.Nd->R)(p:Index):R:=if h:S.aV (S.atIdx B.root p) then f ⟨p,h⟩ else 0
@[simp] lemma ND(f)(p):B.cells f p.1=f p:=by rw[cells,Dp p.2]
structure Ph where
 good:B.GD D
 A:(R×R)≃L[R](R×R)
 X:B.Nd->R×R
 offset:B.Ca->R
 bw:Bl S B.ra X B.SP
 inc:∀p r,(X p).2=B.SP (B.ra p r)*(X p).1+offset (B.ra p r)
 origin:Index->R×R
 scale:Index->N->R
 assign:B.Ca->B.Ca->Index
abbrev DO(d:N):=B.Ca->Fin d->R
abbrev Feature(d:N):=(Fin d->R)×R×R
namespace Ph
variable{B D}(P:B.Ph D)
def tangent(l:B.Ca):R×R:=P.A ((MH L a)⁻¹•B.vl D l)
def speed(l:B.Ca):R:=(P.tangent l).1
def Ht(i j:B.Ca):R×R:=let x:=(P.offset j-P.offset i)/(B.SP i-B.SP j)
 (x,B.SP i*x+P.offset i)
def sR(q:Index)(T:N)(p:Index):R×R:=(T:R)⁻¹•P.A (iR (p-q))
def scS(q:Index)(T:N)(p:B.Nd):R×R:=(P.scale q T)⁻¹•(P.X p-P.origin q)
def scH(q:Index)(T:N)(i j:B.Ca):R×R:=(P.scale q T)⁻¹•(P.Ht i j-P.origin q)
def scO(q:Index)(T:N)(l:B.Ca):R:=(P.offset l+B.SP l*(P.origin q).1-(P.origin q).2)/P.scale q T
structure AU(q:Index)(T K:N)(ε:R):Prop where
 positive:0<P.scale q T
 site:∀p:B.Nd,p.1∈box q (K*T)∨l1 (P.scS q T p)<=K->
  l1 (P.scS q T p-P.sR q T p.1)<=ε
 pair:∀i j:B.Ca,B.role i≠B.role j->
  P.assign i j∈box q (K*T)∨l1 (P.scH q T i j)<=K->
  l1 (P.scH q T i j-P.sR q T (P.assign i j))<=ε
structure Ge:Prop where
 oZ:P.origin (0,0)=(0,0)
 sP:∀l,0<P.speed l
 motion:∀l,P.tangent l=(P.speed l,B.SP l*P.speed l)
 lower:∃c:R,0<c∧∀l,c<=P.speed l
 upper:∃C:R,0<C∧∀l,B.lV D l->P.speed l<=C
 linear:∀t:N,0<t->Lf (fun n=>P.scale (0,0) (t*n)/P.scale (0,0) n) aT (𝓝 (t:R))
 Ae:∀K:N,∀ε:R,0<ε->∀ᶠ T in aT,P.AU (0,0) T K ε
variable{d:N}(v:B.DO d)
def feature(l:B.Ca):Feature d:=(v l,B.SP l,P.speed l)
def lv(r:F4)(f:Feature d->R):Index->R:=B.cells (fun p=>if B.lV D (B.ra p r) then f (P.feature v (B.ra p r)) else 0)
def kF(f:(F4->Feature d)->R):Index->R:=B.cells (fun p=>if B.se D p then f (P.feature v∘B.ra p) else 0)
structure Gen:Prop where
 bD:∃C:R,0<C∧∀l,∀j,|v l j|<=C
 flags:∀r:F4,∀f:Feature d->R,CT f->
  ∃c:R,Hm (P.lv v r f) c∧((∀x,0<=f x)->∀l,B.role l=r->B.lV D l->0<f (P.feature v l)->0<c)
 marks:∀f:(F4->Feature d)->R,CT f->
  ∃c:R,Hm (P.kF v f) c∧((∀x,0<=f x)->∀p,B.se D p->0<f (P.feature v∘B.ra p)->0<c)
end Ph
end RD
end FL.FR
end
section
open Filter Topology MeasureTheory Finset
section
open scoped Classical
namespace FL.FR.Sw
open Ay
abbrev Pt:=R×R
def segment(n:N):=Icc (-(n:ℤ)) n
lemma gM(n):#(segment n)=2*n+1:=by rw[segment,Int.card_Icc];omega
lemma qr(K R:N)(hR:0<R)(f:ℝ->ℝ)(hf:CT f)
  (hs:∀x,(K:ℝ)<=|x|->f x=0)
  {ε:ℝ}(hε:0<=ε)(he:∀x y,|x-y|<=(R:ℝ)⁻¹->|f x-f y|<=ε):|(∑j∈segment (K*R),f (j/(R:ℝ)))/R-∫x,f x|<=(2*K+1:ℝ)*ε:=Planar.latticeAverages.{0}.1 K R hR f hf hs hε he
def Of{E:Type*}[Norm E](f:E->R)(K:R):Prop:=∀x,K<=‖x‖->f x=0
lemma Of.Cm{E}[NA E][ProperSpace E]
  {f:E->R}{K:R}(h:Of f K):HasCompactSupport f:=by
 apply HasCompactSupport.of_support_subset_isCompact (iC (0:E) K);intro x hx;rw[mB,dz]
 exact lN fun h'=>hx (h x h'.le)
lemma Of.bound{E}[NA E][ProperSpace E]
  {f:E->R}{K:R}(h:Of f K)(hf:CT f):∃B:R,0<B∧∀x,|f x|<=B:=by
 let⟨B,hB⟩:=(iC (0:E) K).exists_bound_of_continuousOn hf.continuousOn;refine⟨max 1 B,(by simp),fun x=>?_⟩
 rcases la ‖x‖ K with hx|hx
 ·simp_all
 rw[h x hx,aZ];simp
section
variable{ι:Type*}{F:Filter ι}{f g:ι->ℝ}{a:ℝ}
abbrev tLm(C)
  (h:∀ε:R,0<ε->∀ᶠ i in F,|f i-a|<=C*ε):=Ci Tc C h
lemma qL(K:N){φ:Pt->ℝ}(hf:CT φ)(hs:Of φ K):Lf (fun R:N=>(∑i∈box 0 (K*R),φ ((R:ℝ)⁻¹•iR i))/(R:ℝ)^2)
   aT (𝓝 (∫x,φ x)):=Planar.latticeAverages.{0}.2.1 K hf hs
end
def Cp(K:N):=(2*K+1:R)^2
lemma aP(K):0<Cp K:=by unfold Cp;positivity
lemma bX(K){R}(hR:0<R)(q):(#(box q (K*R)):ℝ)<=Cp K*(R:ℝ)^2:=by
 rw[card_box,Cp,←mw];push_cast
 apply Pw (by positivity);linarith[show(1:ℝ)<=R by exact_mod_cast hR]
lemma eU{f:Index->ℝ}(hf:∀p,0<=f p)
  {c ε:ℝ}(hm:RM f c)(hc:|c|<=ε)(he:0<ε)(K:N):∀ᶠ R:N in aT,∑p∈box 0 (K*R),f p<=(8*(K+1:ℝ)^2)*ε*(R:ℝ)^2:=Planar.squareMeans.1 hf hm hc he K
def TH(g:N->Index->R):Prop:=(∀ᶠ j in aT,∀p,0<=g j p)∧∀ᶠ j in aT,∃d:R,|d|<=dY j∧RM (g j) d
section
variable{ι:Type*}{F:Filter ι}{q:ι->Index}{R:ι->N}
def aM(q:Index)(R K:N)(u:Index->ℝ):ℝ:=(∑p∈box q (K*R),u p)/(R:ℝ)^2
structure Sca(F:Filter ι)(q:ι->Index)(R:ι->N):Prop where
 lG:Lf R F aT
 thin:∀g,TH g->∀b:N->N,∃j:N->N,Lf j aT aT∧Lf (fun n=>(b (j n):ℝ)/n) aT (𝓝 0)∧∀K,Lf (fun i=>aM (q i) (R i) K (g (j (R i)))) F (𝓝 0)
lemma global:Sca aT (fun _:N=>0) id:=⟨tendsto_id,Planar.squareMeans.2.2.2.2⟩
end
def Px(q:Index)(R:N)(p:Index):Pt:=(R:ℝ)⁻¹•iR (p-q)
lemma il{p q}{k:N}:‖iR (p-q)‖<=k↔p∈box q k:=Planar.latticeAverages.{0}.2.2.1
lemma PX{p q}{K R:N}(hR:0<R):‖Px q R p‖<=K↔p∈box q (K*R):=Planar.latticeAverages.{0}.2.2.2.1 hR
def Rt(q:Index)(R K:N)(u:Index->ℝ)(ψ:Pt->ℝ):=aM q R K fun p=>u p*ψ (Px q R p)
end FL.FR.Sw
end
section
open scoped Classical BigOperators
namespace FL.FR.Sw
open Ay Average
variable{ι:Type*}{F:Filter ι}{q:ι->Index}{R:ι->N}
lemma Sca.raL(s:Sca F q R)
  {u:Index->ℝ}{c M:ℝ}(hu:∀p,|u p|<=M)(hc:Hm u c)
  {K:N}{ψ:Pt->ℝ}(hf:CT ψ)(hs:Of ψ K):Lf (fun i=>Rt (q i) (R i) K u ψ) F (𝓝 (c*(∫x,ψ x))):=Planar.latticeAverages.2.2.2.2 s.lG s.thin hu hc hf hs
end FL.FR.Sw
end
open scoped Classical
namespace FL.FR.Sw
open Ay
abbrev Frm:=Pt≃L[R] Pt
def jac(A:Frm):R:=|(LinearMap.det A.toLinearEquiv.toLinearMap)⁻¹|
lemma jP(A):0<jac A:=abs_pos.2 (iz (dtN A))
lemma inF(A){φ}(h:CT φ):(∫x,φ (A x))=jac A*∫x,φ x:=by
 have he:=integral_map (μ:=volume) (φ:=A.toLinearEquiv.toLinearMap)
  (by fun_prop) (f:=φ) h.aestronglyMeasurable
 rw[Measure.map_linearMap_addHaar_eq_smul_addHaar _ (dtN A),integral_smul_measure,ENNReal.toReal_ofReal (An _),sQ] at he
 exact he.s
def ap(A:Frm)(M:R):N:=⌈‖A.symm.toContinuousLinearMap‖*M⌉₊+1
lemma AD(A){M}{x}(h:‖A x‖<=M):‖x‖<(ap A M:R):=by
 let L:=A.symm.toContinuousLinearMap
 have hL:‖x‖<=‖L‖*‖A x‖:=by simpa[L] using L.le_opNorm (A x)
 apply(hL.t (mulL h (Nm _))).tl;unfold ap
 rw[CA,Nat.cast_one];exact lt_add_of_le_of_pos (lC _) zo
lemma Of.frame{φ}{M}(h:Of φ M)(A)
  {K}(hK:ap A M<=K):Of (φ∘A) K:=by
 intro x hx;apply h;by_contra! h';exact((AD A h'.le).te (Cl.2 hK)).neG hx
variable{ι:Type*}{F:Filter ι}{q:ι->Index}{R:ι->N}{L a δ:ℝ}{S:PH L a δ}{D:S.Data}{B:RD S}
lemma Sca.Hy(s:Sca F q R)
  (P:B.Ph D){u:Index->ℝ}{c M:ℝ}(hu:∀p,|u p|<=M)
  (hc:Hm u c){r:ℝ}{φ:Pt->ℝ}(hf:CT φ)
  (hs:Of φ r){K:N}(hK:ap P.A r<=K):Lf (fun i=>aM (q i) (R i) K fun p=>u p*φ (P.sR (q i) (R i) p)) F (𝓝 ((jac P.A*c)*∫x,φ x)):=by
 have hh:=s.raL hu hc (by fun_prop) (hs.frame P.A hK);simp[Rt,ca,Px,Mp] at hh;rw[inF _ hf,←mA,Mc c] at hh
 exact hh
lemma Sk{P:B.Ph D}{p q}{R:N}(hR:0<R)
  {M:ℝ}(h:‖P.sR q R p‖<=M):p∈box q (ap P.A M*R):=by
 rw[←PX hR];exact(AD P.A (x:=Px q R p) (by rwa[Px,Mp])).le
lemma rK{P:B.Ph D}{p q}{R K:N}(hR:0<R)
  (h:p∈box q (K*R)):‖P.sR q R p‖<=‖P.A.toContinuousLinearMap‖*K:=by
 have he:P.sR q R p=P.A (Px q R p):=by rw[Px,Mp];rfl
 rw[he]
 exact(P.A.toContinuousLinearMap.le_opNorm _).t
  (mulL ((PX hR).2 h) (Nm _))
end FL.FR.Sw
end
section
open Finset EuclideanGeometry Filter Topology
open scoped Classical BigOperators
namespace FL.FR
open Ay
namespace RD.RT
variable{L a δ:ℝ}{S:PH L a δ}{B:RD S}{D:S.Data}(R:B.RT)
lemma fv{A:ℕ->Prop}{p}(hp:0<p)
  (ht:Lf (fun k:ℕ=>𝔼 j∈range k,gate (A j)) aT (𝓝 p)):∀N:ℕ,∃k≥N,A k:=by
 intro N;by_contra! h
 have he (k:ℕ):(𝔼 j∈range k,gate (A j))<=(N:ℝ)/k:=by
  rw[ee,Cd];apply dd _ (by positivity);rw[gs];apply Cl.2
  rw[←Cd N];apply CL;grind
 exact hp.neG (LO ht (NL.const_div_atTop _) he)
abbrev slF(h:B.GD D){i}(hl:B.lV D (B.carrier i)):=fv (A:=fun k=>B.se D (R.pt i k)) (lO (MP S.th (by positivity)) (h.Lr hl)) (((h.all i).cp.transfer (R.cPL D i) (h.RL i)))
include R in
lemma ES(h:B.GD D){l}(hl:B.lV D l):∃p:B.Nd,B.se D p∧B.ra p (B.role l)=l:=by
 obtain⟨k,_,hk⟩:=R.slF h (by rwa[B.cR]) 0;exact⟨_,hk,(R.pT (B.rep l) k).t (B.cR l)⟩
end RD.RT
def Wd(A:Index->Prop)(q:Index)(T C:N):Prop:=∀k:N,T<=k->∀z∈box q (C*k),∃p∈box z (2*k),A p
lemma RM.wide{A}{c}
  (h:RM (fun p=>gate (A p)) c)(hc:0<c)(C):∀ᶠ T in aT,Wd A (0,0) T C:=Planar.frequentSites.1 h hc C
lemma Hm.wide{A}{c}
  (h:Hm (fun p=>gate (A p)) c)(hc:0<c)(C K):∀ᶠ t in Ty K,Wd A t.2.2 t.1 C:=Et.2 (Planar.frequentSites.2 h hc C K)
abbrev Vec:=R×R
lemma nR(x:Vec):‖x‖<=l1 x:=by rw[Prod.norm_def,na,na];exact max_le (l1X _) (l1Y _)
lemma l1LeNorm(x:Vec):l1 x<=2*‖x‖:=by rw[Prod.norm_def,na,na,two_mul];exact Aa (Lx _ _) (lX _ _)
lemma l1Zero:l1 0=0:=by simp[l1]
lemma l1Neg(x:Vec):l1 (-x)=l1 x:=by simp[l1]
lemma l1_pos{x:Vec}(h:x≠0):0<l1 x:=(norm_pos_iff.2 h).te (nR _)
lemma l1Triangle(x y z:Vec):l1 (x-z)<=l1 (x-y)+l1 (y-z):=by simpa using l1Add (x-y) (y-z)
section
variable{ι:Type*}{F:Filter ι}
include ι F
lemma tD{x y}{a b:Vec}
  (hx:Lf x F (𝓝 a))(hy:Lf y F (𝓝 b)):Lf (fun n=>dot (x n) (y n)) F (𝓝 (dot a b)):=(hx.fst_nhds.mul hy.fst_nhds).add (hx.snd_nhds.mul hy.snd_nhds)
lemma tendsto_l1{x}{a:Vec}
  (hx:Lf x F (𝓝 a)):Lf (fun n=>l1 (x n)) F (𝓝 (l1 a)):=hx.fst_nhds.abs.add hx.snd_nhds.abs
lemma tendsto_of_l1{x:ι->Vec}{a:Vec}
  (h:∀ε:R,0<ε->∀ᶠ n in F,l1 (x n-a)<=ε):Lf x F (𝓝 a):=by
 apply Metric.tendsto_nhds.2;intro ε hε;filter_upwards[h _ (Hp hε)] with n hn;rw[de]
 exact((nR _).t hn).tl (Hl hε)
end
lemma vL{x:N->Vec}{K}(h:∀ᶠ n in U,l1 (x n)<=K):Lf x U (𝓝 (limit x)):=by
 apply Lc (isCompact_Icc (a:=(-K,-K)) (b:=(K,K)));filter_upwards[h] with n hn
 have hx:=abs_le.1 ((l1X _).t hn);have hy:=abs_le.1 ((l1Y _).t hn);exact⟨⟨hx.1,hy.1⟩,⟨hx.2,hy.2⟩⟩
lemma ib{p q}{k}(h:p∈box q k):l1 (iR p-iR q)<=2*k:=by
 rw[mem_box] at h
 simp only[l1,iR,Prod.fst_sub,Prod.snd_sub,two_mul];apply Aa
 ·rw[abs_le]
  constructor<;>exact_mod_cast(by omega:_)
 ·rw[abs_le]
  constructor<;>exact_mod_cast(by omega:_)
lemma bo{p q}{k:N}(h:l1 (iR (p-q))<=k):p∈box q k:=by
 have h1:=abs_le.1 ((l1X _).t h)
 have h2:=abs_le.1 ((l1Y _).t h);change-(k:R)<=((p.1-q.1:ℤ):R)∧((p.1-q.1:ℤ):R)<=k at h1
 change-(k:R)<=((p.2-q.2:ℤ):R)∧((p.2-q.2:ℤ):R)<=k at h2;have hh:=by exact_mod_cast h1
 have hv:=by exact_mod_cast h2
 rw[mem_box];omega
def Oc(p:Vec):Index:=(⌊p.1⌋,⌊p.2⌋)
lemma lCG(p):l1 (iR (Oc p)-p)<=2:=by
 have h (x:R):|(⌊x⌋:R)-x|<=1:=abs_le.2
  ⟨by linarith only[Int.lt_floor_add_one x],by linarith only[Int.floor_le x]⟩
 exact(Aa (h _) (h _)).t (by norm_num)
namespace RD
variable{L a δ:ℝ}{S:PH L a δ}(B:RD S)
def CP(p:B.Nd):Vec:=(MH L a)⁻¹•B.u p
def SL(q:Index)(t:R)(p:B.Nd):Vec:=t⁻¹•(B.CP p-iR q)
lemma eE(p):l1 (B.CP p-iR p)<=2:=by
 have hh:=mP S
 have he:B.CP p-iR p=(MH L a)⁻¹•(B.u p-La (MH L a) p):=by
  have hu:La (MH L a) p=MH L a•iR p:=rfl
  rw[hu,Ss,iV hh.ne'];rfl
 rw[he,l1Scl,ao (inv_pos.2 hh),l1Sub,inv_mul_le_iff₀ hh,Mc];exact B.uC p
lemma scE(q){t}(ht:0<t)(p):l1 (B.SL q t p-t⁻¹•iR (p.1-q))<=2/t:=by
 rw[SL,iS,←Ss,uu,l1Scl,ao (inv_pos.2 ht),iq];exact dd (B.eE p) ht.le
end RD
end FL.FR
end
section
open Filter Topology
section
open MeasureTheory Finset
section
open scoped Classical
namespace FL.FR.Sw
open Ay
structure Vw where
 q:Index
 R:N
 j:N
section
open RD
variable{ι:Type*}{F:Filter ι}{L a δ:ℝ}{S:PH L a δ}{B:RD S}{D:S.Data}{G:SH D.tS}{P:B.Ph D}{Y:ι->Vw}{d:N}{v:B.DO d}
def Vw.nodes(w:Vw)(B:RD S)(K:N):FS B.Nd:=Finset.subtype (fun p=>S.aV (S.atIdx B.root p)) (box w.q (K*w.R))
def Vw.pos(w:Vw)(P:B.Ph D)(p:B.Nd):Pt:=P.sR w.q w.R p.1
def Vw.site(w:Vw)(P:B.Ph D)(p:B.Nd):Pt:=P.scS w.q w.R p
def Vw.off(w:Vw)(P:B.Ph D)(l:B.Ca):ℝ:=P.scO w.q w.R l
def Vw.aV(w:Vw)(G:SH D.tS)(B:RD S)(K:N):FS B.Ca:=(((w.nodes B K).filter (fun p=>¬B.bA G w.j p.1)).biUnion fun p=>univ.image (B.ra p)).filter (B.lV D)
def Vw.tH(w:Vw){B:RD S}(J:N)(l:B.Ca):=(w.nodes B J).filter (B.inc l)
variable{w:Vw}{J K:N}
lemma Mn{p}:p∈w.nodes B J↔p.1∈box w.q (J*w.R):=mem_subtype
lemma nCL(w:Vw)(B:RD S)(J)(hr:0<w.R):(#(w.nodes B J):ℝ)<=Cp J*(w.R:ℝ)^2:=by
 apply Ln _ (bX J hr w.q)
 exact Cl.2 (cI Subtype.val
  (fun _ hp=>Mn.1 hp) (by simp))
lemma Ns(w:Vw)(B:RD S)(K:N)(f):∑p∈w.nodes B K,f p=∑p∈box w.q (K*w.R),B.cells f p:=by
 rw[←Sc (s₁:=w.nodes B K) (s₂:=w.nodes B K) (f:=fun p=>B.cells f p.1)
  (g:=f) rfl (by simp)]
 rw[Vw.nodes,sum_subtype_eq_sum_filter];exact sum_subset (fb _ _) fun p hp hn=>dif_neg (by grind)
lemma MA{l}:l∈w.aV G B K↔B.lV D l∧∃i:B.Inc,B.carrier i=l∧i.1∈w.nodes B K∧¬B.bA G w.j i.1.1:=by
 unfold Vw.aV
 simp only[mf,mem_biUnion,mG,mem_univ,true_and];constructor
 ·rintro⟨⟨p,⟨hp,hb⟩,r,hr⟩,hl⟩
  exact⟨hl,(p,r),hr,hp,hb⟩
 rintro⟨hl,⟨p,r⟩,hr,hp,hb⟩;exact⟨⟨p,⟨hp,hb⟩,r,hr⟩,hl⟩
lemma mh{l}{p}:p∈w.tH J l↔p∈w.nodes B J∧B.inc l p:=mf
lemma Vw.tN(w:Vw)(P:B.Ph D){l}{p}
  (h:B.inc l p):(w.site P p).2=B.SP l*(w.site P p).1+w.off P l:=by
 obtain⟨r,rfl⟩:=h
 simp[Vw.site,Vw.off,Ph.scS,Ph.scO,Prod.smul_snd,Prod.smul_fst,sQ,Prod.snd_sub,Prod.fst_sub,P.inc p r];ring
structure Sv(P:B.Ph D)(G:SH D.tS)(F:Filter ι)(Y:ι->Vw):Prop where
 geo:P.Ge
 al:Sca F (fun i=>(Y i).q) (fun i=>(Y i).R)
 late:Lf (fun i=>(Y i).j) F aT
 early:Lf (fun i=>(G.start (Y i).j:ℝ)/(Y i).R) F (𝓝 0)
 small:∀K,Lf (fun i=>aM (Y i).q (Y i).R K fun p=>gate (B.bA G (Y i).j p)) F (𝓝 0)
 Ae:∀K:N,∀ε:ℝ,0<ε->∀ᶠ i in F,P.AU (Y i).q (Y i).R K ε
def Lcc(P:B.Ph D):Prop:=∀K J:N,∀ε:R,0<ε->∀ᶠ x in Ty J,P.AU x.2.2 x.1 K ε
section
variable(h:B.RH G)(hg:P.Ge)
include h hg
lemma slV{q}{R}
  (hs:Sca F q R)
  (ha:∀K:N,∀ε:ℝ,0<ε->∀ᶠ i in F,P.AU (q i) (R i) K ε):∃ν:N->N,Sv P G F (fun i=>⟨q i,R i,ν (R i)⟩):=by
 let⟨ν,hν,hb,hm⟩:=hs.thin _ (⟨.fa fun _ _=>gA _,h.sparse.m fun _ ⟨c,hc,hc'⟩=>⟨c,hc,hc'.1⟩⟩) G.start
 exact⟨ν,hg,hs,hν.cp hs.lG,hb.cp hs.lG,hm,ha⟩
lemma glV:∃ν:N->N,Sv P G aT (fun i=>⟨(0,0),i,ν i⟩):=slV h hg global hg.Ae
abbrev mov(ha:Lcc P)(J):=slV h hg ⟨tY J,(Planar.spatial Ty) (@Et) tY J⟩ (fun K=>ha K J)
end
lemma Sv.mono{F'}(h:Sv P G F Y)(h':F'<=F):Sv P G F' Y:=⟨h.geo,(by
 refine⟨h.al.lG.mono_left h',fun f hf b=>?_⟩;let⟨ν,hν,hb,hh⟩:=h.al.thin f hf b
 exact⟨ν,hν,hb,fun K=>(hh K).mono_left h'⟩),h.late.mono_left h',h.early.mono_left h',fun K=>(h.small K).mono_left h',fun K ε hε=>(h.Ae K ε hε).fm h'⟩
abbrev Sv.lG(h:Sv P G F Y):=h.al.lG
lemma inside{n}{k}:k∈segment n↔|(k:R)|<=n:=by rw[segment,mem_Icc,abs_le];exact_mod_cast Iff.rfl
def stepBound(L:R)(K J:N):=⌈L*(K+(J:R)+2)⌉₊
lemma tx(Z:B.RT){i}{k}
  (hR:0<w.R)(hi:i.1∈w.nodes B K)(hp:Z.pt i k∈w.nodes B J):k∈segment (stepBound L K J*w.R):=by
 have h:|(k:ℝ)|<=L*(‖iR ((Z.pt i k).1-i.1.1)‖+2):=by
  let p:=Z.pt i k;have hm:=mP S;have hL:=(S.pH 0).LP
  have h:=Z.TL i 0 k;rw[bZ,zpow_zero,Equiv.Perm.one_apply] at h;change _<=L*l1 (B.u p-B.u i.1) at h
  have hb:l1 (B.CP p-B.CP i.1)<=2*‖iR (p.1-i.1.1)‖+4:=by
   have hh:=l1Triangle (B.CP p) (iR p) (B.CP i.1)
   have ht:=l1Triangle (iR p) (iR i.1) (B.CP i.1);rw[←iS,←neg_sub (B.CP i.1) (iR i.1),l1Neg] at ht
   linarith only[ht,hh,B.eE p,B.eE i.1,l1LeNorm (iR (p.1-i.1.1))]
  have he:l1 (B.u p-B.u i.1)=MH L a*l1 (B.CP p-B.CP i.1):=by
   rw[CP,CP,←Ss,l1Scl,ao (inv_pos.2 hm),mul_inv_cancel_left₀ hm.ne']
  rw[he] at h;apply lr _ (S.pH 0).pP
  exact h.t ((mulL (mulL hb hm.le)
   hL.le).tq (by unfold MH p;ring))
 have hh:=ma (Mn.1 hp) (mX.1 (Mn.1 hi));have hl:=il.2 hh;rw[inside,cM];apply h.t
 apply Ln _ (mulR (lC _) (CN w.R));have ht:(1:ℝ)<=w.R:=by exact_mod_cast hR
 rw[mA]
 apply mulL _ (S.pH 0).LP.le;grind
lemma thO(Z:B.RT){i}{p}
  (h:B.inc (B.carrier i) p):∃k,Z.pt i k=p:=by
 let⟨r,hr⟩:=h;let⟨k,hk⟩:=Z.So (j:=(p,r)) (i:=i) hr.s;exact⟨k,cA Prod.fst hk⟩
lemma tU(Z:B.RT){i}
  (hR:0<w.R)(hi:i.1∈w.nodes B K)(J:N):w.tH J (B.carrier i)⊆(segment (stepBound L K J*w.R)).image (Z.pt i):=by
 intro p hp;let⟨hp',h⟩:=mh.1 hp;obtain⟨k,rfl⟩:=thO Z h;exact mG.2 ⟨k,tx Z hR hi hp',rfl⟩
lemma thC(Z:B.RT)(l:B.Ca)(hR:0<w.R)(J):#(w.tH J l)<=(2*stepBound L J J+1)*w.R:=by
 rcases(w.tH J l).eq_empty_or_nonempty with h|⟨p,hp⟩
 ·simp[h]
 obtain⟨hp',r,rfl⟩:=mh.1 hp;apply(CL (tU Z (i:=(p,r)) hR hp' J)).t;apply card_image_le.trans
 rw[gM,AM,om,mA];omega
lemma orb(Z:B.RT){i}{N}
  (hR:0<w.R)(hi:i.1∈w.nodes B K)
  (hn:stepBound L K J<=N)(f:B.Nd->ℝ)
  (hs:∀p,p∉w.nodes B J->f p=0):∑p∈w.tH J (B.carrier i),f p=∑k∈segment (N*w.R),f (Z.pt i k):=by
 have hi':Ij (Z.pt i):=Z.Sj i;rw[←sum_image hi'.injOn];apply sum_subset
 ·apply(tU Z hR hi J).t
  apply image_mono;intro k hk;exact inside.2 ((inside.1 hk).t (Cl.2 (NM _ hn)))
 intro p hp hn;obtain⟨k,_,rfl⟩:=mG.1 hp;exact hs _ (fun h=>hn (mh.2 ⟨h,i.2,Z.pT i k⟩))
section
variable(h:B.GD D)(Z:B.RT){i:B.Inc}{k:ℤ}{j:N}(hb:¬B.bA G j i.1.1)(hk:G.start j<=k.natAbs)
include h Z i k j hb hk
lemma moE:‖B.u (Z.pt i k)-B.u i.1-(k:R)•B.vl D (B.carrier i)‖<=|(k:R)| *dY j:=by
 by_cases hn:k=0
 ·simp[hn,Z.ptZ]
 have he:(k:R)•Z.SA i k=B.u (Z.pt i k)-B.u i.1:=by
  ext<;>simp only[RT.SA,RT.At,Prod.smul_fst,Prod.smul_snd,Prod.fst_sub,Prod.snd_sub,sQ]<;>field_simp
 rw[←he,←Ss,nr,na]
 exact mulL ((by
  have ha:=B.Ae G h Z (i:=i) hb hk;rw[Prod.norm_def,na,na];by_cases hn:0<=k
  ·have he:(k.natAbs:ℤ)=k:=by omega
   simpa only[he,Prod.fst_sub,Prod.snd_sub,vl] using max_le ha.xp ha.yp
  have he:-(k.natAbs:ℤ)=k:=by omega
  simpa only[he,Prod.fst_sub,Prod.snd_sub,vl] using max_le ha.xm ha.ym)) (An _)
lemma idE:‖iR ((Z.pt i k).1-i.1.1)-(k:R)•((MH L a)⁻¹•B.vl D (B.carrier i))‖<=4+(MH L a)⁻¹*(|(k:R)| *dY j):=by
 let p:=Z.pt i k;have hh (q:B.Nd):‖B.CP q-iR q‖<=2:=(nR _).t (B.eE q)
 let c:=(k:R)•((MH L a)⁻¹•B.vl D (B.carrier i))
 have hd:‖B.CP p-B.CP i.1-c‖<=(MH L a)⁻¹*(|(k:R)| *dY j):=by
  unfold c CP
  rw[smul_comm (k:R),←Ss,←Ss,nr,na,ao (inv_pos.2 (mP S))]
  exact mulL (moE h Z hb hk) (inv_nonneg.2 (mP S).le)
 rw[iS];have hs:iR p-iR i.1-c=((B.CP i.1-iR i.1)-(B.CP p-iR p))+(B.CP p-B.CP i.1-c):=by abel
 change ‖iR p-iR i.1-c‖<=_;rw[hs]
 exact(norm_add_le _ _).t (Aa
  ((norm_sub_le _ _).t (by grind)) hd)
end
def rY(w:Vw)(P:B.Ph D)(i:B.Inc)(t:R):=w.site P i.1+t•P.tangent (B.carrier i)
def AN(w:Vw)(G:SH D.tS)(K:N){B:RD S}(b:B.Inc):Prop:=B.lV D (B.carrier b)∧b.1∈w.nodes B K∧¬B.bA G w.j b.1.1
lemma aH{l}:l∈w.aV G B K↔∃b:B.Inc,B.carrier b=l∧AN w G K b:=by
 rw[MA];constructor
 ·rintro⟨hl,b,rfl,hb,hb'⟩
  exact⟨b,rfl,hl,hb,hb'⟩
 rintro⟨b,rfl,hl,hb,hb'⟩;grind
lemma yr(hg:P.Ge)(w)(b)(t):rY w P b t=((w.site P b.1).1+t*P.speed (B.carrier b),B.SP (B.carrier b)*((w.site P b.1).1+t*P.speed (B.carrier b))+w.off P (B.carrier b)):=by
 have he:=w.tN P (B.iA b.1 b.2)
 change(w.site P b.1).2=B.SP (B.carrier b)*(w.site P b.1).1+w.off P (B.carrier b) at he;rw[rY,hg.motion]
 ext<;>simp only[Prod.fst_add,Prod.snd_add,Prod.smul_fst,Prod.smul_snd,sQ,he];ring
def rh(A:Frm)(K:N):R:=‖A.toContinuousLinearMap‖*K+1
lemma eH(A)(K):0<rh A K:=by unfold rh;positivity
namespace Sv
variable(s:Sv P G F Y)
include s
lemma pos:∀ᶠ i in F,0<(Y i).R:=s.lG.ev (eg 0)
lemma inv:Lf (fun i=>((Y i).R:ℝ)⁻¹) F (𝓝 0):=iN.cp s.lG
abbrev scale:=(s.Ae 1 1 zo).m fun _ h=>h.positive
lemma close(K){ε}(he:0<ε):∀ᶠ i in F,∀p∈(Y i).nodes B K,dist ((Y i).site P p) ((Y i).pos P p)<=ε:=by
 filter_upwards[s.Ae K ε he] with i hi;intro p hp;rw[de];exact(nR _).t (hi.site p (.inl (Mn.1 hp)))
lemma bD(K):∀ᶠ i in F,∀p∈(Y i).nodes B K,‖(Y i).site P p‖<=rh P.A K:=by
 filter_upwards[s.close K zo,s.pos] with i hi hr;intro p hp;have ht:=nN ((Y i).site P p) ((Y i).pos P p)
 rw[←de] at ht;have hu:‖(Y i).pos P p‖<=‖P.A.toContinuousLinearMap‖*K:=rK hr (Mn.1 hp);unfold rh;grind
lemma OB(K):∀ᶠ i in F,∀l∈(Y i).aV G B K,|(Y i).off P l|<=(1+L)*rh P.A K:=by
 filter_upwards[s.bD K] with i hi
 intro l hl;obtain⟨b,rfl,hb⟩:=aH.1 hl;have hk:=hi _ hb.2.1;have he:=(Y i).tN P (B.iA b.1 b.2)
 change _=B.SP (B.carrier b)*_+(Y i).off P (B.carrier b) at he;rw[←sub_eq_iff_eq_add'.2 he,AM,om]
 apply(AS _ _).t;rw[Am]
 exact Aa ((snd_le _).t hk)
  (MM (B.sB _) ((fst_le _).t hk) (An _) (S.pH 0).LP.le)
lemma progress(Z:B.RT)(K N:ℕ){ε}(he:0<ε):∀ᶠ i in F,∀b:B.Inc,AN (Y i) G K b->∀k∈segment (N*(Y i).R),G.start (Y i).j<=Int.natAbs k->dist ((Y i).pos P (Z.pt b k)) (rY (Y i) P b (k/(Y i).R))<=ε:=by
 have hh:=((s.inv.cm 4).add (((dZ.cp s.late).cm (N:ℝ)).cm
  (MH L a)⁻¹)).cm ‖P.A.toContinuousLinearMap‖
 simp[mul_zero,add_zero] at hh
 filter_upwards[s.pos,s.close K (Hp he),hh.ev (gx (Hp he))]
  with i hr hc h
 intro b hb k hk hk'
 have hu:‖(Y i).pos P (Z.pt b k)-(Y i).pos P b.1-((k:ℝ)/(Y i).R)•P.tangent (B.carrier b)‖<=‖P.A.toContinuousLinearMap‖*(4/((Y i).R:ℝ)+(MH L a)⁻¹*(N*dY (Y i).j)):=by
  let w:=Y i;have hr:0<(w.R:ℝ):=by exact_mod_cast hr
  let c:=(MH L a)⁻¹•B.vl D (B.carrier b)
  let z:=iR ((Z.pt b k).1-b.1.1)-(k:ℝ)•c
  have he:w.pos P (Z.pt b k)-w.pos P b.1-((k:ℝ)/w.R)•P.tangent (B.carrier b)
    =P.A ((w.R:ℝ)⁻¹•z):=by
   unfold z Vw.pos Ph.sR Ph.tangent c
   rw[←Ss,←mS,←iS,uu,Mp P.A (w.R:ℝ)⁻¹,mS,Mp P.A (k:ℝ),Ss,sS,div_eq_inv_mul]
  rw[he];apply(P.A.toContinuousLinearMap.le_opNorm _).t;apply mulL _ (Nm _)
  rw[nr,na,ao (inv_pos.2 hr),←div_eq_inv_mul,Di hr];apply(idE P.good Z hb.2.2 hk').t;have hb':=inside.1 hk
  rw[cM] at hb';rw[AM,divC _ hr.ne',mA,uL (N:ℝ)]
  exact Aa LR (mulL
   (mulR hb' (dP _).le) (inv_nonneg.2 (mP S).le))
 have hv:=hc _ hb.2.1;rw[dist_comm,de] at hv;rw[de,rY,←sub_sub];rw[DQ (4:ℝ)] at hu
 let a:=(Y i).pos P (Z.pt b k);let b1:=(Y i).pos P b.1;let b2:=(Y i).site P b.1
 let z:=((k:ℝ)/(Y i).R)•P.tangent (B.carrier b);change ‖a-b2-z‖<=ε;rw[show a-b2-z=a-b1-z+(b1-b2) by abel]
 exact(norm_add_le _ _).t (by grind)
end Sv
def vi(f:Pt->R)(m h:R):R:=∫x:R,f (x,m*x+h)
lemma ryn(hg:P.Ge)(f)(w)(b):P.speed (B.carrier b)*(∫t,f (rY w P b t))=vi f (B.SP (B.carrier b)) (w.off P (B.carrier b)):=by
 let l:=B.carrier b;let g:=fun x=>f (x,B.SP l*x+w.off P l)
 have he (t:R):f (rY w P b t)=g ((w.site P b.1).1+t*P.speed l):=by rw[yr hg]
 simp[he];have hi:=Measure.integral_comp_mul_right (fun x=>g ((w.site P b.1).1+x)) (P.speed l)
 rw[integral_add_left_eq_self,sQ,ao (inv_pos.2 (hg.sP l))] at hi;rw[hi]
 exact mul_inv_cancel_left₀ (hg.sP l).ne' _
lemma ryS(s:Sv P G F Y)(K J){M}{f}(hf:Of f M):∃N:ℕ,stepBound L K J<=N∧∀ᶠ i in F,∀b:B.Inc,AN (Y i) G K b->Of (f∘rY (Y i) P b) N:=by
 obtain⟨c,hc,hl⟩:=s.geo.lower;obtain⟨N,hN⟩:=eG ((M+rh P.A K)/c);refine⟨max N (stepBound L K J),lX _ _,?_⟩
 filter_upwards[s.bD K] with i hi;intro b hb t ht;apply hf;have ha:=(fst_le _).t (hi _ hb.2.1)
 have hn:(N:R)<=|t|:=(Cl.2 (Lx _ _)).t ht
 have hu:M+rh P.A K<=|t*P.speed (B.carrier b)|:=by
  rw[Am,ao (s.geo.sP _)]
  exact((DI hc).1 hN).le.trans
   (by bound)
 apply Ln _ (fst_le _);rw[yr s.geo];grind
lemma NB(h:P.Ge):∃C:R,0<C∧∀l,B.lV D l->P.speed l<=C∧‖P.tangent l‖<=C:=by
 let⟨C,hC,hc⟩:=h.upper
 refine⟨L*C,MP (S.pH 0).LP hC,fun l hl=>?_⟩;have hh:=(hc l hl).t (lu hC.le ((S.pH 0).one_le));refine⟨hh,?_⟩
 rw[h.motion,Prod.norm_def];simp only[na,Am,ao (h.sP l)]
 exact max_le hh (MM (B.sB _) (hc l hl)
  (h.sP _).le (S.pH 0).LP.le)
lemma ryQ(s:Sv P G F Y)(K N:ℕ){M}{f}
  (hc:CT f)(hf:Of f M){ε}(he:0<ε):∀ᶠ i in F,∀b:B.Inc,AN (Y i) G K b->Of (f∘rY (Y i) P b) N->|(∑k∈segment (N*(Y i).R),f (rY (Y i) P b (k/(Y i).R)))/(Y i).R-(∫t,f (rY (Y i) P b t))|<=(2*N+1:ℝ)*ε:=by
 let⟨C,_,hC⟩:=NB s.geo
 let⟨η,hη,hh⟩:=Metric.uniformContinuous_iff.1
  (hf.Cm.uniformContinuous_of_continuous hc) ε he
 have h:=s.inv.mc C;rw[zero_mul] at h;filter_upwards[s.pos,h.ev (gx hη)] with i hi hr;intro b hb hs
 have hcont:CT (f∘rY (Y i) P b):=hc.cp (by unfold rY;fun_prop)
 refine qr N _ hi _ hcont (fun t ht=>hs t ht) he.le ?_;intro x y hxy;rw[←Dq];apply lF;apply hh
 rw[rY,rY,dist_add_left,de,←sub_smul,nr,na];exact(MM hxy (hC _ hb.1).2 (Nm _) (by positivity)).tl hr
end
lemma Es{N R t}(hR:0<R){ε C}(he:0<=ε)(hC:0<=C)
  (f g:ℤ->ℝ)(hf:∀k,|f k|<=C)(hg:∀k,|g k|<=C)
  (h:∀k∈segment (N*R),t<=Int.natAbs k->|f k-g k|<=ε):|(∑k∈segment (N*R),f k)/R-(∑k∈segment (N*R),g k)/R|<=(2*N+1:ℝ)*ε+((2*t+1:ℝ)/R)*(2*C):=by
 let S:=segment (N*R);let T:=S.filter fun k=>k.natAbs<t
 have ht:T⊆segment t:=by intro k hk;have hh:=(mf.1 hk).2;rw[segment,mem_Icc];omega
 have hu:(#T:ℝ)<=2*t+1:=by exact_mod_cast(CL ht).tq (gM _)
 have hs:(#S:ℝ)<=(2*N+1:ℝ)*R:=by
  rw[show S=_ from rfl,gM];push_cast
  linarith[show(1:ℝ)<=R by exact_mod_cast hR]
 rw[←SD,av,ao (by positivity:0<(R:ℝ)),←Sd,Di (by positivity:0<(R:ℝ))];apply(AB _ _).t
 refine Ln (b:=∑k∈S,(ε+if k.natAbs<t then 2*C else 0)) ?_ ?_
 ·apply su
  grind
 rw[Sa,←sf,sK,sK,nE,nE]
 exact(Aa (mulR hs he)
  (mulR hu (by positivity:0<=2*C))).tq (by field_simp)
open RD
variable{ι:Type*}{F:Filter ι}{L a δ:ℝ}{S:PH L a δ}{B:RD S}{D:S.Data}{G:SH D.tS}{P:B.Ph D}{Y:ι->Vw}{d:N}{v:B.DO d}{w:Vw}{J K:N}
def VS(w:Vw)(P:B.Ph D)(J:N)(f:Pt->ℝ)
  (l:B.Ca):ℝ:=P.speed l*((∑p∈w.tH J l,f (w.pos P p))/w.R)
lemma Sv.erl(s:Sv P G F Y):Lf (fun i=>(2*(G.start (Y i).j:ℝ)+1)/(Y i).R) F (𝓝 0):=by
 have h:=(s.early.cm 2).add s.inv;simp at h;exact h.congr (by grind)
lemma Sv.integrate(s:Sv P G F Y)(Z:B.RT)(K)
  {M}{f}(hc:CT f)(hf:Of f M)
  (hj:ap P.A M<=J){ε}(hε:0<ε):∀ᶠ i in F,∀l∈(Y i).aV G B K,|VS (Y i) P J f l-vi f (B.SP l) ((Y i).off P l)|<=ε:=by
 obtain⟨C,hC,hc'⟩:=s.geo.upper;obtain⟨N,hN,hs⟩:=ryS s K J hf;obtain⟨B0,hB,hf'⟩:=hf.bound hc;let W:=(2*N+1:ℝ)
 have hw:0<W:=by grind
 obtain⟨e,he,hsmall⟩:=small_mul hε (C*(W+2*B0+W))
 obtain⟨η,hη,hd⟩:=Metric.uniformContinuous_iff.1
  (hf.Cm.uniformContinuous_of_continuous hc) e he
 filter_upwards[s.pos,s.erl.ev (gx he),hs,s.progress Z K N (Hp hη),ryQ s K N hc hf he] with i hr ht hs' hp hu
 intro l hl;obtain⟨b,rfl,hb⟩:=aH.1 hl;have hv:=hu b hb (hs' b hb);let z (k:ℤ):=(Y i).pos P (Z.pt b k)
 let a (k:ℤ):=rY (Y i) P b (k/(Y i).R)
 have hh:∀k∈segment (N*(Y i).R),G.start (Y i).j<=Int.natAbs k->|f (z k)-f (a k)|<=e:=by
  intro k hk hk'
  rw[←Dq];grind
 have hx:=Es hr he.le hB.le (fun k=>f (z k)) (fun k=>f (a k))
  (fun _=>hf' _) (fun _=>hf' _) hh
 have hd':=hx.t (Aa LR
  (mulR (lF ht) (by positivity:0<=2*B0)))
 rw[VS,←ryn s.geo f (Y i) b,←Ml,Am,ao (s.geo.sP _),orb Z hr hb.2.1 hN _ ((fun p hp=>by
   apply hf;by_contra! h
   exact hp (Mn.2 (bm (NM _ hj) (Sk hr h.le)))))]
 refine Ln (MM (hc' _ hb.1) ((aL _ _ _).t (Aa hd' hv))
  (An _) hC.le) ?_
 grind
def rl(B:RD S)(I:FS B.Ca)(r:F4):FS B.Ca:=I.filter fun l=>B.role l=r
lemma Mr{I}{l}{r}:l∈rl B I r↔l∈I∧B.role l=r:=mf
lemma rU(I:FS B.Ca)(f:B.Ca->R):(∑l∈I,f l)=∑r:F4,∑l∈rl B I r,f l:=by simp[rl,sf];rw[sum_comm (s:=univ)];simp
lemma um(w:Vw)(J:N)(I)(r:F4)
  (f:B.Ca->B.Nd->R):∑l∈rl B I r,∑p∈w.tH J l,f l p=∑p∈w.nodes B J,if B.ra p r∈I then f (B.ra p r) p else 0:=by
 simp[Vw.tH,sf];rw[sum_comm];apply Sc rfl;intro p _
 have he (l)(hl:l∈rl B I r):B.inc l p↔B.ra p r=l:=by let⟨_,rfl⟩:=Mr.1 hl;exact⟨B.ir,fun h=>⟨_,h⟩⟩
 refine Eq.trans (Sc rfl (fun l hl=>if_congr (he _ hl) rfl rfl)) ?_;simp[sum_ite_eq,Mr,B.rA,and_true]
lemma Oh(w:Vw)(J)(I:FS B.Ca):∑l∈I,(#(w.tH J l):R)<=4*(#(w.nodes B J):R):=by
 rw[rU]
 have hh (r:F4):∑l∈rl B I r,(#(w.tH J l):R)<=#(w.nodes B J):=by
  simpa using
   (show(∑l∈rl B I r,∑ _p∈w.tH J l,(1:R))<=∑ _p∈w.nodes B J,(1:R) by
     rw[um w J I r (fun _ _=>(1:R))]
     exact su (by grind))
 simpa using su (s:=univ) (fun r _=>hh r)
lemma Sv.count(s:Sv P G F Y)(Z:B.RT)(K):∃C:ℝ,0<C∧∀ᶠ i in F,(#((Y i).aV G B K):ℝ)<=C*(Y i).R:=by
 let⟨J,hj⟩:=(show ∃J:N,∀ᶠ i in F,∀l∈(Y i).aV G B K,(Y i).R<=#((Y i).tH J l) from by
  let⟨C,hC,hc⟩:=NB s.geo
  refine⟨ap P.A (1+(rh P.A K+2*C)),?_⟩
  filter_upwards[s.pos,s.bD K,s.progress Z K 2 zo,s.early.ev (gx zo)] with i hi hb hp ht;intro l hl
  obtain⟨b,rfl,hb'⟩:=aH.1 hl;let R:=(Y i).R;have hr:0<(R:ℝ):=by exact_mod_cast hi
  have hstart:=by exact_mod_cast(div_lt_one hr).1 ht
  rw[←Cd (Y i).R];apply cI (fun k:N=>Z.pt b ((R+k:N):ℤ))
  ·intro k hk
   have hk':=mem_range.1 hk;have hn:((R+k:N):ℤ)∈segment (2*R):=by rw[segment,mem_Icc];omega
   have he:=hp b hb' _ hn (by omega);rw[Int.cast_natCast,de] at he
   refine mh.2 ⟨Mn.2 (Sk hi ?_),b.2,Z.pT _ _⟩
   exact(sub_le_iff_le_add.1 (nN ((Y i).pos P (Z.pt b ((R+k:N):ℤ))) (rY (Y i) P b ((R+k:N)/(R:ℝ))))).t (Aa he (by
    refine(norm_add_le _ _).t (Aa (hb _ hb'.2.1) ?_);rw[nr,na,Ao (by positivity:0<=((R+k:N):ℝ)/R)]
    exact MM ((Di hr).2 (by exact_mod_cast(by omega:R+k<=2*R))) (hc _ hb'.1).2 (Nm _) (by norm_num)))
  ·intro a _ c _ he
   have hz:=Z.Sj b he;omega)
 refine⟨4*Cp J,MP (by norm_num) (aP J),?_⟩;filter_upwards[hj,s.pos] with i hi hr
 apply lr _ (by positivity:0<((Y i).R:ℝ));rw[←nE,←sK];refine(su (fun l hl=>Cl.2 (hi l hl))).t ?_
 apply(Oh (Y i) J _).t;exact(mulL (nCL _ B J hr) (by norm_num:(0:ℝ)<=4)).tq (by ring)
def Pa(u:Index->R):=limUnder aT fun n:N=>Rg u true true n n
lemma Mv{u:Index->R}{c}(h:RM u c):Pa u=c:=by
 apply Tendsto.limUnder_eq;apply Metric.tendsto_nhds.2
 intro ε hε;let⟨m,hm⟩:=h true true ε hε;aesop
def Ft(f:Feature d->R)(t:Feature d):R:=max 0 t.2.2*f t
lemma cF{f:Feature d->R}(hf:CT f):CT (Ft f):=by unfold Ft;fun_prop
lemma Sf(hg:P.Ge)(v:B.DO d)(f)
  (l:B.Ca):Ft f (P.feature v l)=P.speed l*f (P.feature v l):=by
 unfold Ft Ph.feature;rw[max_eq_right (hg.sP l).le]
def iy(P:B.Ph D)(v:B.DO d)(r:F4)
  (f:Feature d->R):R:=jac P.A*Pa (P.lv v r (Ft f))
section
variable(hg:P.Ge)(hv:P.Gen v)
include hg hv
lemma Iy
  {r}{f}(hf:CT f)(hn:∀t,0<=f t)
  {l}(hr:B.role l=r)(hl:B.lV D l)(hp:0<f (P.feature v l)):0< iy P v r f:=by
 let⟨c,hc,h⟩:=hv.flags r _ (cF hf);rw[iy,Mv hc.1];apply MP (jP _)
 apply h (fun t=>mN (Lx _ _) (hn t)) l hr hl;rw[Sf hg];exact MP (hg.sP _) hp
lemma ftBd:∃C:R,0<C∧∀l,B.lV D l->‖P.feature v l‖<=C:=by
 let⟨C,hC,hc⟩:=hv.bD;let⟨M,hM,hm⟩:=hg.upper
 refine⟨(max C (max L M)),(by order),fun l hl=>?_⟩;unfold Ph.feature;simp only[Prod.norm_def,na]
 exact max_le ((PN (by order)).2
  fun j=>(hc l j).t (Lx _ _)) (Ln (max_le_max (B.sB _) ((ao (hg.sP l)).trans_le
  (hm l hl))) (lX _ _))
lemma atB
  {f}(hf:CT f):∃C:R,0<C∧∀l,B.lV D l->|f (P.feature v l)|<=C:=by
 let⟨c,_,hc⟩:=ftBd hg hv;let⟨M,hM⟩:=(iC (0:Feature d) c).exists_bound_of_continuousOn hf.continuousOn
 refine⟨max 1 M,(by simp),fun l hl=>?_⟩;exact(hM _ (by rw[mB,dz];exact hc l hl)).t (lX _ _)
lemma vF
  {f}(hf:CT f)(r):∃C:R,0<C∧∀p,|P.lv v r f p|<=C:=by
 let⟨M,hM,hm⟩:=atB hg hv hf;refine⟨M,hM,fun p=>?_⟩;unfold Ph.lv cells;grind
end
lemma lFV(hg:P.Ge)(v)(r)
  (f:Feature d->R)(p):P.lv v r (Ft f) p.1=if B.lV D (B.ra p r) then P.speed (B.ra p r)*f (P.feature v (B.ra p r))
  else 0:=by rw[Ph.lv,ND,Sf hg]
lemma Sv.lvL(s:Sv P G F Y)(hv:P.Gen v)
  (r:F4){f}(hf:CT f)
  {M:ℝ}{ψ:Pt->ℝ}(hψ:CT ψ)(hs:Of ψ M)
  (hk:ap P.A M<=K):Lf (fun i=>aM (Y i).q (Y i).R K fun p=>P.lv v r (Ft f) p*ψ (P.sR (Y i).q (Y i).R p))
   F (𝓝 (iy P v r f*∫x,ψ x)):=by
 let⟨C,_,hb⟩:=vF s.geo hv (cF hf) r;let⟨c,hc,_⟩:=hv.flags r _ (cF hf);rw[iy,Mv hc.1]
 exact s.al.Hy P hb hc hψ hs hk
def lines(w:Vw)(G:SH D.tS)(B:RD S)(K:N)(r:F4):=rl B (w.aV G B K) r
lemma ML{r}{l}:l∈lines w G B K r↔l∈w.aV G B K∧B.role l=r:=Mr
def Fa(w:Vw)(G:SH D.tS)(P:B.Ph D)
  (v:B.DO d)(K:N)(r:F4)(f:Feature d->R)(ψ:Pt->R)
  (p:Index):R:=B.cells (fun b=>if B.ra b r∈w.aV G B K then
   P.speed (B.ra b r)*f (P.feature v (B.ra b r))*ψ (w.pos P b)
  else 0) p
lemma fu(w:Vw)(G:SH D.tS)(P:B.Ph D)
  (v:B.DO d)(K:N)(r:F4)(f)(ψ:Pt->ℝ):(∑l∈lines w G B K r,f (P.feature v l)*VS w P K ψ l)/w.R=aM w.q w.R K (Fa w G P v K r f ψ):=by
 let W:=fun(l:B.Ca)(p:B.Nd)=>P.speed l*f (P.feature v l)*ψ (w.pos P p);unfold aM Fa;rw[←Ns,←um w K _ r W]
 unfold lines W VS;simp[←Mu,sq (w.R:ℝ),div_mul_eq_div_div,sum_div]
 exact Sc rfl fun _ _=>by rw[←sum_div];ring
lemma flC(hg:P.Ge)(w)(G)
  (v)(K)(r)(f:Feature d->ℝ)(ψ:Pt->ℝ)
  {C M}(hc:0<=C)(hm:0<=M)(hu:∀p,|P.lv v r (Ft f) p|<=C)
  (hψ:∀x,|ψ x|<=M)(p)(hp:p∈box w.q (K*w.R)):|Fa w G P v K r f ψ p-P.lv v r (Ft f) p*ψ (P.sR w.q w.R p)|<=(C*M)*gate (B.bA G w.j p):=by
 by_cases hh:S.aV (S.atIdx B.root p)
 ·let b:B.Nd:=⟨p,hh⟩
  change|Fa w G P v K r f ψ b.1-P.lv _ _ _ b.1*ψ (w.pos P b)|<=_;rw[Fa,ND];by_cases h:B.ra b r∈w.aV G B K
  ·rw[ip h,lFV hg,ip (MA.1 h).1,bf,aZ]
   exact mN (mN hc hm) (gA _)
  rw[iG h,zero_sub,abs_neg];by_cases hb:B.bA G w.j p
  ·rw[gO hb,mo,Am]
   bound
  rw[lFV hg,iG (fun h'=>h (MA.2 ⟨h',(b,r),rfl,Mn.2 hp,hb⟩)),zero_mul,aZ];exact mN (mN hc hm) (gA _)
 simp only[Fa,Ph.lv,cells,dif_neg hh,zero_mul,bZ,aZ];exact mN (mN hc hm) (gA _)
lemma Sv.sL(s:Sv P G F Y)(hv:P.Gen v)
  (r){f}(hf:CT f)
  {M}{ψ}(hψ:CT ψ)(hs:Of ψ M)
  (hk:ap P.A M<=K):Lf (fun i=>(∑l∈lines (Y i) G B K r,f (P.feature v l)*VS (Y i) P K ψ l)/(Y i).R)
   F (𝓝 (iy P v r f*∫x,ψ x)):=by
 let⟨C,hC,hc⟩:=vF s.geo hv (cF hf) r;let⟨B0,hB,hb⟩:=hs.bound hψ
 refine Ci (s.lvL hv r hf hψ hs hk) (C*B0) fun ε he=>?_;filter_upwards[(s.small K).ev (gx he)] with i hi
 rw[fu];apply Ln _ (mulL (lF hi) (MP hC hB).le);unfold aM;rw[←SD,av,Ao (sN ((Y i).R:ℝ)),←Md]
 apply dd _ (sN _);rw[←Sd,Mu]
 exact(AB _ _).t (su
  (flC s.geo (Y i) G v K r f ψ hC.le hB.le hc hb))
lemma Sv.lns(s:Sv P G F Y)(Z:B.RT)(K):∃C:ℝ,0<C∧∀ᶠ i in F,∀r,(#(lines (Y i) G B K r):ℝ)<=C*(Y i).R:=by
 let⟨C,hC,hc⟩:=s.count Z K;exact⟨C,hC,hc.m fun _ hi r=>(Cl.2 (card_filter_le _ (fun l=>B.role l=r))).t hi⟩
end FL.FR.Sw
end
section
open scoped Classical BigOperators
namespace FL.FR.Sw
open Ay
def Pf(A:N->Prop)(n:N):=#((range n).filter A)
lemma pq(A)(n):(Pf A n:R)=(𝔼 k∈range n,gate (A k))*n:=by
 rw[ee,gs,Cd];by_cases hn:n=0
 ·simp[hn,Pf]
 rw[divC _ (by positivity:(n:R)≠0)];rfl
lemma pF{A}{p ε}{a b}
  (ha:|(𝔼 k∈range a,gate (A k))-p|<=ε)
  (hb:|(𝔼 k∈range b,gate (A k))-p|<=ε):p*((b:R)-a)-ε*((b:R)+a)<=#((Ico a b).filter A):=by
 have hh:((Pf A b:R)-Pf A a)<=#((Ico a b).filter A):=by
  rw[sub_le_iff_le_add];rw[←CA];apply Cl.2
  apply Ln _ (card_union_le _ _);apply CL;grind
 apply Ln _ hh;rw[pq,pq]
 linarith only[mulR (abs_le.1 ha).2 (CN (α:=R) a),mulR (abs_le.1 hb).1 (CN (α:=R) b)]
lemma psv{T R N:ℕ}{u t p c e:ℝ}(hR:0<R)
  (ht:0<t)(hT:(T:ℝ)<=t/4*R)(hn:8<=t*R)
  (hc:0<c)(hp:c<=p)(he:0<=e)(hsmall:e*(2*N)<=c*t/16)
  (hu:0<=u)(hN:u+t<=N)(A:ℕ->Prop)
  (h:∀k≥T,|(𝔼 j∈range k,gate (A j))-p|<=e):∃V:FS ℕ,c*t/8*R<=#V∧∀k∈V,T<=k∧u*R<=k∧(k:ℝ)+1<=(u+t)*R∧A k:=by
 let a:=⌈(u+t/4)*R⌉₊;let b:=⌈(u+3*t/4)*R⌉₊;have ha:(u+t/4)*R<=a:=lC _;have hb:(u+3*t/4)*R<=b:=lC _
 have ha':(a:ℝ)<(u+t/4)*R+1:=(by bound);have hb':(b:ℝ)<(u+3*t/4)*R+1:=(by bound)
 have ha'':T<=a:=Cl (α:=ℝ)|>.mp
  (by nlinarith)
 have hab:(b:ℝ)-a>=t/4*R:=by linarith
 refine⟨(Ico a b).filter A,?_,?_⟩
 ·have hh:(b:ℝ)+a<=2*N*R:=by nlinarith
  apply Ln _ (pF (h a ha'') (h b (ha''.t (Cl (α:=ℝ)|>.mp (by linarith)))))
  linarith only[(MM hp hab (by positivity) (hc.te hp).le),mulL hh he,mulR hsmall (CN (α:=ℝ) R),mN hc.le (show 0<=t*R by positivity)]
 intro k hk;obtain⟨hk,hk'⟩:=mf.1 hk;obtain⟨ha1,hb1⟩:=mem_Ico.1 hk
 exact⟨ha''.t ha1,by linarith[Cl (α:=ℝ)|>.mpr ha1],by linarith[show(k:ℝ)+1<=b by exact_mod_cast hb1],hk'⟩
open RD
variable{ι:Type*}{F:Filter ι}{L a δ:ℝ}{S:PH L a δ}{B:RD S}{D:S.Data}{G:SH D.tS}{P:B.Ph D}{Y:ι->Vw}{d:N}{v:B.DO d}{w:Vw}{J K:N}
def Sx(u:R)(n:N):ℤ:=if 0<=u then n else-(n:ℤ)-1
lemma sh{u t:ℝ}{k T N R:ℕ}(hR:0<R)
  (hN:|u|+t<=N)(hk:T<=k)(ha:|u| *R<=k)(hb:(k:ℝ)+1<=(|u|+t)*R):Sx u k∈segment (N*R)∧T<=(Sx u k).natAbs∧|(Sx u k:ℝ)/R-u|<=t:=by
 have hr:0<(R:ℝ):=by exact_mod_cast hR
 have hh:=by exact_mod_cast hb.t (mulR hN hr.le)
 unfold Sx
 rw[segment,mem_Icc,abs_le,le_sub_iff_add_le,sub_le_iff_le_add,Li hr,Di hr];split_ifs with h
 ·rw[Ao h] at ha hb
  refine⟨by omega,by omega,?_⟩;push_cast;grind
 rw[abs_of_neg (ln h)] at ha hb;refine⟨by omega,by omega,?_⟩;push_cast;grind
lemma stI(h:B.GD D)(Z:B.RT){i:B.Inc}
  (hi:AN w G K i){N:ℕ}{u t:ℝ}
  (hr:0<w.R)(ht:0<t)(hu:|u|+t<=N)(hn:8<=t*w.R)
  (hT:(G.start w.j:ℝ)<=t/4*w.R)
  (hs:dY w.j*(2*N)<=PH.threshold L δ*t/16):∃V:FS ℤ,PH.threshold L δ*t/8*w.R<=#V∧∀k∈V,k∈segment (N*w.R)∧G.start w.j<=Int.natAbs k∧|(k:ℝ)/w.R-u|<=t∧B.se D (Z.pt i k):=by
 let A (n:ℕ):=B.se D (Z.pt i (Sx u n))
 have he (k:ℕ)(hk:G.start w.j<=k):|(𝔼 j∈range k,gate (A j))-B.rt D (B.carrier i)|<=dY w.j:=by
  have hh:=B.Ae G h Z (i:=i) hi.2.2 hk;by_cases h:0<=u
  ·simpa only[A,Sx,ip h,RT.Nu] using hh.cp
  simpa only[A,Sx,iG h,RT.nU] using hh.cm
 have hp:PH.threshold L δ<=B.rt D (B.carrier i):=by
  refine Ln ?_ (h.Lr hi.1)
  exact lR S.th.le
   (by grind)
 let⟨W,hw,hm⟩:=psv hr ht hT hn S.th hp (dP w.j).le
  hs (An u) hu A he
 refine⟨W.image (Sx u),by rwa[card_image_of_injective _ ((by intro i j h;unfold Sx at h;omega))],?_⟩
 intro k hk;obtain⟨n,h,rfl⟩:=mG.1 hk;obtain⟨hk,ha,hb,hc⟩:=hm n h;obtain⟨hd,hf,hg⟩:=sh hr hu hk ha hb;tauto
lemma Sv.steps(s:Sv P G F Y)(Z:B.RT)(K N:ℕ){t}(ht:0<t):∀ᶠ i in F,∀b:B.Inc,AN (Y i) G K b->∀u:ℝ,|u|+t<=N->∃V:FS ℤ,PH.threshold L δ*t/8*(Y i).R<=#V∧∀k∈V,k∈segment (N*(Y i).R)∧G.start (Y i).j<=Int.natAbs k∧|(k:ℝ)/(Y i).R-u|<=t∧B.se D (Z.pt b k):=by
 have hh:=(dZ.cp s.late).mc (2*N:ℝ);rw[zero_mul] at hh;have he:=S.th
 filter_upwards[s.pos,(NL.cp s.lG).ev
  (EG (8/t)),s.early.ev (gx (by positivity:0<t/4)),hh.ev (gx (by positivity:0<PH.threshold L δ*t/16))]
  with i hr hn hT hs
 intro b hb u hu
 exact stI P.good Z hb hr ht hu ((div_le_iff₀' ht).1 hn)
  ((Di (by positivity:0<((Y i).R:ℝ))).1 (lF hT)) (lF hs)
end FL.FR.Sw
end
open scoped Classical
namespace FL.FR.Sw
open Ay
section
open RD
variable{ι:Type*}{F:Filter ι}{L a δ:ℝ}{S:PH L a δ}{B:RD S}{D:S.Data}{G:SH D.tS}{P:B.Ph D}{Y:ι->Vw}{d:N}{v:B.DO d}{w:Vw}{J K:N}
lemma ys(w:Vw)(P:B.Ph D)(b:B.Inc)
  {C M D0}(hb:‖w.site P b.1‖<=M)(hc:‖P.tangent (B.carrier b)‖<=C)
  (_hC:0<=C){t}(ht:|t|<=D0):‖rY w P b t‖<=M+D0*C:=by
 refine(norm_add_le _ _).t (Aa hb ?_);rw[nr,na];exact MM ht hc (Nm _) (by grind)
lemma eL(w:Vw)(P:B.Ph D)(b:B.Inc)(Z:B.RT)
  {C M}{N}(hR:0<w.R)
  (hb:‖w.site P b.1‖<=M)(hc:‖P.tangent (B.carrier b)‖<=C)
  (hC:0<=C){k}(hk:k∈segment (N*w.R))
  (ha:dist (w.pos P (Z.pt b k)) (rY w P b (k/w.R))<=1):Z.pt b k∈w.nodes B (ap P.A (1+(M+N*C))):=by
 rw[de] at ha
 exact Mn.2 (Sk hR ((sub_le_iff_le_add.1
  (nN _ _)).t (Aa ha (ys _ _ _ hb hc hC (by
   rw[av,ao (by positivity:0<(w.R:ℝ)),Di (by positivity:0<(w.R:ℝ)),←cM];exact inside.1 hk)))))
lemma ryt(hg:P.Ge)(w)(b)(x)
  {t r C}(hh:|r-(x-(w.site P b.1).1)/P.speed (B.carrier b)|<=t)
  (hC:P.speed (B.carrier b)<=C):|(rY w P b r).1-x|<=t*C:=by
 have hp:=hg.sP (B.carrier b);rw[yr hg];simp
 rw[show(w.site P b.1).1+r*P.speed (B.carrier b)-x=(r-(x-(w.site P b.1).1)/P.speed (B.carrier b))*P.speed (B.carrier b) by
   grind]
 rw[Am,ao hp];exact MM hh hC hp.le (by grind)
lemma Sv.el(s:Sv P G F Y)(Z:B.RT)(K):∃c:ℝ,0<c∧∀t:ℝ,0<t->t<=1->∀ᶠ i in F,∀l∈(Y i).aV G B K,∀x:ℝ,|x|<=5->∃V:FS B.Nd,c*t*(Y i).R<=#V∧∀p∈V,B.se D p∧B.inc l p∧|((Y i).site P p).1-x|<=t:=by
 obtain⟨C,hC,hc⟩:=NB s.geo;obtain⟨m,hm,h0⟩:=s.geo.lower;let M:=rh P.A K;have hM:0<M:=eH _ _
 obtain⟨N,hN⟩:=eG ((5+M)/m+1);let J:=ap P.A (1+(M+N*C));have hθ:=S.th
 refine⟨PH.threshold L δ/(4*(C+1))/8,by positivity,?_⟩;intro t ht ht';let r:=t/(4*(C+1))
 have hr:0<r:=by unfold r;positivity
 have hh:r*(4*(C+1))=t:=divC _ (by positivity)
 have hc':r*C<=t/4:=by linarith
 have hr':r<=1:=by linarith[MP hr hC]
 have h1:0<t/4:=by positivity
 filter_upwards[s.pos,s.bD K,s.close J h1,s.progress Z K N h1,s.steps Z K N hr]
  with i hR hb hq hp hs
 intro l hl x hx;obtain⟨b,rfl,ha⟩:=aH.1 hl;let u:=(x-((Y i).site P b.1).1)/P.speed (B.carrier b)
 have hu:|u|+r<=N:=by
  apply Ln _ hN.le;apply Aa _ hr';unfold u;rw[av,ao (s.geo.sP _)]
  exact div_le_div₀ (by positivity) ((AS _ _).t (Aa hx
   ((fst_le _).t (hb _ ha.2.1)))) hm (h0 _)
 obtain⟨V,hcard,hV⟩:=hs b ha u hu;have hz:Ij (Z.pt b):=Z.Sj b;refine⟨V.image (Z.pt b),?_,?_⟩
 ·rw[card_image_of_injective _ hz]
  exact Ln (lq (by unfold r;ring)) hcard
 intro p h;obtain⟨k,hk,rfl⟩:=mG.1 h;obtain⟨hk1,hk2,hk3,hk4⟩:=hV k hk;refine⟨hk4,⟨b.2,Z.pT b k⟩,?_⟩
 have hkp:=hp b ha k hk1 hk2
 have hkj:=eL (Y i) P b Z hR (hb _ ha.2.1) (hc _ ha.1).2 hC.le hk1
  (hkp.t (by linarith))
 have he:=hq _ hkj;have hf:=ryt s.geo (Y i) b x hk3 (hc _ ha.1).1;let z:=rY (Y i) P b (k/(Y i).R)
 have hdist:dist ((Y i).site P (Z.pt b k)) z<=t/4+t/4:=(dG _ _ _).t (Aa he hkp);rw[de] at hdist
 exact(aL _ z.1 _).t ((Aa ((fst_le _).t hdist)
  (hf.t hc')).t (by linarith))
end
def aR(N k:ℕ):=1+(k:R)/N
lemma aB{N k}(hk:k∈range N):1<=aR N k∧aR N k<=2:=by
 rw[mem_range] at hk;have hn:0<N:=by omega
 have h:(k:R)/N<1:=(div_lt_one (by positivity:0<(N:R))).2 (by exact_mod_cast hk)
 exact⟨AR (by positivity),by unfold aR;linarith⟩
lemma AG{N:ℕ}(_hN:0<N){r:R}(hr:2*r<1/N)
  (x){k j:ℕ}(hk:|x-aR N k|<=r)
  (hj:|x-aR N j|<=r):j<=k:=by
 by_contra! h;have hd:(k:R)+1<=j:=by exact_mod_cast h
 have he:=dd hd (CN (α:=R) N);rw[add_div] at he
 unfold aR at hk hj;grind
lemma anC{α:Type*}(I:FS α)(m:α->R)
  {N:ℕ}(hN:0<N){r:R}(hr:2*r<1/N):∑k∈range N,#(I.filter fun l=>|m l-aR N k|<=r)<=#I:=by
 let W:=fun k=>I.filter fun l=>|m l-aR N k|<=r
 rw[←card_biUnion (by
  intro k _ j _ hne;refine disjoint_left.2 fun l hl hj=>hne ?_;have a:=(mf.1 hl).2
  have b:=(mf.1 hj).2;exact ly (AG hN hr (m l) b a) (AG hN hr (m l) a b))]
 apply CL;grind
lemma annl{α:Type*}(I:ℕ->FS α)(m:ℕ->α->ℝ)
  {B c C:ℝ}(hb:0<B)(hc:0<c)(hC:0<C)
  (hi:∀ᶠ R in U,(#(I R):ℝ)<=C*R):∃t ρ:ℝ,0<t∧t<=1/2∧0<B*t^2∧B*t^2<=1∧0<ρ∧1<=ρ^2∧ρ^2<=2∧∀ᶠ R in U,(#((I R).filter fun l=>|m R l-ρ^2|<=B*t^2):ℝ)<=c*t*R:=by
 let⟨t,N,ht,ht',hn,hc',hr⟩:=Gc hb hc hC
 have hk:∃k∈range N,∀ᶠ R in U,(#((I R).filter fun l=>|m R l-aR N k|<=B*t^2):ℝ)<=c*t*R:=by
  by_contra! he
  have hall:∀ᶠ R in U,∀k∈range N,¬(#((I R).filter fun l=>|m R l-aR N k|<=B*t^2):ℝ)<=c*t*R:=(ef (by simp)).2 (by grind)
  let⟨R,hR,hr',hh⟩:=(hi.and (((eg 0).fm UL).and hall)).exists
  have hsum:(∑k∈range N,c*t*(R:ℝ))<=∑k∈range N,(#((I R).filter fun l=>|m R l-aR N k|<=B*t^2):ℝ):=su (by grind)
  rw[sK,Cd,nE,←mA] at hsum;rw[←Nat.cast_sum] at hsum
  exact(mul_lt_mul_of_pos_right hc' (by positivity:0<(R:ℝ))).neG
   (hsum.t ((Cl (α:=ℝ)|>.mpr (anC (I R) (m R) hn hr)).t hR))
 let⟨k,hk,hw⟩:=hk;let⟨h1,h2⟩:=aB hk;have ha:0<aR N k:=(by grind);have hu:1/(N:ℝ)<=1:=(by bound)
 refine⟨t,√(aR N k),ht,ht',by positivity,by linarith,Real.sqrt_pos.2 ha,?_⟩;rw[qs ha.le];tauto
def len2(z:Pt):R:=z.1^2+z.2^2
def ru(m h:R):R:=h^2/(1+m^2)
def nT(m h:R):R:=-(m*h)/(1+m^2)
def Mg(L t:R):R:=16*(1+L^2)*t^2
lemma nq(z):‖z‖^2<=len2 z:=by
 rw[Prod.norm_def,na,na,len2];rcases la |z.1| |z.2|with h|h
 ·rw[max_eq_right h,sa]
  exact aD (sN _)
 rw[mq h,sa];exact AR (sN _)
lemma Ll{z}{m h}(he:z.2=m*z.1+h):len2 z=ru m h+(1+m^2)*(z.1-nT m h)^2:=by
 have hp:0<1+m^2:=by positivity
 unfold len2 ru nT;grind
lemma radius2_le{z}{m h}(he:z.2=m*z.1+h):ru m h<=len2 z:=by rw[Ll he];exact AR (by positivity)
lemma neB{m h}(hr:ru m h<=2):|nT m h|<=2:=by
 let z:Pt:=(nT m h,m*nT m h+h)
 have he:=Ll (z:=z) (m:=m) (h:=h) rfl;change _=_+_*(nT m h-nT m h)^2 at he
 rw[bf,zero_pow (by decide:2≠0),mul_zero,add_zero] at he;have hh:(nT m h)^2<=len2 z:=AR (sN _)
 exact abs_le.2 ⟨by nlinarith,by nlinarith⟩
lemma nrR{m h L t ρ x}{z}
  (hr:ru m h<ρ^2)(hm:|m|<=L)(hx:|x-nT m h|<=3*t)
  (hz:z.2=m*z.1+h)(ht:|z.1-x|<=t):len2 z<=ρ^2+Mg L t:=by
 rw[Ll hz];apply Aa hr.le
 exact(MM (Aa LR (sq_le_sq.2 (hm.t (LA L)))) (sq_le_sq.2 (((aL _ x _).t ((Aa ht hx).tq (by ring))).t (LA (4*t)))) (sN _) (by positivity)).tq
  (by unfold Mg;ring)
open RD
variable{ι:Type*}{F:Filter ι}{L a δ:ℝ}{S:PH L a δ}{B:RD S}{D:S.Data}{G:SH D.tS}{P:B.Ph D}{Y:ι->Vw}{d:N}{v:B.DO d}{w:Vw}{J K:N}
def rD(A:Frm):=ap A 3
lemma Sv.inside(s:Sv P G F Y):∀ᶠ i in F,∀p:B.Nd,len2 ((Y i).site P p)<=3->p∈(Y i).nodes B (rD P.A):=by
 filter_upwards[s.pos,s.Ae 4 1 zo] with i hr ha;intro p hp
 have hs:‖(Y i).site P p‖<=2:=LQ
  ((nq _).t (by grind)) (by norm_num)
 have h1:l1 ((Y i).site P p)<=(4:N):=(l1LeNorm _).t (by grind)
 have h2:‖(Y i).site P p-(Y i).pos P p‖<=1:=(nR _).t (ha.site p (.inr h1));rw[norm_sub_rev] at h2
 have h3:‖(Y i).pos P p‖<=3:=(sub_le_iff_le_add.1 (nN _ _)).t (by linarith);exact Mn.2 (Sk hr h3)
end FL.FR.Sw
end
open scoped Classical
namespace FL.FR
variable{St LB:Type*}
def DT(u:F4->R):(F4->R)→ₗ[R](F4->R) where
 toFun w r:=(u 1-u r)*w 0+(u r-u 0)*w 1+(u 0-u 1)*w r;map_add' _ _:=by funext r;simp only[Pi.add_apply];ring
 map_smul' _ _:=by funext r;simp only[Pi.smul_apply,sQ,RingHom.id_apply];ring
lemma dE(u w)(r):DT u w r=(u 1-u r)*w 0+(u r-u 0)*w 1+(u 0-u 1)*w r:=rfl
lemma dTA(u)(a b):DT u (fun r=>a+b*u r)=0:=by funext r;rw[dE,Pi.zero_apply];ring
lemma dj{u w}(h:DT u w=0)(hu:u 0≠u 1)(r):w r=w 0+((u r-u 0)/(u 1-u 0))*(w 1-w 0):=by
 have he:=CF h r
 rw[dE,Pi.zero_apply] at he;grind
variable(ra:St->F4->LB)(X:St->ℝ×ℝ)(m h:LB->ℝ)
def Compatible(ra:St->F4->LB)(m:LB->R)(w:St->F4->R):Prop:=∀e,DT (m∘ra e) (w e)=0
def rr(ra:St->F4->LB)(m:LB->R):Submodule R (LB->R) where
 carrier:={f|∀e,DT (m∘ra e) (f∘ra e)=0};zero_mem':=fun _=>map_zero _
 add_mem':=fun{_ _} hf hg e=>(map_add _ _ _).t
  ((congrArg₂ (·+·) (hf e) (hg e)).t (za _))
 smul_mem':=fun r _ hf e=>(Mp _ r _).t
  ((cA (r•·) (hf e)).t (smul_zero _))
lemma rI{a:St->F4->LB}{u f}:f∈rr a u↔∀e,DT (u∘a e) (f∘a e)=0:=Iff.rfl
lemma RO:(1:LB->R)∈rr ra m:=by rw[rI];intro e;funext r;simp only[dE,ca,Pi.one_apply,Pi.zero_apply];ring
lemma dw:m∈rr ra m:=by rw[rI];intro e;funext r;rw[dE,Pi.zero_apply];ring
def Inc(ra:St->F4->LB)(X:St->R×R)(m h:LB->R):Prop:=∀e r,(X e).2=m (ra e r)*(X e).1+h (ra e r)
lemma dW(hi:Inc ra X m h):h∈rr ra m:=by
 rw[rI];intro e
 have he:h∘ra e=fun r=>(X e).2+(-(X e).1)*(m∘ra e) r:=by funext r;simp;linarith[hi e r]
 rw[he,dTA]
def Af(ra:St->F4->LB)(X:St->R×R)
  (m f g:LB->R):Prop:=Compatible ra m fun e r=>f (ra e r)+g (ra e r)*(X e).1
def GO(ra:St->F4->LB)(X:St->R×R)(m h:LB->R):Prop:=∀f g,Af ra X m f g->
  ∃u∈rr ra m,∃v∈rr ra m,∃w∈rr ra m,f=u+h*w∧g=v+m*w
end FL.FR
end
section
open MvPolynomial
section
open scoped Classical
namespace FL
variable{T U σ:Type*}
def EO(x:T->σ->R)(D:N):Submodule R (T->R):=(restrictTotalDegree σ R D).map (LinearMap.pi fun t=>(aeval (x t)).toLinearMap)
lemma mE{x}{D:N}{f:T->R}:f∈EO x D↔∃p:MR σ,p.totalDegree<=D∧(fun t=>eval (x t) p)=f:=by simp[EO,Submodule.mem_map,mem_restrictTotalDegree,funext_iff,LinearMap.pi_apply,AlgHom.toLinearMap_apply,aeval_eq_eval]
lemma eM(x:T->σ->R){D E}(h:D<=E):EO x D<=EO x E:=by
 intro f hf;obtain⟨p,hp,rfl⟩:=mE.1 hf
 exact mE.2 (by grind)
lemma eo(x:T->σ->R)(D):(1:T->R)∈EO x D:=mE.2 ⟨1,by simp,funext fun _=>map_one _⟩
lemma EC(x:T->σ->R)(i):(fun t=>x t i)∈EO x 1:=mE.2 ⟨X i,(by simp),(by simp)⟩
lemma eO(x:T->σ->R)(D E):EO x D*EO x E<=EO x (D+E):=by
 apply Submodule.mul_le.2;intro f hf g hg
 obtain⟨p,hp,rfl⟩:=mE.1 hf;obtain⟨q,hq,rfl⟩:=mE.1 hg
 exact mE.2 ⟨p*q,(totalDegree_mul p q).t (aa hp hq),funext (by simp)⟩
lemma Eo{x:T->σ->R}{D E:N}{f g}
  (hf:f∈EO x D)(hg:g∈EO x E):f*g∈EO x (D+E):=eO x D E (Submodule.mul_mem_mul hf hg)
lemma eOL(x:T->σ->R)(V)(D:N)
  (h1:1∈V 0)(hmono:Monotone V)
  (hmul:∀n<D,∀i,∀f∈V n,f*(fun t=>x t i)∈V (n+1)):EO x D<=V D:=(Planar.evaluations T σ).1 x V D h1 hmono hmul
lemma ew{x:T->σ->R}{D}{f:T->R}(hf:f∈EO x D)
  (n):f^n∈EO x (n*D):=by induction n with
 |zero=>rw[pow_zero];exact eo _ _
 |succ n ih=>rw[pw,Nat.succ_mul];exact Eo ih hf
end FL
end
open Finset Module
open scoped Classical
namespace FL
variable{T σ:Type*}
def joinPoint(x y:σ->R)(u:R):σ->R:=x+u•(y-x)
namespace Secants
def two(x y:T->σ->R)(d:N):=EO x d*EO y d
variable(x y:T->σ->ℝ)
lemma exF(p:MR σ)(b)(hp:p.totalDegree<=b):∃a:N->T->R,(∀i,a i∈two x y b)∧∀t u,eval (joinPoint (x t) (y t) u) p=∑i∈range (b+1),a i t*u^i:=(Planar.evaluations T σ).2.1 x y p b hp
end Secants
end FL
end
section
open Finset
section
open scoped Classical
namespace FL.FR.Slope
variable{St LB σ:Type*}
def SpC(ra:St->F4->LB)(v:LB->σ->R)(b:N):Prop:=∀p:MR σ,p.totalDegree<=b->(∀i,MvPolynomial.eval (v i) p=0)->∀e t,MvPolynomial.eval (joinPoint (v (ra e 0)) (v (ra e 1)) t) p=0
def pC(r:N)(p:RP)(x y:R):R:=∑j∈range (r+1),p.coeff j*x^(r-j)*y^j
def Represents(m h:LB->R)(v:LB->σ->R)(d D:N)
  (target:LB->R->R):Prop:=∃P:N->LB->RP,(∀r≤D,∀i,(P r i).natDegree<=r)∧(∀r≤D,∀j,(fun i=>(P r i).coeff j)∈EO v 1)∧(∀r≤D,d<r->∀i,(P r i).eval (m i)=0)∧(∀r≤D,d+1<r->∀i,(P r i).derivative.eval (m i)=0)∧∀i x,target i x=∑r∈range (D+1),pC r (P r i) x (m i*x+h i)
def AF(ra:St->F4->LB)(X:St->R×R)
  (m h:LB->R)(v:LB->σ->R)(D:N):Prop:=∀f g,Af ra X m f g->
  Represents m h v 1 D (fun i x=>f i+g i*x)
def nd(ra:St->F4->LB)
  (m h:LB->R)(v:LB->σ->R)(D:N):Prop:=∀f∈rr ra m,Represents m h v 0 D (fun i _=>f i)
structure Frm(ra:St->F4->LB)(m:LB->R)
  (v:LB->σ->R)(D:N):Prop where
 high:2<=D
 used:∀i,∃e r,ra e r=i
 Tv:∀e,Ij (m∘ra e)
 redraw:∀j,(fun i=>v i j)∈rr ra m
 SP:m∈EO v 1
 closed:SpC ra v (D+1)
end FL.FR.Slope
end
section
open MvPolynomial
open scoped Classical
namespace FL.FR.Mm
variable{σ:Type*}
abbrev Pt:=R×R
abbrev Poly:=MvPolynomial (Fin 2) R
def value(p:Poly)(z:Pt):R:=eval ![z.1,z.2] p
def disk(ρ:R):={z:Pt|0<ρ^2-z.1^2-z.2^2}
def weight(ρ:R)(z:Pt):R:=max 0 (ρ^2-z.1^2-z.2^2)
def Wt(ρ:R)(p:Poly)(z:Pt):R:=weight ρ z*value p z
def dS(m:R)(p:Poly):Poly:=pderiv 0 p+C m*pderiv 1 p
def proj[fT σ](a:σ->R)(G:σ->Poly):Poly:=∑j,C (a j)*G j
def PV[fT σ](M:σ->σ->R):Prop:=∀x:σ->R,x≠0->0<∑j,(∑k,M j k*x k)*x j
lemma Vp[fT σ](a:σ->R)(G)(z:Pt):value (proj a G) z=∑j,a j*value (G j) z:=by simp[proj,value,map_sum,map_mul,eval_C]
lemma wO{ρ}(p){z}(hz:z∉disk ρ):Wt ρ p z=0:=by unfold Wt weight;rw[mq (lN hz),zero_mul]
lemma dJ[fT σ]{G}{D}
  (hG:∀j,(G j).totalDegree<=D)(a:σ->R):(proj a G).totalDegree<=D:=by
 apply(totalDegree_finsetSum _ _).t
 exact Finset.sup_le fun j _=>(totalDegree_mul _ _).t
  (by aesop)
lemma dSA:∀(m)(p q),dS m (p+q)=dS m p+dS m q:=Planar.binaryComponents.1.1.1
lemma dM(m c)(p):dS m (C c*p)=C c*dS m p:=by simp only[dS,pderiv_C_mul];ring
def line(m h:R):Poly→+*RP:=eval₂Hom Polynomial.C ![Polynomial.X,Polynomial.C m*Polynomial.X+Polynomial.C h]
lemma nV:∀(m h)(p)(x),(line m h p).eval x=value p (x,m*x+h):=Planar.binaryComponents.1.1.2
lemma Ld:∀{m}{p}{d}(_:(dS m)^[d+1] p=0)(t),(line m t p).natDegree<=d:=Planar.binaryComponents.1.2.1
private def ax(i:Fin 2):RP:=![1,Polynomial.X] i
def Rl:Poly→+*Polynomial (RP):=eval₂Hom (Polynomial.C.comp Polynomial.C) (fun i=>Polynomial.C (ax i)*Polynomial.X)
def component(p:Poly)(r:N):=(Rl p).coeff r
lemma raD:∀(p),(Rl p).natDegree<=p.totalDegree:=Planar.binaryComponents.1.2.2
lemma OG:∀(p)(r),(component p r).natDegree<=r:=Planar.binaryComponents.2.1.1
lemma cP[fT σ](a:σ->R)(G)(r k:N):(component (proj a G) r).coeff k=∑j,a j*(component (G j) r).coeff k:=by
 simp[component,proj,map_sum,map_mul,Polynomial.finsetSum_coeff];refine Sc rfl fun j _=>?_
 rw[Rl,eval₂Hom_C,RingHom.comp_apply,Polynomial.coeff_C_mul,Polynomial.coeff_C_mul]
lemma vlx:∀{p}{D}(_:(Rl p).natDegree<=D)(x y),value p (x,y)=∑r∈range (D+1),Slope.pC r (component p r) x y:=Planar.binaryComponents.2.1.2
lemma Dg:∀{p}{D}(_:∀r>D,component p r=0),p.totalDegree<=D:=Planar.binaryComponents.2.2.1
end FL.FR.Mm
end
section
open scoped Classical
namespace FL.FR.Slope
variable{St LB σ:Type*}
section
variable{ra:St->F4->LB}{m:LB->ℝ}{v:LB->σ->ℝ}{D:N}
lemma Il(x:LB->σ->R)(V)(h:1∈V)
  (hx:∀j,(fun i=>x i j)∈V):EO x 1<=V:=by
 let W:=fun n=>if n=0 then 1 else V;change EO x 1<=W 1;apply eOL
 ·exact Submodule.one_le.1 (by grind)
 ·intro a b hab
  unfold W;split_ifs with ha hb
  ·exact LR
  ·exact Submodule.one_le.2 h
  ·omega
  ·exact LR
 ·intro n hn j f hf
  have hz:n=0:=by omega
  subst n;change f∈(1:Submodule R (LB->R)) at hf
  have hm:=Submodule.mul_mem_mul hf (hx j);grind
abbrev Frm.Ew(H:Frm ra m v D):=Il _ _ (RO _ _) H.redraw
abbrev Expanded(St LB:Type*):=LB ⊕ St×R
def eV{M:Type*}[AddCommGroup M][Module R M]
  (a:St->F4->LB)(f:LB->M):Expanded St LB->M:=Sum.elim f (fun w=>f (a w.1 0)+w.2•(f (a w.1 1)-f (a w.1 0)))
def EP(a:St->F4->LB)(x:LB->σ->R):Expanded St LB->σ->R:=eV a x
lemma eI(f)(e)(t):eV ra f (.inr (e,t))=f (ra e 0)+t*(f (ra e 1)-f (ra e 0)):=rfl
def exL(a:St->F4->LB):(LB->R)→ₗ[R](Expanded St LB->R) where
 toFun:=eV a
 map_add' f g:=by
  funext w;rcases w with i| ⟨e,t⟩
  ·rfl
  ·simp only[Pi.add_apply,eI]
   ring
 map_smul' c f:=by
  funext w;rcases w with i| ⟨e,t⟩
  ·rfl
  ·simp only[Pi.smul_apply,eI,sQ,RingHom.id_apply]
   ring
lemma ext_mem{f}(hf:f∈EO v 1):eV ra f∈EO (EP ra v) 1:=by
 have he:EO (EP ra v) 1<=(exL ra).range:=by
  apply Il
  ·refine⟨1,?_⟩
   change eV ra (1:LB->R)=1;funext w;rcases w with i| ⟨e,t⟩
   ·rfl
   ·simp only[eI,Pi.one_apply,bf,mul_zero,add_zero]
  ·exact fun j=>⟨fun i=>v i j,funext fun w=>by cases w<;>rfl⟩
 obtain⟨p,hp,rfl⟩:=mE.1 hf;let F:=fun w=>MvPolynomial.eval (EP ra v w) p
 have hF:F∈EO (EP ra v) 1:=mE.2 ⟨p,hp,rfl⟩;let⟨g,hg⟩:=LinearMap.mem_range.1 (he hF)
 have he':g=fun i=>MvPolynomial.eval (v i) p:=funext fun i=>CF hg (.inl i);rw[←he'];change eV ra g=F at hg
 grind
lemma Frm.exZ(H:Frm ra m v D){n}(hn:n<=D+1)
  {F}(hf:F∈EO (EP ra v) n)
  (hz:∀i,F (.inl i)=0)(e)(t):F (.inr (e,t))=0:=by
 obtain⟨p,hp,rfl⟩:=mE.1 hf;exact H.closed p (hp.t hn) hz e t
def ratio(a:St->F4->LB)(m:LB->R)(e:St)(t:R):R:=(t-m (a e 0))/(m (a e 1)-m (a e 0))
lemma Frm.distinct(H:Frm ra m v D)(e):m (ra e 1)-m (ra e 0)≠0:=SZ.2 fun h=>(by decide:(1:F4)≠0) (H.Tv e h)
lemma Frm.atSl(H:Frm ra m v D)(e)(t):eV ra m (.inr (e,ratio ra m e t))=t:=by
 rw[eI,ratio,divC _ (H.distinct e)];ring
lemma Frm.reA(H:Frm ra m v D){f}
  (hf:f∈EO v 1)(e)(r):eV ra f (.inr (e,ratio ra m e (m (ra e r))))=f (ra e r):=by
 rw[eI,ratio]
 exact(dj (rI.1 (H.Ew hf) e)
   (fun h=>H.distinct e (by grind)) r).s
open Polynomial
variable{P:LB->RP}{r:N}
lemma eC(a:St->F4->LB)(P:LB->RP)(j)
  (w):(eV a P w).coeff j=eV a (fun i=>(P i).coeff j) w:=by aesop
lemma extDeriv(a:St->F4->LB)(P:LB->RP)
  (w):derivative (eV a P w)=eV a (fun i=>derivative (P i)) w:=by
 rcases w with i| ⟨e,t⟩
 ·rfl
 ·simp[eV,Sum.elim_inr,map_add,Mp,mS]
lemma eval_mem(hm:m∈EO v 1)
  (hc:∀j,(fun i=>(P i).coeff j)∈EO v 1)
  (hd:∀i,(P i).natDegree<=r):(fun i=>(P i).eval (m i))∈EO v (r+1):=by
 have he:(fun i=>(P i).eval (m i))=∑j∈range (r+1),(fun i=>(P i).coeff j)*m^j:=by
  funext i
  rw[eval_eq_sum_range' (nS (hd i)),sY];rfl
 rw[he];refine Submodule.sum_mem _ fun j hj=>?_;have h:1+j*1<=r+1:=by grind
 exact eM v h (Eo (hc j) (ew hm j))
abbrev Frm.exE(H:Frm ra m v D)(hr:r<=D)
  (hc:∀j,(fun i=>(P i).coeff j)∈EO v 1)
  (hd:∀i,(P i).natDegree<=r)(hz:∀i,(P i).eval (m i)=0)
  (e)(t):=by
 have he (j:N):(fun w=>(eV ra P w).coeff j)∈
   EO (EP ra v) 1:=by
  simp_rw [eC]
  exact ext_mem (hc j)
 have hh:=eval_mem (ext_mem H.SP) he ((fun w=>by
  rcases w with i| ⟨e,t⟩
  ·exact hd _
  ·apply natDegree_add_le_of_degree_le (hd _)
   exact(natDegree_smul_le _ _).t ((natDegree_sub_le _ _).t (by grind))))
 have h:=H.exZ (by omega) hh hz e (ratio ra m e t)
 rwa[H.atSl e t] at h
end
open Polynomial
variable{ra:St->F4->LB}{m h:LB->ℝ}{v:LB->σ->ℝ}{D r:N}{P:LB->RP}
lemma Frm.aff(H:Frm ra m v D)
  (hc:∀j,(fun i=>(P i).coeff j)∈EO v 1)(e):∃A B:RP,(∀t,eV ra P (.inr (e,ratio ra m e t))=A+C t*B)∧∀j,P (ra e j)=A+C (m (ra e j))*B:=by
 let B:=C (m (ra e 1)-m (ra e 0))⁻¹*(P (ra e 1)-P (ra e 0));let A:=P (ra e 0)-C (m (ra e 0))*B
 have he (t:R):eV ra P (.inr (e,ratio ra m e t))=A+C t*B:=by
  simp[eV,Sum.elim_inr,ratio,Polynomial.smul_eq_C_mul,DQ,map_mul,mS,A,B];ring
 refine⟨A,B,he,?_⟩;intro j;rw[←he];exact Polynomial.ext fun k=>by rw[eC,H.reA (hc k)]
section
variable(H:Frm ra m v D)(hr:r<=D)(hc:∀j,(fun i=>(P i).coeff j)∈EO v 1)(hd:∀i,(P i).natDegree<=r)(hz:∀i,(P i).eval (m i)=0)
include H hr hc hd hz
lemma Frm.fOS(e):∃q:RP,q.natDegree<=r-1∧(∀j,P (ra e j)=(X-C (m (ra e j)))*q)∧∀t,eV ra P (.inr (e,ratio ra m e t))=(X-C t)*q:=by
 let⟨A,B,hspan,hlabel⟩:=H.aff hc e
 have hA:A+X*B=0:=by apply Polynomial.funext;intro t;have hh:=H.exE hr hc hd hz e t;simp_all
 have he (t:R):A+C t*B=(X-C t)*(-B):=by grind
 refine⟨-B,?_,(by grind),(by grind)⟩;by_cases hn:-B=0
 ·simp[hn]
 have hh:=hd (ra e 0);rw[hlabel,he,natDegree_mul (X_sub_C_ne_zero _) hn,natDegree_X_sub_C] at hh
 omega
lemma Frm.vns
  (hz':∀i,(P i).derivative.eval (m i)=0):P=0:=by
 funext i;obtain⟨e,j,rfl⟩:=H.used i;let⟨q,_,hlabel,hspan⟩:=H.fOS hr hc hd hz e
 have hq:q=0:=by
  apply Polynomial.funext;intro t
  have h:(eV ra P (.inr (e,ratio ra m e t))).derivative.eval t=0:=by
   have hc'(j:N):(fun i=>(P i).derivative.coeff j)∈EO v 1:=by
    have hh:=Submodule.smul_mem (EO v 1) ((j:R)+1) (hc (j+1))
    simpa only[coeff_derivative,Pi.smul_def,sQ,Mc] using hh
   have hd' i:=(natDegree_derivative_le (P i)).t ((Nat.sub_le _ _).t (hd i));rw[extDeriv]
   exact H.exE hr hc' hd' hz' e t
  simp_all
 rw[hlabel,hq,mul_zero];rfl
end
def Reduced(a:St->F4->LB)(m h:LB->R)(v:LB->σ->R)
  (d:N)(target:LB->R->R):Prop:=∃P:N->LB->RP,(∀r≤d+1,∀j,(fun i=>(P r i).coeff j)∈EO v 1)∧(∀e,∃q:RP,q.natDegree<=d∧∀j,P (d+1) (a e j)=(X-C (m (a e j)))*q)∧∀i x,target i x=∑r∈range (d+2),pC r (P r i) x (m i*x+h i)
lemma Frm.reduce(H:Frm ra m v D){d}(hD:d+1<=D)
  {target}(hp:Represents m h v d D target):Reduced ra m h v d target:=by
 have⟨P,hd,hc,hz,hz',he⟩:=hp;refine⟨P,fun r hr=>hc r (hr.t hD),?_,?_⟩
 ·intro e
  have⟨q,hq,hl,_⟩:=H.fOS hD (hc _ hD) (hd _ hD)
   (by grind) e
  grind
 ·intro i x
  rw[he];symm;apply sum_subset (by grind);intro r hr hr';have h:=nL (mem_range.1 hr);have h':d+1<r:=by grind
  rw[H.vns h (hc _ h) (hd _ h) (hz _ h (by omega)) (hz' _ h h')];simp[pC]
end FL.FR.Slope
end
section
open MvPolynomial
open scoped Classical
namespace FL.FR.Mm
variable{σ:Type*}
section
variable{LB St:Type*}[fT σ]{m h:LB->ℝ}{v:LB->σ->ℝ}{d D:N}
def SN(v:LB->σ->R):Prop:=∀a:σ->R,(∀i,∑j,v i j*a j=0)->a=0
lemma pCM(v:LB->σ->R)(G)(r k:N):(fun i=>(component (proj (v i) G) r).coeff k)∈EO v 1:=by
 have he:(fun i=>(component (proj (v i) G) r).coeff k)=∑j,(component (G j) r).coeff k•(fun i=>v i j):=by
  funext i;rw[cP,sY];exact Sc rfl fun j _=>by rw[Pi.smul_apply,sQ,Mc]
 rw[he];exact Submodule.sum_mem _ fun j _=>Submodule.smul_mem _ _ (EC _ _)
lemma Ev:∀{d:N}{p}{m}(_:(dS m)^[d+1] p=0){r}(_:d<r),(component p r).eval m=0:=Planar.binaryComponents.2.2.2.1
lemma drv:∀{d:N}{p}{m}(_:(dS m)^[d+1] p=0){r}(_:d+1<r),(component p r).derivative.eval m=0:=Planar.binaryComponents.2.2.2.2
open Slope
lemma itM{T:Type*}{x:T->σ->R}{μ:T->R}(hu:μ∈EO x 1)
  (G)(k)(s):(fun i=>coeff s ((dS (μ i))^[k] (proj (x i) G)))∈EO x (k+1):=by
 induction k generalizing s with
 |zero=>
  have he:(fun i=>coeff s (proj (x i) G))=∑j,coeff s (G j)•(fun i=>x i j):=by
   funext i;rw[proj,coeff_sum,sY]
   exact Sc rfl fun j _=>by rw[coeff_C_mul,Pi.smul_apply,sQ,Mc]
  simp[Function.iterate_zero_apply,he];exact Submodule.sum_mem _ fun _ _=>Submodule.smul_mem _ _ (EC _ _)
 |succ k ih=>
  let P (i:T):=(dS (μ i))^[k] (proj (x i) G)
  have hd (j:Fin 2):(fun i=>coeff s (pderiv j (P i)))∈EO x (k+1):=by
   simpa[P,coeff_pderiv,Pi.smul_def,sQ,Mc] using(Submodule.smul_mem (EO x (k+1)) ((s j:R)+1)
    (ih (s+Finsupp.single j 1)))
  simp[ia,dS,coeff_add,coeff_C_mul];have hh:=Eo hu (hd 1);rw[Ad 1] at hh
  exact Submodule.add_mem _ (eM x (Nat.le_succ _) (hd 0)) hh
lemma ext_component(a:St->F4->LB)(v:LB->σ->R)(G:σ->Poly)
  (r)(z):component (proj (EP a v z) G) r=eV a (fun i=>component (proj (v i) G) r) z:=by
 apply Polynomial.ext;intro k;rw[eC,cP];rcases z with i| ⟨e,t⟩
 ·exact(cP ..).s
 simp[eI,cP,←Sd,Mu,←Sa];apply Sc rfl;intro j _
 change(v (a e 0) j+t*(v (a e 1) j-v (a e 0) j))*_=_;ring
lemma vOS{a:St->F4->LB}
  (H:Slope.Frm a m v 2)(hk:d<=1)(G:σ->Poly)
  (hd:∀i,(dS (m i))^[d+1] (proj (v i) G)=0)
  {r:N}(hr:d+1<r):(fun i=>component (proj (v i) G) r)=0:=by
 let P (i:LB):=component (proj (v i) G) r;funext i;obtain⟨e,j,rfl⟩:=H.used i
 have he (t:R):(dS t)^[d+1] (proj (EP a v
   (.inr (e,ratio a m e t))) G)=0:=by
  apply MvPolynomial.ext;intro s
  have hz (i:LB):coeff s ((dS (eV a m (.inl i)))^[d+1]
    (proj (EP a v (.inl i)) G))=0:=by
   change coeff s ((dS (m i))^[d+1] (proj (v i) G))=0;rw[hd,coeff_zero]
  have hh:=H.exZ (by omega:d+1+1<=2+1)
   (itM (ext_mem H.SP) G (d+1) s) hz e (ratio a m e t)
  rw[H.atSl e t] at hh;rwa[coeff_zero]
 let⟨A,B,hspan,hlabel⟩:=H.aff (P:=P) (pCM v G r) e
 have eq (t:R):component (proj (EP a v (.inr (e,ratio a m e t))) G) r=A+Polynomial.C t*B:=(ext_component ..).t (hspan t)
 have hA:A+Polynomial.X*B=0:=by
  apply Polynomial.funext;intro t;have hh:=Ev (he t) (r:=r) (by omega)
  simp_all
 have hB:B=0:=by
  apply Polynomial.funext;intro t;have hh:=drv (he t) hr
  rw[eq,eq_neg_of_add_eq_zero_left hA] at hh;simp_all
 change P (a e j)=0;grind
end
open MeasureTheory Filter Topology
lemma cV(p):CT (value p):=by
 apply p.continuous_eval.cp (show CT (fun z:Pt=>(![z.1,z.2]:Fin 2->R)) from ?_)
 fun_prop
lemma cW(ρ):CT (weight ρ):=by unfold weight;fun_prop
lemma CW(ρ)(p):CT (Wt ρ p):=(cW ρ).mul (cV p)
lemma dk{ρ}{z}(hz:z∈disk ρ):|z.1|<=|ρ|∧|z.2|<=|ρ|:=by
 change 0<ρ^2-z.1^2-z.2^2 at hz;rw[←sq_le_sq,←sq_le_sq]
 constructor<;>nlinarith[sN z.1,sN z.2]
lemma weight_nonneg(ρ)(z):0<=weight ρ z:=Lx _ _
end FL.FR.Mm
end
open MeasureTheory
section
open Filter Topology
open scoped Classical
namespace FL.FR.TV
open Mm
open Sw (Of vi ID SE toZero Ci)
variable{C M a ρ ε:ℝ}
def Ht(m h m' h':R):Pt:=let x:=(h'-h)/(m-m')
 (x,m*x+h)
def vQ(f:Pt->R)(m h:R)(q:RP):R:=∫x:R,f (x,m*x+h)*q.eval x
@[simp] lemma vQO(f)(m h):vQ f m h 1=vi f m h:=by simp[vQ,vi]
def BD(C:R)(q:RP):Prop:=q.natDegree<=2∧∀j≤2,|q.coeff j|<=C
lemma BD.one(hc:1<=C):BD C 1:=by refine⟨by simp,fun j _=>?_⟩;rw[Polynomial.coeff_one];grind
lemma BD.mono{q}{D}(hq:BD C q)(h:C<=D):BD D q:=⟨hq.1,fun j hj=>(hq.2 j hj).t h⟩
abbrev Coeffs(C:R):=↥(cB (0:Fin 3->R) C)
def BD.pack{q:RP}(hq:BD C q):Coeffs C:=⟨fun j=>q.coeff j.1,by
  rw[mB,dz]
  apply(PN ((An _).t (hq.2 0 (by decide)))).2;intro j;rw[na];exact hq.2 _ (nL j.2)⟩
def PY(v:Coeffs C)(x:R):R:=∑j:Fin 3,v.1 j*x^j.1
lemma BD.eval{q:RP}(hq:BD C q)(x):PY hq.pack x=q.eval x:=by
 rw[Polynomial.eval_eq_sum_range' (n:=3) (Nat.lt_succ_iff.2 hq.1)];tauto
lemma cv(C):CT (fun w:Coeffs C×R=>PY w.1 w.2):=by
 unfold PY
 exact continuous_finsetSum _ fun j _=>((nY j).cp (continuous_subtype_val.cp continuous_fst)).mul
   (by fun_prop)
def FI(Ω:Set Pt)(M:R):Prop:=∀z∈Ω,‖z‖<M
lemma FI.off{Ω}{f}(h:FI Ω M)(hf:∀z∉Ω,f z=0):Of f M:=fun z hz=>hf z fun h'=>(h z h').neG hz
lemma fD(ρ):FI (disk ρ) (|ρ|+1):=by intro z hz;let⟨h1,h2⟩:=dk hz;rw[Prod.norm_def,na,na];grind
lemma fiB(M):FI {z|‖z‖<M} M:=fun _ h=>h
lemma og{f:Pt->R}(h:Of f M)(x y)(hx:M<=|x|):f (x,y)=0:=by apply h;simp_all
lemma uf{P}[MetricSpace P][CompactSpace P]
  {f:P->Pt->R}(hf:CT (uc f))(hs:∀p,Of (f p) M):UniformContinuous (uc f):=by
 apply HasCompactSupport.uniformContinuous_of_continuous _ hf
 apply HasCompactSupport.of_support_subset_isCompact
  (isCompact_univ (X:=P)|>.prod (iC (0:Pt) M))
 intro w hw;refine⟨MU _,?_⟩;rw[mB,dz];exact lN fun h=>hw (hs _ _ h.le)
end FL.FR.TV
end
open scoped Classical
namespace FL.FR.Section
open Mm TV
variable{St LB σ:Type*}
def fo(m h:R):=-m*h/(1+m^2)
def rad2(m h:R):=h^2/(1+m^2)
def rn(L t:R):=16*(1+L^2)*t^2
def Cs(a:St->F4->LB)(i:LB)(e:St):Prop:=∃r,a e r=i
structure GD[fT St][fT LB](a:St->F4->LB)
  (X:St->ℝ×ℝ)(m h:LB->ℝ)(L sep ρ t c:ℝ)(R:N):Prop where
 inc:Inc a X m h
 posR:0<R
 bD:∀e,(X e).1^2+(X e).2^2<=3
 slopes:∀i,|m i|<=L
 separated:∀e r s,r≠s->sep<=|m (a e r)-m (a e s)|
 pairs:∀i j,i≠j->#(Finset.univ.filter fun e=>Cs a i e∧Cs a j e)<=2
 inside:∀i,rad2 (m i) (h i)<ρ^2
 ri:∀i x,|x-fo (m i) (h i)|<=3*t->c*R<=(#(Finset.univ.filter fun e=>Cs a i e∧|(X e).1-x|<=t):ℝ)
 few:(#(Finset.univ.filter fun i=>ρ^2-rn L t<=rad2 (m i) (h i)):ℝ)<=c*R/10
structure Witness[fT LB][fT σ](a:St->F4->LB)
  (X:St->ℝ×ℝ)(m h:LB->ℝ)(v:LB->σ->ℝ)
  (ρ ε:ℝ)(R d:N)(q:LB->RP):Prop where
 degree:∀i,(q i).natDegree<=d
 bD:∀i,BD 1 (q i)
 compatible:Compatible a m fun e r=>(q (a e r)).eval (X e).1
 orthogonal:∀G:σ->Poly,(∀j,(G j).totalDegree<=d+1)->(∀i,(dS (m i))^[d+1] (proj (v i) G)=0)->∑i,vQ (Wt ρ (proj (v i) G)) (m i) (h i) (q i)=0
 energy:ε*R<=∑i,vQ (weight ρ) (m i) (h i) ((q i)^2)
end FL.FR.Section
end
section
open Filter Topology MeasureTheory Finset
open scoped Classical
namespace FL.FR.Sw
open Ay RD
variable{ι:Type*}{F:Filter ι}{L a δ:ℝ}{S:PH L a δ}{B:RD S}{D:S.Data}{G:SH D.tS}{P:B.Ph D}{Y:ι->Vw}{d:N}{v:B.DO d}{w:Vw}{J K:N}
structure Ct(P:B.Ph D)(G:SH D.tS) where
 K:N
 big:rD P.A<=K
 ρ:R
 t:R
 c:R
 positive:0<ρ
 lower:1<=ρ^2
 upper:ρ^2<=2
 length:0<t
 short:t<=1/2
 density:0<c
 thin:Mg L t<=1
def ba(w:Vw)(G:SH D.tS)(B:RD S)(K:N):=(w.nodes B K).filter (fun p=>B.bA G w.j p.1)
lemma mD{p}:p∈ba w G B K↔p∈w.nodes B K∧B.bA G w.j p.1:=mf
lemma Sv.bL(s:Sv P G F Y)(K):Lf (fun i=>(#(ba (Y i) G B K):ℝ)/((Y i).R:ℝ)^2) F (𝓝 0):=Sz (.fa fun _=>by positivity) (.fa fun _=>dd ((by
   rw[gs]
   exact Cl.2 (cI Subtype.val
    (fun p hp=>mf.2 ⟨Mn.1 (mD.1 hp).1,(mD.1 hp).2⟩)
    (by simp)))) (sN _)) (s.small K)
namespace Ct
variable(A:Ct P G)
section
variable(w:Vw)
def dI(l:B.Ca):=ru (B.SP l) (w.off P l)
def Ba:=(w.aV G B A.K).filter fun l=>|dI (P:=P) w l-A.ρ^2|<=Mg L A.t
def Dd(l:B.Ca):=(ba w G B A.K).filter (B.inc l)
def rv:=(w.aV G B A.K).filter fun l=>A.c*w.R<#(A.Dd w l)
def keep:=(w.aV G B A.K).filter fun l=>dI (P:=P) w l<A.ρ^2∧l∉A.rv w
def marks:=(w.nodes B A.K).filter fun p=>B.se D p∧len2 (w.site P p)<=A.ρ^2+Mg L A.t∧∀r,B.ra p r∈A.keep w
variable{w}
lemma Mb{l}:l∈A.Ba w↔l∈w.aV G B A.K∧|dI (P:=P) w l-A.ρ^2|<=Mg L A.t:=mf
lemma mK{l}:l∈A.keep w↔l∈w.aV G B A.K∧dI (P:=P) w l<A.ρ^2∧l∉A.rv w:=mf
lemma mv{l}:l∈A.rv w↔l∈w.aV G B A.K∧A.c*w.R<#(A.Dd w l):=mf
lemma mM{p}:p∈A.marks w↔p∈w.nodes B A.K∧B.se D p∧len2 (w.site P p)<=A.ρ^2+Mg L A.t∧∀r,B.ra p r∈A.keep w:=mf
abbrev lV{l}(hl:l∈A.keep w):=(MA.1 (A.mK.1 hl).1).1
lemma reC(w):(#(A.rv w):ℝ)*(A.c*w.R)<=4*(#(ba w G B A.K):ℝ):=by
 rw[←nE,←sK]
 exact(su (fun l hl=>(A.mv.1 hl).2.le)).t
  ((by
   let W:=ba w G B A.K
   have hh (r:F4):∑l∈rl B (A.rv w) r,(#(A.Dd w l):ℝ)<=(#W:ℝ):=by
    have hu:∑l∈rl B (A.rv w) r,∑p∈W,gate (B.inc l p)<=∑ _p∈W,(1:ℝ):=by
     rw[sum_comm];apply su;intro p _
     rw[gs];apply Nat.cast_le_one.2;refine card_le_one.2 fun l hl j hj=>?_;let⟨h1,h2⟩:=mf.1 hl
     obtain⟨h3,h4⟩:=mf.1 hj;have he:=B.ir h2;have he':=B.ir h4;rw[(Mr.1 h1).2] at he;rw[(Mr.1 h3).2] at he'
     grind
    simpa only[gs,sK,nE,mo,Dd,W] using hu
   rw[rU];simpa using su (s:=univ) (fun r _=>hh r)))
lemma Rv(s:Sv P G F Y):Lf (fun i=>(#(A.rv (Y i)):ℝ)/(Y i).R) F (𝓝 0):=by
 have hh:=((s.bL A.K).cm 4).div_const A.c;rw[mul_zero,zd] at hh;apply Sz (.fa fun _=>by positivity) _ hh
 filter_upwards[s.pos] with i hi;have hc:=A.density;have hr:=by exact hi
 field_simp
 nlinarith only[A.reC (Y i)]
end
def role(w:Vw)(p:A.marks w)(r:F4):A.keep w:=⟨B.ra p.1 r,(A.mM.1 p.2).2.2.2 r⟩
def X(w:Vw)(p:A.marks w):=w.site P p.1
def m(w:Vw)(l:A.keep w):=B.SP l.1
def h(w:Vw)(l:A.keep w):=w.off P l.1
def Fe(w:Vw)(v:B.DO d)(l:A.keep w):=v l.1
lemma inc(w):Inc (A.role w) (A.X w) (A.m w) (A.h w):=fun p r=>w.tN P (B.iA p.1 r)
lemma Cs{p}{l}:Section.Cs (A.role w) l p↔B.inc l.1 p.1:=by
 constructor
 ·rintro⟨r,rfl⟩
  exact B.iA _ _
 rintro⟨r,hr⟩;exact⟨r,Subtype.ext hr⟩
lemma nD{p}(hp:p∈A.marks w):len2 (w.site P p)<=3:=by
 let⟨_,_,hx,_⟩:=A.mM.1 hp
 exact hx.t (by linarith only[A.upper,A.thin])
lemma mR{p}(hn:p∈w.nodes B A.K)
  (hp:B.se D p)(hz:len2 (w.site P p)<=A.ρ^2+Mg L A.t)
  (hb:¬B.bA G w.j p.1)(hf:p∉A.marks w):∃r,B.ra p r∉A.keep w∧B.ra p r∈A.Ba w∪A.rv w:=by
 let⟨r,hr⟩:=not_forall.1 (fun h=>hf (A.mM.2 ⟨hn,hp,hz,h⟩));refine⟨r,hr,?_⟩
 have ha:=MA.2 ⟨P.good.CV hp _,(p,r),rfl,hn,hb⟩;by_cases hd:B.ra p r∈A.rv w
 ·exact ur _ hd
 apply mU _ (A.Mb.2 ⟨ha,?_⟩)
 rw[Ao (sub_nonneg.2 (lN fun h=>hr (A.mK.2 ⟨ha,h,hd⟩))),sub_le_iff_le_add,Ad]
 exact(radius2_le (w.tN P (B.iA p r))).t hz
def Gs(w:Vw)(l:A.keep w)(x:R):=univ.filter fun p:A.marks w=>Section.Cs (A.role w) l p∧|(A.X w p).1-x|<=A.t
lemma Ei{l}{x}(V:FS B.Nd)
  (hV:∀p∈V,p∈w.nodes B A.K∧B.se D p∧B.inc l.1 p∧|(w.site P p).1-x|<=A.t∧len2 (w.site P p)<=A.ρ^2+Mg L A.t):#V<=#(A.Gs w l x)+#(A.Dd w l.1)+(#(A.Ba w)+#(A.rv w))*2:=by
 let T:=(A.Ba w∪A.rv w) \ A.keep w;let H:=fun j=>V.filter (B.inc j);let W:=(A.Gs w l x).image Subtype.val
 have hf:V⊆W∪A.Dd w l.1∪T.biUnion H:=by
  intro p hp;have⟨h1,h2,h3,h4,h5⟩:=hV p hp;by_cases h:p∈A.marks w
  ·exact mU _ (mU _ (mG.2
    ⟨⟨p,h⟩,mf.2 ⟨mem_univ _,A.Cs.2 h3,h4⟩,rfl⟩))
  by_cases hb:B.bA G w.j p.1
  ·exact mU _ (ur _ (mf.2 ⟨mD.2 ⟨h1,hb⟩,h3⟩))
  have⟨r,hk,hm⟩:=A.mR h1 h2 h5 hb h
  exact ur _ (mem_biUnion.2 ⟨_,(by grind),mf.2 ⟨hp,B.iA p r⟩⟩)
 apply(CL hf).t;apply(card_union_le _ _).t;refine aa (by grind) ?_
 have hi (j)(hj:j∈T):#(H j)<=2:=by
  have hn:l.1≠j:=by grind
  exact B.Ia hn _ (by grind)
 apply card_biUnion_le.trans;apply(su hi).t;rw[sK,sQ];grind
def tb(w:Vw):=Section.GD (A.role w) (A.X w) (A.m w) (A.h w)
 L a A.ρ A.t A.c w.R
lemma stb(w)(hR:0<w.R)
  (hin:∀p:B.Nd,len2 (w.site P p)<=3->p∈w.nodes B (rD P.A))
  (hband:(#(A.Ba w):ℝ)<=A.c*w.R/10)
  (hrem:(#(A.rv w):ℝ)<=A.c*w.R)
  (hs:∀l∈w.aV G B A.K,∀x:ℝ,|x|<=5->∃V:FS B.Nd,10*A.c*w.R<=#V∧∀p∈V,B.se D p∧B.inc l p∧|(w.site P p).1-x|<=A.t):A.tb w:=by
 refine⟨A.inc w,hR,fun p=>A.nD p.2,fun l=>B.sB _,fun p r s h=>P.bw.Tv p.1 p.1 h,?_,fun i=>(A.mK.1 i.2).2.1,?_,?_⟩
 ·intro l j h
  let V:=univ.filter (fun p:A.marks w=>Section.Cs (A.role w) l p∧Section.Cs (A.role w) j p)
  have hh:=B.Ia (l:=l.1) (k:=j.1) (fun he=>h (Subtype.ext he))
   (V.image Subtype.val) (by
    intro p hp;obtain⟨b,hb,rfl⟩:=mG.1 hp
    exact⟨A.Cs.1 (mf.1 hb).2.1,A.Cs.1 (mf.1 hb).2.2⟩)
  rwa[card_image_of_injective _ Subtype.val_injective] at hh
 ·intro l x hx
  have hu:|x-nT (B.SP l.1) (w.off P l.1)|<=3*A.t:=by simpa only[m,h,Section.fo,nT,neg_mul] using hx
  obtain⟨hl,hd,_⟩:=A.mK.1 l.2;have hb:=neB (hd.le.trans A.upper)
  have h0:|x|<=5:=(abs_le.2 (by constructor<;>linarith only[A.short,abs_le.1 hu,abs_le.1 hb]))
  obtain⟨V,hcard,hV⟩:=hs _ hl x h0
  have hv:#V<=#(A.Gs w l x)+#(A.Dd w l.1)+(#(A.Ba w)+#(A.rv w))*2:=by
   apply A.Ei;intro p hp
   obtain⟨h1,h2,h3⟩:=hV p hp;have hh:=nrR hd (B.sB _) hu (w.tN P h2) h3
   have he:=hin p (hh.t (by linarith only[A.upper,A.thin]))
   exact⟨Mn.2 (bm (NM _ A.big) (Mn.1 he)),h1,h2,h3,hh⟩
  change A.c*w.R<=(#(A.Gs w l x):ℝ);have hr:=Cl (α:=ℝ)|>.mpr hv;push_cast at hr
  linarith only[hr,hcard,(by
   obtain⟨h,_,hh⟩:=A.mK.1 l.2
   exact lN (fun h'=>hh (A.mv.2 ⟨h,h'⟩))),hband,hrem,CN (α:=ℝ) #(A.Ba w)]
 ·apply Ln _ hband
  apply Cl.2;apply cI Subtype.val _ Subtype.val_injective.injOn;intro l hl;obtain⟨h1,h2,_⟩:=A.mK.1 l.2
  have he:A.ρ^2-Mg L A.t<=dI (P:=P) w l.1:=(mf.1 hl).2;exact A.Mb.2 ⟨h1,abs_le.2 ⟨by linarith,by linarith⟩⟩
end Ct
lemma Sv.gdW{Y}(s:Sv P G U Y)(Z:B.RT)
  (hY:∀i,(Y i).R=i)(K)(hK:rD P.A<=K):∃A:Ct P G,A.K=K∧∀ᶠ i in U,A.tb (Y i):=by
 let⟨C,hC,hc⟩:=s.count Z K;let⟨c,hc',hs⟩:=s.el Z K
 let⟨t,ρ,ht,ht',_,hm,hρ,hρ₁,hρ₂,ha⟩:=annl (fun i=>(Y i).aV G B K) (fun i=>Ct.dI (P:=P) (Y i))
   (by positivity:0<16*(1+L^2)) (by positivity:0<c/100) hC (by simpa only[hY] using hc)
 let A:Ct P G:=⟨K,hK,ρ,t,c*t/10,hρ,hρ₁,hρ₂,ht,ht',by positivity,hm⟩;refine⟨A,rfl,?_⟩
 filter_upwards[s.pos,s.inside,ha,hs t ht (by linarith),(A.Rv s).ev (gx A.density)] with i hi hi' hA hV hd
 refine A.stb _ hi hi' ?_ ((Di (by positivity:0<((Y i).R:ℝ))).1
  (lF hd)) ?_
 ·change(#(A.Ba (Y i)):ℝ)<=c*t/10*(Y i).R/10
  rw[hY];exact hA.tq (by ring)
 ·grind
namespace Ct
variable(A:Ct P G)
def lT(w:Vw):=ba w G B A.K∪
 (A.rv w).biUnion fun l=>w.tH A.K l
lemma lstC(w)(Z:B.RT)(hr:0<w.R):#(A.lT w)<=#(ba w G B A.K)+#(A.rv w)*((2*stepBound L A.K A.K+1)*w.R):=by
 refine(card_union_le _ _).t (nA ?_ _);apply card_biUnion_le.trans
 simpa using
  su (s:=A.rv w) (fun l _=>thC Z l hr A.K)
lemma los(s:Sv P G F Y)(Z:B.RT):Lf (fun i=>(#(A.lT (Y i)):ℝ)/((Y i).R:ℝ)^2) F (𝓝 0):=by
 let c:=(2*stepBound L A.K A.K+1:N);have hh:=(s.bL A.K).add ((A.Rv s).mc (c:ℝ));rw[zero_mul,za] at hh
 apply Sz (.fa fun _=>by positivity) _ hh;filter_upwards[s.pos] with i hi
 apply(dd (Cl (α:=ℝ)|>.mpr
  (A.lstC _ Z hi)) (by simp)).tq
 grind
section
variable{p:B.Nd}(hn:p∈w.nodes B A.K)(hp:len2 (w.site P p)<A.ρ^2)(hh:p∉A.lT w)
include p hn hp hh
abbrev kp(r)(hl:B.lV D (B.ra p r)):=A.mK.2 ⟨MA.2 ⟨hl,(p,r),rfl,hn,(fun h=>hh (mU _ (mD.2 ⟨hn,h⟩)))⟩,(radius2_le (w.tN P (B.iA p r))).tl hp,fun h=>hh (ur _ (mem_biUnion.2 ⟨_,h,mh.2 ⟨hn,B.iA _ _⟩⟩))⟩
abbrev mr(hc:B.se D p):=by exact A.mM.2 ⟨hn,hc,hp.le.trans (AR (by unfold Mg;positivity)),fun r=>A.kp hn hp hh r (P.good.CV hc _)⟩
end
abbrev seL(w)(p:A.marks w):=(A.mM.1 p.2).2.1
end Ct
def Bm{E:Type*}[PseudoMetricSpace E](z:E)(r:R)(x:E):R:=max 0 (r-dist x z)
lemma bz{E}[PseudoMetricSpace E](z:E){r}(hr:0<r):0<Bm z r z:=by simpa[Bm] using hr
lemma Bp{E}[PseudoMetricSpace E]{z x:E}{r:R}:0<Bm z r x↔dist x z<r:=by simp[Bm]
lemma cb{E}[PseudoMetricSpace E](z:E)(r:R):CT (Bm z r):=by unfold Bm;fun_prop
lemma CB{f}{M}(hM:0<=M)(h:∀p,|f p|<=M)(p):|B.cells f p|<=M:=by unfold cells;grind
lemma ndm(w:Vw)(P:B.Ph D)(K:N)(u)
  (ψ:Pt->ℝ):aM w.q w.R K (fun p=>B.cells u p*ψ (P.sR w.q w.R p))=(∑p∈w.nodes B K,u p*ψ (w.pos P p))/(w.R:ℝ)^2:=by
 rw[Ns,aM];congr 1;apply Sc rfl;intro p _;unfold cells;split
 ·rfl
 rw[zero_mul]
lemma ric(s:Sv P G F Y)(A:Ct P G)(Z:B.RT)
  {u}{M c}(hc:0<c)(hu:Hm (B.cells u) c)
  (hM:0<M)(hb:∀p,|u p|<=M)
  {z}(hz:len2 z<1){r}(hr:0<r):∃γ:ℝ,0<γ∧∀ᶠ i in F,∃V:FS B.Nd,γ*((Y i).R:ℝ)^2<=#V∧∀p∈V,p∈(Y i).nodes B A.K∧p∉A.lT (Y i)∧len2 ((Y i).site P p)<A.ρ^2∧dist ((Y i).site P p) z<r∧0<u p:=by
 refine Planar.interiorMass F (fun i=>(Y i).R) (fun i=>(Y i).nodes B A.K) (fun i=>A.lT (Y i))
  (fun i=>(Y i).site P) (fun i=>(Y i).pos P) u (MP (jP P.A) hc) hM hb hr A.lower hz s.pos (A.los s Z) (fun ht=>s.close A.K ht) ?_
 intro φ hf hs
 have hlim:=s.al.Hy P (CB hM.le hb) hu hf (show Of φ 3 from hs) A.big
 simp only[ndm] at hlim
 exact hlim
namespace Ct
variable(A:Ct P G)
lemma EU(s:Sv P G F Y)(Z:B.RT)(hv:P.Gen v)
  {p}(hp:B.se D p)
  {U0}(hu:IsOpen U0)(h:P.feature v∘B.ra p∈U0):∃γ:ℝ,0<γ∧∀ᶠ i in F,∃V:FS B.Nd,γ*((Y i).R:ℝ)^2<=#V∧∀b∈V,b∈A.marks (Y i)∧P.feature v∘B.ra b∈U0:=by
 let⟨ε,he,hb⟩:=Metric.isOpen_iff.1 hu _ h;let f:=Bm (P.feature v∘B.ra p) ε
 let u:=fun b:B.Nd=>if B.se D b then f (P.feature v∘B.ra b) else 0;let⟨c,hc,hc'⟩:=hv.marks f (cb _ _)
 have hbound (b:B.Nd):|u b|<=ε:=by
  unfold u;split
  ·rw[Ao (show 0<=f (P.feature v∘B.ra b) from Lx _ _)]
   exact max_le he.le (by simp)
  grind
 let⟨γ,hγ,hg⟩:=ric s A Z (u:=u) (hc' (fun _=>Lx _ _) p hp (bz _ he)) hc he hbound
  (by norm_num[len2]:len2 0<1) zo
 refine⟨γ,hγ,?_⟩;filter_upwards[hg] with i hi;let⟨V,hcard,hV⟩:=hi;refine⟨V,hcard,fun b hb'=>?_⟩
 let⟨h1,h2,h3,_,h4⟩:=hV b hb'
 have hch:B.se D b:=by grind
 rw[show u b=_ from ip hch] at h4;exact⟨A.mr h1 h3 h2 hch,hb (Metric.mem_ball.2 (Bp.1 h4))⟩
end Ct
end FL.FR.Sw
end
section
open Finset EuclideanGeometry Filter Topology
open scoped Classical BigOperators
namespace FL.FR
open Ay
namespace RD
variable{L a δ:ℝ}{S:PH L a δ}(B:RD S)(D:S.Data){d:N}(v:B.DO d)
def rk(f:(F4->Fin d->R)->R):Index->R:=B.cells (fun p=>if B.se D p then f (v∘B.ra p) else 0)
structure ak:Prop where
 bD:∃C:R,0<C∧∀l,∀j,|v l j|<=C
 marks:∀f:(F4->Fin d->R)->R,CT f->
  ∃c:R,Hm (B.rk D v f) c∧((∀x,0<=f x)->∀p,B.se D p->0<f (v∘B.ra p)->0<c)
def RR:Prop:=∀p,B.se D p->∀j,DT (B.SP∘B.ra p) (fun r=>v (B.ra p r) j)=0
def SN:Prop:=∀θ:Fin d->R,(∀l,B.lV D l->∑j,v l j*θ j=0)->θ=0
variable{B D v}
lemma Ph.Gen.regular{P:B.Ph D}(h:P.Gen v):B.ak D v:=by
 refine⟨h.bD,?_⟩;intro f hf
 let⟨c,hc,he⟩:=h.marks (fun x:F4->Feature d=>f (fun r=>(x r).1)) (by fun_prop)
 exact⟨c,hc,fun hp=>he (fun x=>hp _)⟩
end RD
end FL.FR
end
section
open Filter Topology MeasureTheory Finset
open scoped Classical
namespace FL.FR.Sw
open Ay RD
section
variable{ι:Type*}{F:Filter ι}{L a δ:ℝ}{S:PH L a δ}{B:RD S}{D:S.Data}{G:SH D.tS}{P:B.Ph D}{Y:ι->Vw}{d:N}{v:B.DO d}{w:Vw}{J K:N}
abbrev Lv(B:RD S)(D:S.Data):={l:B.Ca//B.lV D l}
abbrev Sel(B:RD S)(D:S.Data):={p:B.Nd//B.se D p}
def vec(D:S.Data)(v:B.DO d)(l:Lv B D):Fin d->R:=v l.1
def SP(B:RD S)(D:S.Data)(l:Lv B D):=B.SP l.1
def vR(P:B.Ph D)(p:Sel B D)(r:F4):Lv B D:=⟨B.ra p.1 r,P.good.CV p.2 r⟩
def Vw.height(w:Vw)(P:B.Ph D)(l:Lv B D):=w.off P l.1
def Ct.wW(A:Ct P G)(w:Vw):FS (Lv B D):=Finset.subtype (B.lV D) (A.keep w)
lemma Ct.MW(A:Ct P G){l}:l∈A.wW w↔l.1∈A.keep w:=mem_subtype
def Vw.pop(w:Vw)(G:SH D.tS)(B:RD S)(K:N):FS (Lv B D):=Finset.subtype (B.lV D) (w.aV G B K)
lemma ME{l}:l∈w.pop G B K↔l.1∈w.aV G B K:=mem_subtype
def group(I:FS (Lv B D))(r:F4):=I.filter fun l=>B.role l.1=r
lemma MG{I}{r:F4}{l:Lv B D}:l∈group I r↔l∈I∧B.role l.1=r:=mf
end
variable{L a δ:ℝ}{S:PH L a δ}{B:RD S}{D:S.Data}{G:SH D.tS}{P:B.Ph D}{d:N}{v:B.DO d}{w:Vw}{J K:N}
def fM(w:Vw)(P:B.Ph D)(K:N)(u:Lv B D->Pt->ℝ):=(∑p∈w.nodes B K,∑r:F4,if hl:B.lV D (B.ra p r) then
   P.speed (B.ra p r)*u ⟨_,hl⟩ (w.pos P p)
  else 0)/(w.R:ℝ)^2
lemma fME(w)(P)(K)
  (I:FS (Lv B D))(u:Lv B D->Pt->ℝ)
  (hu:∀l∉I,∀z,u l z=0):fM w P K u=(∑l∈I,VS w P K (u l) l.1)/w.R:=by
 let W:=I.image (fun l=>l.1)
 let f (l:B.Ca)(p:B.Nd):=if hl:B.lV D l then P.speed l*u ⟨l,hl⟩ (w.pos P p) else 0
 have he (l:B.Ca)(p:B.Nd):(if l∈W then f l p else 0)=f l p:=by grind
 have hh:∑l∈W,∑p∈w.tH K l,f l p=∑p∈w.nodes B K,∑r:F4,f (B.ra p r) p:=by
  rw[rU,sum_comm (s:=w.nodes B K)]
  exact Sc rfl fun r _=>(um w K W r f).t (by grind)
 change(∑p∈w.nodes B K,∑r:F4,f (B.ra p r) p)/(w.R:ℝ)^2=_;rw[←hh,sq,div_mul_eq_div_div];unfold W
 rw[sum_image (by simp),sum_div];congr 1;apply Sc rfl;intro l _;simp[f,Dp l.2,←Mu,VS,Md]
lemma fMW(w)(P)(K)
  (I:FS (Lv B D))(g:Lv B D->ℝ)(u:Lv B D->Pt->ℝ)
  (hu:∀l∉I,∀z,u l z=0):fM w P K (fun l z=>g l*u l z)=(∑l∈I,g l*VS w P K (u l) l.1)/w.R:=by
 rw[fME w P K I _ (by grind)];simp[VS,←Mu,Md,Mf (g _)]
variable{ι:Type*}{F:Filter ι}{Y:ι->Vw}{T:Type*}[fT T]
lemma aG{f:T->Pt->R}(hf:∀j,CT (f j))
  (ho:∀j,Of (f j) 3)(c:T->R)(m h):vi (fun z=>∑j,c j*f j z) m h=∑j,c j*vi (f j) m h:=by
 have hi (j:T):IG (fun x:R=>f j (x,m*x+h)):=by
  have hu:Of (fun x:R=>f j (x,m*x+h)) 3:=fun x hx=>TV.og (ho j) _ _ (by rwa[←na])
  exact((hf j).cp (by fun_prop)).icp hu.Cm
 unfold vi;rw[integral_finsetSum]
 ·exact Sc rfl fun j _=>integral_const_mul _ _
 ·exact fun j _=>(hi j).const_mul _
lemma smpT(w:Vw)(P:B.Ph D)(K:N)
  (f:T->Pt->R)(c:T->R)(l):VS w P K (fun z=>∑j,c j*f j z) l=∑j,c j*VS w P K (f j) l:=by
 unfold VS;rw[sum_comm,sum_div,Mu];exact Sc rfl fun j _=>by rw[←Mu];ring
lemma Sv.inT(s:Sv P G F Y)(Z:B.RT)
  (hK:rD P.A<=K){f:T->Pt->R}(hf:∀j,CT (f j))
  (ho:∀j,Of (f j) 3){η}(hη:0<η):∀ᶠ i in F,∀l∈(Y i).aV G B K,∀c:T->R,(∀j,|c j|<=1)->let u:=fun z=>∑j,c j*f j z
   |vi u (B.SP l) ((Y i).off P l)-VS (Y i) P K u l|<=(Fintype.card T:R)*η:=by
 filter_upwards[Ea.2 fun j=>s.integrate Z K (hf j) (ho j) hK hη] with i hi;intro l hl c hc;dsimp only
 rw[aG hf ho,smpT,←card_univ];apply SE;intro j _;rw[←Ml,Am,aC];exact(mO (An _) (hc j)).t (hi j l hl)
open TV (BD)
def nm(f:Pt->R)(j:Fin 3×Fin 3)(z:Pt):=f z*z.1^j.1.1*z.1^j.2.1
def Rf(q q':RP)(j:Fin 3×Fin 3):=q.coeff j.1.1*q'.coeff j.2.1
lemma pCL{q q':RP}(hq:BD 1 q)(hq':BD 1 q')
  (j):|Rf q q' j|<=1:=by
 rw[Rf,Am]
 exact(mO (An _) (hq.2 _ (nL j.1.2))).t
  (hq'.2 _ (nL j.2.2))
lemma Sv.inP(s:Sv P G F Y)(Z:B.RT)
  (hK:rD P.A<=K){f:Pt->R}(hf:CT f)
  (ho:Of f 3){η}(hη:0<η):∀ᶠ i in F,∀l∈(Y i).aV G B K,∀q q':RP,BD 1 q->BD 1 q'->|TV.vQ f (B.SP l) ((Y i).off P l) (q*q')-VS (Y i) P K (fun z=>f z*(q*q').eval z.1) l|<=9*η:=by
 have hc:∀j,CT (nm f j):=by intro j;unfold nm;fun_prop
 have hs:∀j,Of (nm f j) 3:=by intro j z hz;rw[nm,ho z hz,zero_mul,zero_mul]
 filter_upwards[s.inT Z hK hc hs hη] with i hi;intro l hl q q' hq hq';have hu:=hi l hl _ (pCL hq hq')
 simp only[←(show(fun z:Pt=>f z*(q*q').eval z.1)=fun z=>∑j,Rf q q' j*nm f j z from by
  funext z
  rw[Polynomial.eval_mul,←hq.eval,←hq'.eval,Sy];simp only[TV.PY,TV.BD.pack,SM,Mu];rw[sum_comm]
  exact Sc rfl fun i _=>Sc rfl fun j _=>by unfold Rf nm;ring)] at hu
 rw[show(Fintype.card (Fin 3×Fin 3):R)=9 by norm_num] at hu;exact hu
end FL.FR.Sw
end
section
open Finset
open MeasureTheory Filter Topology
open scoped Classical
namespace FL.FR
namespace Fi
open Mm TV
open Ay (U)
variable{LB σ:Type*}{G:Subalgebra ℝ (LB->ℝ)}{Λ:(LB->ℝ)->ℝ}{v:LB->σ->ℝ}
structure Faithful(G:Subalgebra R (LB->R))(Λ:(LB->R)->R):Prop where
 add:∀f∈G,∀g∈G,Λ (f+g)=Λ f+Λ g
 smul:∀c:R,∀f∈G,Λ (c•f)=c*Λ f
 pos:∀f∈G,f≠0->0<Λ (f*f)
lemma Faithful.zero(H:Faithful G Λ):Λ 0=0:=by simpa using H.smul 0 0 G.zero_mem
lemma Faithful.sub(H:Faithful G Λ){f g}(hf:f∈G)(hg:g∈G):Λ (f-g)=Λ f-Λ g:=by
 rw[sE,H.add _ hf _ (G.neg_mem hg)];have he:=H.smul (-1) _ hg;rw[neg_one_smul,neg_one_mul] at he;rw[he,sE]
lemma Faithful.sum(H:Faithful G Λ){ι}(s:FS ι)(f:ι->LB->R)
  (hf:∀j∈s,f j∈G):Λ (∑j∈s,f j)=∑j∈s,Λ (f j):=by induction s using iO with
 |empty=>simp[H.zero]
 |@insert j s hj ih=>
  have hu:∀k∈s,f k∈G:=(by grind)
  rw[sum_insert hj,sum_insert hj,H.add _ (hf _ (ei _ _)) _ (G.sum_mem hu),ih hu]
abbrev col(v:LB->σ->R)(j:σ)(i:LB):R:=v i j
variable[fT σ]
def dot(v:LB->σ->R)(x:σ->R):LB->R:=∑j,x j•col v j
lemma dA(v)(x:σ->R)(i:LB):dot v x i=∑j,v i j*x j:=by simp[dot,sY,Pi.smul_apply,sQ,col,Mc]
lemma DM(hv:∀j,col v j∈G)(x):dot v x∈G:=G.sum_mem (by bound)
def gram(Λ:(LB->R)->R)(v:LB->σ->R)(j k:σ):R:=Λ (col v j*col v k)
lemma Faithful.expand(H:Faithful G Λ)(hv:∀j,col v j∈G)
  {g}(hg:g∈G)(x):Λ (g*dot v x)=∑j,Λ (g*col v j)*x j:=by
 simp only[dot,Mu,mul_smul_comm];rw[H.sum _ _ (by bound)]
 exact Sc rfl fun j _=>(H.smul _ _ (G.mul_mem hg (hv j))).t (Mc _ _)
lemma Faithful.positive(H:Faithful G Λ)(hv:∀j,col v j∈G)
  (hs:SN v):PV (gram Λ v):=by
 intro x hx
 have hp:=H.pos _ (DM hv x) (by intro he;apply hx;apply hs;intro i;rw[←dA,he,Pi.zero_apply])
 rw[H.expand hv (DM hv x)] at hp;refine hp.trans_eq (Sc rfl fun j _=>?_);rw[Mc (dot v x),H.expand hv (hv j)]
 rfl
def action(M:σ->σ->R):(σ->R)→ₗ[R](σ->R) where
 toFun x j:=∑k,M j k*x k;map_add' x y:=by funext j;simp[MD,Sa]
 map_smul' c x:=by funext j;simp only[Pi.smul_apply,sQ,RingHom.id_apply,Mu];exact Sc rfl fun _ _=>Mf _ _ _
section
variable{M:σ->σ->ℝ}
lemma aJ(hp:PV M):Bj (action M):=by
 suffices hi:Ij (action M) from
  ⟨hi,LinearMap.injective_iff_surjective.1 hi⟩
 rw[←LinearMap.ker_eq_bot,LinearMap.ker_eq_bot'];intro x hx;by_contra hn
 have hh:0<∑j,action M x j*x j:=hp _ hn;simp[hx] at hh
def solve(hp:PV M):(σ->R)≃ₗ[R](σ->R):=(LinearEquiv.ofBijective (action M) (aJ hp)).symm
lemma slv(hp:PV M)(b)(j:σ):∑k,M j k*solve hp b k=b j:=CF ((LinearEquiv.ofBijective (action M) (aJ hp)).apply_symm_apply b) j
variable(H:Faithful G Λ)(hv:∀j,col v j∈G)(hp:PV (gram Λ v)){g:LB->ℝ}(hg:g∈G)
include H hv hp g hg
end
variable{w:N->FS LB}{m:LB->ℝ}{h:N->LB->ℝ}{Q:N->LB->RP}{ρ:ℝ}{d:N}
def L(w:N->FS LB)(m:LB->R)(h:N->LB->R)
  (Q:N->LB->RP)(ρ:R)(g:LB->R)(p:Poly)(n:N):R:=(∑i∈w n,g i*vQ (Wt ρ p) (m i) (h n i) (Q n i))/(n:R)
variable{F:σ->(Pt->ℝ)->ℝ}
lemma FV{St}{ra:St->F4->LB}
  (hρ:0<ρ)(hFrame:Slope.Frm ra m v 2)(hk:d<=1)(hs:SN v)
  (H:Faithful G Λ)(hm:m∈G)(hv:∀j,(fun i=>v i j)∈G)
  (hdeg:∀ᶠ n in U,∀i∈w n,(Q n i).natDegree<=d)
  (ho:∀ᶠ n in U,∀P:σ->Poly,(∀j,(P j).totalDegree<=d+1)->(∀i,(dS (m i))^[d+1] (proj (v i) P)=0)->∑i∈w n,vQ (Wt ρ (proj (v i) P)) (m i) (h n i) (Q n i)=0)
  (hlim:∀g∈G,∀p:Poly,∃t,Lf (L w m h Q ρ g p) U (𝓝 t))
  (hzero:∀g∈G,(∀j,Λ (g*(fun i=>v i j))=0)->∀p,Lf (L w m h Q ρ g p) U (𝓝 0)):∀g∈G,∀p,Lf (L w m h Q ρ g p) U (𝓝 0):=by
 have hp:=H.positive hv hs
 refine Planar.Fi.finiteMoments U G Λ v w m h Q ρ d (solve hp) H.add H.smul H.pos hp (slv hp)
  hρ ?_ hm hv hdeg ho hlim hzero
 intro D _ G hG hdir j
 apply Dg;intro r hr;by_cases h:r<=D
 ·have he:=vOS hFrame hk G hdir hr
  apply Polynomial.ext;intro k
  have hz:=by
   apply hs;intro i;rw[←cP]
   exact(cA (fun p:RP=>p.coeff k) (CF he i)).t
    (by simp)
  rw[Polynomial.coeff_zero];exact CF hz j
 ·exact Polynomial.coeff_eq_zero_of_natDegree_lt
   (((raD _).t (hG j)).tl (ln h))
end Fi
namespace TV
open Mm
open Sw (Of vi ID SE toZero Ci)
variable{C M a ρ ε:ℝ}
variable{ι LB:Type*}{F:Filter ι}{I:ι->FS LB}{R:ι->N}{m g:LB->ℝ}{h:ι->LB->ℝ}{Q:ι->LB->RP}{Ω:Set Pt}{A:ℝ}{φ:Pt->ℝ}
def average(I:ι->FS LB)(R:ι->N)(g m:LB->ℝ)
  (h:ι->LB->ℝ)(Q:ι->LB->RP)(i:ι)(f:Pt->ℝ):ℝ:=(∑l∈I i,g l*vQ f (m l) (h i l) (Q i l))/(R i:ℝ)
def Control(C:ℝ)(I:FS LB)(R:N)(g m:LB->ℝ)
  (Q:LB->RP):Prop:=0<R∧(#I:ℝ)<=C*R∧∀l∈I,|m l|<=C∧|g l|<=C∧BD C (Q l)
def Cn(F:Filter ι)(M:ℝ)(T:ι->(Pt->ℝ)->ℝ):Prop:=∃L:ℝ,0<=L∧∀ᶠ i in F,∀f u:Pt->ℝ,CT f->CT u->
  Of f M->Of u M->∀e:ℝ,0<=e->(∀z,|f z-u z|<=e)->
   |T i f-T i u|<=L*e
def Wk(F:Filter ι)(Ω:Set Pt)(A:ℝ)(T:ι->(Pt->ℝ)->ℝ):Prop:=∀f:Pt->ℝ,CT f->(∀z∉Ω,f z=0)->
  Lf (fun i=>T i f) F (𝓝 (A*∫z,f z))
lemma vG(hM:0<=M)(hc:0<=C)
  (hi:∀ᶠ i in F,Control C (I i) (R i) g m (Q i))(h):Cn F M (average I R g m h Q):=by
 obtain⟨B,hB,hb⟩:∃B:ℝ,0<B∧∀q:RP,BD C q->∀x,|x|<=M->|q.eval x|<=B:=by
  obtain⟨B,hB⟩:=(isCompact_univ (X:=Coeffs C)|>.prod
   (iC (0:ℝ) M)).exists_bound_of_continuousOn
    (cv C).continuousOn
  refine⟨max 1 B,(by simp),fun q hq x hx=>?_⟩;rw[←hq.eval,←na]
  exact(hB (hq.pack,x) ⟨MU _,by rwa[mB,dz,na]⟩).t (lX _ _)
 refine⟨C^2*B*(2*M),by positivity,?_⟩;filter_upwards[hi] with i hi';obtain⟨hr,hn,hu⟩:=hi'
 intro f u hf hu' hs ht e he hem;unfold average
 apply Ln (vg hr hc hn (show 0<=e*B*(2*M) by positivity)
  (fun l hl=>(hu l hl).2.1) ?_) (lq (by ring))
 intro l hl;have hc':CT (fun x=>(x,m l*x+h i l)):=by fun_prop
 have hq:=(Q i l).continuous
 apply ID hM ((hf.cp hc').mul hq) ((hu'.cp hc').mul hq)
 ·intro x hx
  dsimp;rw[og hs _ _ hx,zero_mul]
 ·intro x hx
  dsimp;rw[og ht _ _ hx,zero_mul]
 intro x;dsimp;rw[←sM,Am];rcases la |x| M with hx|hx
 ·exact MM (hem _) (hb _ (hu _ hl).2.2 _ hx) (An _) he
 rw[og hs _ _ hx,og ht _ _ hx,bf,aZ,zero_mul]
 positivity
lemma wOW{T}(ht:Cn F (|ρ|+1) T)
  (hw:∀p:Poly,Lf (fun i=>T i (Wt ρ p)) F (𝓝 0)):Wk F (disk ρ) 0 T:=by
 let⟨L,_,hl⟩:=ht;intro f hf hs;rw[zero_mul];refine toZero (L+1) fun e he=>?_
 let⟨p,hp⟩:=Planar.weightedApproximation ρ (fD ρ) f hf hs e he
 filter_upwards[hl,Metric.tendsto_nhds.1 (hw p) e he] with i hi hi';rw[Dq,bZ] at hi'
 have hb:=aL (T i f) (T i (Wt ρ p)) 0;rw[bZ,bZ] at hb
 exact hb.t ((Aa (hi f _ hf (CW _ _) ((fD ρ).off hs)
  ((fD ρ).off (fun _ hz=>wO p hz)) e he.le hp) hi'.le).tq (by ring))
end TV
namespace Fi
open Mm TV
open Ay (U)
variable{LB σ:Type*}{G:Subalgebra ℝ (LB->ℝ)}{Λ:(LB->ℝ)->ℝ}{v:LB->σ->ℝ}{w:N->FS LB}{m:LB->ℝ}{h:N->LB->ℝ}{Q:N->LB->RP}{ρ:ℝ}{d:N}
lemma exists_limit{C}(hc:0<=C)(h)(ρ)
  {g}(hi:∀ᶠ n in U,(#(w n):ℝ)<=C*n∧∀l∈w n,|m l|<=C∧|g l|<=C∧BD C (Q n l))(p):∃t,Lf (L w m h Q ρ g p) U (𝓝 t):=by
 have hh:∀ᶠ n in U,Control C (w n) n g m (Q n):=by filter_upwards[hi,(eg 0).fm Ay.UL] with n hn hn';trivial
 let⟨B,hB,hb⟩:=(vG (R:=id) (by positivity:0<=|ρ|+1) hc hh h)
 have ho:Sw.Of (Wt ρ p) (|ρ|+1):=(fD _).off (fun _ hz=>wO p hz);have he:=CW ρ p;let⟨M,hM,hm⟩:=ho.bound he
 refine⟨_,Ay.lI (M:=B*M) ?_⟩;filter_upwards[hb] with n hn
 have hz:Sw.Of (fun _:Pt=>(0:ℝ)) (|ρ|+1):=fun _ _=>rfl;have hy:∀a b q,vQ (fun _=>0) a b q=0:=by simp[vQ]
 simpa only[L,TV.average,id_eq,hy,mul_zero,sum_const_zero,zd,bZ] using(hn _ _ he Cc ho hz M hM.le (by grind))
end Fi
end FL.FR
end
section
open Filter Topology MeasureTheory Finset
open scoped Classical
namespace FL.FR.Sw
open RD Ay
variable{L a δ:ℝ}{S:PH L a δ}{B:RD S}{D:S.Data}{P:B.Ph D}{d:N}{v:B.DO d}
def attributes(P:B.Ph D)(v:B.DO d):Subalgebra R (Lv B D->R) where
 carrier:={g|∃f:F4->Feature d->R,(∀r,CT (f r))∧∀l:Lv B D,g l=f (B.role l.1) (P.feature v l.1)}
 algebraMap_mem' c:=⟨fun _ _=>c,fun _=>Cc,fun _=>rfl⟩
 mul_mem':=by
  rintro g h ⟨f,hf,hg⟩⟨u,hu,hh⟩
  exact⟨fun r t=>f r t*u r t,fun r=>(hf r).mul (hu r),fun l=>congrArg₂ (·*·) (hg l) (hh l)⟩
 add_mem':=by
  rintro g h ⟨f,hf,hg⟩⟨u,hu,hh⟩
  exact⟨fun r t=>f r t+u r t,fun r=>(hf r).add (hu r),fun l=>congrArg₂ (·+·) (hg l) (hh l)⟩
lemma oo(P)(v:B.DO d)(j:Fin d):(fun l=>vec D v l j)∈attributes P v:=⟨fun _ t=>t.1 j,(by fun_prop),fun _=>rfl⟩
def oV(P:B.Ph D)(r:F4)(g:Lv B D->R):Index->R:=B.cells fun p=>if h:B.lV D (B.ra p r) then
  P.speed (B.ra p r)*g ⟨B.ra p r,h⟩ else 0
def rt(P:B.Ph D)(r:F4)(g:Lv B D->R):R:=jac P.A*Pa (oV P r g)
def tI(P:B.Ph D)(g:Lv B D->R):R:=∑r:F4,rt P r g
section
variable(hg:P.Ge){g:Lv B D->ℝ}{f:F4->Feature d->ℝ}(h:∀l:Lv B D,g l=f (B.role l.1) (P.feature v l.1))(r:F4)
include hg g f h r
lemma oq:oV P r g=P.lv v r (Ft (f r)):=by
 unfold oV Ph.lv;congr 1;funext p;split
 next hl=>
  rw[h,Sf hg];simp[B.rA]
 rfl
lemma rq:rt P r g=iy P v r (f r):=by rw[rt,oq hg h,iy]
end
lemma RL(hg:P.Ge)(hv:P.Gen v)
  {g}(h:g∈attributes P v)(r):Lf (fun n:N=>jac P.A*Rg (oV P r g) true true n n)
   aT (𝓝 (rt P r g)):=by
 let⟨f,hf,he⟩:=h;let⟨c,hc,_⟩:=hv.flags r _ (cF (hf r));rw[rt,oq hg he,Mv hc.1]
 apply Filter.Tendsto.const_mul;apply Metric.tendsto_nhds.2;intro ε hε;let⟨m,hm⟩:=hc.1 true true ε hε
 filter_upwards[EG m] with n hn;tauto
lemma bb(P)(r)(g u:Lv B D->R):oV P r (g+u)=oV P r g+oV P r u:=by
 funext p;simp[oV,cells,Pi.add_apply,MD]
 grind
lemma obS(P:B.Ph D)(r:F4)(g)(c:R):oV P r (c•g)=c•oV P r g:=by funext p;simp[oV,cells,Pi.smul_apply,sQ];grind
section
variable(hg:P.Ge)(hv:P.Gen v)
include hg hv
lemma rtS(r)
  {g}(h:g∈attributes P v)(c):rt P r (c•g)=c*rt P r g:=by
 refine lU (RL hg hv (by bound) r) ?_
 simpa[obS,Rg,Pi.smul_apply,sQ,←mx,Mf (jac P.A) c] using(RL hg hv h r).cm c
lemma faithful:Fi.Faithful (attributes P v) (tI P):=by
 constructor
 ·intro f hf g hg'
  rw[tI,tI,tI,←Sa]
  exact Sc rfl fun r _=>(by
   refine lU (RL hg hv ((attributes P v).add_mem hf hg') r) ?_
   simpa only[bb,Rg,Pi.add_apply,ED,MD] using
    (RL hg hv hf r).add (RL hg hv hg' r))
 ·intro c f hf
  rw[tI,tI,Mu];exact Sc rfl fun r _=>rtS hg hv r hf c
 intro g h hn;let⟨l,hl⟩:=Function.ne_iff.1 hn;have hh:=fun j=>mn (g j)
 apply sum_pos' (fun r _=>(by
  apply ge_of_tendsto' (RL hg hv (by bound) r);intro n;apply mN (jP _).le
  apply En;intro b _;apply En;intro i _;unfold oV cells;split
  ·dsimp only
   split
   ·exact mN (hg.sP _).le (hh _)
   exact LR
  exact LR))
 let⟨f,hf,he⟩:=h
 have he' (j:Lv B D):(g*g) j=(fun r t=>(f r t)^2) (B.role j.1) (P.feature v j.1):=by
  simp only[Pi.mul_apply,he,sq]
 refine⟨B.role l.1,mem_univ _,?_⟩;rw[rq (f:=fun r t=>(f r t)^2) hg he']
 apply Iy hg hv ((hf _).pow 2) (fun _=>sN _) rfl l.2;rw[Pi.pow_apply,←he];exact pz hl
lemma ai
  {g}(h:g∈attributes P v):∃C:R,0<C∧∀l,|g l|<=C:=by
 let⟨f,hf,he⟩:=h;choose C hC hc using fun r=>atB hg hv (hf r)
 refine⟨∑r,C r,sum_pos (fun r _=>hC r) univ_nonempty,fun l=>?_⟩;rw[he]
 exact(hc _ _ l.2).t (oS (by grind) (mem_univ _))
end
def bR(r:F4)(g:Lv B D->R)(l:Lv B D):R:=if B.role l.1=r then g l else 0
lemma bY(r){g}(h:g∈attributes P v):bR r g∈attributes P v:=by
 let⟨f,hf,he⟩:=h
 refine⟨fun s t=>if s=r then f s t else 0,fun s=>?_,fun l=>?_⟩
 ·by_cases hs:s=r
  ·simpa[ip hs] using hf s
  simp[iG hs];exact Cc
 rw[bR,he]
lemma iB(P)(r)(g:Lv B D->R):tI P (bR r g)=rt P r g:=by
 unfold tI;rw[sum_eq_single r]
 ·have he:oV P r (bR r g)=oV P r g:=by unfold oV;simp only[bR,B.rA,if_true]
  rw[rt,rt,he]
 ·intro s _ hs
  have he:oV P s (bR r g)=0:=by funext p;simp[oV,bR,cells,B.rA,hs]
  have hm:Pa 0=0:=by apply Mv;intro u v ε hε;exact⟨0,fun i _ j _=>by simpa[Rg] using hε⟩
  rw[rt,he,hm,mul_zero]
 ·simp
end FL.FR.Sw
end
section
open Finset MeasureTheory
open scoped Classical
namespace FL.FR.Section
open Mm TV
section
variable{ρ m h:ℝ}{p q:RP}
def lP(ρ m h:R)(p q:RP):=∫x:R,weight ρ (x,m*x+h)*p.eval x*q.eval x
lemma rJ(ρ m h)(P)(q):vQ (Wt ρ P) m h q=lP ρ m h (line m h P) q:=by simp[vQ,lP,Wt,nV]
variable{LB:Type*}[fT LB]
abbrev Rw(LB:Type*):=LB->RP
end
section
variable{St LB σ:Type*}[fT σ]{m h:LB->ℝ}{v:LB->σ->ℝ}{a:St->F4->LB}{X:St->ℝ×ℝ}{d:N}
lemma proj_zero(b:σ->R):proj b 0=0:=by simp[proj]
lemma prA(b:σ->R)(G H):proj b (G+H)=proj b G+proj b H:=by simp[proj,Pi.add_apply,MD,Sa]
lemma pj(b:σ->R)(z:R)(G):proj b (z•G)=MvPolynomial.C z*proj b G:=by
 simp[proj,Pi.smul_apply,←MvPolynomial.C_mul',Mu];grind
lemma itZ(l)(n):(dS l)^[n] 0=0:=by induction n with
 |zero=>rfl
 |succ n ih=>rw[ia,ih];simp[dS]
lemma itA(l)(n)(p q):(dS l)^[n] (p+q)=(dS l)^[n] p+(dS l)^[n] q:=by induction n with
 |zero=>rfl
 |succ n ih=>simp[ia,ih,dSA]
lemma itS(l)(n)(z)(p):(dS l)^[n] (MvPolynomial.C z*p)=MvPolynomial.C z*(dS l)^[n] p:=by induction n with
 |zero=>rfl
 |succ n ih=>simp[ia,ih,dM]
def Ig(m h:LB->R)(v:LB->σ->R)(d:N):Submodule R (Rw LB) where
 carrier:={q|∃G:σ->Poly,(∀j,(G j).totalDegree<=d+1)∧(∀i,(dS (m i))^[d+1] (proj (v i) G)=0)∧∀i,line (m i) (h i) (proj (v i) G)=q i}
 zero_mem':=by
  refine⟨0,?_,?_,?_⟩
  ·intro j
   simp
  ·intro i
   rw[proj_zero,itZ]
  ·intro i
   rw[proj_zero,map_zero];rfl
 add_mem':=by
  rintro p q ⟨G,hG,hd,he⟩⟨H,hH,hu,hf⟩;refine⟨G+H,?_,?_,?_⟩
  ·exact fun j=>(MvPolynomial.totalDegree_add _ _).t (max_le (hG j) (hH j))
  ·intro i
   rw[prA,itA,hd i,hu i,add_zero]
  ·intro i
   rw[prA,map_add,he,hf];rfl
 smul_mem':=by
  rintro z p ⟨G,hG,hd,he⟩;refine⟨z•G,?_,?_,?_⟩
  ·exact fun j=>(MvPolynomial.totalDegree_smul_le _ _).t (hG j)
  ·intro i
   rw[pj,itS,hd i,mul_zero]
  ·intro i
   rw[pj,map_mul,he];simp only[line,MvPolynomial.eval₂Hom_C,Polynomial.C_mul',Pi.smul_apply]
lemma ig{p}(hp:p∈Ig m h v d)(i):(p i).natDegree<=d:=by let⟨G,_,hd,he⟩:=hp;rw[←he];exact Ld (hd i) _
def Valid(a:St->F4->LB)(X:St->R×R)(m:LB->R)
  (q:Rw LB):Prop:=Compatible a m fun e r=>(q (a e r)).eval (X e).1
lemma ima{p}(hp:p∈Ig m h v d)(hd:d<=1):Slope.Represents m h v d 2 (fun i x=>(p i).eval x):=by
 let⟨G,hG,hu,he⟩:=hp
 have hh:(fun i x=>(p i).eval x)=(fun i x=>value (proj (v i) G) (x,m i*x+h i)):=by funext i x;rw[←he,nV]
 rw[hh]
 exact(⟨fun r i=>component (proj (v i) G) r,fun _ _ _=>OG _ _,fun r _ k=>pCM _ _ r k,fun _ _ hr i=>Ev (hu i) hr,fun _ _ hr i=>drv (hu i) hr,fun i _=>vlx ((raD _).t (dJ (by grind) (v i))) _ _⟩)
lemma Valid.sub{p q}(hp:Valid a X m p)(hq:Valid a X m q):Valid a X m (p-q):=by
 intro e
 have hh:(fun r=>((p-q) (a e r)).eval (X e).1)=(fun r=>(p (a e r)).eval (X e).1)-(fun r=>(q (a e r)).eval (X e).1):=by
  funext r;simp
 dsimp only;rw[hh,mS,hp e,hq e,bZ]
lemma Valid.smul{p}(hp:Valid a X m p)(z:R):Valid a X m (z•p):=by
 intro e
 have hh:(fun r=>((z•p) (a e r)).eval (X e).1)=z•(fun r=>(p (a e r)).eval (X e).1):=by bound
 dsimp only;rw[hh,Mp,hp e,smul_zero]
def lin(f g:R):RP:=Polynomial.C f+Polynomial.C g*Polynomial.X
lemma liE(f g x):(lin f g).eval x=f+g*x:=by simp[lin]
lemma unr
  (hn:¬Slope.AF a X m h v 2∨¬Slope.nd a m h v 2):∃d∈({0,1}:FS N),∃q:Rw LB,Valid a X m q∧(∀i,(q i).natDegree<=d)∧q∉Ig m h v d:=by
 rcases hn with ha|hq
 ·unfold Slope.AF at ha
  push Not at ha;let⟨f,g,hs,hu⟩:=ha
  refine⟨1,by simp,fun i=>lin (f i) (g i),?_,fun _=>(by apply(Polynomial.natDegree_add_le _ _).t;grind),?_⟩
  ·simpa only[Valid,liE,Af] using hs
  ·intro he
   apply hu;simpa[liE] using ima he (by decide)
 ·unfold Slope.nd at hq
  push Not at hq;let⟨f,hs,hu⟩:=hq;refine⟨0,by simp,fun i=>Polynomial.C (f i),?_,fun _=>by simp,?_⟩
  ·simpa only[Valid,Compatible,Polynomial.eval_C,rI,CD] using hs
  ·intro he
   apply hu;simpa using ima he (by decide)
variable[fT LB]{ρ:ℝ}
end
section
variable{L sep ρ t c:ℝ}
lemma extraction(hL:0<L)(hs:0<sep)(_hρ:0<ρ)(_hρ₁:1<=ρ^2)
  (_hρ₂:ρ^2<=2)(ht:0<t)(_ht':t<=1/2)(hc:0<c):∃ε:ℝ,0<ε∧∀{St LB σ:Type*}[fT St][fT LB][fT σ]
   {a:St->F4->LB}{X:St->ℝ×ℝ}{m h:LB->ℝ}
   {v:LB->σ->ℝ}{R:N},GD a X m h L sep ρ t c R->(∀j,(fun i=>v i j)∈rr a m)->(¬Slope.AF a X m h v 2∨¬Slope.nd a m h v 2)->∃d∈({0,1}:FS N),∃q,Witness a X m h v ρ ε R d q:=by
 obtain ⟨ε,hε,energy⟩:=Planar.Section.sectionEnergy L sep ρ t c hL hs ht hc
 refine⟨ε,hε,?_⟩
 intro St LB σ _ _ _ a X m h v R H hv hn
 let⟨d,hD,z,hz,hzd,hzV⟩:=unr hn
 have hd':d<=2:=by grind
 have hV:∀p∈Ig m h v d,Valid a X m p:=by
  intro p hp
  obtain⟨G,_,_,he⟩:=hp;intro e
  have hw:(∑j,value (G j) (X e)•(fun i=>v i j))∈rr a m:=Submodule.sum_mem _ fun j _=>Submodule.smul_mem _ _ (hv j)
  have hh:(fun r=>(p (a e r)).eval (X e).1)=(∑j,value (G j) (X e)•(fun i=>v i j))∘a e:=by
   funext r
   rw[←he,nV,←H.inc e r,Prod.mk.eta,Vp,ca,sY];exact Sc rfl fun j _=>Mc _ _
  dsimp only;rw[hh];exact(rI.1 hw) e
 let⟨q,hq,hdeg,ho,hB,hU⟩:=Planar.Section.polynomialResidual ρ m h d (Ig m h v d) (Valid a X m) z
   hd' H.inside (fun _ hp=>ig hp) hV (fun _ _ hp hq=>hp.sub hq) (fun _ hp=>hp.smul) hz hzd hzV
 refine⟨d,hD,q,hdeg,hB,hq,?_,?_⟩
 · intro G hG hd
   simp_rw [rJ]
   exact ho (fun i=>line (m i) (h i) (proj (v i) G)) ⟨G,hG,hd,fun _=>rfl⟩
 refine energy a X m h R q H.bD H.slopes H.separated ?_ ?_ H.few hq hB hU
 · intro i j hj
   apply le_trans _ (H.pairs i j hj)
   apply Finset.card_le_card
   intro e he
   exact Finset.mem_filter.mpr (Finset.mem_filter.mp he)
 · intro i x hx
   apply le_trans (H.ri i x hx)
   apply Nat.cast_le.mpr
   apply Finset.card_le_card
   intro e he
   exact Finset.mem_filter.mpr (Finset.mem_filter.mp he)
end
variable{St LB σ:Type*}[fT σ]{m h:LB->ℝ}{v:LB->σ->ℝ}{a:St->F4->LB}{X:St->ℝ×ℝ}{I:FS LB}{d R:N}{ρ ε:ℝ}
def extend(I:FS LB)(q:I->RP)(i:LB):=if hi:i∈I then q ⟨i,hi⟩ else 0
lemma Em(q)(i):extend I q i.1=q i:=by simp[extend]
lemma eS(q)(f:LB->RP->ℝ):∑i∈I,f i (extend I q i)=∑i:I,f i.1 (q i):=by
 rw[←sum_attach I (fun i=>f i (extend I q i))];simp only[Em,attach_eq_univ]
structure If(I:FS LB)(a:St->F4->LB)(X:St->ℝ×ℝ)
  (m h:LB->ℝ)(v:LB->σ->ℝ)(ρ ε:ℝ)(R d:N)
  (q:LB->RP):Prop where
 degree:∀i,(q i).natDegree<=d
 bD:∀i,BD 1 (q i)
 ot:∀i∉I,q i=0
 compatible:Compatible a m fun e r=>(q (a e r)).eval (X e).1
 orthogonal:∀G:σ->Poly,(∀j,(G j).totalDegree<=d+1)->(∀i∈I,(dS (m i))^[d+1] (proj (v i) G)=0)->∑i∈I,vQ (Wt ρ (proj (v i) G)) (m i) (h i) (q i)=0
 energy:ε*R<=∑i∈I,vQ (weight ρ) (m i) (h i) ((q i)^2)
lemma Witness.lift{roles}{q}
  (H:Witness roles X (fun i=>m i.1) (fun i=>h i.1) (fun i=>v i.1) ρ ε R d q):If I (fun e r=>(roles e r).1) X m h v ρ ε R d (extend I q):=by
 constructor
 ·intro i
  by_cases hi:i∈I
  ·exact(Em q ⟨i,hi⟩).s ▸ H.degree ⟨i,hi⟩
  ·simp[extend,hi]
 ·intro i
  by_cases hi:i∈I
  ·rw[extend,Dp hi]
   exact H.bD ⟨i,hi⟩
  ·simp[extend,hi,BD]
 ·intro i hi
  rw[extend,dif_neg hi]
 ·intro e
  dsimp only;simp_rw [Em];exact H.compatible e
 ·intro G hG hd
  rw[eS q (fun i p=>vQ (Wt ρ (proj (v i) G)) (m i) (h i) p)];exact H.orthogonal G hG (by grind)
 ·rw[eS q (fun i p=>vQ (weight ρ) (m i) (h i) (p^2))]
  exact H.energy
end FL.FR.Section
end
section
open Filter Topology MeasureTheory Finset
open scoped Classical
namespace FL.FR.Sw
section
open Ay RD
variable{L a δ:ℝ}{S:PH L a δ}{B:RD S}{D:S.Data}{G:SH D.tS}{P:B.Ph D}{d:N}{v:B.DO d}{w:Vw}{J K:N}
namespace Ct
variable(A:Ct P G){ε:ℝ}{k:N}
def liv(w:Vw)(p:A.marks w)(r:F4):Lv B D:=vR P ⟨p.1,A.seL w p⟩ r
def Fls(w:Vw)(v:B.DO d):Prop:=¬Slope.AF (A.role w) (A.X w) (A.m w) (A.h w) (A.Fe w v) 2∨¬Slope.nd (A.role w) (A.m w) (A.h w) (A.Fe w v) 2
def SV(w:Vw)(v:B.DO d)(ε:ℝ)(R k:N)
  (Q:Lv B D->RP):=Section.If (A.wW w) (A.liv w) (A.X w) (SP B D) (w.height P)
  (vec D v) A.ρ ε R k Q
lemma fiR(w)(hv:B.RR D v)(j):(fun l=>A.Fe w v l j)∈rr (A.role w) (A.m w):=by
 rw[rI];intro p
 exact hv p.1 (A.seL w p) j
lemma liS{q}
  (H:Section.Witness (A.role w) (A.X w) (A.m w) (A.h w) (A.Fe w v)
   A.ρ ε w.R k q):∃Q:Lv B D->RP,A.SV w v ε w.R k Q:=by
 have hh:=Section.Witness.lift (m:=B.SP) (h:=w.off P) (v:=v) H
 refine⟨fun i=>Section.extend (A.keep w) q i.1,fun i=>hh.degree i.1,fun i=>hh.bD i.1,?_,hh.compatible,?_,?_⟩
 ·intro i hi
  exact hh.ot i.1 (mt A.MW.2 hi)
 ·intro H hH hd
  refine(sum_subtype_of_mem (s:=A.keep w) (fun i=>TV.vQ (Mm.Wt A.ρ (Mm.proj (v i) H)) (B.SP i)
    (w.off P i) (Section.extend (A.keep w) q i)) (fun _ h=>A.lV h)).t ?_
  exact hh.orthogonal H hH (fun i hi=>hd ⟨i,A.lV hi⟩ (A.MW.2 hi))
 ·exact hh.energy.tq (sum_subtype_of_mem (s:=A.keep w) (fun i=>TV.vQ (Mm.weight A.ρ) (B.SP i) (w.off P i)
    (Section.extend (A.keep w) q i^2)) (fun _ h=>A.lV h)).s
lemma sequence{Y:N->Vw}(hY:∀i,(Y i).R=i)(hv:B.RR D v)
  (hs:∀ᶠ i in U,A.tb (Y i))(hn:∀ᶠ i in U,A.Fls (Y i) v):∃ε:ℝ,0<ε∧∃k∈({0,1}:FS N),∃Q:N->Lv B D->RP,∀ᶠ i in U,A.SV (Y i) v ε i k (Q i):=by
 let⟨ε,hε,h⟩:=Section.extraction (zero_lt_one.te (S.pH 0).one_le)
  (S.pH 0).pos A.positive A.lower A.upper A.length A.short A.density
 let T (k i:N):=∃Q,A.SV (Y i) v ε i k Q
 let⟨k,hk,hu⟩:=(Ultrafilter.eventually_exists_mem_iff
  (f:=Ultrafilter.of (aT:Filter N)) (P:=T)
  (Finset.finite_toSet ({0,1}:FS N))).1 (by
   filter_upwards[hs,hn] with i hi hn'
   let⟨k,hk,q,hq⟩:=h hi (A.fiR _ hv) hn';let⟨Q,hQ⟩:=A.liS hq;grind)
 let Q (i:N):=if h:T k i then h.choose else 0;refine⟨ε,hε,k,hk,Q,?_⟩;filter_upwards[hu] with i hi;grind
end Ct
end
open RD Ay
variable{ι:Type*}{F:Filter ι}{L a δ:ℝ}{S:PH L a δ}{B:RD S}{D:S.Data}{G:SH D.tS}{P:B.Ph D}{Y:ι->Vw}{d:N}{v:B.DO d}{w:Vw}{K:N}{r t:F4}{g g':Lv B D->ℝ}
lemma OP(w:Vw)(G:SH D.tS)(B)(K:N):#(w.pop G B K)<=#(w.aV G B K):=cI Subtype.val (fun _ hl=>ME.1 hl)
  (by simp)
lemma Ct.wS(A:Ct P G)(w):A.wW w⊆w.pop G B A.K:=fun _ hl=>ME.2 (A.mK.1 (A.MW.1 hl)).1
lemma Sv.po(s:Sv P G F Y)(Z:B.RT)(K)
  (hv:P.Gen v)(hg:g∈attributes P v)(hg':g'∈attributes P v):∃C:ℝ,1<=C∧L<=C∧(∀l,|g l|<=C∧|g' l|<=C)∧∀ᶠ i in F,(#((Y i).pop G B K):ℝ)<=C*(Y i).R∧∀l∈(Y i).pop G B K,|(Y i).height P l|<=C:=by
 let⟨C0,_,h0⟩:=s.count Z K;let⟨C1,_,h1⟩:=ai s.geo hv hg;let⟨C2,_,h2⟩:=ai s.geo hv hg'
 let C:=max (max L C0) (max (max C1 C2) ((1+L)*rh P.A K));have hl:L<=C:=(by order)
 have hd:max C1 C2<=C:=(by order);refine⟨C,(S.pH 0).one_le.trans hl,hl,(by grind),?_⟩
 filter_upwards[h0,s.OB K] with i hi hu
 exact⟨(Cl.2 (OP ..)).t (hi.t
  (by bound)),fun l hl=>(hu _ (ME.1 hl)).t (by order)⟩
namespace Ct
variable(A:Ct P G){Y:N->Vw}{ε:ℝ}{k:N}{Q:N->Lv B D->RP}
def moment(Y:N->Vw)(Q:N->Lv B D->RP)
  (g:Lv B D->R)(p:Mm.Poly):=Fi.L (fun n=>A.wW (Y n)) (SP B D) (fun n=>(Y n).height P) Q A.ρ g p
def Vn(Y:N->Vw)(v:B.DO d)(Q:N->Lv B D->RP):Prop:=∀g∈attributes P v,∀p:Mm.Poly,Lf (A.moment Y Q g p) U (𝓝 0)
lemma FV(s:Sv P G U Y)(Z:B.RT)(hY:∀i,(Y i).R=i)
  (hv:P.Gen v)(hs:B.SN D v)
  (hf:Slope.Frm (vR P) (SP B D) (vec D v) 2)(hk:k<=1)
  (hq:∀ᶠ n in U,A.SV (Y n) v ε n k (Q n))
  (hzero:∀g∈attributes P v,(∀j,tI P (g*(fun l=>vec D v l j))=0)->∀p,Lf (A.moment Y Q g p) U (𝓝 0)):A.Vn Y v Q:=by
 have hs':Mm.SN (vec D v):=fun x hx=>hs x (fun l hl=>hx ⟨l,hl⟩)
 refine Fi.FV (d:=k) A.positive hf hk hs' (faithful s.geo hv)
  ⟨fun _ t=>t.2.1,(by fun_prop),fun _=>rfl⟩ (oo _ _) ?_ ?_ ?_ hzero
 ·exact hq.m fun _ hn i _=>hn.degree i
 ·exact hq.m fun _ hn H hH h=>hn.orthogonal H hH (fun i _=>h i)
 ·exact fun _ hg=>(fun p=>by
  let⟨C,hC,hL,hg',hb⟩:=s.po Z A.K hv hg hg;apply Fi.exists_limit (zl.t hC)
  filter_upwards[hb,hq] with n hn hn';rw[hY] at hn
  exact⟨(Cl.2 (CL (A.wS _))).t hn.1,fun l _=>⟨(B.sB _).t hL,(hg' l).1,(hn'.bD _).mono hC⟩⟩)
end Ct
end FL.FR.Sw
end
section
open Finset MeasureTheory Filter Topology
open scoped Classical
namespace FL.FR.TV
open Mm
open Sw (Of vi ID SE toZero Ci)
variable{C M a ρ ε:ℝ}
variable{ι LB:Type*}{F:Filter ι}{I:ι->FS LB}{R:ι->N}{m g:LB->ℝ}{h:ι->LB->ℝ}{Q:ι->LB->RP}{Ω:Set Pt}{A:ℝ}{φ:Pt->ℝ}
def mY(φ:Pt->ℝ)(q:RP)(z:Pt):ℝ:=φ z*q.eval z.1
@[simp] lemma mulOne(φ):mY φ 1=φ:=by funext z;simp[mY]
def entry(φ:Pt->ℝ)(m h m' h':ℝ)(q q':RP):ℝ:=mY (mY φ q) q' (Ht m h m' h')/|m-m'|
lemma UC(hc:1<=C)(ha:0<a)(hm:0<=M)(hM:FI Ω M)
  (hi:∀ᶠ i in F,Control C (I i) (R i) g m (Q i))
  (hw:Wk F Ω A (average I R g m h Q))
  (hφ:CT φ)(hs:∀z∉Ω,φ z=0):∀ε:ℝ,0<ε->∀ᶠ i in F,∀m' h',|m'|<=C->|h'|<=C->(∀l∈I i,a<=|m l-m'|)->∀q',BD C q'->|(∑l∈I i,g l*entry φ (m l) (h i l) m' h' (Q i l) q')/(R i:ℝ)-A*vi (mY φ q') m' h'|<=ε:=Planar.Transverse.transverseSum F I R g m h Q Ω A C a M φ hc ha hm hM hi hw hφ hs (vG hm (zl.t hc) hi h)
lemma pWU(hc:1<=C)(ha:0<a)
  (hi:∀ᶠ i in F,0<R i∧(#(I i):ℝ)<=C*R i∧∀l∈I i,|m l|<=C∧|g l|<=C∧BD C (Q i l))
  (hw:∀p:Poly,Lf (fun i=>(∑l∈I i,g l*vQ (Wt ρ p) (m l) (h i l) (Q i l))/(R i:ℝ)) F (𝓝 0))
  (hφ:CT φ)(hs:∀z∉disk ρ,φ z=0):∀ε:ℝ,0<ε->∀ᶠ i in F,∀m' h',|m'|<=C->|h'|<=C->(∀l∈I i,a<=|m l-m'|)->∀q',BD C q'->|(∑l∈I i,g l*φ (Ht (m l) (h i l) m' h')*(Q i l).eval (Ht (m l) (h i l) m' h').1*q'.eval (Ht (m l) (h i l) m' h').1/
    |m l-m'|)/(R i:ℝ)|<=ε:=by
 have hm:0<=|ρ|+1:=by positivity
 have hi':=hi;intro ε hε
 filter_upwards[UC hc ha hm (fD ρ) hi' (wOW (vG hm (zl.t hc) hi' h) hw) hφ hs ε hε] with i hi''
 intro m' h' hm' hh' ht q' hq'
 simpa[entry,mY,mA,Md,zero_mul,bZ] using
  hi'' m' h' hm' hh' ht q' hq'
variable{Other:Type*}{J:ι->FS Other}{g' m':Other->ℝ}{h':ι->Other->ℝ}{Q':ι->Other->RP}{B:ℝ}
lemma pPW (hc:1<=C)(ha:0<a)
  (hi:∀ᶠ i in F,0<R i∧(#(I i):ℝ)<=C*R i∧
   ∀l∈I i,|m l|<=C∧|g l|<=C∧BD C (Q i l))
  (hj:∀ᶠ i in F,(#(J i):ℝ)<=C*R i∧
   ∀j∈J i,|m' j|<=C∧|g' j|<=C∧|h' i j|<=C∧BD C (Q' i j))
  (ht:∀ᶠ i in F,∀l∈I i,∀j∈J i,a<=|m l-m' j|)
  (hw:∀p:Poly,Lf (fun i=>
   (∑ l∈I i,g l*vQ (Wt ρ p) (m l) (h i l) (Q i l))/(R i:ℝ)) F (𝓝 0))
  (hφ:CT φ)(hs:∀z∉disk ρ,φ z=0):
  Lf (fun i=>(∑ j∈J i,∑ l∈I i,
    g l*g' j*φ (Ht (m l) (h i l) (m' j) (h' i j))*
    (Q i l).eval (Ht (m l) (h i l) (m' j) (h' i j)).1*
    (Q' i j).eval (Ht (m l) (h i l) (m' j) (h' i j)).1/|m l-m' j|)/
     (R i:ℝ)^2) F (𝓝 0):=by
 let W (i:ι)(l:LB)(j:Other):=
  g l*φ (Ht (m l) (h i l) (m' j) (h' i j))*
  (Q i l).eval (Ht (m l) (h i l) (m' j) (h' i j)).1*
  (Q' i j).eval (Ht (m l) (h i l) (m' j) (h' i j)).1/|m l-m' j|
 let Y (_:ι) (_:Other):=(0:ℝ)
 have hj':∀ᶠ i in F,0<R i∧(#(J i):ℝ)<=C*R i∧∀j∈J i,|g' j|<=C:=by filter_upwards [hi,hj] with i hi' hj';grind
 have hu:∀ε:ℝ,0<ε->∀ᶠ i in F,∀j∈J i,
   |(∑ l∈I i,W i l j)/(R i:ℝ)-Y i j|<=ε:=by
  intro ε hε;filter_upwards [pWU hc ha hi hw hφ hs ε hε,hj,ht] with i hu hj' ht';intro j h
  let⟨hm',_,hh',hq'⟩:=hj'.2 j h;simp [Y,bZ];exact hu _ _ hm' hh' (by grind) _ hq'
 convert (OI (zl.t hc) hj' W Y hu (by simp [Y,mul_zero,sum_const_zero,zd];exact Tc)) using 1
 grind
end FL.FR.TV
end
section
open Filter Topology
section
open MeasureTheory Finset
open scoped Classical
namespace FL.FR.Sw
open RD Ay
variable{ι:Type*}{F:Filter ι}{L a δ:ℝ}{S:PH L a δ}{B:RD S}{D:S.Data}{G:SH D.tS}{P:B.Ph D}{Y:ι->Vw}{d:N}{v:B.DO d}{w:Vw}{K:N}{r t:F4}{g g':Lv B D->ℝ}
lemma gU{I J:FS (Lv B D)}(h:I⊆J)(r):group I r⊆group J r:=ff _ h
lemma gr(I)(r:F4)(f g:Lv B D->R):∑l∈group I r,g l*f l=∑l∈I,bR r g l*f l:=by simp[group,sf,bR,ite_mul,zero_mul]
lemma ppS(w:Vw)(G:SH D.tS)(B)
  (K:N)(r:F4)(f:B.Ca->R):∑l∈group (w.pop G B K) r,f l.1=∑l∈lines w G B K r,f l:=by
 refine sum_bij (fun l _=>l.1) ?_ (by simp) ?_ (fun _ _=>rfl)
 ·intro l hl
  let⟨hl,hr⟩:=MG.1 hl;exact ML.2 ⟨ME.1 hl,hr⟩
 intro l hl;let⟨hl,hr⟩:=ML.1 hl;exact⟨⟨l,(MA.1 hl).1⟩,MG.2 ⟨ME.2 hl,hr⟩,rfl⟩
lemma Sv.ppL(s:Sv P G F Y)(Z:B.RT)(hv:P.Gen v)
  (r)(hg:g∈attributes P v){M}{ψ}
  (hψ:CT ψ)(hs:Of ψ M)(hk:ap P.A M<=K):Lf (fun i=>(∑l∈group ((Y i).pop G B K) r,g l*vi ψ (SP B D l) ((Y i).height P l))/(Y i).R)
   F (𝓝 (rt P r g*∫z,ψ z)):=by
 let⟨f,hf,he⟩:=hg
 have heq (w:Vw):∑l∈group (w.pop G B K) r,g l*vi ψ (SP B D l) (w.height P l)=∑l∈lines w G B K r,f r (P.feature v l)*vi ψ (B.SP l) (w.off P l):=by
  refine Eq.trans ?_ (ppS w G B K r (fun l=>f r (P.feature v l)*vi ψ (B.SP l) (w.off P l)))
  refine Sc rfl fun l hl=>?_;rw[he,(MG.1 hl).2];rfl
 simp_rw [heq,rq s.geo he]
 exact(by
  let⟨C,hC,hc⟩:=s.lns Z K;let⟨B0,hB,hb⟩:=atB s.geo hv (hf r)
  refine Ci (s.sL hv r (hf r) hψ hs hk) (C*B0) fun ε he=>?_
  filter_upwards[s.integrate Z K hψ hs hk he,hc,s.pos] with i hi hci hr
  rw[←SD,av,ao (by positivity:0<((Y i).R:ℝ)),Di
   (by positivity:0<((Y i).R:ℝ))]
  refine(SE _ _ _ (B0*ε) ?_).t ?_
  ·intro l hl
   have h:=(ML.1 hl).1;rw[←Ml,Am,aC];exact MM (hb _ (MA.1 h).1) (hi _ h) (An _) hB.le
  exact(mulR (hci r) (MP hB he).le).tq (by ring))
namespace Ct
variable(A:Ct P G)
section
variable{Y:N->Vw}{ε:ℝ}{k:N}{Q:N->Lv B D->RP}
lemma grM(hY:∀i,(Y i).R=i)(hq:∀ᶠ n in U,A.SV (Y n) v ε n k (Q n))
  (hz:A.Vn Y v Q)(r:F4)(hg:g∈attributes P v)
  {I:N->FS (Lv B D)}(hi:∀n,A.wW (Y n)⊆I n)(p:Mm.Poly):Lf (fun n=>(∑l∈group (I n) r,g l*TV.vQ (Mm.Wt A.ρ p) (SP B D l) ((Y n).height P l) (Q n l))/
   (Y n).R) U (𝓝 0):=by
 refine(hz _ (bY r hg) p).congr' ?_;filter_upwards[hq] with n hn;rw[hY,gr];unfold moment Fi.L;congr 1
 refine sum_subset (hi n) fun l _ hl=>?_;simp[hn.ot _ hl,TV.vQ]
end
lemma fD:TV.FI (Mm.disk A.ρ) 3:=by
 intro z hz;have he:=TV.fD A.ρ z hz
 have hu:|A.ρ|<=2:=by nlinarith[A.upper,sa A.ρ]
 linarith
end Ct
end FL.FR.Sw
end
section
open Finset
open scoped Classical
namespace FL.FR.RD.Ph
open Ay
variable{L a δ:ℝ}{S:PH L a δ}{B:RD S}{D:S.Data}
def Spr(P:B.Ph D):Prop:=∀K:N,∀ε:ℝ,0<ε->∃M:N,∀ᶠ R:N in U,∃E:FS B.Nd,(#E:ℝ)<=ε*(R:ℝ)^2∧∀p:B.Nd,p.1∈box 0 (K*R)->p∉E->∀r:F4,∀I:FS B.Ca,#(I.filter fun l=>B.SP l=B.SP (B.ra p r)∧P.offset l=P.offset (B.ra p r))<=M
end FL.FR.RD.Ph
end
open MeasureTheory Finset
open scoped Classical
namespace FL.FR.Sw
open Ay
section
open RD
section
variable{ι:Type*}{F:Filter ι}{L a δ:ℝ}{S:PH L a δ}{B:RD S}{D:S.Data}{G:SH D.tS}{P:B.Ph D}{Y:ι->Vw}{d:N}{v:B.DO d}{w:Vw}{J K:N}
def bV(ν:N->N)(n:N):Vw:=⟨0,n,ν n⟩
def zoom(P:B.Ph D)(w:Vw)(h:0<P.scale w.q w.R)
  (ho:P.origin w.q=0):Bl S B.ra (w.site P) B.SP where
 scale n:=P.bw.scale n*P.scale w.q w.R;positive n:=MP (P.bw.positive n) h
 shrink:=by simpa only[zero_mul] using P.bw.shrink.mc (P.scale w.q w.R)
 origin:=P.bw.origin;Hz:=P.bw.Hz
 vert:=P.bw.vert;z:=P.bw.z;i:=P.bw.i;site:=P.bw.site;label:=P.bw.label;sepSite:=P.bw.sepSite
 sepLabel:=P.bw.sepLabel;tH:=P.bw.tH
 loc p:=by
  rw[Vw.site,Ph.scS,ho,bZ];refine((P.bw.loc p).const_smul (P.scale w.q w.R)⁻¹).congr' ?_
  refine .fa fun n=>?_;ext<;>simp only[my,Prod.smul_fst,Prod.smul_snd,sQ,←div_eq_inv_mul,div_div]
 SP:=P.bw.SP
namespace Ct
variable(A:Ct P G)
def bw(w:Vw)(h:0<P.scale w.q w.R)(ho:P.origin w.q=0):Bl S (A.role w) (A.X w) (A.m w):=(zoom P w h ho).restrict (Function.Embedding.subtype _) (Function.Embedding.subtype _)
  (A.role w) (fun _ _=>rfl)
end Ct
end
variable{L a δ:ℝ}{S:PH L a δ}{B:RD S}{D:S.Data}{G:SH D.tS}{P:B.Ph D}{d:N}{v:B.DO d}{w:Vw}{J K:N}
namespace Ct
variable(A:Ct P G){ν:N->N}{ε:ℝ}{k:N}{Q H:N->Lv B D->RP}{g:Lv B D->ℝ}(s:Sv P G U (bV ν))(Z:B.RT)
include s Z
lemma pol
  (hq:∀ᶠ n in U,A.SV (bV ν n) v ε n k (Q n))
  (hH:∀ᶠ n in U,∀l,TV.BD 1 (H n l))
  {C}(hc:0<=C)(hg:∀l,|g l|<=C){f:Pt->R}
  (hf:CT f)(ho:∀z∉Mm.disk A.ρ,f z=0):
  Lf (fun n=>
   (∑ l∈A.wW (bV ν n),g l*
    TV.vQ f (SP B D l) ((bV ν n).height P l) (Q n l*H n l))/
     (n:R)-
    fM (bV ν n) P A.K
     (fun l z=>g l*(f z*(Q n l*H n l).eval z.1))) U (𝓝 0):=by
 let⟨C0,_,h0⟩:=s.count Z A.K;let M:=max C C0;apply toZero (M^2*9);intro η hη
 filter_upwards[hq,hH,h0,s.pos,s.inP Z A.big hf (A.fD.off ho) hη]
  with n hn hu hv hp ht
 let w:=bV ν n
 rw[fMW w P A.K (A.wW w) g
  (fun l z=>f z*(Q n l*H n l).eval z.1) (fun l hl z=>by simp[hn.ot l hl])]
 rw[mA (M^2)]
 exact TV.vg hp (hc.t (Lx _ _)) ((Cl.2 ((CL (A.wS w)).t
   (OP _ _ _ _))).t (hv.t
    (mulR (lX _ _) (CN _)))) (by positivity:0<=9*η)
  (fun l _=>(hg l).t (Lx _ _))
  (fun l hl=>ht l.1 (ME.1 (A.wS w hl)) _ _ (hn.bD l) (hu l))
lemma moF(hv:P.Gen v)
  (hq:∀ᶠ n in U,A.SV (bV ν n) v ε n k (Q n))
  (hg:g∈attributes P v)(p):Lf (fun n=>A.moment (bV ν) Q g p n-fM (bV ν n) P A.K
    (fun l z=>g l*Mm.Wt A.ρ p z*(Q n l).eval z.1)) U (𝓝 0):=by
 obtain⟨C,hC,hg'⟩:=ai s.geo hv hg
 simpa[moment,Fi.L,mo,mA] using
  A.pol (H:=fun _ _=>1) s Z hq (.fa fun _ _=>TV.BD.one LR) hC.le hg'
   (Mm.CW A.ρ p) (fun _ hz=>Mm.wO p hz)
lemma enL(he:0<ε)
  (hq:∀ᶠ n in U,A.SV (bV ν n) v ε n k (Q n)):∀ᶠ n in U,ε/2<=fM (bV ν n) P A.K
   (fun l z=>Mm.weight A.ρ z*((Q n l).eval z.1)^2):=by
 filter_upwards[hq,s.pos,((show Lf (fun n=>(∑l∈A.wW (bV ν n),TV.vQ (Mm.weight A.ρ) (SP B D l) ((bV ν n).height P l) ((Q n l)^2))/(n:R)-fM (bV ν n) P A.K (fun l z=>Mm.weight A.ρ z*((Q n l).eval z.1)^2)) U (𝓝 0) from by
  have ho:∀z∉Mm.disk A.ρ,Mm.weight A.ρ z=0:=fun _ hz=>mq (lN hz)
  simpa only[om,sq,Polynomial.eval_mul] using
   A.pol (g:=fun _=>1) (H:=Q) s Z hq
    (hq.m fun _ hn=>hn.bD) zl (fun _=>by simp)
    (Mm.cW A.ρ) ho)).ev (gx (Hp he))]
  with n hn hp hh
 have hpos:0<(n:R):=Nat.cast_pos.2 hp;have hu:=(Li hpos).2 hn.energy;grind
end Ct
end
def ct(z:Pt):R:=max 0 (min 1 (4-‖z‖))
def kernel:Pt->R:=Mm.weight 1
section
open RD
variable{ι:Type*}{F:Filter ι}{L a δ:ℝ}{S:PH L a δ}{B:RD S}{D:S.Data}{G:SH D.tS}{P:B.Ph D}{Y:ι->Vw}{d:N}{v:B.DO d}{w:Vw}{J K:N}{α:Type*}
def front(P:B.Ph D)(n:N)(p:Index):=ct (P.sR 0 n p)
def mI(P:B.Ph D)(x:Τ)(p:Index):=kernel (P.sR x.2.2 x.1 p)
def lg(P:B.Ph D)(loc:α->Index)(W:N->FS α)
  (f:N->α->R)(n:N):=(∑i∈W n,front P n (loc i)*f n i)/(n:R)^2
def Lu(P:B.Ph D)(loc:α->Index)(V:Τ->FS α)
  (f:N->α->R)(x:Τ):=(∑i∈V x,mI P x (loc i)*f x.2.1 i)/(x.1:R)^2
structure Ma(P:B.Ph D)(J:N)(loc:α->Index)
  (W:N->FS α)(V:Τ->FS α)(b:α->R)(c:R):Prop where
 positive:∀ᶠ n in U,∀i∈W n,0<=b i
 bD:∃C:R,0<C∧∀ᶠ n in U,(∑i∈W n,b i)<=C*(n:R)^2
 included:∀ᶠ x in Ty J,V x⊆W x.2.1
 lG:Lf (lg P loc W (fun _=>b)) U (𝓝 (c*∫z,ct z))
 small:Lf (Lu P loc V (fun _=>b)) (Ty J) (𝓝 (c*∫z,kernel z))
structure Ax(P:B.Ph D)(J:N)(loc:α->Index)
  (W:N->FS α)(V:Τ->FS α)(b:α->R)
  (f:N->α->R)(m:Τ->R):Prop where
 bD:∃C:R,0<C∧(∀x,|m x|<=C)∧∀ᶠ n in U,∀i∈W n,|f n i|<=C*b i
 small:Lf (fun x=>Lu P loc V f x-m x*∫z,kernel z) (Ty J) (𝓝 0)
def nested:Filter (N×N):=(aT:Filter N).curry U
def mean(P:B.Ph D)(J:N)(m:Τ->R)(b:N×N):=aM 0 b.2 J (fun q=>front P b.2 q*m (b.1,b.2,q))/jac P.A
def mV(ν:N->N)(x:Τ):Vw:=⟨x.2.2,x.1,ν x.1⟩
end
section
open Mm
lemma nC:CT ct:=by unfold ct;fun_prop
lemma OC:Of ct 4:=by intro z hz;rw[ct,mq];grind
lemma cO{z}(hz:‖z‖<=3):ct z=1:=by rw[ct,min_eq_left (by linarith:1<=4-‖z‖),max_eq_right zl]
lemma cN(z):0<=ct z:=Lx _ _
lemma uo(z):ct z<=1:=max_le zl (mL _ _)
lemma CK:CT kernel:=cW 1
lemma kN(z):0<=kernel z:=weight_nonneg _ _
lemma oK:Of kernel 1:=by
 intro z hz;rw[kernel,weight,mq];have h:‖z‖^2<=z.1^2+z.2^2:=nq z
 nlinarith only[hz,h]
lemma Wo{ρ}{z:Pt}(hz:z∉disk ρ):weight ρ z=0:=mq (lN hz)
def sG(ρ:R)(q:RP)(z:Pt):=Real.sqrt (weight ρ z)*q.eval z.1
lemma sO{ρ}{z:Pt}(q:RP)(hz:z∉disk ρ):sG ρ q z=0:=by rw[sG,Wo hz,Real.sqrt_zero,zero_mul]
lemma siS(ρ)(q)(z):sG ρ q z^2=weight ρ z*(q.eval z.1)^2:=by rw[sG,mw,qs (weight_nonneg _ _)]
def ck(ρ:R)(b:TV.Coeffs 1)(z:Pt):=Real.sqrt (weight ρ z)*TV.PY b z.1
lemma pQ(ρ){q:RP}(h:TV.BD 1 q):ck ρ h.pack=sG ρ q:=by funext z;rw[ck,h.eval,sG]
lemma Nk(ρ):CT (uc (ck ρ)):=((cW ρ).cp continuous_snd).sqrt.mul
  ((TV.cv 1).cp
   (f:=fun z:TV.Coeffs 1×Pt=>(z.1,z.2.1)) (by fun_prop))
lemma ofP(ρ)(b):Of (ck ρ b) (|ρ|+1):=by apply(TV.fD ρ).off;intro z hz;rw[ck,Wo hz,Real.sqrt_zero,zero_mul]
lemma gB(ρ):∃C:R,0<C∧∀q:RP,TV.BD 1 q->∀z,|sG ρ q z|<=C:=by
 let⟨C,hC⟩:=(isCompact_univ (X:=TV.Coeffs 1)|>.prod
  (iC (0:Pt) (|ρ|+1))).exists_bound_of_continuousOn
  (Nk ρ).continuousOn
 refine⟨max 1 C,(by simp),fun q h z=>?_⟩;rw[←pQ _ h];rcases la ‖z‖ (|ρ|+1) with hz|hz
 ·exact(hC (h.pack,z) ⟨MU _,by rwa[mB,dz]⟩).t
   (lX _ _)
 rw[ofP _ _ _ hz,aZ];simp
lemma gC(ρ){ε}(he:0<ε):∃η:R,0<η∧∀q:RP,TV.BD 1 q->∀x y,dist x y<=η->|sG ρ q x-sG ρ q y|<=ε:=by
 let⟨δ,hd,hδ⟩:=Metric.uniformContinuous_iff.1
  (TV.uf (Nk ρ) (ofP ρ)) ε he
 refine⟨δ/2,Hp hd,fun q h x y hxy=>?_⟩;rw[←pQ _ h,←Dq]
 exact(hδ (a:=(h.pack,x)) (b:=(h.pack,y)) (by rw[Prod.dist_eq,dist_self];grind)).le
end
open RD
variable{L a δ:ℝ}{S:PH L a δ}{B:RD S}{D:S.Data}{G:SH D.tS}{P:B.Ph D}{d:ℕ}{v:B.DO d}{w:Vw}{J K:ℕ}{ι:Type*}{F:Filter ι}{Y:ι->Vw}{N:ℕ}{ν η:ℕ->ℕ}{Q:ℕ->Lv B D->RP}{θ:Τ->Fin d->ℝ}{C ε:ℝ}{k:ℕ}{g:Lv B D->ℝ}
abbrev LF(B:RD S)(D:S.Data):={i:B.Inc//B.lV D (B.carrier i)}
def Fc(i:LF B D):Index:=i.1.1.1
def fL(i:LF B D):Lv B D:=⟨B.carrier i.1,i.2⟩
def FB(P:B.Ph D)(i:LF B D):=P.speed (B.carrier i.1)
def fS(w:Vw)(B:RD S)(D:S.Data)(K:ℕ):FS (LF B D):=Finset.subtype (fun i:B.Inc=>B.lV D (B.carrier i))
  (w.nodes B K×ˢ univ)
def rF(B:RD S)(D:S.Data)(N n:ℕ):FS (LF B D):=fS (bV id n) B D N
def LG(B:RD S)(D:S.Data)(K:ℕ)(x:Τ):FS (LF B D):=fS (mV id x) B D K
lemma MF{i}:i∈fS w B D K↔Fc i∈box w.q (K*w.R):=by simp[fS,mem_subtype,mm,mem_univ,and_true,Mn,Fc]
lemma sFS(w:Vw)(B:RD S)(D)(K:ℕ)
  (f:LF B D->R):∑i∈fS w B D K,f i=∑p∈w.nodes B K,∑r:F4,if h:B.lV D (B.ra p r) then f ⟨(p,r),h⟩ else 0:=by
 let t (i:B.Inc):=if h:B.lV D (B.carrier i) then f ⟨i,h⟩ else 0;have he (i:LF B D):f i=t i.1:=by grind
 simp_rw [he];rw[fS,sum_subtype_eq_sum_filter,sf,sum_product];refine Sc rfl fun p _=>Sc rfl fun r _=>?_;rfl
def FF(A:Ct P G)(v:B.DO d)(ν:ℕ->ℕ)
  (Q:ℕ->Lv B D->RP)(θ:Τ->Fin d->R)(J K:ℕ):Prop:=∀e:R,0<e->∀ᶠ x in Ty J,∀p:B.Nd,p.1∈box x.2.2 (K*x.1)->∀r:F4,∀hl:B.lV D (B.ra p r),|sG A.ρ (Q x.2.1 ⟨_,hl⟩) ((bV ν x.2.1).pos P p)-Fi.dot (vec D v) (θ x) ⟨_,hl⟩|<=e
def fR(w:Vw)(P:B.Ph D)(i:LF B D):Pt:=w.pos P i.1.1
def Fs(ρ:R)(P:B.Ph D)(ν:ℕ->ℕ)
  (Q:ℕ->Lv B D->RP)(n:ℕ)(i:LF B D):R:=sG ρ (Q n (fL i)) (fR (bV ν n) P i)
def MO(ρ:R)(p:Mm.Poly)(z:Pt):=Real.sqrt (Mm.weight ρ z)*Mm.value p z
namespace Ct
variable(A:Ct P G)
def OV(ν:ℕ->ℕ)(Q:ℕ->Lv B D->RP)
  (g:Lv B D->R)(p:Mm.Poly)(n:ℕ)(i:LF B D):=FB P i*(g (fL i)*MO A.ρ p (fR (bV ν n) P i)*Fs A.ρ P ν Q n i)
def eY(ν:ℕ->ℕ)(Q:ℕ->Lv B D->RP)
  (n:ℕ)(i:LF B D):=FB P i*Fs A.ρ P ν Q n i^2
lemma laV(ν)(n)(u)
  (hu:∀l z,z∉Mm.disk A.ρ->u l z=0):(∑i∈rF B D A.K n,front P n (Fc i)*(FB P i*u (fL i) (fR (bV ν n) P i)))/(n:R)^2=fM (bV ν n) P A.K u:=by
 rw[rF,sFS,fM];congr 1;refine Sc rfl fun p _=>Sc rfl fun r _=>?_;split
 next hl=>
  let z:=(bV ν n).pos P p;let l:Lv B D:=⟨B.ra p r,hl⟩;change ct z*(P.speed l.1*u l z)=P.speed l.1*u l z
  by_cases hz:z∈Mm.disk A.ρ
  ·rw[cO (A.fD _ hz).le,om]
  grind
 rfl
lemma laM(ν)(Q)
  (g)(p)(n):lg P Fc (rF B D A.K) (A.OV ν Q g p) n=fM (bV ν n) P A.K
    (fun l z=>g l*Mm.Wt A.ρ p z*(Q n l).eval z.1):=by
 have he (l:Lv B D)(z:Pt):g l*MO A.ρ p z*sG A.ρ (Q n l) z=g l*Mm.Wt A.ρ p z*(Q n l).eval z.1:=by
  unfold MO sG Mm.Wt;conv_rhs=>rw[←qs (Mm.weight_nonneg A.ρ z)]
  ring
 simp[lg,OV,Fs,he]
 exact A.laV ν n (fun l z=>g l*Mm.Wt A.ρ p z*(Q n l).eval z.1)
  (fun l z hz=>by rw[Mm.wO p hz,mul_zero,zero_mul])
lemma laE(ν)(Q)(n):lg P Fc (rF B D A.K) (A.eY ν Q) n=fM (bV ν n) P A.K
    (fun l z=>Mm.weight A.ρ z*((Q n l).eval z.1)^2):=by
 simp[lg,eY,Fs,siS]
 exact A.laV ν n (fun l z=>Mm.weight A.ρ z*((Q n l).eval z.1)^2)
  (fun l z hz=>by rw[Wo hz,zero_mul])
end Ct
end FL.FR.Sw
end
section
open Finset EuclideanGeometry Filter Topology
open scoped Classical BigOperators
namespace FL.FR
open Ay
namespace RD
variable{L a δ:ℝ}{S:PH L a δ}(B:RD S)(D:S.Data){d:N}(v:B.DO d)
def GN(z:B.Nd->F4->R)(q:Index)(t:N)(ε:R):Prop:=(∀p:B.Nd,p.1∈box q t->B.se D p->‖DT (B.SP∘B.ra p) (z p)‖<=ε)∧∀p u:B.Nd,p.1∈box q t->u.1∈box q t->∀r:F4,B.ra p r=B.ra u r->B.lV D (B.ra p r)->|z p r-z u r|<=ε
def FN(C:R)(z:B.Nd->F4->R)(q:Index)(t:N)(ε:R):Prop:=∃θ:Fin d->R,(∀j,|θ j|<=C)∧∀p:B.Nd,p.1∈box q t->∀r:F4,B.lV D (B.ra p r)->
  |z p r-∑j,v (B.ra p r) j*θ j|<=ε
def MC(J:N)(E:N->Set Index)(P:N->Index->Prop):Prop:=∀η:R,0<η->∀ᶠ n in U,(#((box (0,0) (J*n)).filter fun q=>q∈E n∧¬P n q):R)<η*(n:R)^2
def RU:Prop:=∀K:R,0<K->∃C:R,0<C∧∀(J:N)(E:N->Set Index)(z:N->B.Nd->F4->R),(∀ᶠ n in U,∀p r,|z n p r|<=K)->
   (∀t:N,∀ε:R,0<ε->MC J E (fun n q=>B.GN D (z n) q t ε))->
   ∀t:N,∀ε:R,0<ε->MC J E (fun n q=>B.FN D v C (z n) q t ε)
end RD
end FL.FR
end
section
open Filter Topology MeasureTheory Finset
open scoped Classical
namespace FL.FR.Sw
section
open Ay
section
open RD
variable{ι:Type*}{F:Filter ι}{L a δ:ℝ}{S:PH L a δ}{B:RD S}{D:S.Data}{G:SH D.tS}{P:B.Ph D}{Y:ι->Vw}{d:N}{v:B.DO d}{w:Vw}{J K:N}{ν η:N->N}{Q:N->Lv B D->RP}{ε C:ℝ}{k:N}{θ:Τ->Fin d->ℝ}
namespace Ct
variable(A:Ct P G)
def field(ν:N->N)(Q:N->Lv B D->RP)
  (n:N)(p:B.Nd)(r:F4):R:=if h:B.lV D (B.ra p r) then
  sG A.ρ (Q n ⟨_,h⟩) ((bV ν n).site P p)
 else 0
lemma fldB(hq:∀ᶠ n in U,A.SV (bV ν n) v ε n k (Q n)):∃M:R,0<M∧∀ᶠ n in U,∀p r,|A.field ν Q n p r|<=M:=by
 let⟨M,hM,hm⟩:=gB A.ρ;refine⟨M,hM,?_⟩;filter_upwards[hq] with n hn;intro p r;unfold field;split
 ·exact hm _ (hn.bD _) _
 grind
lemma Fb{n}{p}{r}(hl:B.lV D (B.ra p r)):A.field ν Q n p r=sG A.ρ (Q n ⟨_,hl⟩) ((bV ν n).site P p):=Dp hl
end Ct
lemma Ak(P:B.Ph D)(n:N){p q}{t}
  (h:p∈box q t):dist (P.sR 0 n p) (P.sR 0 n q)<=‖P.A.toContinuousLinearMap‖*t/n:=by
 rw[de,Ph.sR,Ph.sR,←Ss,←mS,←iS,uu,nr,na,Ao (by positivity:0<=(n:R)⁻¹),←div_eq_inv_mul]
 exact dd ((P.A.toContinuousLinearMap.le_opNorm _).t
  (mulL (il.2 h) (Nm _))) (CN _)
lemma Sv.EY(s:Sv P G U (bV ν))(K t){e}(he:0<e):∀ᶠ n in U,∀p∈(bV ν n).nodes B K,∀u∈(bV ν n).nodes B K,p.1∈box u.1 (t+t)->dist ((bV ν n).site P p) ((bV ν n).site P u)<=e:=by
 have hd:0<e/3:=by positivity
 filter_upwards[s.close K hd,((NL.const_div_atTop _).mono_left UL).ev (gx hd)] with n hn he'
 intro p hp u hu hx;let w:=bV ν n
 exact(dG _ (w.pos P p) _).t ((Aa (hn p hp)
  ((dG _ (w.pos P u) _).t
   (Aa ((Ak P n hx).t (lF he')) ((dist_comm _ _).trans_le (hn u hu))))).tq (by ring))
end
lemma kP:0<∫z,kernel z:=CK.integral_pos_of_hasCompactSupport_nonneg_nonzero oK.Cm
  kN (x:=0) (by norm_num[kernel,Mm.weight])
lemma Nl:Lf Prod.fst nested aT:=tendsto_def.2 fun _ h=>eventually_curry_iff.2 (by
  filter_upwards[h] with i hi;exact .fa fun _=>hi)
lemma nG:Lf Prod.snd nested U:=tendsto_def.2 fun _ h=>eventually_curry_iff.2 (.fa fun _=>h)
lemma NX{u:N×N->Prop}(hu:∀ᶠ b in nested,u b):∃b,u b:=by
 let⟨i,hi⟩:=(eventually_curry_iff.1 hu).exists
 let⟨j,hj⟩:=hi.exists;grind
section
open RD
variable{ι:Type*}{F:Filter ι}{L a δ:ℝ}{S:PH L a δ}{B:RD S}{D:S.Data}{G:SH D.tS}{P:B.Ph D}{Y:ι->Vw}{d:N}{v:B.DO d}{w:Vw}{J K:N}
def κ(P:B.Ph D):=jac P.A*∫z,kernel z
lemma κPos(P:B.Ph D):0<κ P:=MP (jP _) kP
def Mt(P:B.Ph D)(t:N):=(∑q∈box 0 (ap P.A 1*t),kernel (P.sR 0 t q))/(t:R)^2
lemma ltn(P:B.Ph D){φ:Pt->ℝ}(hc:CT φ)
  {r:ℝ}(hs:Of φ r)(hj:ap P.A r<=J):Lf (fun R:N=>(∑q∈box 0 (J*R),φ (P.sR 0 R q))/(R:ℝ)^2)
   aT (𝓝 (jac P.A*∫z,φ z)):=by
 have hh:=qL J (by fun_prop) (hs.frame P.A hj);simp at hh;rw[inF _ hc] at hh;simpa[Ph.sR,bZ] using hh
lemma maL(P:B.Ph D):Lf (Mt P) aT (𝓝 (κ P)):=ltn P CK oK LR
lemma mnC(P:B.Ph D)(hj:ap P.A 4<=J)(c):Lf (mean P J (fun _=>c)) nested (𝓝 (c*∫z,ct z)):=by
 have h:=((((ltn P nC OC hj).mono_left UL).cp
  nG).mc c).div_const (jac P.A)
 rw[show jac P.A*(∫z,ct z)*c/jac P.A=c*∫z,ct z by have:=jP P.A;field_simp] at h
 exact h.congr fun i=>by simp[mean,aM,front,←SM,dm,ca]
abbrev mb{x}{p}(h:0<x.1)(hm:mI P x p≠0):=Sk h (lN fun he=>hm (oK _ he.le))
lemma glo{x}{p}(h:0<x.1)(hm:mI P x p≠0):dist (P.sR 0 x.2.1 p) (P.sR 0 x.2.1 x.2.2)<=(x.1:R)/x.2.1:=by
 rw[de]
 have he:P.sR 0 x.2.1 p-P.sR 0 x.2.1 x.2.2=((x.1:R)/x.2.1)•P.sR x.2.2 x.1 p:=by
  rw[Ph.sR,Ph.sR,Ph.sR,←Ss,←mS,←iS,uu,sS,dm,mZ (by positivity:(x.1:R)≠0),one_div]
 rw[he,nr,na,Ao (by positivity:0<=(x.1:R)/x.2.1)];exact Mo (by positivity) (lN fun he=>hm (oK _ he.le))
variable{α:Type*}{loc:α->Index}{W:N->FS α}{V:Τ->FS α}{b:α->ℝ}{c:ℝ}{f:N->α->ℝ}{m:Τ->ℝ}
def covered(P:B.Ph D)(loc:α->Index)(W:N->FS α)
  (f:N->α->R):=Lu P loc (fun x=>W x.2.1) (fun n i=>front P n (loc i)*f n i)
def vM(J:N)(u:Τ->R)(b:N×N):=aM 0 b.2 J fun q=>u (b.1,b.2,q)
lemma cvN{t n}(h:∀i∈W n,0<=f n i)(q):0<=covered P loc W f (t,n,q):=dn (sum_nonneg fun _ hi=>mN (kN _)
  (mN (cN _) (h _ hi))) (sN _)
lemma mic(P:B.Ph D)(S:FS Index)(p){t:N}(n:N)
  (ht:0<t):(∑q∈S,mI P (t,n,q) p)/(t:R)^2<=Mt P t:=by
 let V:=S.filter fun q=>mI P (t,n,q) p≠0
 have he:∑q∈S,mI P (t,n,q) p=∑i∈V.image (fun q=>p-q),kernel (P.sR 0 t i):=by
  rw[sum_image]
  ·have hq:(fun q=>kernel (P.sR 0 t (p-q)))=fun q=>mI P (t,n,q) p:=funext fun _=>by simp[Ph.sR,bZ,mI]
   rw[hq];exact(sum_subset (by grind) (by grind)).s
  simp
 rw[he];apply dd _ (sN _);apply Sl _ (fun _ _ _=>kN _);intro i hi;obtain⟨q,hq,rfl⟩:=mG.1 hi;rw[←il,bZ,il]
 exact mb (x:=(t,n,q)) ht (mf.1 hq).2
lemma vr{t n}(ht:0<t)(h:∀i∈W n,0<=f n i):vM J (covered P loc W f) (t,n)<=Mt P t*lg P loc W f n:=by
 unfold vM aM covered Lu lg;dsimp only;rw[←Md];apply dd _ (sN _);rw[←sum_div,sum_comm,sum_div,Mu];apply su
 intro i hi;rw[←SM,←dm]
 exact mulR (mic P _ _ n ht)
  (mN (cN _) (h i hi))
lemma Vr{x}{δ}
  (h:∀i∈W x.2.1,0<=f x.2.1 i)(hv:V x⊆W x.2.1)
  (he:∀p,mI P x p≠0->|front P x.2.1 p-front P x.2.1 x.2.2|<=δ):(front P x.2.1 x.2.2-δ)*Lu P loc V f x<=covered P loc W f x:=by
 unfold covered Lu;rw[←Md];apply dd _ (sN _);rw[Mu]
 apply Ln _ (Sl hv
  (fun i hi _=>mN (kN _) (mN (cN _) (h i hi))))
 apply su;intro i hi;change _<=mI P x (loc i)*(front P x.2.1 (loc i)*f x.2.1 i);rw[Mf]
 by_cases hn:mI P x (loc i)=0
 ·rw[hn,zero_mul,zero_mul]
 exact mulL (mulR
  (by grind) (h i (hv hi))) (kN _)
end
lemma vol{J}{u w}{C}(hc:0<=C)
  (hu:∀x,u x<=C)(hw:∀ᶠ n in U,∀t q,0<=w (t,n,q))
  (h:∀e:R,0<e->∀ᶠ x in Ty J,u x<=w x+e):∀ε:R,0<ε->∀ᶠ b in nested,vM J u b<=vM J w b+ε:=by
 intro ε he;let⟨e,he',hh⟩:=eb he (Cp J+C)
 have hh':∀ᶠ b in nested,(#((box 0 (J*b.2)).filter (fun q=>¬u (b.1,b.2,q)<=w (b.1,b.2,q)+e)):R)<
    e*(b.2:R)^2:=(by tauto)
 filter_upwards[hh',nG.ev hw,nG.ev ((eg 0).fm UL)] with b he'' hw hn;unfold vM aM
 rw[←sub_le_iff_le_add',←SD,Di (by positivity:0<(b.2:R)^2)]
 have hs:=by
  have h (i):(fun q=>u (b.1,b.2,q)) i<=(fun q=>w (b.1,b.2,q)) i+e+(if ¬(fun q=>u (b.1,b.2,q)) i<=(fun q=>w (b.1,b.2,q)) i+e then C else 0):=by
   grind
  have hs:=su (s:=(box 0 (J*b.2))) (fun i _=>h i);simpa only[Sa,←sf,sK,nE] using hs
 have ht:=mulR (bX J hn 0) he'.le;nlinarith
section
open RD
section
variable{ι:Type*}{F:Filter ι}{L a δ:ℝ}{S:PH L a δ}{B:RD S}{D:S.Data}{G:SH D.tS}{P:B.Ph D}{Y:ι->Vw}{d:N}{v:B.DO d}{w:Vw}{J K:N}
lemma ny(J){p:N×N->Prop}(hp:∀ᶠ b in nested,p b):∀ᶠ x in Ty J,p (x.1,x.2.1):=by
 refine Et.2 fun ε he=>?_
 filter_upwards[(by tauto)] with t ht;filter_upwards[ht,(eg 0).fm UL] with n hn hn';simp_all
lemma yS(J):Lf (fun x:Τ=>(x.1:R)/x.2.1) (Ty J) (𝓝 0):=by
 refine Metric.tendsto_nhds.2 fun ε he=>?_
 exact ny J (p:=fun b=>dist ((b.1:R)/b.2) 0<ε)
  (Metric.tendsto_nhds.1 (Tendsto.curry (f:=fun i j:N=>(i:R)/j) (.fa fun _=>(NL.const_div_atTop _).mono_left UL)) ε he)
lemma tf(P:B.Ph D)(J:N){e}(he:0<e):∀ᶠ x in Ty J,∀p:Index,mI P x p≠0->
   |front P x.2.1 p-front P x.2.1 x.2.2|<=e:=by
 let⟨δ,hd,hδ⟩:=Metric.uniformContinuous_iff.1
  (OC.Cm.uniformContinuous_of_continuous nC) e he
 filter_upwards[(yS J).ev (gx hd),(tY J).ev (eg 0)] with x he ht;intro p hp;rw[←Dq]
 exact(hδ ((glo ht hp).tl he)).le
variable{α:Type*}{loc:α->Index}{W:N->FS α}{V:Τ->FS α}{b:α->ℝ}{c:ℝ}{f:N->α->ℝ}{m:Τ->ℝ}
def target(P:B.Ph D)(m:Τ->R)(x:Τ):=front P x.2.1 x.2.2*(m x*∫z,kernel z)
lemma tar(P:B.Ph D)(m:Τ->R)(J:N)(b):vM J (target P m) b=κ P*mean P J m b:=by
 simp[vM,mean,aM,target,←mA,←SM,κ];have:=jP P.A;field_simp
lemma taB{C}(hc:0<=C)(hm:∀x,m x<=C)(x):target P m x<=C*∫z,kernel z:=(mulL (mulR (hm x) kP.le)
  (cN _)).t (mO (mN hc kP.le) (uo _))
lemma Gt{C}(hm:∀x,m x<=C)
  (hb:∀ᶠ n in U,∀i∈W n,0<=f n i)
  (hi:∀ᶠ x in Ty J,V x⊆W x.2.1)
  (hl:Lf (fun x=>Lu P loc V f x-m x*∫z,kernel z) (Ty J) (𝓝 0))
  {e}(he:0<e):∀ᶠ x in Ty J,target P m x<=covered P loc W f x+e:=by
 let⟨d,hd,hd'⟩:=eb (Hp he) (C*(∫z,kernel z)+e/2)
 filter_upwards[hi,(tG J).ev hb,tf P J hd,Metric.tendsto_nhds.1 hl (e/2) (Hp he)] with x hv hf hu h
 rw[Dq,bZ] at h;let⟨h1,h2⟩:=abs_lt.1 h;have hc:=Vr (loc:=loc) hf hv hu;let k:=front P x.2.1 x.2.2
 have hk:0<=k:=cN _;have hk':k<=1:=uo _
 have hs:Lu P loc V f x<=C*(∫z,kernel z)+e/2:=by linarith only[h2,mulR (hm x) kP.le]
 have hh:=mO (Hp he).le hk';change(k-d)*_<=_ at hc;change k*_<=_;nlinarith
lemma mjr{C}(hc:0<=C)(hm:∀x,m x<=C)
  (hb:∀ᶠ n in U,∀i∈W n,0<=f n i)
  (hi:∀ᶠ x in Ty J,V x⊆W x.2.1)
  (hl:Lf (fun x=>Lu P loc V f x-m x*∫z,kernel z) (Ty J) (𝓝 0))
  {ε}(he:0<ε):∀ᶠ b in nested,κ P*mean P J m b<=Mt P b.1*lg P loc W f b.2+ε:=by
 filter_upwards[(vol (mN hc kP.le)
  (taB (P:=P) hc hm) (w:=covered P loc W f)
  (hb.m fun _ h _=>cvN h) (fun _=>Gt hm hb hi hl) ε he),nG.ev hb,Nl.ev (eg 0)] with b hm' hb' ht
 rw[tar] at hm';exact hm'.t (Aa (vr ht hb') LR)
lemma mnL(P:B.Ph D)(J:N)(u v:Τ->R)(C z:R)(n):mean P J (fun x=>C*u x+z*v x) n=C*mean P J u n+z*mean P J v n:=by simp[mean,aM,MD,Mf (front P _ _) C,Mf (front P _ _) z,Sa,←Mu,add_div,Md]
lemma laL(P:B.Ph D)(loc:α->Index)(W)
  (u v:N->α->R)(C z:R)(n:N):lg P loc W (fun n i=>C*u n i+z*v n i) n=C*lg P loc W u n+z*lg P loc W v n:=by simp[lg,MD,Mf (front P _ _) C,Mf (front P _ _) z,Sa,←Mu,add_div,Md]
lemma lcLn(P:B.Ph D)(loc)(V:Τ->FS α)
  (u v:N->α->R)(C z:R)(x:Τ):Lu P loc V (fun n i=>C*u n i+z*v n i) x=C*Lu P loc V u x+z*Lu P loc V v x:=by simp[Lu,MD,Mf (mI P _ _) C,Mf (mI P _ _) z,Sa,←Mu,add_div,Md]
lemma Ma.dmn(h:Ma P J loc W V b c)(ha:Ax P J loc W V b f m)
  {C}(hc:0<C)(hm:∀x,|m x|<=C)
  (hf:∀ᶠ n in U,∀i∈W n,|f n i|<=C*b i)
  {z}(hz:|z|=1){ε}(he:0<ε):∀ᶠ n in nested,z*(κ P*mean P J m n-Mt P n.1*lg P loc W f n.2)<=C*(Mt P n.1*lg P loc W (fun _=>b) n.2-κ P*mean P J (fun _=>c) n)+ε:=by
 let r:=fun x=>C*c+z*m x;let g:=fun n i=>C*b i+z*f n i
 have hr (x:Τ):r x<=|C*c|+C:=by refine Aa (LA _) ((LA _).t ?_);grind
 have hg:∀ᶠ n in U,∀i∈W n,0<=g n i:=by
  filter_upwards[hf] with n he;intro i hi;have hh:=he i hi
  have ht:|z*f n i|<=C*b i:=by grind
  grind
 have hh:Lf (fun x=>Lu P loc V g x-r x*∫z,kernel z)
   (Ty J) (𝓝 0):=by
  have hu:=((h.small.sc (c*∫z,kernel z)).cm C).add (ha.small.cm z);rw[bf,mul_zero,mul_zero,za] at hu
  refine hu.congr fun x=>?_;unfold r g;rw[lcLn P loc V (fun _=>b) f C z];ring
 filter_upwards[mjr (by positivity:0<=|C*c|+C) hr hg h.included hh he] with n hn;unfold r g at hn
 rw[mnL P J (fun _=>c) m C z,laL P loc W (fun _=>b) f C z] at hn;grind
section
variable(h:Ma P J loc W V b c)
include h
lemma Ma.compare(hj:ap P.A 4<=J)
  (ha:Ax P J loc W V b f m):Lf (fun n=>mean P J m n-lg P loc W f n.2) nested (𝓝 0):=by
 obtain⟨C,hC,hb⟩:∃B:R,0<B∧∀ᶠ n in U,|lg P loc W f n|<=B:=by
  let⟨C,hC,_,hf⟩:=ha.bD;let⟨M,hM,ht⟩:=h.bD
  refine⟨C*M,MP hC hM,?_⟩;filter_upwards[ht,hf,(eg 0).fm UL] with n hn hf hr
  rw[lg,av,ao (by positivity:0<(n:R)^2),Di (by positivity:0<(n:R)^2),mA];apply Ln _ (mulL hn hC.le);rw[Mu]
  apply(AB _ _).t;apply su;intro i hi;rw[Am,front,Ao (cN _)];exact(mO (An _) (uo _)).t (hf i hi)
 have hh:Lf (fun n=>(Mt P n.1-κ P)*lg P loc W f n.2)
   nested (𝓝 0):=by
  refine toZero C fun ε he=>?_
  filter_upwards[nG.ev hb,Metric.tendsto_nhds.1 ((maL P).cp Nl) ε he] with n hn he';rw[Am,Mc];bound
 have hu:=(((show Lf (fun n=>κ P*mean P J m n-Mt P n.1*lg P loc W f n.2) nested (𝓝 0) from by
  let⟨C,hC,hm,hf⟩:=ha.bD
  have hh:=((((maL P).cp Nl).mul (h.lG.cp nG)).sub
   ((mnC P hj c).cm (κ P))).cm C
  rw[bf,mul_zero] at hh;refine toZero 2 fun ε he=>?_
  filter_upwards[h.dmn ha hC hm hf (z:=1) (by norm_num) he,h.dmn ha hC hm hf (z:=-1) (by norm_num) he,hh.ev (gx he)]
   with n hp hn hb
  grind)).add hh).div_const (κ P)
 rw[za,zd] at hu;refine hu.congr fun n=>?_;apply(dQ (κPos P).ne').2;ring
end
lemma mnZ(P:B.Ph D)(J:N)(n):mean P J 0 n=0:=by simp[mean,aM]
lemma Ma.toZero(h:Ma P J loc W V b c)(hj:ap P.A 4<=J)
  (ha:Ax P J loc W V b f 0):Lf (lg P loc W f) U (𝓝 0):=by
 have ht:=(h.compare hj ha).neg;simp[mnZ,zero_sub,neg_neg,neg_zero] at ht
 exact tendsto_def.2 fun s hs=>(eventually_curry_iff.1
  (ht hs)).exists.choose_spec
lemma Ma.of_zero(h:Ma P J loc W V b c)(hj:ap P.A 4<=J)
  (ha:Ax P J loc W V b f m)(hf:Lf (lg P loc W f) U (𝓝 0)):Lf (mean P J m) nested (𝓝 0):=by
 simpa using
  (h.compare hj ha).add (hf.cp nG)
end
def Ny(J:N)(u:N->Index->Prop):=MC J (fun _=>Set.univ) u
lemma ni{J}{u}:Ny J u↔∀ε:R,0<ε->∀ᶠ n in U,(#((box 0 (J*n)).filter fun q=>¬u n q):R)<ε*(n:R)^2:=by
 simp[Ny,MC,MU,true_and];rfl
lemma nI{J}{u w}(hu:Ny J u)
  (h:∀ᶠ n in U,∀q∈box 0 (J*n),u n q->w n q):Ny J w:=by
 refine ni.2 fun ε he=>?_;filter_upwards[ni.1 hu ε he,h] with n hn hw;exact LL (Cl.2 (CL (by grind))) hn
abbrev Nt{J}{u:Τ->Prop}(h:∀t,Ny J (fun n q=>u (t,n,q))):=Et.2 fun e he=>.fa fun t=>ni.1 (h t) e he
variable{ι:Type*}{F:Filter ι}{L a δ:ℝ}{S:PH L a δ}{B:RD S}{D:S.Data}{G:SH D.tS}{P:B.Ph D}{Y:ι->Vw}{d:N}{v:B.DO d}{w:Vw}{J K:N}{ν η:N->N}{Q:N->Lv B D->RP}{ε C:ℝ}{k:N}{θ:Τ->Fin d->ℝ}
def vd(W:N->FS B.Nd)(t n:N)(q:Index):=∀p:B.Nd,p.1∈box q t->p∉W n
lemma ay{W:N->FS B.Nd}
  (h:Lf (fun n=>(#(W n):R)/(n:R)^2) U (𝓝 0))(J t):Ny J (vd W t):=by
 have hh:=h.mc (((2*t+1)^2:N):R);rw[zero_mul] at hh;refine ni.2 fun e he=>?_
 filter_upwards[hh.ev (gx he),(eg 0).fm UL]
  with n hn hr
 rw[dm,←cM,DI (by positivity:0<(n:R)^2)] at hn
 exact LL (Cl.2 ((by
  have hh:(box 0 (J*n)).filter (fun q=>¬vd W t n q)⊆
    (W n).biUnion fun p=>box p.1 t:=by
   intro q hq;have hu:=(mf.1 hq).2;unfold vd at hu;push Not at hu;let⟨p,hp,h⟩:=hu
   exact mem_biUnion.2 ⟨p,h,mX.1 hp⟩
  apply(CL hh).t;exact card_biUnion_le.trans (by simp only[card_box,sK,sQ,le_refl])))) hn
lemma da{n t N}{p q}(hN:J+1<=N)(hn:t<=n)
  (hq:q∈box 0 (J*n))(hp:p∈box q t):p∈box 0 (N*n):=by
 apply bm _ (ma hp hq);nlinarith
lemma ps{w u:Vw}{N}
  (h:∀p∈u.nodes B K,p∈w.nodes B N∧p∉ba w G B N):u.pop G B K⊆w.pop G B N:=by
 intro l hl;let⟨hl,i,hi,hp,_⟩:=MA.1 (ME.1 hl);let⟨hn,hb⟩:=h i.1 hp
 exact ME.2 (MA.2 ⟨hl,i,hi,hn,(fun hu=>hb (mD.2 ⟨hn,hu⟩))⟩)
abbrev Sv.includes{N}(s:Sv P G U (bV ν))(K)
  (hJ:J+1<=N)(η):=by
 refine Nt (J:=J) (u:=fun x=>(mV η x).pop G B K⊆
  (bV ν x.2.1).pop G B N) ?_
 intro t
 refine nI (ay (W:=fun n=>ba (bV ν n) G B N)
  (s.bL N) J (K*t)) ?_
 filter_upwards[(EG (K*t)).fm UL] with n hn
 exact fun q hq hh=>(by
  refine ps (w:=bV ν n) (u:=mV η (t,n,q)) (G:=G)
   (B:=B) (K:=K) (N:=N) ?_
  intro p hp
  rw[Mn] at hp⊢
  simp only[bV,mV] at hp⊢
  exact⟨da hJ hn hq hp,hh p hp⟩)
namespace Ct
variable(A:Ct P G)(s:Sv P G U (bV ν))(Z:B.RT)(hJ:J+1<=A.K)(hq:∀ᶠ n in U,A.SV (bV ν n) v ε n k (Q n))
include s Z hJ hq
lemma gd(t){e}(he:0<e):Ny J (fun n q=>B.GN D (A.field ν Q n) q t e):=by
 obtain⟨y,hy,hf⟩:=gC A.ρ he
 refine nI (ay (W:=fun n=>A.lT (bV ν n))
  (A.los s Z) J t) ?_
 filter_upwards[hq,s.EY A.K t hy,(EG t).fm UL] with n hn hf' ht;intro q hq ha
 have hh (p:B.Nd)(hp:p.1∈box q t):p∈(bV ν n).nodes B A.K:=by rw[Mn];simp only[bV];exact da hJ ht hq hp
 constructor
 ·intro p hp hc
  rw[(show DT (B.SP∘B.ra p) (A.field ν Q n p)=0 from by
   let w:=bV ν n;by_cases ho:w.site P p∈Mm.disk A.ρ
   ·have hd:len2 (w.site P p)<A.ρ^2:=by
     unfold len2;change 0<A.ρ^2-(w.site P p).1^2-(w.site P p).2^2 at ho
     grind
    let e:A.marks w:=⟨p,A.mr (hh p hp) hd (ha p hp) hc⟩;let c:=Real.sqrt (Mm.weight A.ρ (w.site P p))
    have he:A.field ν Q n p=c•
      (fun r=>(Q n (A.liv w e r)).eval (A.X w e).1):=by
     funext r;rw[A.Fb (P.good.CV hc r)];rfl
    rw[he,Mp];exact(cA (c•·) (hn.compatible e)).t (smul_zero _)
   rw[(show A.field ν Q n p=0 from by
    funext r;rw[Pi.zero_apply,field];split
    ·exact sO _ ho
    rfl),map_zero]),norm_zero]
  exact he.le
 intro p u hp hu
 exact(fun r he hl=>by
  have hl':=he ▸ hl;have hi:(⟨B.ra p r,hl⟩:Lv B D)=⟨_,hl'⟩:=Subtype.ext he
  rw[A.Fb hl,A.Fb hl',hi];exact hf _ (hn.bD _) _ _ (hf' p (hh p hp) u (hh u hu) (ma hp (mX.1 hu))))
lemma fi(hr:B.RU D v)(K):∃C:R,0<C∧∀e:R,0<e->∀ᶠ x in Ty J,B.FN D v C (A.field ν Q x.2.1) x.2.2 (K*x.1) e:=by
 let⟨M,hM,hm⟩:=A.fldB hq;let⟨C,hC,h⟩:=hr M hM
 exact⟨C,hC,fun e he=>Nt (J:=J)
  (u:=fun x=>B.FN D v C (A.field ν Q x.2.1) x.2.2 (K*x.1) e)
  (fun t=>(h J (fun _=>Set.univ) (A.field ν Q) hm
   (fun t _ he=>A.gd s Z hJ hq t he)) (K*t) e he)⟩
end Ct
end
lemma cmP{J}{E}[Zero E](S:E->Prop)(hS:S 0)
  (R:Τ->E->ℝ->Prop)
  (hm:∀x a u w,u<=w->R x a u->R x a w)
  (h:∀e:ℝ,0<e->∀ᶠ x in Ty J,∃a,S a∧R x a e):∃a:Τ->E,(∀x,S (a x))∧∀e:ℝ,0<e->∀ᶠ x in Ty J,R x (a x) e:=by
 let c (n:N):=1/((n:ℝ)+1);let P (x:Τ)(n:N):=∃a,S a∧R x a (c n);let k (x:Τ):=Nat.findGreatest (P x) x.1
 let a:=fun x=>if ht:P x (k x) then ht.choose else 0;refine⟨a,fun x=>?_,fun e he=>?_⟩
 ·unfold a
  split;grind;exact hS
 have⟨n,hn⟩:=exists_nat_one_div_lt he;filter_upwards[h (c n) (by positivity),(tY J).ev (EG n)] with x hx hxn
 have ht:=Nat.findGreatest_spec (P:=P x) hxn hx;rw[show a x=ht.choose from Dp ht]
 apply hm x _ _ _ _ ht.choose_spec.2
 exact Ln (one_div_le_one_div_of_le (by positivity)
  (Aa (Cl.2 (Nat.le_findGreatest (P:=P x) hxn hx)) LR)) hn.le
open RD
variable{ι:Type*}{F:Filter ι}{L a δ:ℝ}{S:PH L a δ}{B:RD S}{D:S.Data}{G:SH D.tS}{P:B.Ph D}{Y:ι->Vw}{d:N}{v:B.DO d}{w:Vw}{J K:N}{ν η:N->N}{Q:N->Lv B D->RP}{ε C:ℝ}{k:N}{θ:Τ->Fin d->ℝ}
namespace Ct
variable(A:Ct P G)
def fiA(ν:N->N)(Q:N->Lv B D->RP)
  (v:B.DO d)(K:N)(x:Τ)(a:Fin d->R)(e:R):=∀p:B.Nd,p.1∈box x.2.2 (K*x.1)->∀r:F4,B.lV D (B.ra p r)->
  |A.field ν Q x.2.1 p r-∑j,v (B.ra p r) j*a j|<=e
lemma IT(s:Sv P G U (bV ν))(Z:B.RT)(hJ:J+1<=A.K)
  (hq:∀ᶠ n in U,A.SV (bV ν n) v ε n k (Q n))(hr:B.RU D v)(K):∃C:R,0<C∧∃θ:Τ->Fin d->R,(∀x j,|θ x j|<=C)∧FF A v ν Q θ J K:=by
 obtain⟨C,hC,θ,hθ,h⟩:∃C:R,0<C∧∃θ:Τ->Fin d->R,(∀x j,|θ x j|<=C)∧∀e:R,0<e->∀ᶠ x in Ty J,A.fiA ν Q v K x (θ x) e:=by
  let⟨C,hC,h⟩:=A.fi s Z hJ hq hr K
  exact⟨C,hC,cmP (J:=J) (fun a:Fin d->R=>∀j,|a j|<=C)
   (fun _=>abs_zero.trans_le hC.le) (A.fiA ν Q v K)
   (fun _ _ _ _ he hh p hp r hl=>(hh p hp r hl).t he) h⟩
 refine⟨C,hC,θ,hθ,fun e he=>?_⟩;let⟨y,hy,hf⟩:=gC A.ρ (Hp he)
 filter_upwards[h _ (Hp he),(tG J).ev hq,(tG J).ev (s.close A.K hy),(show ∀ᶠ x in Ty J,∀p:B.Nd,p.1∈box x.2.2 (K*x.1)-> p∈(bV ν x.2.1).nodes B A.K from by
  have ht:∀ᶠ b in nested,K*b.1<=b.2:=eventually_curry_iff.2 (.fa fun t=>(EG (K*t)).fm UL)
  filter_upwards[yC J,ny J ht] with x hx hn;intro p hp;rw[Mn];simp[bV];exact da hJ hn hx hp)]
  with x hx hn hh ht
 intro p hp r hl;have h0:=hx p hp r hl;rw[A.Fb hl] at h0;let i:Lv B D:=⟨B.ra p r,hl⟩
 have h1:=hf _ (hn.bD i) _ _ ((dist_comm _ _).trans_le (hh p (ht p hp)));rw[Fi.dA]
 exact(aL ..).t ((Aa h1 h0).tq (add_halves e))
end Ct
end
section
open RD Ay
variable{ι:Type*}{F:Filter ι}{L a δ:ℝ}{S:PH L a δ}{B:RD S}{D:S.Data}{G:SH D.tS}{P:B.Ph D}{Y:ι->Vw}{d:N}{v:B.DO d}{w:Vw}
section
variable{K:N}{r t:F4}{g g':Lv B D->ℝ}
section
open Fi (col)
lemma oz{u w}(hu:Ij u)
  (hw:DT u w=0)(r)(hz:∀t,t≠r->w t=0):w r=0:=by
 have hh:=CF hw 3;have hw:=CF hw 2;rw[dE,Pi.zero_apply] at hh hw;grind
def oR(r:F4)(g:Lv B D->R)(l:Lv B D):R:=if B.role l.1=r then 0 else g l
def ot(D:S.Data)(v:B.DO d)(r:F4)(l:Lv B D)(j:Fin d):R:=oR r (col (vec D v) j) l
lemma oRE(r)(g:Lv B D->R):oR r g=g-bR r g:=by funext l;simp[oR,Pi.sub_apply,bR];split<;>simp
lemma ouM(P)(v:B.DO d)(r:F4)(j:Fin d):col (ot D v r) j∈attributes P v:=by
 change oR r (col (vec D v) j)∈attributes P v;rw[oRE];exact(attributes P v).sub_mem (oo ..) (bY _ (oo ..))
lemma ouS(P:B.Ph D)(hs:B.SN D v)
  (hr:B.RR D v)(r):Mm.SN (ot D v r):=by
 intro θ hx;let⟨Z⟩:=P.good.Ru
 have hz (l:B.Ca)(hl:B.lV D l)(h:B.role l≠r):Fi.dot v θ l=0:=by
  simpa[Fi.dA,ot,oR,h,if_false,col,vec] using hx ⟨l,hl⟩
 apply hs;intro l hl;rw[←Fi.dA];by_cases h:B.role l=r
 ·let⟨p,hp,he⟩:=Z.ES P.good hl
  rw[h] at he;rw[←he]
  have hu:Ij (B.SP∘B.ra p):=by
   intro i j hij;by_contra hn
   exact(abs_pos.1 ((S.pH 0).pos.te (P.bw.Tv p p hn)))
    (by grind)
  have hd:DT (B.SP∘B.ra p) (Fi.dot v θ∘B.ra p)=0:=by
   let f (j:Fin d)(t:F4):=v (B.ra p t) j
   have hh:Fi.dot v θ∘B.ra p=∑j,θ j•f j:=by funext t;simp[ca,Fi.dA,sY,Pi.smul_apply,sQ,f,Mc]
   rw[hh,map_sum]
   exact sum_eq_zero fun j _=>(Mp ..).t (by rw[show
    DT (B.SP∘B.ra p) (f j)=0 from hr p hp j,smul_zero])
  exact oz hu hd r fun t ht=>hz _ (P.good.CV hp t)
   (by rw[B.rA];exact ht)
 exact hz l hl h
lemma inO(hg:P.Ge)(hv:P.Gen v)
  {g}(h:g∈attributes P v)(r):tI P (oR r g)=∑t∈univ.erase r,rt P t g:=by rw[oRE,(faithful hg hv).sub h (bY _ h),iB,tI,sum_erase_eq_sub (mem_univ _)]
lemma TU(hg:P.Ge)(hv:P.Gen v)(r:F4)
  {ι}(I:FS ι)(f:ι->Lv B D->R)
  (hf:∀i∈I,f i∈attributes P v):rt P r (∑i∈I,f i)=∑i∈I,rt P r (f i):=by
 have he:bR r (∑i∈I,f i)=∑i∈I,bR r (f i):=by funext l;by_cases h:B.role l.1=r<;>simp[bR,sY,h]
 rw[←iB,he,(faithful hg hv).sum _ _ (fun i hi=>bY r (hf i hi))];simp[iB]
lemma sol{M}(hp:Mm.PV M)
  (θ x:Fin d->R)(hx:∀j,x j=∑k,M j k*θ k):θ=∑j,x j•Fi.solve hp (Pi.single j 1):=by
 have hd:(∑j,x j•Pi.single j (1:R))=x:=by funext k;simp[sY,Pi.single_apply]
 simp_rw [←Mp];rw[←map_sum,hd,(funext hx)]
 exact((LinearEquiv.ofBijective (Fi.action M) (Fi.aJ hp)).symm_apply_apply θ).s
variable(hg:P.Ge)(hv:P.Gen v)(hs:B.SN D v)(hr:B.RR D v)
include hg hv hs hr
lemma rcn(r):∃f:Fin d->Lv B D->R,(∀j,f j∈attributes P v)∧∀θ:Fin d->R,Fi.dot (vec D v) θ=∑j:Fin d,(∑t∈univ.erase r,rt P t (col (vec D v) j*Fi.dot (vec D v) θ))•f j:=by
 let V:=vec D v;let W:=ot D v r;have hc:∀j,col V j∈attributes P v:=oo _ _
 have hw:∀j,col W j∈attributes P v:=ouM _ _ _;have hp:=(faithful hg hv).positive hw (ouS P hs hr r)
 let b (j:Fin d):=Fi.solve hp (Pi.single j 1);refine⟨fun j=>Fi.dot V (b j),fun j=>Fi.DM hc _,fun θ=>?_⟩
 let x (j:Fin d):=∑t∈univ.erase r,rt P t (col V j*Fi.dot V θ)
 have he (j:Fin d):x j=∑k,Fi.gram (tI P) W j k*θ k:=by
  have hu:oR r (col V j*Fi.dot V θ)=col W j*Fi.dot W θ:=by
   funext l
   by_cases hl:B.role l.1=r<;>
    simp[Fi.dA,col,W,V,ot,oR,hl]
  unfold x;rw[←inO hg hv ((attributes P v).mul_mem (hc j) (Fi.DM hc θ)) r,hu]
  exact(faithful hg hv).expand hw (hw j) θ
 exact(cA (Fi.dot V) (sol hp θ x he)).t ((by
  funext l;simp only[Fi.dA,sY,Pi.smul_apply,sQ,Mu];rw[sum_comm]
  grind))
lemma qdd:∃f:F4->Fin d->Lv B D->R,(∀r j,f r j∈attributes P v)∧∀θ:Fin d->R,tI P ((Fi.dot (vec D v) θ)^2)=∑r:F4,∑t∈univ.erase r,∑j:Fin d,rt P r (f r j*Fi.dot (vec D v) θ)*rt P t (col (vec D v) j*Fi.dot (vec D v) θ):=by
 choose f hf he using rcn hg hv hs hr;refine⟨f,hf,fun θ=>?_⟩;let u:=Fi.dot (vec D v) θ
 have hu:u∈attributes P v:=Fi.DM (oo _ _) θ;unfold tI;refine Sc rfl fun r _=>?_
 let x (j:Fin d):=∑t∈univ.erase r,rt P t (col (vec D v) j*u)
 have hx:u^2=∑j,x j•(f r j*u):=by
  rw[sq];conv_lhs=>lhs;rw[show u=∑j,x j•f r j from he r θ]
  rw[SM];simp
 rw[hx,TU hg hv _ _ _ (fun j _=>(attributes P v).smul_mem ((attributes P v).mul_mem (hf r j) hu) _)]
 conv_rhs=>rw[sum_comm]
 refine Sc rfl fun j _=>?_;rw[rtS hg hv r ((attributes P v).mul_mem (hf r j) hu),Mc]
 exact Mu ..
end
lemma vP{l j}(h:B.role l.1≠B.role j.1):a<=|SP B D l-SP B D j|:=by
 have he:=B.cross (i:=B.rep l.1) (j:=B.rep j.1) h;rw[B.cR,B.cR] at he;exact he
lemma GS{I}(hr:r≠t)
  {l j}(hl:l∈group I r)(hj:j∈group I t):a<=|SP B D l-SP B D j|:=vP (by rw[(MG.1 hl).2,(MG.1 hj).2];exact hr)
def PP(w:Vw)(P:B.Ph D)(l j:Lv B D):Pt:=TV.Ht (SP B D l) (w.height P l) (SP B D j) (w.height P j)
lemma pPE(w)(P){l j:Lv B D}
  (h:B.role l.1≠B.role j.1):PP w P l j=P.scH w.q w.R l.1 j.1:=by
 have hne:B.SP l.1-B.SP j.1≠0:=abs_pos.1 ((S.pH 0).pos.te (vP h))
 simp[PP,TV.Ht,Vw.height,Vw.off,SP,Ph.scH,Ph.scO,Ph.Ht];apply Prod.ext
 ·dsimp
  grind
 dsimp;grind
def Pu(w:Vw)(P:B.Ph D)(I:FS (Lv B D))(r t:F4)
  (g g':Lv B D->ℝ)(φ:Pt->ℝ)(Q:Lv B D->RP):ℝ:=(∑j∈group I t,∑l∈group I r,g l*g' j*φ (PP w P l j)*(Q l).eval (PP w P l j).1*(Q j).eval (PP w P l j).1/
   |SP B D l-SP B D j|)/(w.R:ℝ)^2
lemma pSO(w)(P)(I)(r t)
  (g g')(φ):Pu w P I r t g g' φ 1=(∑j∈group I t,∑l∈group I r,g l*g' j*φ (PP w P l j)/|SP B D l-SP B D j|)/(w.R:ℝ)^2:=by simp[Pu]
section
open TV (Control Wk FI entry UC OI)
variable{I:ι->FS (Lv B D)}{φ:Pt->ℝ}{M:ℝ}{Ω:Set Pt}
lemma Sv.prG(s:Sv P G F Y)(Z:B.RT)(hv:P.Gen v)
  (hi:∀i,I i⊆(Y i).pop G B K)
  (hg:g∈attributes P v)(hg':g'∈attributes P v)(hr:r≠t)
  (hm:0<=M)(hM:FI Ω M)(hφ:CT φ)(hs:∀z∉Ω,φ z=0)
  (hw:∀ψ:Pt->ℝ,CT ψ->(∀z∉Ω,ψ z=0)->Lf (fun i=>(∑l∈group (I i) r,g l*vi ψ (SP B D l) ((Y i).height P l))/(Y i).R) F (𝓝 (rt P r g*∫z,ψ z)))
  (hw':Lf (fun i=>(∑j∈group (I i) t,g' j*vi φ (SP B D j) ((Y i).height P j))/(Y i).R)
   F (𝓝 (rt P t g'*∫z,φ z))):Lf (fun i=>Pu (Y i) P (I i) r t g g' φ 1)
   F (𝓝 (rt P r g*rt P t g'*∫z,φ z)):=by
 let⟨C,hC,hL,hg0,hb⟩:=s.po Z K hv hg hg';let J (u:F4)(i:ι):=group (I i) u;let R (i:ι):=(Y i).R
 let Q (_:ι)(_:Lv B D):=(1:RP);let H (i:ι):=(Y i).height P
 have hsub (u:F4)(i:ι):J u i⊆(Y i).pop G B K:=(fb _ _).t (hi i)
 have hc1:∀ᶠ i in F,Control C (J r i) (R i) g (SP B D) (Q i):=by
  filter_upwards[s.pos,hb] with i hr' hb'
  exact⟨hr',(Cl.2 (CL (hsub r i))).t hb'.1,fun l _=>⟨(B.sB _).t hL,(hg0 _).1,TV.BD.one hC⟩⟩
 have hc2:∀ᶠ i in F,0<R i∧(#(J t i):ℝ)<=C*R i∧∀j∈J t i,|g' j|<=C:=by
  filter_upwards[s.pos,hb] with i hr' hb'
  exact⟨hr',(Cl.2 (CL (hsub t i))).t hb'.1,(by grind)⟩
 have he:Wk F Ω (rt P r g) (TV.average (J r) R g (SP B D) H Q):=by
  intro ψ hψ hψ'
  simpa only[TV.average,Q,TV.vQO] using hw ψ hψ hψ'
 let W (i:ι)(l j:Lv B D):=g l*φ (PP (Y i) P l j)/|SP B D l-SP B D j|
 let T (i:ι)(j:Lv B D):=rt P r g*vi φ (SP B D j) (H i j)
 have hu:∀ε:ℝ,0<ε->∀ᶠ i in F,∀j∈J t i,|(∑l∈J r i,W i l j)/(R i:ℝ)-T i j|<=ε:=by
  intro ε hε
  filter_upwards[UC hC (S.pH 0).pos hm hM hc1 he hφ hs ε hε,hb]
   with i hu hb'
  intro j hj
  have hu':=hu (SP B D j) (H i j) ((B.sB _).t hL)
   (by grind) (fun l hl=>GS hr hl hj) 1
   (TV.BD.one hC)
  simpa only[W,T,Q,PP,entry,TV.mulOne,Md] using hu'
 have hy:Lf (fun i=>(∑j∈J t i,g' j*T i j)/(R i:ℝ)) F
   (𝓝 (rt P r g*rt P t g'*∫z,φ z)):=by
  have ht:=hw'.cm (rt P r g);rw[←mA] at ht;simpa[T,Mf (g' _) (rt P r g),←Mu,Md] using ht
 refine(OI (zl.t hC) hc2 W T hu hy).congr' (.fa fun i=>?_);dsimp only[J,R];rw[pSO];grind
end
namespace Ct
variable(A:Ct P G){φ:Pt->ℝ}{Y:N->Vw}{ε:ℝ}{k:N}{Q:N->Lv B D->RP}
lemma ppP(s:Sv P G U Y)(Z:B.RT)(hY:∀i,(Y i).R=i)
  (hv:P.Gen v)(hq:∀ᶠ n in U,A.SV (Y n) v ε n k (Q n))
  (hz:A.Vn Y v Q)(hg:g∈attributes P v)(hg':g'∈attributes P v)
  (hr:r≠t)(hφ:CT φ)(hs:∀z∉Mm.disk A.ρ,φ z=0):Lf (fun n=>Pu (Y n) P ((Y n).pop G B A.K) r t g g' φ (Q n)) U
   (𝓝 0):=by
    let I:=fun n => (Y n).pop G B A.K;let⟨C,hC,hL,hg0,hb⟩:=s.po Z A.K hv hg hg'
    have hsub (u:F4)(i:N):group (I i) u⊆(Y i).pop G B A.K:=(fb _ _).t (by grind)
    apply TV.pPW (I:=fun n=>group (I n) r)
     (J:=fun n=>group (I n) t) (R:=fun n=>(Y n).R) (m:=SP B D) (m':=SP B D)
     (g:=g) (g':=g') (h:=fun n=>(Y n).height P) (h':=fun n=>(Y n).height P)
     (Q:=Q) (Q':=Q) hC (S.pH 0).pos _ _ _ (A.grM hY hq hz r hg (fun n => wS A (Y n))) hφ hs
    ·filter_upwards[s.pos,hb,hq] with n hn hb' hq'
     exact⟨hn,(Cl.2 (CL (hsub r n))).t hb'.1,fun l _=>⟨(B.sB _).t hL,(hg0 _).1,(hq'.bD _).mono hC⟩⟩
    ·filter_upwards[hb,hq] with n hb' hq'
     exact⟨(Cl.2 (CL (hsub t n))).t hb'.1,fun j hj=>⟨(B.sB _).t hL,(hg0 _).2,(by grind),(hq'.bD _).mono hC⟩⟩
    exact .fa fun _ _ hl _ hj=>GS hr hl hj
end Ct
end
variable{J K N:ℕ}{r t:F4}{g g':Lv B D->ℝ}{ν η:ℕ->ℕ}{θ:Τ->Fin d->ℝ}{M C ε:ℝ}{φ:Pt->ℝ}{H H':ℕ->Lv B D->Lv B D->ℝ}
abbrev Ordered(B:RD S)(D:S.Data):=Lv B D×Lv B D
def pairSet(I:FS (Lv B D))(r t:F4):FS (Ordered B D):=group I t×ˢ group I r
def PL(P:B.Ph D)(p:Ordered B D):Index:=P.assign p.2.1 p.1.1
def pK(w:Vw)(P:B.Ph D)(p:Ordered B D):Pt:=P.sR w.q w.R (PL P p)
def pB(p:Ordered B D):R:=1/|SP B D p.2-SP B D p.1|
def VL(g g':Lv B D->R)(H H':ℕ->Lv B D->Lv B D->R)
  (n:ℕ)(p:Ordered B D):R:=g p.2*g' p.1*H n p.2 p.1*H' n p.2 p.1/|SP B D p.2-SP B D p.1|
def pM(P:B.Ph D)(v:B.DO d)(θ:Τ->Fin d->R)
  (r t:F4)(g g':Lv B D->R)(x:Τ):R:=rt P r (g*Fi.dot (vec D v) (θ x))*rt P t (g'*Fi.dot (vec D v) (θ x))
def rG(ν:ℕ->ℕ)(G:SH D.tS)(B:RD S)
  (N:ℕ)(r t:F4)(n:ℕ):FS (Ordered B D):=pairSet ((bV ν n).pop G B N) r t
def oa(η:ℕ->ℕ)(G:SH D.tS)(B:RD S)
  (K:ℕ)(r t:F4)(x:Τ):FS (Ordered B D):=pairSet ((mV η x).pop G B K) r t
def aS(w:Vw)(P:B.Ph D)(I:FS (Lv B D))(r t:F4)
  (g g':Lv B D->ℝ)(φ:Pt->ℝ):ℝ:=(∑p∈pairSet I r t,φ (pK w P p)*(g p.2*g' p.1)*pB p)/(w.R:ℝ)^2
section
variable{I I':FS (Lv B D)}{p:Ordered B D}
lemma PS:p∈pairSet I r t↔p.1∈group I t∧p.2∈group I r:=mm
lemma pD(hrt:r≠t)(hp:p∈pairSet I r t):B.role p.2.1≠B.role p.1.1:=by
 let⟨hj,hl⟩:=PS.1 hp
 rw[(MG.1 hl).2,(MG.1 hj).2];exact hrt
lemma pN(p:Ordered B D):0<=pB p:=by unfold pB;positivity
lemma Sv.Nc(s:Sv P G F Y)(M)(he:0<ε):∀ᶠ i in F,∀l j:Lv B D,B.role l.1≠B.role j.1->(‖PP (Y i) P l j‖<=M∨‖pK (Y i) P (j,l)‖<=M)->dist (PP (Y i) P l j) (pK (Y i) P (j,l))<=ε:=by
 filter_upwards[s.Ae (max (ap P.A M) ⌈2*M⌉₊) ε he,s.pos] with i hi hr;intro l j h hu;rw[pPE _ _ h] at hu⊢
 rw[de];apply(nR _).t;apply hi.pair l.1 j.1 h;rcases hu with hu|hu
 ·right
  exact(l1LeNorm _).t ((mulL hu (by norm_num)).t
   ((lC _).t (by simp)))
 left;exact bm (NM _ (Lx _ _)) (Sk hr hu)
lemma Pm{R:ℕ}(hI:(#I:ℝ)<=C*R)(hrt:r≠t):∑p∈pairSet I r t,pB p<=(C^2/a)*(R:ℝ)^2:=by
 apply(sum_le_card_nsmul _ _ _ (fun _ hp=>(one_div_le_one_div_of_le (S.pH 0).pos (vP (pD hrt hp))))).t
 rw[nE]
 have hc:(#(pairSet I r t):ℝ)<=(C*R)^2:=(Cl.2 (show #(pairSet I r t)<=I.card^2 from by
  rw[pairSet,Cr,sq]
  exact Nat.mul_le_mul (card_filter_le _ _) (card_filter_le _ _))).t (by
   rw[Nat.cast_pow]
   exact Pw (CN _) hI _)
 exact(mulR hc (one_div_nonneg.2 (S.pH 0).pos.le)).tq
  (by ring)
lemma pE{R:ℕ}(hR:0<R)(hI:(#I:ℝ)<=C*R)(hrt:r≠t)
  {f u:Ordered B D->ℝ}(he:0<=ε)
  (hu:∀p∈pairSet I r t,|f p-u p|<=ε*pB p):|(∑p∈pairSet I r t,f p)/(R:ℝ)^2-(∑p∈pairSet I r t,u p)/(R:ℝ)^2|<=C^2/a*ε:=by
 rw[←SD,av,Ao (sN (R:ℝ)),Di (by positivity:0<(R:ℝ)^2),←Sd];apply((AB _ _).t (su hu)).t;rw[←Mu]
 exact(mulL (Pm hI hrt) he).tq (by ring)
lemma pSF(w)(P)(I:FS (Lv B D))(r t)
  (g g':Lv B D->ℝ)(φ:Pt->ℝ):Pu w P I r t g g' φ 1=(∑p∈pairSet I r t,φ (PP w P p.2 p.1)*(g p.2*g' p.1)*pB p)/(w.R:ℝ)^2:=by
 rw[pSO,pairSet,sum_product];congr 1;refine Sc rfl fun j _=>Sc rfl fun l _=>?_;dsimp only[pB];ring
lemma Sv.nP(s:Sv P G F Y)(Z:B.RT)(hv:P.Gen v)
  (hg:g∈attributes P v)(hg':g'∈attributes P v)(hr:r≠t)
  (hφ:CT φ)(hs:Of φ M)(hK:ap P.A M<=K):Lf (fun i=>aS (Y i) P ((Y i).pop G B K) r t g g' φ)
   F (𝓝 (rt P r g*rt P t g'*∫z,φ z)):=by
 let⟨C,hC,_,hb,hc⟩:=s.po Z K hv hg hg';have hc':=zl.t hC
 refine Ci (by
  exact s.prG Z hv (fun _=>Subset.refl _) hg hg' hr (by positivity) (fun z hz=>(TV.fiB M z hz).te ((LA M).t
    (AR zl))) hφ
   (fun z hz=>hs _ (lN hz))
   (fun _ hψ hψ'=>s.ppL Z hv r hg hψ ((TV.fiB M).off hψ') hK)
   (s.ppL Z hv t hg' hφ hs hK)) (C^2/a*C^2) fun ε he=>?_
 filter_upwards[(show ∀ᶠ i in F,∀l j:Lv B D,B.role l.1≠B.role j.1->|φ (pK (Y i) P (j,l))-φ (PP (Y i) P l j)|<=ε from by
  let⟨u,hu,hu'⟩:=Metric.uniformContinuous_iff.1
   (hs.Cm.uniformContinuous_of_continuous hφ) ε he
  filter_upwards[s.Nc M (Hp hu)] with i hi;intro l j h;by_cases hh:‖PP (Y i) P l j‖<=M∨‖pK (Y i) P (j,l)‖<=M
  ·rw[←Dq,dist_comm]
   grind
  push Not at hh;rw[hs _ hh.2.le,hs _ hh.1.le,bf,aZ];exact he.le),s.pos,hc] with i hi hR hI
 rw[aS,pSF,mA (C^2/a)];apply pE hR hI.1 hr (by positivity);intro p hp;rw[←sM,←sM,Am,Am,Am,Ao (pN p)]
 apply mulR _ (pN p);rw[Mc (C^2),sq]
 exact MM (hi _ _ (pD hr hp))
  (MM (hb _).1 (hb _).2 (An _) hc') (by positivity) he.le
end
lemma lSB(P:B.Ph D)(G)(ν:ℕ->ℕ)
  (N:ℕ)(r t:F4)(n:ℕ):lg P (PL P) (rG ν G B N r t) (fun _=>pB) n=aS (bV ν n) P ((bV ν n).pop G B N) r t 1 1 ct:=by
 simp only[lg,rG,aS,Pi.one_apply,mo];rfl
lemma OU(P:B.Ph D)(G)(η:ℕ->ℕ)
  (K:ℕ)(r t:F4)(x:Τ):Lu P (PL P) (oa η G B K r t) (fun _=>pB) x=aS (mV η x) P ((mV η x).pop G B K) r t 1 1 kernel:=by
 simp only[Lu,oa,aS,Pi.one_apply,mo];rfl
lemma paM(s:Sv P G U (bV ν))(u:Sv P G (Ty J) (mV η))
  (Z:B.RT)(hv:P.Gen v)(hN:ap P.A 4<=N)(hK:ap P.A 1<=K)
  (hi:∀ᶠ x in Ty J,(mV η x).pop G B K⊆
   (bV ν x.2.1).pop G B N)(hr:r≠t):Ma P J (PL P) (rG ν G B N r t) (oa η G B K r t)
   pB (rt P r 1*rt P t 1):=by
 have ho:(1:Lv B D->R)∈attributes P v:=(by simp)
 refine⟨.fa fun _ p _=>pN p,?_,hi.m (fun _ h=>(fun _ hp=>PS.2
    ⟨gU h _ (PS.1 hp).1,gU h _ (PS.1 hp).2⟩)),?_,?_⟩
 ·let⟨C,hC,_,_,hb⟩:=s.po Z N hv ho ho
  have hc:0<C:=(by grind);refine⟨C^2/a,Dv (by positivity) (S.pH 0).pos,?_⟩;filter_upwards[hb] with n hn
  exact Pm hn.1 hr
 ·simp_rw [funext (lSB P G ν N r t)]
  exact s.nP Z hv ho ho hr nC OC hN
 simp_rw [funext (OU P G η K r t)];exact u.nP Z hv ho ho hr CK oK hK
def CO(D:S.Data)(v:B.DO d)(g:Lv B D->R)(j:Fin d):=g*Fi.col (vec D v) j
lemma OA(hg:g∈attributes P v)(j):CO D v g j∈attributes P v:=(attributes P v).mul_mem hg (oo _ _ j)
lemma Dt(hp:P.Ge)(hv:P.Gen v)
  (hg:g∈attributes P v)(r)(x):rt P r (g*Fi.dot (vec D v) x)=∑j,x j*rt P r (CO D v g j):=by
 simp only[Fi.dot,Mu,mul_smul_comm];change rt P r (∑j,x j•CO D v g j)=_
 rw[TU hp hv r univ (fun j=>x j•CO D v g j)
  (fun j _=>(attributes P v).smul_mem (OA hg j) _)]
 exact Sc rfl fun j _=>rtS hp hv r (OA hg j) (x j)
lemma aSL(w)(P)(I:FS (Lv B D))
  (r t)(g g':Lv B D->R)(φ:Pt->R)
  (v)(x:Fin d->R):aS w P I r t (g*Fi.dot (vec D v) x) g' φ=∑j,x j*aS w P I r t (CO D v g j) g' φ:=by
 simp[aS,←Md,←sum_div,Mu];congr 1;conv_rhs=>rw[sum_comm]
 refine Sc rfl fun p _=>?_
 simp[Pi.mul_apply,Fi.dA,Mu,SM,CO,Fi.col];grind
lemma aSR(w)(P)(I:FS (Lv B D))
  (r t)(g g':Lv B D->R)(φ:Pt->R)
  (v)(x:Fin d->R):aS w P I r t g (g'*Fi.dot (vec D v) x) φ=∑j,x j*aS w P I r t g (CO D v g' j) φ:=by
 simp[aS,←Md,←sum_div,Mu];congr 1;conv_rhs=>rw[sum_comm]
 refine Sc rfl fun p _=>?_
 simp[Pi.mul_apply,Fi.dA,Mu,SM,CO,Fi.col];grind
section
variable(hp:P.Ge)(hv:P.Gen v)(hg:g∈attributes P v)
include hp hv hg
lemma rDB
  (r)(hc:0<=C)(hθ:∀x j,|θ x j|<=C):∃B₀:R,0<B₀∧∀x,|rt P r (g*Fi.dot (vec D v) (θ x))|<=B₀:=by
 let f(j:Fin d):=C*|rt P r (CO D v g j)|;have he:0<=∑j,f j:=(by positivity)
 refine⟨(∑j,f j)+1,by positivity,fun x=>?_⟩;rw[Dt hp hv hg];apply Ln _ (AR zl);apply(AB _ _).t
 refine su fun j _=>?_;rw[Am];bound
lemma pMB
  (hg':g'∈attributes P v)(r t)(hc:0<=C)(hθ:∀x j,|θ x j|<=C):∃B₀:ℝ,0<B₀∧∀x,|pM P v θ r t g g' x|<=B₀:=by
 let⟨R,hR,hr⟩:=rDB hp hv hg r hc hθ;let⟨T,hT,ht⟩:=rDB hp hv hg' t hc hθ;refine⟨R*T,MP hR hT,fun x=>?_⟩
 rw[pM,Am];exact MM (hr x) (ht x) (An _) hR.le
end
def PaC(P:B.Ph D)(G:SH D.tS)(η:ℕ->ℕ)(K J:ℕ)
  (v:B.DO d)(θ:Τ->Fin d->R)
  (H H':ℕ->Lv B D->Lv B D->R):Prop:=∀ε:R,0<ε->∀ᶠ x in Ty J,∀l∈(mV η x).pop G B K,∀j∈(mV η x).pop G B K,B.role l.1≠B.role j.1->mI P x (P.assign l.1 j.1)≠0->|H x.2.1 l j-Fi.dot (vec D v) (θ x) l|<=ε∧|H' x.2.1 l j-Fi.dot (vec D v) (θ x) j|<=ε
lemma pVS(_hc:0<=C)(hθ:∀x j,|θ x j|<=C)
  (u:Fin d->Τ->R)(hu:∀j,Lf (u j) (Ty J) (𝓝 0)):Lf (fun x=>∑j,θ x j*u j x) (Ty J) (𝓝 0):=by
 have hh (j:Fin d):Lf (fun x=>θ x j*u j x) (Ty J) (𝓝 0):=by
  have hm:=(hu j).abs.cm C;rw[aZ,mul_zero] at hm
  apply(tendsto_zero_iff_abs_tendsto_zero _).2;refine Sq (fun _=>An _) (fun x=>?_) hm;dsimp only[ca];rw[Am]
  bound
 simpa using tF univ (fun j _=>hh j)
lemma aSE(hp:P.Ge)(hv:P.Gen v)
  (hg:g∈attributes P v)(hg':g'∈attributes P v)
  (w)(I)(r t)
  (θ)(x):aS w P I r t (g*Fi.dot (vec D v) (θ x))
   (g'*Fi.dot (vec D v) (θ x)) kernel-pM P v θ r t g g' x*(∫z,kernel z)=∑i,θ x i*∑j,θ x j*(aS w P I r t (CO D v g i) (CO D v g' j) kernel-rt P r (CO D v g i)*rt P t (CO D v g' j)*(∫z,kernel z)):=by
 rw[pM,Dt hp hv hg,Dt hp hv hg',aSL,SM,SM,←Sd];refine Sc rfl fun i _=>?_;rw[aSR];simp[Mu,SM,←Sd];grind
lemma DB(hv:P.Gen v)(hc:0<=C)(hθ:∀x j,|θ x j|<=C):∃B₀:R,0<B₀∧∀x l,|Fi.dot (vec D v) (θ x) l|<=B₀:=by
 let⟨T,hT,ht⟩:=hv.bD;refine⟨d*(T*C)+1,by positivity,fun x l=>?_⟩;rw[Fi.dA];apply Ln _ (AR zl)
 apply(AB _ _).t;apply Ln (sum_le_card_nsmul _ _ (T*C) ?_) (by simp);intro j _;rw[Am];bound
lemma pVF(g g':Lv B D->R)(H H')
  (n:ℕ)(p:Ordered B D):VL g g' H H' n p=g p.2*g' p.1*H n p.2 p.1*H' n p.2 p.1*pB p:=by simp[VL,pB,DQ,om]
section
variable(u:Sv P G (Ty J) (mV η))(Z:B.RT)(hv:P.Gen v)(hK:ap P.A 1<=K)(hg:g∈attributes P v)(hg':g'∈attributes P v)(hr:r≠t)(hc:0<C)(hθ:∀x j,|θ x j|<=C)(hH:∃T:ℝ,0<T∧∀ᶠ n in U,∀l j,|H n l j|<=T∧|H' n l j|<=T)(hclose:PaC P G η K J v θ H H')
include u Z hv hK hg hg' hr hc hθ hH hclose
lemma rx:Ax P J (PL P) (rG ν G B N r t) (oa η G B K r t)
   pB (VL g g' H H') (pM P v θ r t g g'):=by
 refine⟨?_,(by
  let⟨T,hT,hb⟩:=hH;let⟨V,hV,hv'⟩:=DB hv hc.le hθ;let⟨M,hM,hm⟩:=oK.bound CK
  let⟨R,hR,_,hg0,hr'⟩:=u.po Z K hv hg hg';have hR':=zl.t hR
  refine Ci ((show Lf (fun x=>aS (mV η x) P ((mV η x).pop G B K) r t (g*Fi.dot (vec D v) (θ x)) (g'*Fi.dot (vec D v) (θ x)) kernel-pM P v θ r t g g' x*(∫z,kernel z)) (Ty J) (𝓝 0) from by
   simp_rw [aSE u.geo hv hg hg'];apply pVS hc.le hθ;intro i;apply pVS hc.le hθ;intro j
   have ht:=u.nP Z hv (OA hg i) (OA hg' j)
    hr CK oK hK
   simpa[bf] using ht.sc
    (rt P r (CO D v g i)*rt P t (CO D v g' j)*(∫z,kernel z))))
   (R^2/a*(M*R^2*(T+V))) fun ε he=>?_
  filter_upwards[u.pos,hr',(tG J).ev hb,hclose ε he] with x hx hx' hb' hh;rw[uu,Lu,aS,mA (R^2/a)]
  apply pE hx hx'.1 hr (by positivity);intro p hp;let⟨hj,hl⟩:=PS.1 hp;rw[pVF,Pi.mul_apply,Pi.mul_apply]
  exact pTB hR' he.le (pN p) (hm _) (hg0 p.2).1 (hg0 p.1).2
   (hb' p.2 p.1).2 (hv' x p.2)
   (hh p.2 (MG.1 hl).1 p.1 (MG.1 hj).1 (pD hr hp)))⟩
 let⟨T,hT,hb⟩:=hH;let⟨R,hR,hg0⟩:=ai u.geo hv hg;let⟨S,hS,hg1⟩:=ai u.geo hv hg'
 let⟨M,hM,hm⟩:=pMB u.geo hv hg hg' r t hc.le hθ;refine⟨max M (R*S*T*T),(by order),(by grind),?_⟩
 filter_upwards[hb] with n hn;intro p _;rw[pVF,Am,Ao (pN _)];apply mulR _ (pN _);apply Ln _ (lX _ _)
 rw[Am,Am,Am]
 exact MM (MM (MM (hg0 _) (hg1 _) (An _) hR.le)
  (hn _ _).1 (An _) (by positivity)) (hn _ _).2 (An _) (by positivity)
end
namespace Ct
variable(A:Ct P G){k:ℕ}{Q:ℕ->Lv B D->RP}
def fsS(ν:ℕ->ℕ)(Q:ℕ->Lv B D->RP)
  (n:ℕ)(l j:Lv B D):R:=sG A.ρ (Q n l) (PP (bV ν n) P l j)
def NI(ν:ℕ->ℕ)(Q:ℕ->Lv B D->RP)
  (n:ℕ)(l j:Lv B D):R:=sG A.ρ (Q n j) (PP (bV ν n) P l j)
lemma GB(hq:∀ᶠ n in U,A.SV (bV ν n) v ε n k (Q n)):∃T:R,0<T∧∀ᶠ n in U,∀l j,|A.fsS ν Q n l j|<=T∧|A.NI ν Q n l j|<=T:=by
 let⟨T,hT,ht⟩:=gB A.ρ;exact⟨T,hT,hq.m fun _ hn l j=>⟨ht _ (hn.bD l) _,ht _ (hn.bD j) _⟩⟩
lemma SG{ρ c}(z:Pt)(a b d:R)(q q':RP)
  (hc:z∈Mm.disk ρ->c=1):c*(a*b*sG ρ q z*sG ρ q' z/d)=a*b*Mm.weight ρ z*q.eval z.1*q'.eval z.1/d:=by
 by_cases hz:z∈Mm.disk ρ
 ·rw[hc hz,om,sG,sG]
  calc
   _=a*b*Real.sqrt (Mm.weight ρ z)^2*q.eval z.1*q'.eval z.1/d:=by ring
   _=_:=by rw[qs (Mm.weight_nonneg _ _)]
 rw[sO _ hz,Wo hz];ring
lemma lPE(s:Sv P G U (bV ν))(hr:r≠t)
  (g g')(Q):∀ᶠ n in U,lg P (PL P) (rG ν G B A.K r t)
    (VL g g' (A.fsS ν Q) (A.NI ν Q)) n=Pu (bV ν n) P ((bV ν n).pop G B A.K) r t g g'
    (Mm.weight A.ρ) (Q n):=by
 filter_upwards[(show ∀ᶠ n in U,∀l j:Lv B D,B.role l.1≠B.role j.1-> PP (bV ν n) P l j∈Mm.disk A.ρ-> front P n (P.assign l.1 j.1)=1 from by
  filter_upwards[s.Nc 2 zo] with n hn;intro l j h hu;let z:=PP (bV ν n) P l j
  have hz:‖z‖<=2:=by
   have hu':len2 z<A.ρ^2:=by change 0<A.ρ^2-z.1^2-z.2^2 at hu;unfold len2;linarith
   exact LQ ((nq z).t (hu'.le.trans (A.upper.t (by norm_num))))
    (by norm_num)
  let y:=pK (bV ν n) P (j,l);have he:dist y z<=1:=by rw[dist_comm];tauto
  have hh:‖y‖<=3:=by rw[de] at he;linarith only[nN y z,hz,he]
  exact cO hh)] with n hn
 rw[lg,rG,pairSet,sum_product,Pu];refine cA (fun z:R=>z/(n:R)^2) ?_
 refine Sc rfl fun j hj=>Sc rfl fun l hl=>?_
 exact SG (ρ:=A.ρ) (c:=front P n (P.assign l.1 j.1))
  (PP (bV ν n) P l j) (g l) (g' j)
  |SP B D l-SP B D j| (Q n l) (Q n j) (hn _ _ (by rw[(MG.1 hl).2,(MG.1 hj).2];exact hr))
end Ct
lemma en{α}(I:FS α)(f:α->Τ->R)
  (h:∀i∈I,Lf (mean P J (f i)) nested (𝓝 0)):Lf (mean P J (fun x=>∑i∈I,f i x)) nested (𝓝 0):=by
 induction I using iO with
 |empty=>
  refine Tc.congr fun n=>?_;simp;exact(mnZ P J n).s
 |@insert i I hi ih=>
  have ht:=(h i (ei _ _)).add (ih fun j hj=>h j (mem_insert_of_mem hj));rw[add_zero] at ht
  refine ht.congr fun n=>?_
  simpa[sum_insert hi,om] using
   (mnL P J (f i) (fun x=>∑j∈I,f j x) 1 1 n).s
variable{A:Ct P G}{Q:ℕ->Lv B D->RP}{k:ℕ}
lemma sRS{x:Τ}{p}(h:0<x.1)
  (hp:p∈box x.2.2 (K*x.1)):dist (P.sR 0 x.2.1 p) (P.sR 0 x.2.1 x.2.2)<=((x.1:R)/x.2.1)*(‖P.A.toContinuousLinearMap‖*K):=by
 rw[de]
 have he:P.sR 0 x.2.1 p-P.sR 0 x.2.1 x.2.2=((x.1:R)/x.2.1)•P.sR x.2.2 x.1 p:=by
  rw[Ph.sR,Ph.sR,Ph.sR,←Ss,←mS,←iS,uu,sS,dm,mZ (by positivity:(x.1:R)≠0),one_div]
 rw[he,nr,na,Ao (by positivity:0<=(x.1:R)/x.2.1)];exact mulL (rK h hp) (by positivity)
lemma yP(P:B.Ph D)(J K)(he:0<ε):∀ᶠ x in Ty J,∀p∈box x.2.2 (K*x.1),dist (P.sR 0 x.2.1 p) (P.sR 0 x.2.1 x.2.2)<=ε:=by
 have hh:=(yS J).mc (‖P.A.toContinuousLinearMap‖*K);rw[zero_mul] at hh
 filter_upwards[hh.ev (gx he),(tY J).ev (eg 0)] with x hx ht;exact fun _ hp=>(sRS ht hp).t (lF hx)
lemma FF.prCl(hfit:FF A v ν Q θ J K)
  (s:Sv P G U (bV ν))
  (hq:∀ᶠ n in U,A.SV (bV ν n) v ε n k (Q n))
  (hK:ap P.A 1<=K):PaC P G η K J v θ (A.fsS ν Q) (A.NI ν Q):=by
 intro e he;let⟨b,hb,hb'⟩:=gC A.ρ (Hp he)
 filter_upwards[hfit _ (Hp he),(tG J).ev hq,(show ∀ᶠ x in Ty J,∀l j:Lv B D,B.role l.1≠B.role j.1->mI P x (P.assign l.1 j.1)≠0->∀p:B.Nd,p.1∈box x.2.2 (K*x.1)->dist (PP (bV ν x.2.1) P l j) ((bV ν x.2.1).pos P p)<=b from by
  let M:=‖P.A.toContinuousLinearMap‖*J+1;let e:=min 1 (b/3);have he':0<e:=by grind
  filter_upwards[yP P J K he',yC J,(tY J).ev (eg 0),(tG J).ev ((eg 0).fm UL),(tG J).ev (s.Nc M he')] with x hx hc ht hn ha
  intro l j hr hm p hp;let y:=pK (bV ν x.2.1) P (j,l);let z:=P.sR 0 x.2.1 x.2.2
  have hy:dist y z<=e:=hx _ (bm (NM _ hK) (mb ht hm))
  have hb:‖y‖<=M:=by
   rw[de] at hy
   exact(sub_le_iff_le_add'.1 ((nN y z).t hy)).t
    (Aa (rK hn hc) (mL _ _))
  have hu:dist (PP (bV ν x.2.1) P l j) y<=e:=ha _ _ hr (.inr hb)
  have hv:dist z ((bV ν x.2.1).pos P p)<=e:=by rw[dist_comm];exact hx _ hp
  exact(dG _ y _).t ((Aa hu ((dG _ z _).t
   (Aa hy hv))).t (by grind)))] with x hx hq' ht
 intro l hl j hj hd hm;let z:=PP (bV ν x.2.1) P l j
 have es (u:Lv B D)(hu:u∈(mV η x).pop G B K):|sG A.ρ (Q x.2.1 u) z-Fi.dot (vec D v) (θ x) u|<=e:=by
  let⟨_,⟨⟨p,r⟩,hp,hp',_⟩⟩:=MA.1 (ME.1 hu)
  have hpos:p.1∈box x.2.2 (K*x.1):=(Mn (w:=mV η x) (B:=B) (J:=K) (p:=p)).1 hp';have hrow:B.ra p r=u.1:=hp
  have hu':B.lV D (B.ra p r):=by grind
  have hf:=hx p hpos r hu'
  rw[show(⟨B.ra p r,hu'⟩:Lv B D)=u from Subtype.ext hrow] at hf
  exact(aL _ _ _).t ((Aa (hb' _ (hq'.bD u) z _ (by grind)) hf).tq (add_halves e))
 exact⟨es l hl,es j hj⟩
end
open Ay RD
section
variable{L a δ:ℝ}{S:PH L a δ}{B:RD S}{D:S.Data}{G:SH D.tS}{P:B.Ph D}{d:ℕ}{v:B.DO d}{w:Vw}{J K:ℕ}{ι:Type*}{F:Filter ι}{Y:ι->Vw}{N:ℕ}{ν η:ℕ->ℕ}{Q:ℕ->Lv B D->RP}{θ:Τ->Fin d->ℝ}{C ε:ℝ}{k:ℕ}{g:Lv B D->ℝ}
def fA(w:Vw)(P:B.Ph D)(K:ℕ)(g:Lv B D->ℝ)
  (ψ:Pt->ℝ):=(∑i∈fS w B D K,ψ (fR w P i)*(FB P i*g (fL i)))/(w.R:ℝ)^2
lemma fAE(w)(P)(K)(g:Lv B D->ℝ)
  (ψ:Pt->ℝ):fA w P K g ψ=∑r:F4,aM w.q w.R K (fun p=>oV P r g p*ψ (P.sR w.q w.R p)):=by
 rw[fA,sFS,sum_comm,sum_div];refine Sc rfl fun r _=>?_;unfold aM;congr 1
 let f (p:B.Nd):=oV P r g p.1*ψ (w.pos P p)
 calc
  _=∑p∈w.nodes B K,f p:=by
   refine Sc rfl fun p _=>?_;unfold f;rw[oV,ND];split
   ·exact Mc _ _
   rw[zero_mul]
  _=_:=by rw[Ns];refine Sc rfl fun p _=>?_;unfold f oV cells;dsimp only;bound
lemma Sv.fG(s:Sv P G F Y)(hv:P.Gen v)
  (hg:g∈attributes P v){M}{ψ}
  (hψ:CT ψ)(hs:Of ψ M)(hk:ap P.A M<=K):Lf (fun i=>fA (Y i) P K g ψ) F (𝓝 (tI P g*∫z,ψ z)):=by
 simp_rw [fAE];rw[tI,SM];let⟨f,hf,he⟩:=hg;refine tF _ fun r _=>?_;simp_rw [oq s.geo he,rq s.geo he]
 exact s.lvL hv r (hf r) hψ hs hk
lemma BP(hp:P.Ge)(i):0<FB P i:=hp.sP _
lemma fBB(hp:P.Ge)(K):∃C:ℝ,0<C∧∀w:Vw,0<w.R->
   (∑i∈fS w B D K,FB P i)<=C*(w.R:ℝ)^2:=by
 let⟨M,hM,hu⟩:=hp.upper;have hh:0<Cp K:=by unfold Cp;positivity
 refine⟨Cp K*(4*M),by positivity,fun w hr=>?_⟩
 have hc:(#(fS w B D K):ℝ)<=Cp K*(w.R:ℝ)^2*4:=by
  have he:#(fS w B D K)<=#(w.nodes B K×ˢ (univ:FS (F4))):=cI Subtype.val (fun _ hi=>mem_subtype.1 hi)
    (by simp)
  rw[Cr,card_univ,cf] at he;exact(Cl.2 he).t (by push_cast;gcongr;exact nCL w B K hr)
 apply(sum_le_card_nsmul _ _ M (fun i _=>hu _ i.2)).t;rw[nE];nlinarith
lemma mmL{i}{n}:i∈rF B D N n↔Fc i∈box 0 (N*n):=MF (w:=bV id n) (K:=N) (i:=i)
lemma mLF{i}{x}:i∈LG B D K x↔Fc i∈box x.2.2 (K*x.1):=MF (w:=mV id x) (K:=K) (i:=i)
lemma FM(s:Sv P G U (bV ν))(u:Sv P G (Ty J) (mV η))
  (hv:P.Gen v)(hN:ap P.A 4<=N)(hK:ap P.A 1<=K)(hJ:J+1<=N):Ma P J Fc (rF B D N) (LG B D K) (FB P)
   (tI P 1):=by
 have ho:(1:Lv B D->R)∈attributes P v:=(by simp)
 refine⟨.fa fun _ i _=>(BP s.geo i).le,?_,(by
   have he:=(yS J).cm (K:R);rw[mul_zero] at he
   filter_upwards[yC J,he.ev (gx zo),(tG J).ev ((eg 0).fm UL)]
    with x hx hh hn
   have hk:=by rw[←Md] at hh;exact_mod_cast((div_lt_one (by bound)).1 hh).le
   have hm:K*x.1+J*x.2.1<=N*x.2.1:=by nlinarith
   intro i hi;exact mmL.2 (bm hm (ma (mLF.1 hi) hx))),?_,?_⟩
 ·let⟨M,hM,hu⟩:=fBB s.geo N
  exact⟨M,hM,s.pos.m fun n hn=>hu (bV ν n) hn⟩
 ·have hh:=s.fG hv ho nC OC hN
  simp only[fA,Pi.one_apply,mo] at hh;exact hh
 have hh:=u.fG hv ho CK oK hK;simp only[fA,Pi.one_apply,mo] at hh;exact hh
section
variable{T:Type*}[fT T]
lemma fAL(w)(P)(K)
  (f:T->Lv B D->R)(c:T->R):fA w P K (∑j,c j•f j) kernel=∑j,c j*fA w P K (f j) kernel:=by
 simp[fA,sY,Pi.smul_apply,sQ,←Md,←sum_div,Mu];congr 1;conv_rhs=>rw[sum_comm]
 grind
variable(u:Sv P G (Ty J) (mV η))(hv:P.Gen v)(hK:ap P.A 1<=K)
include u hv hK
lemma Sv.flF
  {f:T->Lv B D->R}(hf:∀j,f j∈attributes P v)
  {c:Τ->T->R}(hc:0<=C)(hu:∀x j,|c x j|<=C):
  let a:=fun x=>∑ j,c x j•f j
  ∃M:R,0<M∧(∀x,|tI P (a x)|<=M)∧
   Lf (fun x=>fA (mV η x) P K (a x) kernel-
    tI P (a x)*∫ z,kernel z) (Ty J) (𝓝 0):=by
 let a:=fun x=>∑ j,c x j•f j;let y:=fun j=>tI P (f j)
 have he(x:Τ):tI P (a x)=∑ j,c x j*y j:=by
  unfold a;have H:=faithful u.geo hv;rw[H.sum _ _ (by bound)]
  exact Sc rfl fun j _=>H.smul _ _ (hf j)
 have hn:0<=∑ j,C*|y j|:=(by positivity);refine⟨(∑ j,C*|y j|)+1,by positivity,fun x=>?_,?_⟩
 ·rw[he]
  apply Ln _ (AR zl);apply(AB _ _).t;refine su fun j _=>?_;rw [Am];bound
 let e (j:T)(x:Τ):=
  fA (mV η x) P K (f j) kernel-y j*∫ z,kernel z
 have ht (j:T):Lf (e j) (Ty J) (𝓝 0):=by
  simpa only [e,y,bf] using
   (u.fG hv (hf j) CK oK hK).sc
    (tI P (f j)*∫ z,kernel z)
 have hl:=tF (univ:FS T) fun j _=>
  fMZ (c:=fun x=>c x j) (ht j) hc (fun x=>hu x j)
 rw [sum_const_zero] at hl;refine hl.congr fun x=>?_;rw [he];simp only [e,fAL,Ml,Sd,SM,mA]
end
lemma lFE(hp:P.Ge)(η:ℕ->ℕ)
  (f:ℕ->LF B D->R)(b:Τ->Lv B D->R)
  (hc:0<=C)(h:∀e:R,0<e->∀ᶠ x in Ty J,∀i∈LG B D K x,mI P x (Fc i)≠0->|f x.2.1 i-b x (fL i)|<=C*e):Lf (fun x=>Lu P Fc (LG B D K) (fun n i=>FB P i*f n i) x-fA (mV η x) P K (b x) kernel) (Ty J) (𝓝 0):=by
 let⟨M,_,hm⟩:=fBB hp K;refine toZero (M*C) fun e he=>?_;filter_upwards[h e he,(tY J).ev (eg 0)] with x hx hr
 let V:=LG B D K x;let t (i:LF B D):=mI P x (Fc i)
 change|(∑i∈V,t i*(FB P i*f x.2.1 i))/(x.1:R)^2-(∑i∈V,t i*(FB P i*b x (fL i)))/(x.1:R)^2|<=_
 rw[←SD,av,Ao (sN (x.1:R)),Di (by positivity),←Sd];apply(AB _ _).t;refine Ln (b:=∑i∈V,FB P i*(C*e)) ?_ ?_
 ·refine su fun i hi=>?_
  have hb:=(BP hp i).le;by_cases hz:t i=0
  ·rw[hz,zero_mul,zero_mul,bZ,aZ]
   positivity
  rw[←Ml,←Ml,Am,Am,Ao hb]
  exact(mO (mN hb (An _))
   ((show|mI P x (Fc i)|<=1 from by
    rw[mI,Ao (kN _),kernel,Mm.weight];refine max_le zl ?_
    nlinarith))).t (mulL (hx i hi hz) hb)
 rw[←SM]
 exact(mulR (hm (mV id x) hr)
  (mN hc he.le)).tq (by change M*(x.1:R)^2*(C*e)=_;ring)
lemma FF.close{A:Ct P G}(h:FF A v ν Q θ J K)
  {e}(he:0<e):∀ᶠ x in Ty J,∀i∈LG B D K x,|Fs A.ρ P ν Q x.2.1 i-Fi.dot (vec D v) (θ x) (fL i)|<=e:=by
 filter_upwards[h e he] with x hx;exact fun i hi=>hx i.1.1 (mLF.1 hi) i.1.2 i.2
lemma fAO(hp:P.Ge)(J K N:ℕ)
  {f:ℕ->LF B D->R}{m}
  (hb:∃M:R,0<M∧∀x,|m x|<=M)
  (hf:∃T:R,0<T∧∀ᶠ n in U,∀i,|f n i|<=T)
  (ht:Lf (fun x=>Lu P Fc (LG B D K) (fun n i=>FB P i*f n i) x-m x*∫z,kernel z) (Ty J) (𝓝 0)):Ax P J Fc (rF B D N) (LG B D K) (FB P)
   (fun n i=>FB P i*f n i) m:=by
 let⟨M,hM,hu⟩:=hb;let⟨T,_,hv⟩:=hf;refine⟨⟨max M T,(by order),(by grind),?_⟩,ht⟩;filter_upwards[hv] with n hn
 intro i _;have hh:=(BP hp i).le;rw[Am,Ao hh,Mc (max M T)];exact mulL (by grind) hh
lemma fAS(w:Vw)(P:B.Ph D)(K:ℕ)
  (g:Lv B D->R)(c:R):fA w P K (c•g) kernel=c*fA w P K g kernel:=by
 rw[fA,fA,←Md,Mu];congr 1;refine Sc rfl fun i _=>?_;rw[Pi.smul_apply,sQ];ring
lemma mFC(ρ)(p):CT (MO ρ p):=(Mm.cW _).sqrt.mul (Mm.cV _)
lemma mFO(ρ)(p):Of (MO ρ p) (|ρ|+1):=by apply(TV.fD ρ).off;intro z hz;rw[MO,Wo hz,Real.sqrt_zero,zero_mul]
def ctF(P:B.Ph D)(ρ:R)(p:Mm.Poly)(x:Τ):=MO ρ p (P.sR 0 x.2.1 x.2.2)
lemma mom(P)(ν)(J)
  (ρ)(p){e}(he:0<e):∀ᶠ x in Ty J,∀i:LF B D,mI P x (Fc i)≠0->
   |MO ρ p (fR (bV ν x.2.1) P i)-ctF P ρ p x|<=e:=by
 let⟨β,hβ,hc⟩:=Metric.uniformContinuous_iff.1
  ((mFO ρ p).Cm.uniformContinuous_of_continuous
   (mFC _ _)) e he
 filter_upwards[(yS J).ev (gx hβ),(tY J).ev (eg 0)] with x hx ht;intro i hi;rw[←Dq]
 exact(hc ((glo ht hi).tl hx)).le
namespace Ct
variable(A:Ct P G)
lemma fSB(hq:∀ᶠ n in U,A.SV (bV ν n) v ε n k (Q n)):∃T:R,0<T∧∀ᶠ n in U,∀i:LF B D,|Fs A.ρ P ν Q n i|<=T:=by
 let⟨T,hT,ht⟩:=gB A.ρ;exact⟨T,hT,hq.m fun _ hn i=>ht _ (hn.bD (fL i)) _⟩
variable(u:Sv P G (Ty J) (mV η))(hv:P.Gen v)(hK:ap P.A 1<=K)(hc:0<C)(hθ:∀x j,|θ x j|<=C)(hq:∀ᶠ n in U,A.SV (bV ν n) v ε n k (Q n))(hfit:FF A v ν Q θ J K)
include u hv hK hc hθ hq hfit
lemma enA:Ax P J Fc (rF B D A.K) (LG B D K) (FB P)
   (A.eY ν Q) (fun x=>tI P (Fi.dot (vec D v) (θ x)^2)):=by
 obtain⟨M,hM,hm,hl⟩:=by
  let f:=fun j:Fin d×Fin d=>Fi.col (vec D v) j.1*Fi.col (vec D v) j.2
  let c:=fun x (j:Fin d×Fin d)=>θ x j.1*θ x j.2
  have hf:∀j,f j∈attributes P v:=fun j=>(attributes P v).mul_mem (oo _ _ j.1) (oo _ _ j.2)
  have hb (x:Τ)(j:Fin d×Fin d):|c x j|<=C*C:=by unfold c;rw[Am];bound
  have he (x:Τ):(∑j,c x j•f j)=Fi.dot (vec D v) (θ x)^2:=by
   rw[sq,Fi.dot,Sy,sum_mul_sum]
   simp only[f,c,smul_mul_assoc,mul_smul_comm,mul_smul];exact Sc rfl fun _ _=>Sc rfl fun _ _=>smul_comm ..
  simpa only[he] using u.flF hv hK hf (mN hc.le hc.le) hb
 let⟨T,hT,ht⟩:=A.fSB hq;let f:=fun n i=>Fs A.ρ P ν Q n i^2;let b:=fun x=>Fi.dot (vec D v) (θ x)^2
 refine fAO (f:=f) u.geo J K A.K ⟨M,hM,hm⟩ ⟨T^2,by positivity,?_⟩ ?_
 ·filter_upwards[ht] with n hn
  intro i;rw[show f n i=_ from rfl,abs_pow];bound
 have he:∀e:R,0<e->∀ᶠ x in Ty J,∀i∈LG B D K x,mI P x (Fc i)≠0->|f x.2.1 i-b x (fL i)|<=(2*T+1)*e:=by
  intro e he
  filter_upwards[(tG J).ev ht,hfit.close he,hfit.close zo]
   with x hx hd ho
  intro i hi _;exact FE (hx i) (ho i hi) (hd i hi)
 have ha:=lFE u.geo η f b (by positivity:0<=2*T+1) he;simpa only[b,sub_add_sub_cancel,za] using ha.add hl
lemma mmp(hg:g∈attributes P v)
  (hz:∀j,tI P (g*Fi.col (vec D v) j)=0)(p):Ax P J Fc (rF B D A.K) (LG B D K) (FB P)
   (A.OV ν Q g p) 0:=by
 let⟨M,hM,hm⟩:=ai u.geo hv hg;let⟨T,hT,ht⟩:=A.fSB hq;obtain⟨W,hW,hw⟩:=(mFO A.ρ p).bound (mFC _ _)
 let f (n:ℕ)(i:LF B D):=g (fL i)*MO A.ρ p (fR (bV ν n) P i)*Fs A.ρ P ν Q n i
 let b:=fun x=>ctF P A.ρ p x•(g*Fi.dot (vec D v) (θ x))
 refine fAO (f:=f) (m:=0) u.geo J K A.K
  ⟨1,zo,fun _=>by simp⟩ ⟨M*W*T,by positivity,?_⟩ ?_
 ·filter_upwards[ht] with n hn
  intro i;unfold f;rw[Am,Am];bound
 have he:∀e:R,0<e->∀ᶠ x in Ty J,∀i∈LG B D K x,mI P x (Fc i)≠0->|f x.2.1 i-b x (fL i)|<=M*(T+W)*e:=by
  intro e he;filter_upwards[(tG J).ev ht,hfit.close he,mom P ν J A.ρ p he] with x hx hd ho;intro i hi hu
  exact fPE (hm (fL i)) (hx i) (hw _) (ho i hu) (hd i hi)
 have ha:=lFE u.geo η f b (by positivity:0<=M*(T+W)) he
 have hb:Lf (fun x=>fA (mV η x) P K (b x) kernel) (Ty J) (𝓝 0):=by
  simp only[b,fAS]
  exact fMZ ((by
   let f:=fun j=>g*Fi.col (vec D v) j;have hf:=fun j=>(attributes P v).mul_mem hg (oo _ _ j)
   have he (x:Τ):(∑j,θ x j•f j)=g*Fi.dot (vec D v) (θ x):=by simp only[Fi.dot,Mu,mul_smul_comm,f]
   have h0 (x:Τ):tI P (g*Fi.dot (vec D v) (θ x))=0:=by
    rw[(faithful u.geo hv).expand (oo P v) hg]
    simp only[hz,zero_mul,sum_const_zero]
   obtain⟨_,_,_,ht⟩:=u.flF hv hK hf hc.le hθ;grind)) hW.le (fun _=>hw _)
 simpa only[Pi.zero_apply,zero_mul,bZ,ub,za] using ha.add hb
end Ct
end
variable{ι:Type*}{F:Filter ι}{L a δ:ℝ}{S:PH L a δ}{B:RD S}{D:S.Data}{G:SH D.tS}{P:B.Ph D}{Y:ι->Vw}{d:N}{v:B.DO d}{w:Vw}{J K:N}{ν η:N->N}{Q:N->Lv B D->RP}{ε C:ℝ}{k:N}{θ:Τ->Fin d->ℝ}
namespace Ct
variable(A:Ct P G)
lemma nonzero(s:Sv P G U (bV ν))(u:Sv P G (Ty J) (mV η))
  (Z:B.RT)(hv:P.Gen v)(hs:B.SN D v)(hr:B.RR D v)
  (he:0<ε)(hq:∀ᶠ n in U,A.SV (bV ν n) v ε n k (Q n))
  (hJ:ap P.A 4<=J)(hN:J+1<=A.K)(hK:ap P.A 1<=K)
  (hc:0<C)(hθ:∀x j,|θ x j|<=C)(hfit:FF A v ν Q θ J K):¬A.Vn (bV ν) v Q:=by
 intro hz;have hn:=hJ.t ((Nat.le_succ J).t hN);have hi:=s.includes K hN η
 have ht:Lf (mean P J (fun x=>tI P ((Fi.dot (vec D v) (θ x))^2))) nested (𝓝 0):=by
  obtain⟨f,hf,he⟩:=qdd s.geo hv hs hr;simp_rw [he]
  refine en univ (fun r x=>∑t∈univ.erase r,∑j:Fin d,pM P v θ r t (f r j) (Fi.col (vec D v) j) x) ?_
  intro r _;refine en (univ.erase r) (fun t x=>∑j:Fin d,pM P v θ r t (f r j) (Fi.col (vec D v) j) x) ?_
  intro t ht
  exact en univ (fun j=>pM P v θ r t (f r j) (Fi.col (vec D v) j))
   fun j _=>((paM s u Z hv hn hK hi (Ne.symm (mem_erase.1 ht).1)).of_zero hJ
     (rx u Z hv hK (hf r j) (oo P v j) (Ne.symm (mem_erase.1 ht).1) hc hθ (A.GB hq) (FF.prCl hfit s hq hK))
     ((by
      apply(A.ppP s Z (fun _=>rfl) hv hq hz (hf r j) (oo P v j) (Ne.symm (mem_erase.1 ht).1)
       (Mm.cW _) (fun _ h=>Wo h)).congr'
      exact(A.lPE s (Ne.symm (mem_erase.1 ht).1) (f r j) (Fi.col (vec D v) j) Q).m fun _ hn=>hn.s)))
 have hh:=ht.sub ((FM s u hv hn hK hN).compare hJ
  (A.enA u hv hK hc hθ hq hfit))
 simp only[sub_sub_cancel,bZ] at hh;have hl:=nG.ev (A.enL s Z he hq)
 obtain⟨n,h1,h2⟩:=NX
  (hl.and (hh.ev (gx (Hp he))))
 rw[←A.laE] at h1;exact(not_lt.2 h1) h2
end Ct
end FL.FR.Sw
end
section
open Finset
section
open EuclideanGeometry Filter Topology
open scoped Classical BigOperators
namespace FL.FR
open Ay
namespace RD
variable{L a δ:ℝ}{S:PH L a δ}{D:S.Data}{G:SH D.tS}{B:RD S}
structure AN(B:RD S){D:S.Data}(G:SH D.tS) where
 ri:B.RH G
 rou:B.RT
 p:B.Nd
 el:B.se D p
 Tv:∀i j:F4,i≠j->¬RT.AI D p i j
 level:N->N
 level_ge:∀j,j<=level j
 E:N->Index->Prop
 enough:∀j,∃c:R,0<c∧Hm (fun x=>gate (E j x)) c
 pattern:∀j x,E j x->∃q:B.Nd,q.1=x∧B.se D q∧¬B.bA G (level j) x∧B.similar D q p (dY j)
lemma RH.anchor(h:B.RH G):Nonempty (AN B G):=by
 let⟨p,hp,ht⟩:=RT.trE h;let⟨R⟩:=h.good.Ru
 have hh (j):=((EG j).and (h.support hp (dP j))).exists;choose level hl hu using hh
 choose E c hc hc' he using hu;exact⟨⟨h,R,p,hp,ht,level,hl,E,fun j=>⟨_,hc j,hc' j⟩,he⟩⟩
namespace AN
variable(A:AN B G)
def w(i:F4):Vec:=(MH L a)⁻¹•B.vl D (B.ra A.p i)
def m(i:F4):R:=B.SP (B.ra A.p i)
lemma WD{i j}(h:i≠j):det (A.w i) (A.w j)≠0:=by
 have hp:=A.Tv i j h;have hu:=(mP S).ne';unfold RT.AI at hp
 have he (x y:Vec):det ((MH L a)⁻¹•x) ((MH L a)⁻¹•y)=(MH L a)⁻¹*(MH L a)⁻¹*det x y:=by simp[det];ring
 rw[w,w,he];grind
lemma mNe{i j}(h:i≠j):A.m i≠A.m j:=by
 have he:a<=|A.m i-A.m j|:=B.cross (i:=(A.p,i)) (j:=(A.p,j)) h;intro hi
 rw[hi,bf,aZ] at he;exact(S.pH 0).pos.neG he
structure PR(q:N->Index)(T:N->N):Prop where
 grows:Lf T U aT
 wide:∀j b C:N,∀ᶠ n in U,Wd (A.E j) (q n) (T n/(b+1)) C
def Tes(q:Index)(T n:N):Prop:=n<=T∧∀j≤n,∀b≤n,∀C≤n,Wd (A.E j) q (T/(b+1)) C
lemma transfer{ι}{F}(q:ι->Index)(T:ι->N)
  (ht:Lf T F aT)
  (hw:∀j b C:N,∀ᶠ i in F,Wd (A.E j) (q i) (T i/(b+1)) C)
  (P:Index->N->Prop)
  (hp:∀q T,A.PR q T->∀ᶠ n in U,P (q n) (T n)):∀ᶠ i in F,P (q i) (T i):=by
 have hh (n:N):∀ᶠ i in F,A.Tes (q i) (T i) n:=(ht.ev (EG n)).and
   ((ef (fI n)).2 fun j _=>(ef (fI n)).2 fun b _=>(ef (fI n)).2 fun C _=>hw j b C)
 by_contra he;choose u hu hu' using fun n=>((not_eventually.1 he).and_eventually (hh n)).exists
 have hpre:A.PR (q∘u) (T∘u):=by
  refine⟨tendsto_atTop.2 ?_,?_⟩
  ·intro k
   filter_upwards[(EG k).fm UL] with n hn;exact hn.t (hu' n).1
  ·intro j b C
   filter_upwards[(EG (j+b+C)).fm UL] with n hn;exact(hu' n).2 j (by omega) b (by omega) C (by omega)
 let⟨n,hn⟩:=(hp _ _ hpre).exists;exact hu n hn
section
variable(P:Index->N->Prop)(hp:∀q T,A.PR q T->∀ᶠ n in U,P (q n) (T n))
include P hp
lemma global:∀ᶠ T in aT,P (0,0) T:=by
 apply A.transfer (fun _=>(0,0)) id tendsto_id _ P hp;intro j b C
 let⟨_,hc,hm⟩:=A.enough j
 exact(Nat.tendsto_div_const_atTop (by simp)).ev
  (RM.wide hm.1 hc C)
lemma Ot(K):∀ᶠ t in Ty K,P t.2.2 t.1:=by
 apply A.transfer (fun t:Τ=>t.2.2) (fun t=>t.1) (tY K) _ P hp
 intro j b C;let⟨_,hc,hm⟩:=A.enough j;apply Et.2;intro ε hε
 exact(Nat.tendsto_div_const_atTop (by simp)).ev ((Et.1 (Hm.wide hm hc C K)) ε hε)
end
section
variable{A}{q:N->Index}{T:N->N}{r:N->ℝ}
lemma PR.lG(h:A.PR q T)(hr:∀ᶠ n in U,(T n:R)<=r n):Lf r U aT:=TA U hr (NL.cp h.grows)
lemma PR.gR(h:A.PR q T){T'}
  (ht:∀ᶠ n in U,T n<=T' n):A.PR q T':=by
 refine⟨TA U ht h.grows,?_⟩;intro j b C;filter_upwards[h.wide j b C,ht] with n hn hn'
 exact fun k hk=>hn k ((Nat.div_le_div_right hn').t hk)
end
def target(q:Index)(t:R)(y:Vec):Index:=q+Oc (t•y)
lemma target_mem(q){t:R}(ht:0<t)(y:Vec)(b:N):target q t y∈box q (⌈((b:R)+1)*l1 y+2⌉₊*⌈t/(b+1)⌉₊):=by
 let k:=⌈t/(b+1)⌉₊;let C:=((b:R)+1)*l1 y+2;have hb:(0:R)<(b:R)+1:=by positivity
 have hk:t<=k*((b:R)+1):=(Di hb).1 (lC _)
 have hk':(1:R)<=k:=by
  have hpos:(0:R)<k:=(Dv ht hb).te (lC _);have hp:0<k:=by positivity
  exact_mod_cast hp
 apply bo;rw[target,af,cM];have hh:=l1Add (iR (Oc (t•y))-t•y) (t•y);rw[ub,l1Scl,ao ht] at hh
 apply Ln _ (mulR (lC C) (CN k));unfold C;linarith only[hh,lCG (t•y),hk',mulR hk (l1Nn y)]
lemma taC{q}{t}(ht:0<t)(y:Vec)(b:N)
  {p}(hp:p.1∈box (target q t y) (2*⌈t/(b+1)⌉₊)):l1 (B.SL q t p-y)<=4/((b:R)+1)+8/t:=by
 let k:=⌈t/(b+1)⌉₊
 have he:B.SL q t p-y=t⁻¹•(B.CP p-iR q-t•y):=by rw[Ss,iV ht.ne',SL]
 have h1:=ib hp;rw[target,iRA,cM,Nat.cast_ofNat] at h1
 have h2:l1 (B.CP p-iR q-t•y)<=4*k+4:=by
  rw[sub_sub];apply(l1Triangle _ (iR p) _).t
  apply(Aa (B.eE p)
   (l1Triangle _ (iR q+iR (Oc (t•y))) _)).t
  rw[add_sub_add_left_eq_sub];apply(Aa LR (Aa h1 (lCG _))).t;grind
 rw[he,l1Scl,ao (inv_pos.2 ht),inv_mul_le_iff₀ ht];apply h2.t;have hk:(k:R)<t/((b:R)+1)+1:=(by bound);grind
variable{A}{q:N->Index}{T:N->N}{r:N->ℝ}
lemma PR.Dr(h:A.PR q T)(hr:∀ᶠ n in U,(T n:R)<=r n)
  (j:N)(y:Vec){ε}(hε:0<ε):∀ᶠ n in U,∃p:B.Nd,A.E j p∧l1 (B.SL (q n) (r n) p-y)<=ε:=by
 have⟨b,hb⟩:=exists_nat_one_div_lt (show 0<ε/8 by positivity);have hlarge:=h.lG hr
 let C:=⌈((b:R)+1)*l1 y+2⌉₊
 filter_upwards[h.wide j b C,hr,hlarge.ev (eg 0),(TO.1 (hlarge.const_div_atTop 8)).2 _ (Hp hε)] with n hn hn' hrn hsmall
 let k:=⌈r n/(b+1)⌉₊
 have hk:T n/(b+1)<=k:=by
  have hh:(T n:R)<=k*((b:R)+1):=hn'.t ((Di (by positivity)).1 (lC _))
  apply(Nat.div_le_iff_le_mul (SU b)).2;have h':=by exact_mod_cast hh
  grind
 have⟨x,hx,hE⟩:=hn k hk _ (target_mem (q n) hrn y b);have⟨p,hp,_⟩:=A.pattern j x hE;rw[←hp] at hx hE
 refine⟨p,hE,(taC hrn y b hx).t ?_⟩;grind
structure DW(A:AN B G)(q:N->Index)(r:N->R)(y:Vec) where
 node:N->B.Nd
 depth:N->N
 growing:Lf depth U aT
 positive:∀ᶠ n in U,0<r n
 Ht:∀ᶠ n in U,A.E (depth n) (node n)
 ready:∀ᶠ n in U,((depth n:R)+1)*((G.start (A.level (depth n)):R)+1)<=r n
 tgt:Lf (fun n=>B.SL (q n) (r n) (node n)) U (𝓝 y)
lemma PR.sample(h:A.PR q T)(hr:∀ᶠ n in U,(T n:R)<=r n)(y):Nonempty (DW A q r y):=by
 let e:=fun j n (p:B.Nd)=>A.E j p∧l1 (B.SL (q n) (r n) p-y)<=dY j
 let test:=fun(j n:N)=>((j:R)+1)*((G.start (A.level j):R)+1)<=r n∧∃p,e j n p
 have hh (j):∀ᶠ n in U,test j n:=((h.lG hr).ev (EG _)).and (h.Dr hr j y (dP j));let⟨ν,hν,hv⟩:=sw test hh
 let p:=fun n=>Classical.epsilon (e (ν n) n)
 have he:∀ᶠ n in U,e (ν n) n (p n):=hv.m fun n hn=>Classical.epsilon_spec (hn (ν n) LR).2
 refine⟨⟨p,ν,hν,(h.lG hr).ev (eg 0),he.m (fun _ hn=>hn.1),hv.m (fun n hn=>(hn (ν n) LR).1),?_⟩⟩
 apply tendsto_of_l1;intro ε hε;filter_upwards[he,(TO.1 (dZ.cp hν)).2 _ hε] with n hn hn';grind
variable{y:Vec}
namespace DW
variable(Z:DW A q r y)
lemma frs:∀ᶠ n in U,¬B.bA G (A.level (Z.depth n)) (Z.node n)∧B.similar D (Z.node n) A.p (dY (Z.depth n)):=by
 filter_upwards[Z.Ht] with n hn;let⟨p,hp,_,hb,he⟩:=A.pattern _ _ hn;grind
lemma attr(i)(c):Lf (fun n=>B.attr D (Z.node n) i c) U (𝓝 (B.attr D A.p i c)):=CR Tc (dZ.cp Z.growing)
  (Z.frs.m fun _ hn=>(hn.2 _ _).le)
lemma sX(i):Lf (fun n=>B.wx D (B.ra (Z.node n) i)) U (𝓝 (B.wx D (B.ra A.p i))):=Z.attr i 1
lemma small:Lf (fun n=>dY (A.level (Z.depth n))) U (𝓝 0):=dZ.cp (TA U (.fa fun _=>A.level_ge _) Z.growing)
lemma threshold:Lf (fun n=>(G.start (A.level (Z.depth n)):R)/r n) U (𝓝 0):=by
 have hh:=(tendsto_one_div_add_atTop_nhds_zero_nat (𝕜:=R)).cp Z.growing;refine Sz ?_ ?_ hh
 ·filter_upwards[Z.positive] with n hn
  positivity
 ·filter_upwards[Z.positive,Z.ready] with n hn hrn
  rw[ca,dD hn (by positivity)];linarith
include Z in
lemma lG:Lf r U aT:=by
 apply TA U _ (NL.cp Z.growing);filter_upwards[Z.ready] with n hn
 change(Z.depth n:R)<=r n;nlinarith
lemma EX{s}(hs:s≠0):∀ᶠ n in U,G.start (A.level (Z.depth n))<(⌊s*r n⌋).natAbs:=by
 have hh:=(Fl s Z.lG).abs
 have hlt:=Z.threshold.eventually_lt hh (abs_pos.2 hs);filter_upwards[hlt,Z.positive] with n hn hrn
 rw[av,ao hrn,div_lt_div_iff_of_pos_right hrn] at hn;rw[←Int.cast_abs] at hn;have hh:=by exact_mod_cast hn
 linarith
lemma nrS(i:F4){s}(hs:s≠0):∀ᶠ n in U,let v:=A.rou.SA (Z.node n,i) ⌊s*r n⌋
   let l:=B.ra (Z.node n) i
   |v.1-B.wx D l|<=dY (A.level (Z.depth n))∧|v.2-B.wy D l|<=dY (A.level (Z.depth n)):=by
 filter_upwards[Z.EX hs,Z.frs] with n hn hf;have he:=B.Ae G A.ri.good A.rou (i:=(Z.node n,i)) hf.1 hn.le
 rcases la (0:ℤ) ⌊s*r n⌋ with h|h
 ·have hh:=Int.natAbs_of_nonneg h
  exact hh ▸ And.intro he.xp he.yp
 ·have hh:-((⌊s*r n⌋.natAbs:ℤ))=⌊s*r n⌋:=by omega
  exact hh ▸ And.intro he.xm he.ym
def nh(i:F4)(s:R)(n:N):B.Nd:=A.rou.pt (Z.node n,i) ⌊s*r n⌋
lemma Nh(i)(s)(n):B.ra (Z.nh i s n) i=B.ra (Z.node n) i:=A.rou.pT (Z.node n,i) _
lemma tj(i)(s):Lf (fun n=>B.SL (q n) (r n) (Z.nh i s n)) U
   (𝓝 (y+s•A.w i)):=by
 by_cases hs:s=0
 ·simpa[hs,nh,RT.ptZ] using Z.tgt
 apply(Z.tgt.add ((Fl s Z.lG).smul
  ((Tc (x:=(MH L a)⁻¹)).smul (by
   have hx:=CR (Z.sX i) Z.small
    ((Z.nrS i hs).m fun _ hn=>hn.1)
   have hy:=CR ((Z.attr i 2)) Z.small
    ((Z.nrS i hs).m fun _ hn=>hn.2)
   exact hx.prodMk_nhds hy)))).congr'
 filter_upwards[Z.EX hs,Z.positive] with n hn hrn;have hm:=mP S
 have hk:(⌊s*r n⌋:R)≠0:=by exact_mod_cast(by omega)
 ext<;>simp[SL,CP,Prod.smul_fst,Prod.smul_snd,Prod.fst_sub,Prod.snd_sub,Prod.fst_add,Prod.snd_add,sQ,nh,RT.SA,RT.At]
  <;>generalize (⌊s*r n⌋:R)=k at hk⊢<;>field_simp<;>ring
end DW
end AN
end RD
lemma dSN(x:Vec):0<=dot x x:=an (mn _) (mn _)
lemma ds{x:Vec}(h:x≠0):0<dot x x:=by
 by_contra! h';apply h;unfold dot at h'
 ext<;>simp<;>nlinarith[sN x.1,sN x.2]
lemma dL(s:R)(x y:Vec):dot (s•x) y=s*dot x y:=by simp[dot];ring
lemma dh(s:R)(x y:Vec):dot x (s•y)=s*dot x y:=by simp[dot];ring
def rad(x:Vec):R:=Real.sqrt (dot x x)
lemma dN(x):0<=rad x:=Real.sqrt_nonneg _
lemma Rq(x):rad x^2=dot x x:=qs (dSN x)
lemma DS(s)(x):rad (s•x)=|s| *rad x:=by rw[rad,dL,dh,←mA,←sq,Real.sqrt_mul (sN _),Real.sqrt_sq_eq_abs];rfl
lemma l1LeRad(x:Vec):l1 x<=2*rad x:=by
 have he:|x.1|^2+|x.2|^2=rad x^2:=by rw[Rq,sa,sa];unfold dot;ring
 unfold l1
 exact Aa (by nlinarith only[he,sN |x.2|,dN x]:|x.1|<=rad x)
  (by nlinarith only[he,sN |x.1|,dN x]:|x.2|<=rad x)
  |>.t (by linarith)
lemma rLL(x):rad x<=l1 x:=by nlinarith only[Rq x,(LA _).t (DB x x),l1Nn x]
lemma rZ:rad 0=0:=by simp[rad,dot]
lemma Td{ι:Type*}{F}{x:ι->Vec}{a}
  (hx:Lf x F (𝓝 a)):Lf (fun n=>rad (x n)) F (𝓝 (rad a)):=(tD hx hx).sqrt
namespace RD
variable{L a δ:ℝ}{S:PH L a δ}
section
variable(B:RD S)
def radius(q:Index)(p:B.Nd):R:=rad (B.CP p-iR q)
lemma ld(q){t}(ht:0<t)(p):rad (B.SL q t p)=B.radius q p/t:=by rw[SL,DS,ao (inv_pos.2 ht),iq];rfl
lemma dX{q}{t}{p}(h:B.radius q p<=t):p.1∈box q ⌈2*t+2⌉₊:=by
 apply bo;rw[iS]
 apply Ln (l1Triangle _ (B.CP p) _) (Ln _ (lC _));rw[←neg_sub (B.CP p) _,l1Neg]
 have hr:=l1LeRad (B.CP p-iR q);unfold radius at h;linarith only[B.eE p,hr,h]
lemma Fd(q)(t):{p|B.radius q p<=t}.Finite:=by
 exact Set.Finite.of_injOn
  (fun p hp=>B.dX (q:=q) (t:=t) (p:=p) hp)
  (by simp) (by simp)
end
section
variable{D:S.Data}{G:SH D.tS}{B:RD S}
namespace AN
variable(A:AN B G)
lemma iW{y w:Vec}(hy:rad y<=1)(hw:dot y w≠0):∃t:R,rad (y+t•w)<1:=by
 have hn:w≠0:=by rintro rfl;simp[dot] at hw
 have he (t:R):dot (y+t•w) (y+t•w)=dot y y+2*t*dot y w+t^2*dot w w:=by simp[dot];ring
 let t:=-(dot y w)/dot w w
 have hd:dot (y+t•w) (y+t•w)=dot y y-dot y w^2/dot w w:=by grind
 refine⟨t,?_⟩;nlinarith only[dN y,hy,(sub_lt_self (dot y y) (Dv (pz hw) (ds hn))),hd,Rq y,Rq (y+t•w)]
lemma twr{y v w:Vec}(hd:det v w≠0)
  (h:dot y v=0)(k:dot y w=0):y=0:=by
 exact Prod.ext ((mul_eq_zero.1 (by
  unfold det;unfold dot at h k
  linear_combination w.2*h-v.2*k)).resolve_right hd) ((mul_eq_zero.1 (by
  unfold det;unfold dot at h k
  linear_combination v.1*k-w.1*h)).resolve_right hd)
lemma standard:A.PR (fun _=>(0,0)) id:=by
 refine⟨UL,?_⟩;intro j b C;let⟨_,hc,hm⟩:=A.enough j
 exact((Nat.tendsto_div_const_atTop (by simp)).ev
  (RM.wide hm.1 hc C)).fm UL
variable{A}{q:N->Index}{T:N->N}{r:N->ℝ}
lemma scI{x:N->B.Nd}{u}(hr:∀ᶠ n in U,0<r n)
  (hx:Lf (fun n=>B.SL (q n) (r n) (x n)) U (𝓝 u))(hu:rad u<1):∀ᶠ n in U,B.radius (q n) (x n)<r n:=by
 filter_upwards[hr,(Td hx).ev (gx hu)] with n hn hk;change rad (B.SL (q n) (r n) (x n))<1 at hk
 rwa[B.ld _ hn,div_lt_one hn] at hk
lemma PR.inw(h:A.PR q T)(hr:∀ᶠ n in U,(T n:R)<=r n)
  {y e:Vec}(hy:rad y<=1)(he:e≠0):∃z:Vec,0<dot (z-y) e∧∃x u v:N->B.Nd,Lf (fun n=>B.SL (q n) (r n) (x n)) U (𝓝 z)∧∀ᶠ n in U,B.radius (q n) (u n)<r n∧B.radius (q n) (v n)<r n∧∃i j:F4,i≠j∧B.ra (u n) i=B.ra (x n) i∧B.ra (v n) j=B.ra (x n) j:=by
 obtain⟨z,hz,i,j,hij,t,s,ht,hs⟩:∃z:Vec,0<dot (z-y) e∧∃i j:F4,i≠j∧∃t u:R,rad (z+t•A.w i)<1∧rad (z+u•A.w j)<1:=by
  obtain⟨i,j,hij,t,u,ht,hu⟩:∃i j:F4,i≠j∧∃t u:R,rad (y+t•A.w i)<1∧rad (y+u•A.w j)<1:=by
   by_cases h:y=0
   ·exact⟨0,1,by decide,0,0,by simp[h,rZ]⟩
   have hob {i j:F4}(e:i≠j)(hi:dot y (A.w i)=0):dot y (A.w j)≠0:=fun hj=>h (twr (A.WD e) hi hj)
   suffices ∃i j:F4,i≠j∧dot y (A.w i)≠0∧dot y (A.w j)≠0 by
    let⟨i,j,hij,hi,hj⟩:=this;let⟨t,ht⟩:=iW hy hi
    let⟨u,hu⟩:=iW hy hj;grind
   by_cases h0:dot y (A.w 0)=0
   ·exact⟨1,2,by decide,(by grind),hob (by decide) h0⟩
   by_cases h1:dot y (A.w 1)=0
   ·exact⟨0,2,by decide,h0,hob (by decide) h1⟩
   grind
  have hid:Lf id (𝓝[>](0:R)) (𝓝 0):=tW tendsto_id;have hpos:∀ᶠ s in 𝓝[>](0:R),0<s:=self_mem_nhdsWithin
  have hlim:Lf (fun s:R=>y+s•e) (𝓝[>] 0) (𝓝 y):=by simpa using(Tc (x:=y)).add (hid.smul (Tc (x:=e)))
  obtain⟨s,hp,hs,hk⟩:=(hpos.and
   (((Td (hlim.add_const (t•A.w i))).ev (gx ht)).and
    ((Td (hlim.add_const (u•A.w j))).ev (gx hu)))).exists
  refine⟨_,?_,i,j,hij,t,u,hs,hk⟩;rw[af,dL];exact MP hp (ds he)
 obtain⟨Z⟩:=h.sample hr z;refine⟨z,hz,Z.node,Z.nh i t,Z.nh j s,Z.tgt,?_⟩
 filter_upwards[scI Z.positive (Z.tj i t) ht,scI Z.positive (Z.tj j s) hs] with n hu hv
 exact⟨hu,hv,i,j,hij,Z.Nh _ _ _,Z.Nh _ _ _⟩
lemma iL{p}{f}
  (hf:Lf f U (𝓝 1))(h:∀ᶠ n in U,rad (p n)<=f n):∃y,Lf p U (𝓝 y)∧rad y<=1:=by
 have hh:∀ᶠ n in U,l1 (p n)<=4:=by
  filter_upwards[h,hf.ev (gx (show(1:R)<2 by norm_num))] with n hn hk
  change f n<2 at hk;linarith only[hn,hk,l1LeRad (p n)]
 have he:=vL hh;exact⟨_,he,lL (Td he) hf h⟩
end AN
end
section
variable(B:RD S)
def rS(p:B.Nd)(n:N):R:=l1 (B.raw p n-B.raw B.center n)
def rV(s:N->R)(p:B.Nd)(n:N):Vec:=my (B.raw B.center n) (s n) (B.raw p n)
lemma rwP{p}(h:p≠B.center):∀ᶠ n in U,0<B.rS p n:=by
 filter_upwards[B.distinct h] with n hn;apply l1_pos
 intro he;exact hn ((S.pH n).inj (B.zM _ n) (B.zM _ n) (sub_eq_zero.1 he))
lemma wc(n):B.rS B.center n=0:=by simp[rS,l1Zero]
lemma rW(s)(p)(n):B.rV s p n=(s n)⁻¹•(B.raw p n-B.raw B.center n):=by ext<;>simp[rV,my,iq]
lemma RN{s}(p){n}(h:0<s n):l1 (B.rV s p n)=B.rS p n/s n:=by rw[rW,l1Scl,ao (inv_pos.2 h),iq];rfl
lemma rwM{s}(hs:∀ᶠ n in U,0<s n)
  {p q}{u v}
  (hu:Lf (B.rV s p) U (𝓝 u))(hv:Lf (B.rV s q) U (𝓝 v)):0<=dot (B.CP q-B.CP p) (v-u):=by
 rw[CP,CP,←Ss,dL];apply mN (inv_pos.2 (mP S)).le;apply gf (tD (B.Ds p q) (hv.sub hu))
 filter_upwards[hs] with n hn;rw[rW,rW,←Ss,uu,dh];apply mN (inv_pos.2 hn).le
 exact Ln (mN (S.pH n).NN
  (by positivity)) ((S.pH n).Tg _ _
  ((S.pH n).Hz _ (B.zM p n)) ((S.pH n).Hz _ (B.zM q n)))
def As{α:Type*}(p:α->B.Nd)(hp:Ij p)
  (s:N->R)(hs:∀n,0<s n)(ht:Lf s U (𝓝 0))(X:α->Vec)
  (hX:∀i,Lf (B.rV s (p i)) U (𝓝 (X i))):Bl S (B.ra∘p) X B.SP where
 scale:=s;positive:=hs;shrink:=ht;origin:=B.raw B.center;Hz n:=(S.pH n).Hz _ (B.zM _ n)
 vert n:=(S.pH n).lH (B.zM _ n);z:=B.z∘p;i:=B.Lq;site i:=.fa fun _=>B.zM (p i) _
 label l:=.fa fun _=>B.BM l _;sepSite _ _ h:=B.distinct (hp.ne h);sepLabel _ _ h:=B.lb h
 tH i r:=B.Lz (p i,r);loc i:=hX i;SP i r:=B.laS (p i) r
lemma rwn{s}(hs:∀n,0<s n)(ht:Lf s U (𝓝 0))
  {p q}{u v}
  (hu:Lf (B.rV s p) U (𝓝 u))(hv:Lf (B.rV s q) U (𝓝 v))
  {i j}(hij:B.ra p i=B.ra q j):v.2-u.2=B.SP (B.ra p i)*(v.1-u.1):=by
 let X:=fun x:B.Nd=>limit (B.rV s x);have he {x:B.Nd}{w:Vec}(h:Lf (B.rV s x) U (𝓝 w)):X x=w:=h.limUnder_eq
 have hh (x:({x:B.Nd//x=p∨x=q})):Lf (B.rV s x.1) U (𝓝 (X x.1)):=by grind
 rw[←he hu,←he hv]
 exact(B.As (@Subtype.val _ (fun x=>x=p∨x=q))
  (by simp) s hs ht (X∘Subtype.val) hh).Ic (s:=⟨p,.inl rfl⟩) (t:=⟨q,.inr rfl⟩) (r:=i) (q:=j) hij
def RS(p:B.Nd)(n:N):R:=if 0<B.rS p n then B.rS p n else 1
lemma rP(p)(n):0<B.RS p n:=by unfold RS;grind
lemma rQ{p}(h:p≠B.center):∀ᶠ n in U,B.RS p n=B.rS p n:=(B.rwP h).m fun _ hn=>ip hn
lemma rz{p}(h:p≠B.center):Lf (B.RS p) U (𝓝 0):=((B.raC _ _)).congr' ((B.rQ h).m fun _ hn=>hn.s)
def direction(p:B.Nd):Vec:=limit (B.rV (B.RS p) p)
section
variable{p:B.Nd}(hp:p≠B.center)
include p hp
lemma Du:∀ᶠ n in U,l1 (B.rV (B.RS p) p n)=1:=by
 filter_upwards[B.rQ hp] with n hn
 rw[B.RN _ (B.rP p n),←hn,div_self (B.rP p n).ne']
lemma Dl:Lf (B.rV (B.RS p) p) U (𝓝 (B.direction p)):=vL ((B.Du hp).m fun _ hn=>hn.le)
abbrev DR:=Tu (tendsto_l1 (B.Dl hp))
  Tc (B.Du hp)
lemma Dn:B.direction p≠0:=by intro h;have hh:=B.DR hp;rw[h,l1Zero] at hh;exact zO hh
end
def cn(q p:B.Nd):Prop:=∃C:R,0<C∧∀ᶠ n in U,B.rS p n<=C*B.rS q n
lemma ctr(q):B.cn q B.center:=⟨1,oP,.fa fun n=>by rw[B.wc,om];exact(l1Nn _)⟩
lemma Nb{q p u}(hp:¬B.cn q p)
  (hu:B.cn q u):Lf (B.rV (B.RS p) u) U (𝓝 0):=by
 have hne:p≠B.center:=by rintro rfl;exact hp (B.ctr q)
 let⟨C,hC,h⟩:=hu;apply tendsto_of_l1;intro ε hε
 filter_upwards[h,(Ultrafilter.eventually_not.2 (fun he=>hp ⟨_,Dv hC hε,he⟩)),B.rQ hne] with n hu hn he
 rw[bZ,B.RN _ (B.rP p n),Di (B.rP p n),he];apply Ln hu;rw[←mul_div_right_comm,not_le,DI hε] at hn;grind
lemma coI{q u v p}{i j}(hij:i≠j)
  (hi:B.ra u i=B.ra p i)(hj:B.ra v j=B.ra p j)
  (hu:B.cn q u)(hv:B.cn q v):B.cn q p:=by
 by_contra hp;have hne:p≠B.center:=by rintro rfl;exact hp (B.ctr q)
 have he:=B.Dl hne
 have hx:=B.rwn (B.rP p) (B.rz hne) (B.Nb hp hu) he hi;have hy:=B.rwn (B.rP p) (B.rz hne) (B.Nb hp hv) he hj
 simp at hx hy
 have hs:B.SP (B.ra u i)≠B.SP (B.ra v j):=by
  have hh:=B.cross (i:=(u,i)) (j:=(v,j)) hij
  exact SZ.1 (abs_pos.1 ((S.pH 0).pos.te hh))
 have hz:(B.direction p).1=0:=by grind
 apply B.Dn hne;exact Prod.ext hz (by rw[hx,hz,mul_zero];rfl)
lemma lcCn(W:FS B.Nd){d}(hd:d≠B.center):∃q,q≠B.center∧∀x∈W,B.cn q x:=by
 let V:=insert d W
 have hn:V.Nonempty:=⟨d,ei _ _⟩;choose p hp hu using fun n=>V.exists_max_image (fun x=>B.rS x n) hn
 let⟨q,hq⟩:=sT p (.fa hp)
 have he (x)(hx:x∈V):∀ᶠ n in U,B.rS x n<=B.rS q n:=by filter_upwards[hq] with n hh;grind
 refine⟨q,?_,fun x hx=>⟨1,oP,?_⟩⟩
 ·intro h
  let⟨n,hlt,hle⟩:=((B.rwP hd).and (he d (ei _ _))).exists;rw[h,B.wc] at hle;order
 ·grind
lemma blc{p q z}(hp:¬B.cn q p)(hz:B.cn q z):dot (B.CP z-B.CP p) (B.direction p)<=0:=by
 have hne:p≠B.center:=by rintro rfl;exact hp (B.ctr q)
 have hh:=B.rwM (.fa (B.rP p)) (B.Dl hne)
  (B.Nb hp hz)
 rw[zero_sub] at hh;simp only[dot,Prod.fst_neg,Prod.snd_neg,mul_neg] at hh⊢;grind
section
variable{D:S.Data}{G:SH D.tS}
lemma glC(A:AN B G):∃q,q≠B.center∧∀x,B.cn q x:=by
 by_contra h;let d:=A.rou.pt (B.center,0) 1
 have hd:d≠B.center:=(A.rou.Sj (B.center,0)).ne (show(1:ℤ)≠0 by decide)∘
   (fun he=>he.t (by simp))
 choose p q hr hp hq using fun n:N=>(show ∃p q,n<B.radius (0,0) p∧¬B.cn q p∧∀x,B.radius (0,0) x<B.radius (0,0) p->B.cn q x from by
  let V:=(B.Fd (0,0) n).toFinset;obtain⟨q,hq,hw⟩:=B.lcCn V hd
  have he:∃p,¬B.cn q p:=not_forall.1 (fun hq'=>h ⟨q,hq,hq'⟩);obtain⟨p,hp,hm⟩:=eA _ (B.Fd (0,0)) _ he
  refine⟨p,q,?_,hp,(by grind)⟩;exact ln fun hn=>hp (hw p (by simpa[V] using hn)))
 let r:=fun n=>B.radius (0,0) (p n);let Y:=fun n=>B.SL (0,0) (r n) (p n);let E:=fun n=>B.direction (p n)
 have hrs (n):0<r n:=LL (CN _) (hr n)
 have hy (n):rad (Y n)<=1:=by unfold Y;rw[B.ld _ (hrs n)];grind
 have hu (n):p n≠B.center:=fun he=>hp n (he.s ▸ B.ctr (q n));have he (n):l1 (E n)=1:=B.DR (hu n)
 obtain⟨y,hY,hy⟩:=AN.iL Tc (.fa hy);have hE:=vL (.fa (fun n=>(he n).le))
 have hn:limit E≠0:=by
  have hh:=Tu (tendsto_l1 hE)
   Tc (.fa he)
  intro hk;rw[hk,l1Zero] at hh;exact zO hh
 obtain⟨z,hz,x,u,v,hx,he⟩:=A.standard.inw
  (r:=r) (.fa fun n=>(hr n).le) hy hn
 apply hz.neG;apply Lt (tD (hx.sub hY) hE);filter_upwards[he] with n hh;obtain⟨hu,hv,i,j,hij,hi,hj⟩:=hh
 have hx':=B.coI hij hi hj (hq n _ hu) (hq n _ hv);unfold Y SL;rw[←Ss,uu,dL]
 exact mul_nonpos_of_nonneg_of_nonpos (inv_pos.2 (hrs n)).le (B.blc (hp n) hx')
structure Dw(B:RD S) where
 X:B.Nd->Vec
 bw:Bl S B.ra X B.SP
 center_zero:X B.center=0
 nonzero:∃p,X p≠0
 monotone:∀p q,0<=dot (B.CP q-B.CP p) (X q-X p)
 source:∃s:N->R,(∀n,0<s n)∧Lf s U (𝓝 0)∧∀p,Lf (B.rV s p) U (𝓝 (X p))
lemma drw(A:AN B G):Nonempty B.Dw:=by
 let⟨q,hq,h⟩:=B.glC A;let s:=B.RS q;let X:=fun p=>limit (B.rV s p)
 have he (p:B.Nd):Lf (B.rV s p) U (𝓝 (X p)):=by
  let⟨C,_,hc⟩:=h p;apply vL (K:=C)
  filter_upwards[hc,B.rQ hq] with n hn hm;rw[B.RN _ (B.rP q n),Di (B.rP q n),hm];exact hn
 refine⟨X,B.As id Function.injective_id s (B.rP q)
  (B.rz hq) X he,?_,⟨q,B.Dn hq⟩,fun p u=>B.rwM (.fa (B.rP q)) (he p) (he u),⟨s,B.rP q,B.rz hq,he⟩⟩
 apply Tu (he B.center) Tc;exact .fa fun n=>by rw[B.rW,bf,smul_zero]
namespace Dw
variable{B}(Y:B.Dw)
def offset (i:B.Ca):R:=(Y.X (B.rep i).1).2-B.SP i*(Y.X (B.rep i).1).1
lemma inc(p)(i):(Y.X p).2=B.SP (B.ra p i)*(Y.X p).1+Y.offset (B.ra p i):=by
 have he:=Y.bw.Ic (s:=p) (r:=i)
  (t:=(B.rep (B.ra p i)).1) (q:=(B.rep (B.ra p i)).2)
  (B.cR (B.ra p i)).s
 unfold offset;grind
end Dw
end
lemma Oe(y:Vec):∃p,∀x,l1 (B.CP p-y)<=l1 (B.CP x-y):=by
 let f:=fun x=>l1 (B.CP x-y)
 have he (t:R):{x|f x<=t}.Finite:=by
  apply(B.Fd (0,0) (t+l1 (y-iR (0,0)))).subset;intro x hx
  exact(rLL _).t ((l1Triangle _ y _).t (by grind))
 let⟨p,_,h⟩:=eA f he (fun _=>True) (by simp);tauto
def nT(y:Vec):B.Nd:=(B.Oe y).choose
lemma nrL(y)(p):l1 (B.CP (B.nT y)-y)<=l1 (B.CP p-y):=(B.Oe y).choose_spec p
def BN(q:Index):B.Nd:=if q=(0,0) then B.center else B.nT (iR q)
lemma bsZ:B.BN (0,0)=B.center:=ip rfl
lemma bl(q)(p):l1 (B.CP (B.BN q)-iR q)<=l1 (B.CP p-iR q)+2:=by
 unfold BN;split
 ·subst q
  exact(B.eE B.center).t (aD (l1Nn _))
 ·exact(B.nrL _ p).t (by simp)
namespace Dw
variable{B}(Y:B.Dw)
def origin(q:Index):=Y.X (B.BN q)
def height(q:Index)(p:B.Nd):=l1 (Y.X p-Y.origin q)
lemma oZ:Y.origin (0,0)=0:=by rw[origin,bsZ,Y.center_zero]
def weights(q:Index)(t:R):FS R:=insert 0 ((B.Fd q t).toFinset.image (Y.height q))
def extent(q:Index)(t:R):R:=(Y.weights q t).max' ⟨0,ei _ _⟩
lemma eN(q)(t):0<=Y.extent q t:=Finset.le_max' _ _ (ei _ _)
lemma height_le{q}{t}{p}(h:B.radius q p<=t):Y.height q p<=Y.extent q t:=Finset.le_max' _ _ (mem_insert_of_mem (mi _ (by simpa using h:p∈(B.Fd q t).toFinset)))
lemma AT{q}{t}(h:0<Y.extent q t):∃p,B.radius q p<=t∧Y.height q p=Y.extent q t:=by
 have he:Y.extent q t∈Y.weights q t:=Finset.max'_mem _ _;rw[weights,mem_insert] at he;aesop
lemma xt(q):Monotone (Y.extent q):=by
 intro t u h;by_cases hh:0<Y.extent q t
 ·let⟨p,hp,he⟩:=Y.AT hh
  exact he.s.le.trans (Y.height_le (hp.t h))
 ·exact(not_lt.1 hh).t (Y.eN _ _)
lemma rsB{u p}{q}{i}
  (hi:B.ra u i=B.ra p i){t}(hu:Y.height q u<=t):|(Y.X p-Y.origin q).2-B.SP (B.ra p i)*(Y.X p-Y.origin q).1|<=L*t:=by
 let m:=B.SP (B.ra p i)
 have he:(Y.X p-Y.origin q).2-m*(Y.X p-Y.origin q).1=(Y.X u-Y.origin q).2-m*(Y.X u-Y.origin q).1:=by
  simp[Prod.fst_sub,Prod.snd_sub,Y.inc p i,Y.inc u i,hi,m];ring
 rw[he];apply Ln (AS _ _);rw[Am];apply Ln _ (mulL hu (S.pH 0).LP.le);unfold height l1;rw[MD,Ad]
 exact Aa (mulR (B.sB _) (An _))
  (lu (An _) (S.pH 0).one_le)
def RF(L a:R):=(1+L)*(2*L/a)+L
lemma oG{u v p}{q}{i j}(hij:i≠j)
  (hi:B.ra u i=B.ra p i)(hj:B.ra v j=B.ra p j)
  {t}(hu:Y.height q u<=t)(hv:Y.height q v<=t):Y.height q p<=RF L a*t:=by
 let m:=B.SP (B.ra p i);let m':=B.SP (B.ra p j);let z:=Y.X p-Y.origin q
 have h1:|z.2-m*z.1|<=L*t:=Y.rsB hi hu;have h2:|z.2-m'*z.1|<=L*t:=Y.rsB hj hv
 have hd:a<=|m-m'|:=B.cross (i:=(p,i)) (j:=(p,j)) hij
 have hx:|z.1|<=2*L/a*t:=by
  rw[dm,Li (S.pH 0).pos,Mc,mA];apply Ln (mulR hd (An _))
  rw[←Am,show(m-m')*z.1=(z.2-m'*z.1)-(z.2-m*z.1) by ring,two_mul];grind
 have hy:|z.2|<=L*t+L*|z.1|:=by
  have hh:=aA (z.2-m*z.1) (m*z.1);rw[ub,Am] at hh
  exact hh.t (Aa h1 (mulR (B.sB _) (An _)))
 change|z.1|+|z.2|<=_;unfold RF;linarith only[hx,hy,mulL hx (S.pH 0).LP.le]
end Dw
end
variable{B:RD S}
namespace Dw
variable(Y:B.Dw)
def view(q:Index)(s:R)(p:B.Nd):=s⁻¹•(Y.X p-Y.origin q)
lemma vN(q){s}(hs:0<s)(p):l1 (Y.view q s p)=Y.height q p/s:=by rw[view,l1Scl,ao (inv_pos.2 hs),iq];rfl
lemma vw(q){r s}(hr:0<r)(hs:0<s)(p z):0<=dot (B.SL q r z-B.SL q r p) (Y.view q s z-Y.view q s p):=by
 unfold view SL;rw[←Ss,←Ss,uu,uu,dL,dh];exact mN (inv_pos.2 hr).le (mN (inv_pos.2 hs).le (Y.monotone p z))
variable{D:S.Data}{G:SH D.tS}{A:AN B G}{q:N->Index}{T j:N->N}{r:N->ℝ}
def Sr(q:Index)(T j:N):Prop:=∀r:R,(T:R)<=r->
  Y.extent q ((1+1/((j:R)+1))*r)<=((j:R)+1)*Y.extent q r
lemma vio{q}{T j}(h:¬Y.Sr q T j):∃r:R,∃p:B.Nd,(T:R)<=r∧B.radius q p<=(1+1/((j:R)+1))*r∧((j:R)+1)*Y.extent q r<Y.height q p:=by
 unfold Sr at h;push Not at h;let⟨r,hr,hh⟩:=h;let⟨p,hp,he⟩:=Y.AT ((mN (by positivity) (Y.eN _ _)).tl hh)
 grind
lemma strt(h:A.PR q T):∃j,∀ᶠ n in U,Y.Sr (q n) (T n) j:=by
 by_contra he
 have hh (j):∀ᶠ n in U,¬Y.Sr (q n) (T n) j:=Ultrafilter.eventually_not.2 (fun hn=>he ⟨j,hn⟩)
 let⟨j,hj,hf⟩:=sw _ hh
 let E:=fun n (z:R×B.Nd)=>(T n:R)<=z.1∧B.radius (q n) z.2<=(1+1/((j n:R)+1))*z.1∧((j n:R)+1)*Y.extent (q n) z.1<Y.height (q n) z.2
 let z:=fun n=>Classical.epsilon (E n)
 have hz:∀ᶠ n in U,E n (z n):=by
  filter_upwards[hf] with n hn;let⟨r,p,hp⟩:=Y.vio (hn (j n) LR)
  exact Classical.epsilon_spec (p:=E n) ⟨(r,p),hp⟩
 let hr:=Eventually.mono hz fun x hn => hn.1;let p:=fun n => (z n).2
 let hp:=Eventually.mono hz fun x hn => hn.2;let s:=fun n=>Y.height (q n) (p n)
 let V:=fun n=>Y.view (q n) (s n);let H:=fun n=>B.SL (q n) ((fun n => (z n).1) n)
 have hpos:=(h.lG hr).ev (eg 0)
 have hs:∀ᶠ n in U,0<s n:=by filter_upwards[hp] with n hn;exact(mN (by positivity) (Y.eN _ _)).tl hn.2
 have he:∀ᶠ n in U,l1 (V n (p n))=1:=by
  filter_upwards[hs] with n hn
  rw[show V n (p n)=Y.view (q n) (s n) (p n) from rfl,Y.vN _ hn];grind
 have hv:=vL (he.m fun _ hn=>hn.le)
 have hne:limit (fun n=>V n (p n))≠0:=by
  have hh:=Tu (tendsto_l1 hv) Tc he;intro hz;rw[hz,l1Zero] at hh
  exact zO hh
 have hi:=(tendsto_one_div_add_atTop_nhds_zero_nat (𝕜:=R)).cp hj
 have hk:Lf (fun n=>1+1/((j n:R)+1)) U (𝓝 1):=by simpa using hi.const_add 1
 have hh:∀ᶠ n in U,rad (H n (p n))<=1+1/((j n:R)+1):=by
  filter_upwards[hpos,hp] with n hn hn';unfold H
  rw[B.ld _ hn,Di hn];exact hn'.1
 obtain⟨y,hp',hy⟩:=AN.iL hk hh;obtain⟨z,hz,x,u,v,hx,he⟩:=h.inw hr hy hne
 have hzero:Lf (fun n=>V n (x n)) U (𝓝 0):=by
  apply tendsto_of_l1;intro ε hε;have hlim:=hi.cm (RF L a)
  rw[mul_zero] at hlim;filter_upwards[he,hs,hp,(TO.1 hlim).2 _ hε] with n hh hn hk ht
  obtain⟨hu,hv,i,k,hij,h1,h2⟩:=hh;have hc:=Y.oG hij h1 h2 (Y.height_le hu.le) (Y.height_le hv.le);rw[bZ]
  unfold V;rw[Y.vN _ hn];apply Ln _ ht.le;rw[ca,mul_one_div,dD hn (by positivity)];have hL:=(S.pH 0).LP
  have ha:=(S.pH 0).pos;have hcf:0<=RF L a:=by unfold RF;positivity
  nlinarith
 apply hz.neG
 have hm:=gf (tD (hx.sub hp') (hzero.sub hv))
  (show ∀ᶠ n in U,0<=dot (H n (x n)-H n (p n)) (V n (x n)-V n (p n)) from
   (hpos.and hs).m fun n hn=>Y.vw _ hn.1 hn.2 _ _)
 rw[zero_sub] at hm;simp only[dot,Prod.fst_neg,Prod.snd_neg,mul_neg] at hm⊢;grind
variable{Y}
lemma Sr.iterate{q}{T j}(h:Y.Sr q T j)(k):Y.extent q ((1+1/((j:R)+1))^k*T)<=((j:R)+1)^k*Y.extent q T:=by
 induction k with
 |zero=>simp
 |succ k ih=>
  rw[pW,pW,mA,mA]
  exact(h _ (lu (CN _) (by bound))).t
   (mulL ih (by positivity))
lemma Sr.nonzero{q}{T j}(h:Y.Sr q T j)(ht:0<T):0<Y.extent q T:=by
 have⟨p,hp⟩:∃p,Y.X p≠Y.origin q:=by
  by_cases hz:Y.origin q=0
  ·rw[hz];exact Y.nonzero
  ·exact⟨B.center,by rw[Y.center_zero];grind⟩
 have h1:1<1+1/((j:R)+1):=lt_add_of_pos_right _ (by positivity)
 have⟨k,hk⟩:=pow_unbounded_of_one_lt (B.radius q p/T) h1;have hr:=(DI (by positivity:0<(T:R))).1 hk
 have he:=l1_pos (SZ.2 hp);have hh:=he.te ((Y.height_le hr.le).t (h.iterate k));exact pg hh (by positivity)
variable(Y)
lemma positive(h:A.PR q T):∀ᶠ n in U,0<Y.extent (q n) (T n):=by
 let⟨_,hj⟩:=Y.strt h
 filter_upwards[hj,h.grows.ev (eg 0)] with n hn ht;exact hn.nonzero ht
end Dw
end RD
structure Pd(R:Vec->Vec->Prop)(w:F4->Vec)(m:F4->ℝ):Prop where
 independent:∀i j,i≠j->det (w i) (w j)≠0
 distinct:∀i j,i≠j->m i≠m j
 full:∀x,∃u,R x u
 mono:∀{x y u v},R x u->R y v->0<=dot (y-x) (v-u)
 bD:∀K:ℝ,∃C:ℝ,0<C∧∀{x u},R x u->l1 x<=K->l1 u<=C
 origin:R 0 0
 nonzero:∃x u,R x u∧u≠0
 shift:∀(x:Vec)(i:F4)(t:ℝ),∃u v,R x u∧R (x+t•w i) v∧v.2-u.2=m i*(v.1-u.1)
namespace RD
variable{L a δ:ℝ}{S:PH L a δ}{B:RD S}{D:S.Data}{G:SH D.tS}{A:AN B G}{q:N->Index}{T:N->N}
namespace AN.PR
lemma positive(h:A.PR q T):∀ᶠ n in U,0<(T n:R):=(NL.cp h.grows).ev (eg 0)
lemma pA(h:A.PR q T)(y):Nonempty (A.DW q (fun n=>(T n:R)) y):=h.sample (by simp) _
lemma Eh(h:A.PR q T):Lf (fun n=>2/(T n:R)) U (𝓝 0):=((NL.cp h.grows):Lf (fun n=>(T n:R)) U aT).const_div_atTop _
lemma bs(h:A.PR q T):Lf (fun n=>B.SL (q n) (T n) (B.BN (q n))) U (𝓝 0):=by
 let⟨Z⟩:=h.pA 0
 have hh:=(tendsto_l1 Z.tgt).add h.Eh;rw[l1Zero,za] at hh;apply tendsto_of_l1;intro ε hε
 filter_upwards[h.positive,(TO.1 hh).2 ε hε] with n hn ht;rw[bZ];apply Ln _ ht.le;unfold SL
 rw[l1Scl,l1Scl,ao (inv_pos.2 hn),iq,iq,←add_div];exact dd (B.bl _ _) hn.le
end AN.PR
namespace Dw
variable(Y:B.Dw)
def td(q:Index)(T:N)(p:B.Nd):Vec:=Y.view q (Y.extent q T) p
def Relation(q:N->Index)(T:N->N)(x u:Vec):Prop:=∃p:N->B.Nd,Lf (fun n=>B.SL (q n) (T n) (p n)) U (𝓝 x)∧Lf (fun n=>Y.td (q n) (T n) (p n)) U (𝓝 u)
lemma stB(h:A.PR q T)(K):∃C:R,0<C∧∀ᶠ n in U,∀p:B.Nd,rad (B.SL (q n) (T n) p)<=K->l1 (Y.td (q n) (T n) p)<=C:=by
 obtain⟨C,hC,hc⟩:∃C:R,0<C∧∀ᶠ n in U,Y.extent (q n) (K*T n)<=C*Y.extent (q n) (T n):=by
  let⟨j,hj⟩:=Y.strt h
  have h1:1<1+1/((j:R)+1):=lt_add_of_pos_right _ (by positivity);let⟨k,hk⟩:=pow_unbounded_of_one_lt K h1
  refine⟨((j:R)+1)^k,by positivity,?_⟩;filter_upwards[hj] with n hn
  exact(Y.xt _ (mulR hk.le (CN _))).t
   (hn.iterate k)
 refine⟨C,hC,?_⟩;filter_upwards[hc,h.positive,Y.positive h] with n hn ht hs;intro p hp
 rw[B.ld _ ht,Di ht] at hp;rw[td,Y.vN _ hs,Di hs];exact(Y.height_le hp).t hn
lemma TM(h:A.PR q T){p:N->B.Nd}{x}
  (hx:Lf (fun n=>B.SL (q n) (T n) (p n)) U (𝓝 x)):∃u,Lf (fun n=>Y.td (q n) (T n) (p n)) U (𝓝 u):=by
 let⟨C,_,hc⟩:=Y.stB h (rad x+1);refine⟨_,vL (K:=C) ?_⟩
 filter_upwards[hc,(TO.1 (Td hx)).2 _ (lt_add_one _)] with n hn hk;grind
lemma vwn(q)(s){p z}{i j}
  (h:B.ra p i=B.ra z j):(Y.view q s z).2-(Y.view q s p).2=B.SP (B.ra p i)*((Y.view q s z).1-(Y.view q s p).1):=by
 simp[view,Prod.smul_fst,Prod.smul_snd,Prod.fst_sub,Prod.snd_sub,sQ,←Ml,uu,Y.bw.Ic h];ring
lemma pl(h:A.PR q T):Pd (Y.Relation q T) A.w A.m:=by
 refine⟨fun _ _ hij=>A.WD hij,fun _ _ hij=>A.mNe hij,?_,?_,?_,?_,?_,?_⟩
 ·intro x
  let⟨Z⟩:=h.pA x;let⟨u,hu⟩:=Y.TM h Z.tgt;exact⟨u,Z.node,Z.tgt,hu⟩
 ·rintro x y u v ⟨p,hp,hu⟩⟨z,hz,hv⟩
  apply gf (tD (hz.sub hp) (hv.sub hu));filter_upwards[h.positive,Y.positive h] with n hn hs
  exact Y.vw _ hn hs _ _
 ·intro K
  let⟨C,hC,hc⟩:=Y.stB h (K+1);refine⟨C,hC,?_⟩;rintro x u ⟨p,hp,hu⟩ hx;apply Lt (tendsto_l1 hu)
  filter_upwards[hc,(TO.1 (Td hp)).2 _ (((rLL x).t hx).tl (lt_add_one _))] with n hn hk;grind
 ·refine⟨fun n=>B.BN (q n),h.bs,?_⟩
  simp[td,view,origin]
 ·let Q:=fun n p=>B.radius (q n) p<=(T n:R)∧Y.height (q n) p=Y.extent (q n) (T n)
  let p:=fun n=>Classical.epsilon (Q n)
  have hh:∀ᶠ n in U,Q n (p n):=(Y.positive h).m fun n hn=>Classical.epsilon_spec (Y.AT hn)
  obtain⟨x,hx,_⟩:=AN.iL Tc (by
   filter_upwards[hh,h.positive] with n hn ht;rw[B.ld _ ht,div_le_one ht]
   exact hn.1)
  let⟨u,hu⟩:=Y.TM h hx;refine⟨x,u,⟨p,hx,hu⟩,?_⟩
  have hone:l1 u=1:=by
   apply Tu (tendsto_l1 hu) Tc;filter_upwards[hh,Y.positive h] with n hn hs
   rw[td,Y.vN _ hs,hn.2,div_self hs.ne']
  intro hz;rw[hz,l1Zero] at hone;exact zO hone
 ·intro x i t
  let⟨Z⟩:=h.pA x;let⟨u,hu⟩:=Y.TM h Z.tgt;let⟨v,hv⟩:=Y.TM h (Z.tj i t)
  refine⟨u,v,⟨Z.node,Z.tgt,hu⟩,⟨Z.nh i t,Z.tj i t,hv⟩,?_⟩
  apply Tu (hv.snd_nhds.sub hu.snd_nhds)
   ((Z.attr i 0).mul (hv.fst_nhds.sub hu.fst_nhds))
  exact .fa fun n=>Y.vwn _ _ (Z.Nh i t n).s
end Dw
end RD
def FT(M:Vec→L[R] Vec)(w:F4->Vec)(m:F4->R):Prop:=∀i,(M (w i)).2=m i*(M (w i)).1
namespace Pd
variable{R:Vec->Vec->Prop}{w:F4->Vec}{m:F4->ℝ}(H:Pd R w m)
include H in
lemma linear:∃M:Vec→L[ℝ] Vec,FT M w m∧∀{x u},R x u->M x=u:=Planar.linearBranch R w m H.independent H.distinct H.full H.mono H.bD H.origin H.shift
end Pd
namespace FT
variable{M N:Vec→L[ℝ] Vec}{w:F4->Vec}{m:F4->ℝ}(hu:FT M w m)
include hu
lemma scale(s:R):FT (s•M) w m:=by intro i;simp[smul_apply,Prod.smul_fst,Prod.smul_snd,sQ,hu i];ring
lemma van
  (hw:∀i j,i≠j->det (w i) (w j)≠0)(hm:∀i j,i≠j->m i≠m j)
  {i}(he:(M (w i)).1=0)(x):M x=0:=((Planar.frameMaps hm).2 hw).1 hu he x
lemma agree(hv:FT N w m)
  (hw:∀i j,i≠j->det (w i) (w j)≠0)(hm:∀i j,i≠j->m i≠m j)
  {i}(he:(M (w i)).1=(N (w i)).1):M=N:=((Planar.frameMaps hm).2 hw).2 hu hv he
lemma bijective
  (hm:∀i j,i≠j->m i≠m j)
  (he:∀i,(M (w i)).1≠0):Bj M:=(Planar.frameMaps (w:=w) hm).1 hu he
end FT
namespace RD
variable{L a δ:ℝ}{S:PH L a δ}(B:RD S)
def dir(D:S.Data)(l:B.Ca):Vec:=(MH L a)⁻¹•B.vl D l
variable{B}{D:S.Data}{G:SH D.tS}{A:AN B G}{q:N->Index}{T:N->N}
namespace AN
lemma projection(A:AN B G)(l):2<=(B.dir D l).1+B.SP l*(B.dir D l).2:=by
 simp only[dir,vl,Prod.smul_fst,Prod.smul_snd,sQ];rw[Mf (B.SP l),←MD,le_inv_mul_iff₀ (mP S)];unfold MH
 linarith only[(A.rou.vlP A.ri.good l)]
def Gd(A:AN B G)(q:Index)(T:N):=B.nT (iR q+(T:R)•A.w 0)
lemma PR.taL(h:A.PR q T):Lf (fun n=>B.SL (q n) (T n) (A.Gd (q n) (T n))) U (𝓝 (A.w 0)):=by
 let⟨Z⟩:=h.pA (A.w 0);apply tendsto_of_l1;intro ε hε;have hh:=tendsto_l1 (Z.tgt.sc (A.w 0))
 rw[bf,l1Zero] at hh;filter_upwards[h.positive,(TO.1 hh).2 ε hε] with n hn hk;apply Ln _ hk.le
 let t:=(T n:R);let y:=iR (q n)+t•A.w 0
 have he (p:B.Nd):B.SL (q n) t p-A.w 0=t⁻¹•(B.CP p-y):=by
  unfold SL y
  rw[←sub_sub,Ss _ _ (t•_),iV (by grind)]
 rw[he,he,l1Scl,l1Scl];exact mulL (B.nrL _ _) (An _)
end AN
namespace Dw
variable(Y:B.Dw)
lemma lnV(h:A.PR q T):∃M:Vec→L[R] Vec,FT M A.w A.m∧(∀i,0<(M (A.w i)).1)∧∀{p:N->B.Nd}{x:Vec},Lf (fun n=>B.SL (q n) (T n) (p n)) U (𝓝 x)->Lf (fun n=>Y.td (q n) (T n) (p n)) U (𝓝 (M x)):=by
 have hd:=Y.pl h;let⟨M,hm,hM⟩:=hd.linear;refine⟨M,hm,?_,?_⟩
 ·intro i
  have hn:(M (A.w i)).1≠0:=by
   intro he;let⟨x,u,hu,hn⟩:=hd.nonzero
   exact hn ((hM hu).s.t (hm.van hd.independent hd.distinct he x))
  let⟨u,hu⟩:=hd.full (A.w i);have hh:=hd.mono hd.origin hu
  rw[←hM hu,bZ,bZ,dot,hm i,Mf _ (A.m i),←mA,←AM] at hh
  exact lt_of_le_of_ne (nO hh ((lO (by norm_num:(0:R)<2) (A.projection (B.ra A.p i))))) hn.symm
 ·intro p x hx
  let⟨u,hu⟩:=Y.TM h hx;rw[hM (show Y.Relation q T x u from⟨p,hx,hu⟩)];exact hu
structure Ch(A:AN B G) where
 map:Vec≃L[R] Vec
 fi:FT map.toContinuousLinearMap A.w A.m
 unit:(map (A.w 0)).1=1
lemma ch(A:AN B G)(Y:B.Dw):Nonempty (Ch A):=by
 let⟨M,hm,hp,_⟩:=Y.lnV A.standard;let s:=(M (A.w 0)).1
 let N:=s⁻¹•M;have hN:FT N A.w A.m:=hm.scale _;have hs:0<s:=hp 0
 have hh (i:F4):(N (A.w i)).1=s⁻¹*(M (A.w i)).1:=rfl
 have hne (i:F4):(N (A.w i)).1≠0:=by rw[hh];exact(MP (inv_pos.2 hs) (hp i)).ne'
 exact⟨((LinearEquiv.ofBijective N.toLinearMap (hN.bijective (fun _ _ h=>A.mNe h) hne)).toContinuousLinearEquiv),hN,(hh 0).t (inv_mul_cancel₀ hs.ne')⟩
variable(C:Ch A)
def scale(Y:B.Dw)(A:AN B G)(q:Index)(T:N):R:=(Y.X (A.Gd q T)-Y.origin q).1
def AA(Y:B.Dw)(A:AN B G)(q:Index)(T:N)(p:B.Nd):Vec:=Y.view q (Y.scale A q T) p
lemma stdR(A:AN B G)(q)(T:N):(Y.td q T (A.Gd q T)).1=Y.scale A q T/Y.extent q T:=by
 rw[td,view,Prod.smul_fst,sQ,iq];rfl
lemma normalized(h:A.PR q T):∃s:R,0<s∧Lf (fun n=>Y.scale A (q n) (T n)/
    Y.extent (q n) (T n)) U (𝓝 s)∧∀{p:N->B.Nd}{x:Vec},Lf (fun n=>B.SL (q n) (T n) (p n)) U (𝓝 x)->Lf (fun n=>Y.td (q n) (T n) (p n)) U (𝓝 (s•C.map x)):=by
 let⟨M,hm,hp,hM⟩:=Y.lnV h;let s:=(M (A.w 0)).1;refine⟨s,hp 0,?_,?_⟩
 ·simpa[Y.stdR] using(hM h.taL).fst_nhds
 ·have hh:M=s•C.map.toContinuousLinearMap:=by
   apply hm.agree (C.fi.scale s) (fun _ _ h=>A.WD h) (fun _ _ h=>A.mNe h)
    (i:=0)
   change s=s*(C.map (A.w 0)).1;rw[C.unit,mo]
  simp_all
lemma Ps(h:A.PR q T):∀ᶠ n in U,0<Y.scale A (q n) (T n):=by
 let⟨C⟩:=Y.ch A;let⟨s,hs,hh,_⟩:=Y.normalized C h
 filter_upwards[Y.positive h,(TO.1 hh).1 0 hs] with n hn hk;simp_all
lemma AL(h:A.PR q T){p:N->B.Nd}{x}
  (hx:Lf (fun n=>B.SL (q n) (T n) (p n)) U (𝓝 x)):Lf (fun n=>Y.AA A (q n) (T n) (p n)) U (𝓝 (C.map x)):=by
 let⟨s,hs,hh,hM⟩:=Y.normalized C h;have he:=(hh.inv₀ hs.ne').smul (hM hx);rw[iV hs.ne'] at he
 apply he.congr';filter_upwards[Y.positive h] with n hn;unfold td view AA;rw[inv_div,sS,DQ,uL,mZ hn.ne',om]
 rfl
end Dw
end RD
abbrev unT{a x:Vec}{b:R}(C:Vec≃L[R] Vec)
  (h:∀e:Vec,0<=dot e (b•(x+C e)-a)):=by
 let v:=a-b•x
 have hh:0<=dot v (b•(x+C 0)-a):=by
  have hid:Lf id (𝓝[>](0:R)) (𝓝 0):=tW tendsto_id
  have hl:Lf (fun t:R=>t•v) (𝓝[>] 0) (𝓝 0):=by
   simpa using hid.smul (Tc (x:=v))
  apply gf (tD (Tc (x:=v))
   (((C.continuous.tendsto 0|>.cp hl).const_add x|>.const_smul b).sc a))
  have ht:∀ᶠ t:R in 𝓝[>] 0,0<t:=self_mem_nhdsWithin
  filter_upwards[ht] with t hp
  have hm:=h (t•v)
  rw[dL] at hm
  exact nO hm hp
 rw[map_zero,add_zero,←neg_sub a (b•x)] at hh
 change 0<=dot v (-v) at hh
 by_contra he
 have hp:=ds (show v≠0 from SZ.2 he)
 simp only[dot,Prod.fst_neg,Prod.snd_neg,mul_neg] at hh hp
 grind
lemma teL{u:N->Vec}{x:Vec}(C:Vec≃L[R] Vec)
  (h:∀e:Vec,∃d f:N->Vec,Lf d U (𝓝 e)∧Lf f U (𝓝 (x+C e))∧∀ᶠ n in U,0<=dot (d n) (f n-u n)):Lf u U (𝓝 x):=by
 let c:=fun n=>(1+l1 (u n))⁻¹;let v:=fun n=>c n•u n
 have hc (n):0<c n:=inv_pos.2 (add_pos_of_pos_of_nonneg oP (l1Nn _))
 have he (n):l1 (v n)+c n=1:=by unfold v;rw[l1Scl,ao (hc n),Ad,Mc];grind
 have hb:Lf c U (𝓝 (limit c)):=by apply Im (M:=1) (by grind);intro n;linarith only[he n,l1Nn (v n)]
 have ha:Lf v U (𝓝 (limit v)):=by apply vL (K:=1);exact .fa (by grind)
 have hx:limit v=limit c•x:=by
  apply unT C;intro e;let⟨d,f,hd,hf,hh⟩:=h e
  apply gf (tD hd ((hb.smul hf).sub ha));filter_upwards[hh] with n hn;unfold v;rw[←Ss,dh]
  exact mN (hc n).le hn
 have hn:limit c≠0:=by
  have hh:=Tu ((tendsto_l1 ha).add hb)
    Tc (.fa he)
  intro hz;rw[hx,hz,zero_smul,l1Zero,add_zero] at hh;exact zO hh
 have hu:=(hb.inv₀ hn).smul ha;rw[hx,iV hn] at hu;exact hu.congr' (.fa fun n=>iV (hc n).ne' _)
namespace RD
namespace Dw
variable{L a δ:ℝ}{S:PH L a δ}{B:RD S}{D:S.Data}{G:SH D.tS}{A:AN B G}{q:N->Index}{T:N->N}(Y:B.Dw)(C:Ch A)
def Ordered(Y:B.Dw)(A:AN B G)(q:Index)(T:N)(u x:Vec):Prop:=∀p:B.Nd,0<=dot (Y.AA A q T p-x) (B.SL q T p-u)
lemma converse(h:A.PR q T){u x}{y}
  (hx:Lf x U (𝓝 y))
  (hu:∀ᶠ n in U,Y.Ordered A (q n) (T n) (u n) (x n)):Lf u U (𝓝 (C.map.symm y)):=by
 apply teL C.map.symm;intro e;let⟨Z⟩:=h.pA (C.map.symm y+C.map.symm e);have he:=(Y.AL C h Z.tgt).sub hx
 rw[map_add,ContinuousLinearEquiv.apply_symm_apply,ContinuousLinearEquiv.apply_symm_apply,af] at he
 exact⟨_,_,he,Z.tgt,hu.m fun n hn=>hn (Z.node n)⟩
abbrev fro(h:A.PR q T){p:N->B.Nd}{y}
  (hy:Lf (fun n=>Y.AA A (q n) (T n) (p n)) U (𝓝 y)):=Y.converse C h hy ((h.positive.and (Y.Ps h)).m fun n hn=>(by
   intro z
   have hm:=Y.vw (q n) hn.1 hn.2 (p n) z
   unfold AA
   simpa only[dot,Mc] using hm))
end Dw
variable{L a δ:ℝ}{S:PH L a δ}
section
variable{B:RD S}
namespace Dw
variable{D:S.Data}{G:SH D.tS}{A:AN B G}{q:N->Index}{T:N->N}(Y:B.Dw)(C:Ch A)
lemma fx(B:RD S)(p):Lf (fun n:N=>B.SL (0,0) n p) U (𝓝 0):=by simpa[zero_smul,SL] using(((NL (R:=ℝ)).mono_left UL).inv_tendsto_atTop).smul_const (B.CP p-iR (0,0))
lemma iv(A:AN B G):Lf (fun n=>(Y.scale A (0,0) n)⁻¹) U (𝓝 0):=by
 let⟨C⟩:=Y.ch A;let⟨p,hp⟩:=Y.nonzero
 have hh:=tendsto_l1 (Y.AL C A.standard (fx B p));rw[map_zero,l1Zero] at hh
 have hl:=hh.div_const (l1 (Y.X p));rw[zd] at hl;apply hl.congr';filter_upwards[Y.Ps A.standard] with n hn
 change 0<Y.scale A (0,0) n at hn;change l1 (Y.AA A (0,0) n p)/l1 (Y.X p)=_
 rw[AA,view,Y.oZ,bZ,l1Scl,ao (inv_pos.2 hn),mul_div_cancel_right₀ _ (l1_pos hp).ne']
lemma bdZ(A:AN B G){p:N->B.Nd}{K:R}
  (h:∀ᶠ n in U,l1 (Y.X (p n))<=K):Lf (fun n=>Y.AA A (0,0) n (p n)) U (𝓝 0):=by
 have he:=(Y.iv A).abs.mc K;rw[aZ,zero_mul] at he;apply tendsto_of_l1;intro ε hε
 filter_upwards[h,(TO.1 he).2 _ hε] with n hn hk;rw[bZ,AA,view,Y.oZ,bZ,l1Scl];exact(mulL hn (An _)).t hk.le
include C in
lemma proper(K):{p|l1 (Y.X p)<=K}.Finite:=by
 by_contra he
 have hh (n:N):∃p,l1 (Y.X p)<=K∧(n:R)<B.radius (0,0) p:=by
  by_contra! h
  exact he ((B.Fd (0,0) n).subset fun x hx=>h _ hx)
 choose p hp hu using hh
 have hl:=Td (Y.fro C A.standard (p:=p) (y:=0)
  (Y.bdZ A (.fa hp)))
 rw[map_zero,rZ] at hl;let⟨n,hn,hh⟩:=(A.standard.positive.and ((TO.1 hl).2 _ oP)).exists
 change 0<(n:R) at hn;change rad (B.SL (0,0) n (p n))<1 at hh;rw[B.ld _ hn,div_lt_one hn] at hh;grind
include C in
lemma nrx(x):∃p,∀z,rad (Y.X p-x)<=rad (Y.X z-x):=by
 let f:=fun p=>rad (Y.X p-x)
 have hf (t:R):{p|f p<=t}.Finite:=by
  apply(Y.proper C (2*t+l1 x)).subset;intro p hp
  have hh:=l1Add (Y.X p-x) x;rw[ub] at hh;exact hh.t (add_le_add_left ((l1LeRad _).t (by grind)) _)
 let⟨p,_,he⟩:=eA f hf (fun _=>True) (by simp);tauto
def scP(Y:B.Dw)(A:AN B G)(q:Index)(T:N)(u:Vec):Vec:=(Y.scale A q T)⁻¹•(u-Y.origin q)
def NR(p:B.Nd)(u:Vec):Prop:=∀z,rad (Y.X p-u)<=rad (Y.X z-u)
lemma neS(p):Y.NR p (Y.X p):=by intro z;rw[bf,rZ];exact dN _
def ass(u:Vec):B.Nd:=(Y.nrx C u).choose
section
variable{Y}
lemma NR.normalized{u}{p}(h:Y.NR p u)
  (A:AN B G)(q:Index)(T:N)(z:B.Nd):rad (Y.AA A q T p-Y.scP A q T u)<=rad (Y.AA A q T z-Y.scP A q T u):=by
 simp only[AA,view,scP,←Ss,uu,DS];exact mulL (h z) (An _)
lemma nrD{x y u}(h:rad (x-u)<=rad (y-u)):0<=dot (y-x) (y-u):=by
 have he:2*dot (y-x) (y-u)=rad (y-u)^2-rad (x-u)^2+dot (y-x) (y-x):=by rw[Rq,Rq];simp[dot];ring
 nlinarith only[he,h,dN (x-u),dSN (y-x)]
variable(Y){p:N->B.Nd}{u:N->Vec}{y:Vec}
section
variable(h:A.PR q T)(hu:∀ᶠ n in U,Y.NR (p n) (u n))
include h hu
lemma nrLm
  (hl:Lf (fun n=>Y.scP A (q n) (T n) (u n)) U (𝓝 y)):
  Lf (fun n=>Y.AA A (q n) (T n) (p n)) U (𝓝 y):=by
 let⟨C⟩:=Y.ch A;let⟨Z⟩:=h.pA (C.map.symm y);have he:=Y.AL C h Z.tgt
 rw[ContinuousLinearEquiv.apply_symm_apply] at he;let W:=fun n=>Y.AA A (q n) (T n);apply tendsto_of_l1
 intro ε hε
 filter_upwards[hu,(TO.1 (by
  simpa only[bf,rZ,l1Zero,mul_zero,za] using
   ((Td (he.sub hl)).cm 2).add (tendsto_l1 (hl.sc y)))).2 _ hε] with n hn hk
 apply Ln (l1Triangle _ ((fun n=>Y.scP A (q n) (T n) (u n)) n) _) (Ln _ hk.le)
 exact add_le_add_left ((l1LeRad _).t (mulL
  (hn.normalized A (q n) (T n) (Z.node n)) (by norm_num))) _
lemma frN
  (hl:Lf (fun n=>Y.AA A (q n) (T n) (p n)) U (𝓝 y)):Lf (fun n=>Y.scP A (q n) (T n) (u n)) U (𝓝 y):=by
 let⟨C⟩:=Y.ch A;apply teL (ContinuousLinearEquiv.refl R Vec);intro e;let⟨Z⟩:=h.pA (C.map.symm (y+e))
 have he:=Y.AL C h Z.tgt;rw[ContinuousLinearEquiv.apply_symm_apply] at he;have hh:=he.sub hl;rw[af] at hh
 exact⟨_,_,hh,he,hu.m fun n hn=>nrD (hn.normalized A (q n) (T n) (Z.node n))⟩
end
lemma nk{K}(h:A.PR q T)
  (hp:∀ᶠ n in U,(p n).1∈box (q n) (K*T n)):∃x,Lf (fun n=>B.SL (q n) (T n) (p n)) U (𝓝 x):=by
 refine⟨_,vL (K:=2*K+1) ?_⟩;filter_upwards[h.positive,hp,(TO.1 h.Eh).2 _ oP] with n ht hn hk
 let v:=(T n:R)⁻¹•iR ((p n).1-q n);have hh:=l1Add (B.SL (q n) (T n) (p n)-v) v;rw[ub,Ad] at hh
 apply hh.t (Aa _ ((B.scE _ ht _).t hk.le));unfold v;rw[l1Scl,ao (inv_pos.2 ht),iq,iS,Di ht]
 simpa[cM,mA] using ib hn
lemma idL(h:A.PR q T)
  (hp:Lf (fun n=>B.SL (q n) (T n) (p n)) U (𝓝 y)):Lf (fun n=>(T n:R)⁻¹•C.map (iR ((p n).1-q n))) U (𝓝 (C.map y)):=by
 have he:Lf (fun n=>B.SL (q n) (T n) (p n)-(T n:R)⁻¹•iR ((p n).1-q n)) U (𝓝 0):=by
  apply tendsto_of_l1
  intro ε hε;filter_upwards[h.positive,(TO.1 h.Eh).2 _ hε] with n hn ht;rw[bZ];exact(B.scE _ hn _).t ht.le
 simpa[CD,sub_sub_cancel,bZ,Mp] using((C.map.continuous.tendsto (y-0)).cp (hp.sub he))
end
def Ht(i j:B.Ca):Vec:=let x:=(Y.offset j-Y.offset i)/(B.SP i-B.SP j)
 (x,B.SP i*x+Y.offset i)
def ph:B.Ph D where
 good:=A.ri.good;A:=C.map;X:=Y.X;offset:=Y.offset;bw:=Y.bw;inc:=Y.inc;origin:=Y.origin;scale:=Y.scale A
 assign i j:=(Y.ass C (Y.Ht i j)).1
lemma eu(h:A.PR q T)(K){ε}(hε:0<ε):∀ᶠ n in U,(Y.ph C).AU (q n) (T n) K ε:=by
 filter_upwards[Y.Ps h,(show ∀ᶠ n in U,∀(p:B.Nd)(x:Vec),Y.NR p x->p.1∈box (q n) (K*T n)∨l1 (Y.scP A (q n) (T n) x)<=K->l1 (Y.scP A (q n) (T n) x-(T n:R)⁻¹•C.map (iR (p.1-q n)))<=ε from by
  by_contra he
  let Z:=fun n (z:B.Nd×Vec)=>Y.NR z.1 z.2∧(z.1.1∈box (q n) (K*T n)∨l1 (Y.scP A (q n) (T n) z.2)<=K)∧¬l1 (Y.scP A (q n) (T n) z.2-(T n:R)⁻¹•C.map (iR (z.1.1-q n)))<=ε
  let p:=fun n=>(Classical.epsilon (Z n)).1;let u:=fun n=>(Classical.epsilon (Z n)).2
  have hh:∀ᶠ n in U,Z n (p n,u n):=by
   filter_upwards[Ultrafilter.eventually_not.2 he] with n hn
   push Not at hn;have⟨p,x,hp,hx,hz⟩:=hn;exact Classical.epsilon_spec (p:=Z n) ⟨(p,x),hp,hx,hz.neG⟩
  have hu:=hh.m fun _ hn=>hn.1
  have hv:∃y,Lf (fun n=>Y.scP A (q n) (T n) (u n)) U (𝓝 y)∧Lf (fun n=>B.SL (q n) (T n) (p n)) U (𝓝 (C.map.symm y)):=by
   rcases Ultrafilter.eventually_or.1 (hh.m fun _ hn=>hn.2.1) with hk|hk
   ·have⟨x,hx⟩:=nk h (p:=p) hk
    refine⟨_,Y.frN h hu (Y.AL C h hx),?_⟩;rwa[ContinuousLinearEquiv.symm_apply_apply]
   ·have he:=vL (x:=fun n=>Y.scP A (q n) (T n) (u n)) hk
    exact⟨_,he,Y.fro C h (Y.nrLm h hu he)⟩
  have⟨y,hy,hv⟩:=hv;have hs:=tendsto_l1 (hy.sub (idL C h hv))
  rw[ContinuousLinearEquiv.apply_symm_apply,bf,l1Zero] at hs
  have⟨n,hn,hk⟩:=(hh.and ((TO.1 hs).2 _ hε)).exists;grind)] with n hs he
 exact⟨hs,fun p=>he p _ (Y.neS p),fun i j _=>he _ _ (((Y.nrx C (Y.Ht i j)).choose_spec))⟩
lemma glA(K){ε}(hε:0<ε):∀ᶠ n in aT,(Y.ph C).AU (0,0) n K ε:=A.global (fun q n=>(Y.ph C).AU q n K ε)
  fun _ _ h=>Y.eu C h K hε
lemma tyA(J K){ε}(hε:0<ε):∀ᶠ t in Ty J,(Y.ph C).AU t.2.2 t.1 K ε:=A.Ot (fun q n=>(Y.ph C).AU q n K ε)
  (fun _ _ h=>Y.eu C h K hε) J
lemma Oi(l):((Y.ph C).tangent l).2=B.SP l*((Y.ph C).tangent l).1:=by
 let i:=B.rep l;have h:=A.standard
 have hx:=Y.AL C h ((show Lf (fun n:N=>B.SL (0,0) n (A.rou.pt (B.rep l) n)) U (𝓝 (B.dir D l)) from by
  let i:=B.rep l;have hh:=(A.rou.mot A.ri.good (B.rep l)).mono_left UL;rw[B.cR] at hh
  have hu:=(fx B i.1).add (hh.const_smul (MH L a)⁻¹);rw[za] at hu;apply hu.congr';filter_upwards with n
  ext<;>simp only[SL,CP,i,RT.SA,RT.At,Prod.smul_fst,Prod.smul_snd,Prod.fst_sub,Prod.snd_sub,Prod.fst_add,Prod.snd_add,sQ,Int.cast_natCast]
   <;>ring))
 have hy:=Y.AL C h (fx B i.1);have hh:=hx.sub hy;rw[map_zero,bZ] at hh
 apply Tu hh.snd_nhds (hh.fst_nhds.cm (B.SP l));filter_upwards with n;have hl:=(A.rou.pT i n).s
 have he:=Y.vwn (0,0) (Y.scale A (0,0) n) (p:=i.1)
  (z:=A.rou.pt i n) (i:=i.2) (j:=i.2) hl
 change B.ra i.1 i.2=_ at hl;have hp:B.ra i.1 i.2=l:=B.cR l;rw[hp] at he;exact he
lemma sP(l):0<(Y.ph C).speed l:=by
 let u:=B.dir D l;let s:=(Y.ph C).speed l
 have hh:(C.map u).2=B.SP l*s:=Y.Oi C l
 have hv:0<=dot u (C.map u):=by
  have h:=A.standard;let⟨Z⟩:=h.pA u
  have he:=tD (Z.tgt.sub h.bs) ((Y.AL C h Z.tgt).sub (Y.AL C h h.bs));rw[bZ,map_zero,bZ] at he;apply gf he
  filter_upwards[h.positive,Y.Ps h] with n hn hn';exact Y.vw _ hn hn' _ _
 rw[dot,hh,show(C.map u).1=s from rfl,Mf _ (B.SP l),←mA,←AM] at hv;have hp:2<=u.1+B.SP l*u.2:=A.projection l
 apply(nO hv (by grind)).lt_of_ne;intro he
 have hu:u=0:=by apply C.map.injective;rw[map_zero];exact Prod.ext he.s (by rw[hh,←he,mul_zero];rfl)
 rw[hu] at hp;norm_num at hp
lemma oB(F:Vec≃L[R] Vec):∃C:R,0<C∧∀x,l1 (F x)<=C*l1 x:=by
 let N:=‖F.toContinuousLinearMap‖
 have hn:0<=N:=Nm _;refine⟨2*(N+1),by positivity,fun x=>?_⟩;apply Ln (l1LeNorm _);rw[mA]
 apply mulL _ (by norm_num)
 exact(F.toContinuousLinearMap.le_opNorm x).t
  (MM (AR zl) (nR x) (Nm _) (by positivity))
lemma spL:∃c:R,0<c∧∀l,c<=(Y.ph C).speed l:=by
 let⟨M,hM,hm⟩:=oB C.map.symm;have hL:=(S.pH 0).LP
 refine⟨2/((1+L)*(M*(1+L))),by positivity,fun l=>?_⟩;let u:=B.dir D l;let s:=(Y.ph C).speed l
 have hs:0<s:=Y.sP C l
 have ht:l1 (C.map u)<=(1+L)*s:=by
  have hh:(C.map u).2=B.SP l*s:=Y.Oi C l;have hx:(C.map u).1=s:=rfl
  rw[l1,hh,hx,Am,ao hs,AM,om];exact add_le_add_right (mulR (B.sB _) hs.le) _
 have hu:2<=(1+L)*l1 u:=by
  have hp:2<=dot (1,B.SP l) u:=by simpa[dot,om] using A.projection l
  apply Ln hp ((LA _).t ((DB _ _).t _));apply mulR _ (l1Nn _);rw[l1,abs_one]
  exact add_le_add_right (B.sB l) _
 have hi:=hm (C.map u);rw[ContinuousLinearEquiv.symm_apply_apply] at hi;rw[Di (by positivity),Mc,mA,mA]
 exact hu.t (mulL
  (hi.t (mulL ht hM.le)) (by positivity))
lemma spU:∃c:R,0<c∧∀l,B.lV D l->(Y.ph C).speed l<=c:=by
 let⟨M,hM,hm⟩:=oB C.map;have he:=mP S;have hp:=S.th
 refine⟨M*((MH L a)⁻¹*(1/PH.threshold L δ)),by positivity,fun l hl=>?_⟩
 apply Ln (LA _) ((l1X (C.map (B.dir D l))).t ((hm _).t _));apply mulL _ hM.le
 rw[dir,l1Scl,ao (inv_pos.2 he)];apply mulL _ (inv_pos.2 he).le;change|B.wx D l|+|B.wy D l|<=_
 linarith only[A.ri.good.lB hl]
lemma Gm:(Y.ph C).Ge:=⟨Y.oZ,Y.sP C,fun l=>Prod.ext rfl (Y.Oi C l),Y.spL C,Y.spU C,(fun t ht=>by
   apply Metric.tendsto_nhds.2;intro ε hε
   apply A.global (fun q n=>dist (Y.scale A q (t*n)/Y.scale A q n) (t:R)<ε)
   exact fun q T h=>Metric.tendsto_nhds.1 (by
    let⟨C⟩:=Y.ch A;let p:=fun n=>A.Gd (q n) (t*T n)
    have hl:=(Y.AL C h (by
     apply((h.gR (T':=fun n=>t*T n)
      (.fa fun _=>np _ ht)).taL.const_smul (t:R)).congr'
     exact .fa fun n=>by
      dsimp only[SL]
      rw[cM,sS,mul_inv,mul_inv_cancel_left₀ (by positivity:(t:R)≠0)])).fst_nhds
    rw[Mp,Prod.smul_fst,sQ,C.unit,mo] at hl;apply hl.congr'
    exact .fa fun n=>by dsimp only[AA,view,Prod.smul_fst,sQ];rw[iq];rfl) _ hε),fun K _ hε=>Y.glA C K hε⟩
def FC(Y:B.Dw)(A:AN B G)(q:Index)(T:N):Prop:=∀p:B.Nd,p.1=q->∀(u:Vec)(b:R),l1 u=1->|b|<=1->¬∀z:B.Nd,0<=dot (Y.AA A q T z-Y.AA A q T p) (b•B.SL q T z-u)
lemma prF(h:A.PR q T):∀ᶠ n in U,Y.FC A (q n) (T n):=by
 obtain⟨C⟩:=Y.ch A;by_contra he
 let E:=fun n (v:B.Nd×Vec×R)=>v.1.1=q n∧l1 v.2.1=1∧|v.2.2|<=1∧∀z:B.Nd,0<=dot (Y.AA A (q n) (T n) z-Y.AA A (q n) (T n) v.1)
   (v.2.2•B.SL (q n) (T n) z-v.2.1)
 let v:=fun n=>Classical.epsilon (E n);let p:=fun n=>(v n).1;let u:=fun n=>(v n).2.1;let b:=fun n=>(v n).2.2
 have hh:∀ᶠ n in U,E n (v n):=by
  filter_upwards[Ultrafilter.eventually_not.2 he] with n hn;unfold FC at hn
  push Not at hn;obtain⟨p,hp,u,b,hu,hb,hv⟩:=hn;exact Classical.epsilon_spec (p:=E n) ⟨(p,u,b),hp,hu,hb,hv⟩
 have hp:=Y.AL C h ((by
  apply tendsto_of_l1;intro ε hε
  filter_upwards[h.positive,(hh.m fun _ hn=>hn.1),(TO.1 h.Eh).2 _ hε] with n ht hn hk
  rw[bZ,SL,←hn,l1Scl,ao (inv_pos.2 ht),iq];exact(dd (B.eE _) ht.le).t hk.le))
 rw[map_zero] at hp;have hu:=vL (x:=u) (hh.m fun _ hn=>hn.2.1.le)
 have hb:=lI (f:=b) (hh.m fun _ hn=>hn.2.2.1)
 have hz:limit u=limit b•(0:Vec):=by
  apply unT C.map.symm;intro e;rw[za];obtain⟨Z⟩:=h.pA (C.map.symm e)
  have he:=(Y.AL C h Z.tgt).sub hp;rw[ContinuousLinearEquiv.apply_symm_apply,bZ] at he
  apply gf (tD he ((hb.smul Z.tgt).sub hu));exact hh.m fun n hn=>hn.2.2.2 (Z.node n)
 have hu':l1 (limit u)=1:=Tu
  (tendsto_l1 hu) Tc (hh.m fun _ hn=>hn.2.1)
 rw[hz,smul_zero,l1Zero] at hu';exact zO hu'
end Dw
end
variable(B:RD S)
def eP(l:B.Ca)(p:B.Nd)(n:N):Vec:=(S.pH n).site (B.Lq l n) (B.raw p n).1
def EV(s:N->R)(l:B.Ca)(p:B.Nd)(n:N):Vec:=my (B.raw B.center n) (s n) (B.eP l p n)
def ek(l:B.Ca)(p:B.Nd)(n:N):Vec:=(S.pH n).rank (B.eP l p n)
lemma evM{s}(hs:∀n,0<s n)(l)(p z)(n):0<=dot (B.rV s z n-B.EV s l p n) (B.rank z n-B.ek l p n):=by
 rw[rW,(show B.EV s l p n=(s n)⁻¹•(B.eP l p n-B.raw B.center n) from by ext<;>simp[EV,my,iq]),←Ss,uu,dL]
 apply mN (inv_pos.2 (hs n)).le;rw[show ∀x y,dot x y=dot y x from fun x y=>by simp only[dot,Mc]]
 exact Ln (mN (S.pH n).NN
  (by positivity)) ((S.pH n).Tg (B.eP l p n) _
  ((S.pH n).Hz _ (B.zM p n)) ((S.pH n).Hz _ (B.zM z n)))
def aw(q:Index)(n:N):Vec:=La (MH L a) (B.base n+q)
lemma AK(q){T:N}(_ht:0<(T:R))(z):Lf (fun n=>(MH L a*(T:R))⁻¹•(B.rank z n-B.aw q n)) U
   (𝓝 (B.SL q T z)):=by
 have he:B.SL q T z=(MH L a*(T:R))⁻¹•(B.u z-La (MH L a) q):=by
  have hh:La (MH L a) q=MH L a•iR q:=rfl
  rw[SL,CP,hh,mul_inv,Mc,←sS,Ss (MH L a)⁻¹,iV (mP S).ne']
 rw[he]
 have hx:=((B.Rk z).sc (La (MH L a) q)).const_smul
  (MH L a*(T:R))⁻¹
 simpa[lK,aw,ltd,sub_sub] using hx
namespace Dw
variable{B}{D:S.Data}{G:SH D.tS}{A:AN B G}{Y:B.Dw}{T:N}{p:B.Nd}(hf:Y.FC A p T)(ht:0<(T:ℝ))(hs:0<Y.scale A p T)
include hf ht hs
lemma FC.vb
  {l}(h:(Y.X p).2=B.SP l*(Y.X p).1+Y.offset l):
  ∀ᶠ n in U,(S.pH n).Nr (MH L a) (MH L a*T) (B.Lq l n) (B.base n+p):=by
 obtain⟨s,hpos,hlim,hX⟩:=Y.source;let t:=MH L a*(T:R);let d:=fun n=>B.ek l p n-B.aw p n
 let c:=fun n=>(l1 (d n))⁻¹;let b:=fun n=>c n*t;let u:=fun n=>c n•d n;have hp:0<t:=MP (mP S) ht;by_contra he
 have hd:∀ᶠ n in U,t<l1 (d n):=by
  filter_upwards[Ultrafilter.eventually_not.2 he] with n hn
  exact ln fun hk=>hn ⟨_,(S.pH n).Hz _ (B.zM p n),hk⟩
 have hc:∀ᶠ n in U,0<c n:=hd.m fun _ hn=>inv_pos.2 (hp.trans hn)
 have heq:∀ᶠ n in U,l1 (u n)=1:=by filter_upwards[hc,hd] with n hn hk;unfold u;rw[l1Scl,ao hn];grind
 have hb:∀ᶠ n in U,|b n|<=1:=by filter_upwards[hd,hc] with n hn hk;unfold b;rw[ao (MP hk hp)];bound
 have hu:=vL (heq.m fun _ hn=>hn.le);have hv:=lI hb
 apply hf p rfl (limit u) (limit b)
  (Tu (tendsto_l1 hu) Tc heq)
  (Lt hv.abs hb)
 intro z
 have hw:=(hX z).sub ((by
  let z:=(B.rep l).1;let m:=fun n=>(S.pH n).SP (B.Lq l n) (B.raw z n).1
  have hm:Lf m U (𝓝 (B.SP l)):=by
   have hh:=B.laS (B.rep l).1 (B.rep l).2
   have he:B.ra (B.rep l).1 (B.rep l).2=l:=B.cR l;rw [he] at hh;exact hh
  let dx:=fun n=>((B.raw p n).1-(B.raw z n).1)/s n;let dy:=fun n=>((B.eP l p n).2-(B.raw z n).2)/s n
  have hx:Lf dx U (𝓝 ((Y.X p).1-(Y.X z).1)):=by
   simpa only [rV,my,←SD,uu] using
    (hX p).fst_nhds.sub (hX z).fst_nhds
  have hb:=(hlim.cm L).mul (hx.pow 2);rw [mul_zero,zero_mul] at hb
  have hy:Lf dy U (𝓝 (B.SP l*((Y.X p).1-(Y.X z).1))):=by
   apply AN.CR (hm.mul hx) hb
   filter_upwards [B.iI (B.Np l)] with n hn
   have hh:=(S.pH n).taylor _ (B.BM l n)
    (B.raw z n).1 (B.raw p n).1 ((S.pH n).Hz _ (B.zM z n))
    ((S.pH n).Hz _ (B.zM p n))
   change (S.pH n).graph (B.Lq l n) (B.raw z n).1=(B.raw z n).2 at hn;rw [hn] at hh
   dsimp only [dy,dx,m,eP,Gh.site];rw [←Md,←SD,av,ao (hpos n)]
   exact (dd hh (hpos n).le).t (lq (by have hh:=hpos n;field_simp))
  have hv:=hy.add (hX z).snd_nhds
  have he:B.SP l*((Y.X p).1-(Y.X z).1)+(Y.X z).2=(Y.X p).2:=by rw [h,offset];unfold z;ring
  rw [he] at hv
  have hk:Lf (fun n=>(B.EV s l p n).2) U (𝓝 (Y.X p).2):=by
   simpa only [dy,rV,my,←add_div,sub_add_sub_cancel,EV] using hv
  exact (hX p).fst_nhds.prodMk_nhds hk))
 have hx:=hw.const_smul (Y.scale A p T)⁻¹;have hr:=(hv.smul (B.AK p ht z)).sub hu;have hl:=tD hx hr
 have hy:Y.AA A p T z-Y.AA A p T p=
   (Y.scale A p T)⁻¹•(Y.X z-Y.X p):=by
  rw [AA,AA,view,view,←Ss,uu]
 rw [hy];apply gf hl;filter_upwards [hc] with n hn
 change 0<=dot ((Y.scale A p T)⁻¹•(B.rV s z n-B.EV s l p n))
  ((c n*t)•t⁻¹•(B.rank z n-B.aw p n)-
   c n•(B.ek l p n-B.aw p n))
 rw [sS,mA,mZ hp.ne',mo,←Ss,
  uu,dL,dh]
 exact mN (inv_pos.2 hs).le (mN hn.le (B.evM hpos l p z n))
lemma FC.count
  (I:FS B.Ca)
  (h:∀l∈I,(Y.X p).2=B.SP l*(Y.X p).1+Y.offset l):∀ᶠ n in U,#I<=(S.pH n).vb (MH L a) (MH L a*T)
   ((S.pH n).sI (B.z p n)):=by
 filter_upwards[(by
  have he(l k:B.Ca):∀ᶠ n in U,B.Lq l n=B.Lq k n->l=k:=by
   by_cases hh:l=k
   ·exact .fa fun _ _=>hh
   ·exact(B.lb hh).m (by grind)
  filter_upwards[(ef I.finite_toSet).2 fun l _=>(ef I.finite_toSet).2 fun k _=>he l k] with n hn
  tauto),((ef I.finite_toSet).2 fun l hl=>hf.vb ht hs (h l hl)),B.record p] with n hn hk hp
 rw[←hp];exact cI _ (fun l hl=>mf.2 ⟨B.BM l n,hk l hl⟩) hn
end Dw
end RD
namespace PH
open RD
variable{L a δ:ℝ}(S:PH L a δ)
def vA(T n:N)(p:S.Si n):N:=(S.pH n).vb (MH L a) (MH L a*T) ((S.pH n).sI p)
def trcC(L a δ:R)(T:N):=(Gh.nB L (MH L a) (MH L a*T):R)/δ
def trS(T j:N):Mask S.Si:=fun n p=>((dY j)^2)⁻¹<(S.vA T n p:R)
def traceCls(T j:N):Mask S.CS:=S.Lk (S.trS T j)
def TT(r:Ro S.CS):Prop:=∀T:N,∀ᶠ j in aT,∃c:R,|c|<=dY j∧Hm (fun p=>gate (os S.pl r (S.traceCls T j) p)) c
lemma yT:TY S.TT:=TY.nat fun T=>spr S.pl (S.traceCls T)
  (show 0<=trcC L a δ T from dn (CN _) S.positive.le) fun j=>by
   filter_upwards with n;rw[traceCls,S.fk]
   apply(mO (fN _) (S.fra n)).t;have hp:=dP j
   apply(fm (by bound)
    (by simp) (fun _ hx=>hx.le)).t
   rw[div_inv_eq_mul]
   exact mulR ((by
    let f:=fun p:S.Si n=>(S.pH n).sI p
    have hf:Ij f:=fun p q he=>Subtype.ext ((S.pH n).Ii p.2 q.2 he)
    have he:=(S.pH n).sv (mP S) (MH L a*T) (univ.image f);rw[sum_image hf.injOn] at he
    change ∑p,S.vA T n p<=_ at he;have hn:=S.positive;have hh:(0:R)<Fintype.card (S.Si n):=by positivity
    rw[Fintype.expect_eq_sum_div_card,trcC,dD hh hn,←Nat.cast_sum]
    apply Ln (mulR (Cl (α:=R)|>.mpr he) hn.le);rw[cM,Nat.cast_pow,mA,Mc _ δ];apply mulL _ (CN _)
    simpa only[Si,cD,Gh.n] using S.dense n)) (sN _)
lemma tM{r}(hr:S.TT r)(K T){ε}(hε:0<ε):∃j:N,∀ᶠ R in U,(#((box 0 (K*R)).filter (os S.pl r (S.traceCls T j))):ℝ)
   <=ε*(R:ℝ)^2:=by
 have hh:=dZ.cm (8*((K:ℝ)+1)^2);rw[mul_zero] at hh
 let⟨j,⟨c,hc,hm⟩,hj⟩:=((hr T).and ((TO.1 hh).2 _ hε)).exists;refine⟨j,?_⟩
 filter_upwards[(Sw.eU (fun _=>gA _) hm.1 hc (dP j) K).fm UL]
  with R hn
 rw[gs] at hn;nlinarith
end PH
namespace RD
variable{L a δ:ℝ}{S:PH L a δ}{B:RD S}
namespace Dw
variable{D:S.Data}{G:SH D.tS}{A:AN B G}{q:N->Index}{T:N->N}(Y:B.Dw)(C:Ch A)
lemma sparse(hr:S.TT B.root):(Y.ph C).Spr:=by
 intro K ε hε
 obtain⟨T,ht⟩:=(Et.1 ((A.Ot (fun q T=>(0:ℝ)<T∧0<Y.scale A q T∧Y.FC A q T)
   (fun _ _ h=>h.positive.and ((Y.Ps h).and (Y.prF h))) K)) _ (Hp hε)).exists
 obtain⟨j,hj⟩:=S.tM hr K T (Hp hε);let M:=⌈((dY j)^2)⁻¹⌉₊;let GD:=fun q=>(0:ℝ)<T∧0<Y.scale A q T∧Y.FC A q T
 let MY:=os S.pl B.root (S.traceCls T j);refine⟨M,?_⟩;filter_upwards[ht,hj] with R hn hk
 let W:=(box 0 (K*R)).filter (fun q=>¬GD q)∪(box 0 (K*R)).filter MY;let E:FS B.Nd:=W.subtype _
 refine⟨E,?_,?_⟩
 ·have he:#E<=#W:=(by grind)
  apply Ln (Cl.2 (he.t (card_union_le _ _)));grind
 ·intro p hp hE r I
  have hu:p.1∉W:=(by grind);have hg:GD p:=(by grind);have hm:¬MY p:=(by grind)
  have hh:=Ultrafilter.eventually_not.2
   (mt (B.oA (S.trS T j) p).2 hm)
  let V:=I.filter fun l=>B.SP l=B.SP (B.ra p r)∧Y.offset l=Y.offset (B.ra p r)
  have hc:=hg.2.2.count (p:=p) hg.1 hg.2.1 V (by
   intro l hl;obtain⟨_,hs,ho⟩:=mf.1 hl;rw[hs,ho]
   exact Y.inc p r)
  obtain⟨n,hv,he⟩:=(hc.and hh).exists;have hle:(S.vA T n (B.site p n):ℝ)<=((dY j)^2)⁻¹:=not_lt.1 he
  exact hv.t (Cl (α:=ℝ)|>.mp (hle.trans (lC _)))
end Dw
lemma RH.ph{D}{G:SH D.tS}
  (h:B.RH G)(ht:S.TT B.root):∃P:B.Ph D,P.Ge∧P.Spr∧∀J K:N,∀ε:R,0<ε->∀ᶠ t in Ty J,P.AU t.2.2 t.1 K ε:=by
 let⟨A⟩:=h.anchor;let⟨Y⟩:=B.drw A;let⟨C⟩:=Y.ch A
 exact⟨Y.ph C,Y.Gm C,Y.sparse C ht,fun J K _ hε=>Y.tyA C J K hε⟩
end RD
end FL.FR
end
section
open Filter Topology EuclideanGeometry
open scoped Classical BigOperators
namespace FL.FR
open Ay Average PH.Data
variable{L a δ:ℝ}{S:PH L a δ}{D:S.Data}(G:SH D.tS)
def Fw(j:N):Vl S.Fg:=fun n x=>gate (BS G j n x.1)
lemma wB(j):∀ᶠ n in U,(𝔼 x,Fw G j n x)<=4*(dY j)^2:=by
 filter_upwards[G.rR j] with n hn
 apply Ln _ (mulL hn (show(0:R)<=4 by norm_num));let f:=fun x=>gate (bF G j n x);change _<=4*𝔼 x,f x
 rw[←rU f];apply EE;intro x _;have hf (i:F4)(_:i∈univ):0<=f (x.1,i):=gA _;change gate (BS G j n x.1)<=_
 by_cases h:BS G j n x.1
 ·rw[gO h]
  let⟨i,hi⟩:=h;exact(gO hi).ge.t (oS hf (mem_univ i))
 ·rw[Go h]
  exact sum_nonneg hf
def Ef(π:PE S.Fg)(r:Ro S.Fg):Prop:=∀ᶠ j in aT,∀k,∀ᶠ n in U,shift (π n) k (Fw G j n) (r n)<=dY j
lemma cln(π):TY (Ef G π):=by
 let A (j:N):Mask S.Fg:=fun n x=>dY j< maximal (π n) n (Fw G j n) x
 have hh (j):∀ᶠ n in U,Fq (A j n)<=4*dY j:=by
  filter_upwards[wB G j] with n hn
  apply(frM (π n) n (dP j) (fun _=>gA _)).t;rw[Di (dP j),mA,←sq];exact hn
 apply(TY.tail (A:=A) (C:=4) (by norm_num) hh).mono;intro r hr;filter_upwards[hr] with j hj;intro k
 filter_upwards[hj,(EG k).fm UL] with n hn hk;exact(lx _ hk _ _).t (lN hn)
def Ce(r:Ro S.CS):Prop:=∀p:Index,S.aV (S.atIdx r p)->∀i,let x:=S.oF i (S.atIdx r p)
  Ef G S.shift x∧Ef G (inv S.shift) x
lemma chn:TY (Ce G):=S.tE ((cln G S.shift).and (cln G (inv S.shift)))
end FL.FR
end
open EuclideanGeometry Filter Topology
open scoped Classical BigOperators
namespace FL.FR
open Ay
namespace Ay
variable{Ω:N->Type*}[∀n,fT (Ω n)][∀n,Nonempty (Ω n)](T:Pl Ω){P:Ro Ω->Prop}
structure Shl(T:Pl Ω)(P:Ro Ω->Prop)(r:Ro Ω):Prop where
 masks:∃A:N->Mask Ω,(∀j s,¬os T s (A j) (0,0)->P s)∧∀ᶠ j in aT,∃c:R,|c|<=dY j∧Hm (fun p=>gate (os T r (A j) p)) c
omit [∀n,fT (Ω n)][∀n,Nonempty (Ω n)] in
lemma obZ(s)(A):os T s A (0,0)↔∀ᶠ n in U,A n (s n):=by trivial
def Ly(T:Pl Ω)(P:Ro Ω->Prop):N->Ro Ω->Prop
 | 0=>P
 |n+1=>Shl T (Ly T P n)
def Pv(T:Pl Ω)(P:Ro Ω->Prop)(r:Ro Ω):Prop:=∀n:N,Ly T P n r
lemma TY.pV(h:TY P):TY (Pv T P):=by apply TY.nat;intro n;induction n with
 |zero=>exact h
 |succ n ih=>exact(by
  choose A ha hs using fun j=>ih _ (sq_pos_of_pos (dP j))
  have he:=spr T A zl fun j=>by simpa[om] using ha j
  apply he.mono;intro r hr;refine⟨A,?_,hr⟩;intro j s hn
  rw[obZ] at hn;exact hs j s (Ultrafilter.eventually_not.2 hn))
omit [∀n,fT (Ω n)][∀n,Nonempty (Ω n)] in
lemma Pv.base{T}{r}(h:Pv T P r):P r:=h 0
def SpL(T:Pl Ω)(r:Ro Ω)(A:N->N->Mask Ω):Prop:=∀k,∀ᶠ j in aT,∃c:R,|c|<=dY j∧Hm (fun p=>gate (os T r (A k j) p)) c
omit [∀n,fT (Ω n)][∀n,Nonempty (Ω n)] in
lemma Pv.list{T}{r}(h:Pv T P r):∃A:N->N->Mask Ω,SpL T r A∧∀s,(∀k,∃j,¬os T s (A k j) (0,0))->Pv T P s:=by
 choose A ha hs using fun k=>(show Shl T (Ly T P k) r from h (k+1)).masks;refine⟨A,hs,?_⟩;intro s hu k
 let⟨j,hj⟩:=hu k;grind
end Ay
namespace RD
open PH.Data
variable{L a δ:ℝ}{S:PH L a δ}{D:S.Data}(G:SH D.tS)
def Initial(r:Ro S.CS):Prop:=(S.TT r∧Ce G r)∧∀h:S.aV r,let B:RD S:=⟨r,h⟩
  B.se D B.center->B.RH G
lemma tyI:TY (Initial G):=by
 have hm:=tyM S.pl D.mC
 have ht:=S.Te ((by
  apply TY.tail (C:=4) (by norm_num);intro j;filter_upwards[bdB G j] with n hn
  exact hn.t (mulL
   (by rw[sq];exact Mo (dP j).le (dO j)) (by norm_num))))
 have hs:=spr S.pl (BC G) (by norm_num:(0:R)<=4) (PH.Data.bdB G)
 have hr:=TY.all (fun q:QA=>TY.nat (fun k=>TY.nat
  (fun j=>tyM S.pl (pattern G q k j))))
 have hg:=S.tE D.TG;apply((S.yT.and (chn G)).and (hg.and (hm.and (hr.and (ht.and hs))))).mono
 rintro r ⟨hv,hg',hm',hr',ht',hs'⟩;refine⟨hv,?_⟩;intro h B hc
 refine⟨⟨fun i=>hg' i.1.1 i.1.2 i.2,hc⟩,hm',hr',?_,hs'⟩;intro p;filter_upwards[ht' p] with j hj
 exact Ultrafilter.eventually_not.1 hj
structure Admissible(B:RD S):Prop where
 se:B.se D B.center
 pV:Pv S.pl (Initial G) B.root
lemma adm:∃B:RD S,Admissible G B:=by
 obtain⟨B,h,p⟩:∃B:RD S,B.GD D∧(Pv S.pl (Initial G)) B.root:=by
  let⟨r,⟨hr,hg⟩,ha,hc⟩:=D.root ((TY.pV S.pl (tyI G)).and (S.tE D.TG));let B:RD S:=⟨r,ha⟩
  refine⟨B,⟨fun i=>hg i.1.1 i.1.2 i.2,?_⟩,hr⟩
  have he:=by funext n;change S.read n (S.pl.translate (0,0) n (r n))=_;rfl
  trivial
 exact⟨B,h.origin,p⟩
namespace Admissible
variable{G}{B:RD S}(h:Admissible G B)
include h in
lemma ri:B.RH G:=h.pV.base.2 B.oc h.se
include h in
abbrev trace:=h.pV.base.1.1
end Admissible
end RD
def rh(p:Index):N:=p.1.natAbs+p.2.natAbs
lemma EH(p q):p+q∈box p (rh q):=by rw[mem_box,rh];simp only[Prod.fst_add,Prod.snd_add,CA];omega
lemma bxS(p){q}{k}(h:q∈box (0,0) k):p+q∈box p k:=by rw[mem_box] at h⊢;simp;omega
namespace Wn
variable(J:N)
def wd(n:N):=(J+1)*n
abbrev CS(n:N):=Tr (wd J n)
def pl:Pl (CS J):=Ou (wd J)
def embed(n:N):=tl (wd J n)
def decode(n:N)(x:CS J n):Index:=Classical.epsilon (fun q=>q∈box (0,0) (wd J n)∧embed J n q=x)
lemma inner(n):box (0,0) (J*n)⊆box (0,0) (wd J n):=bm (NM _ (Nat.le_succ J))
abbrev dcd{n}{p}(h:p∈box (0,0) (wd J n)):=by
 have hh:decode J n (embed J n p)∈box (0,0) (wd J n)∧embed J n (decode J n (embed J n p))=embed J n p:=Classical.epsilon_spec (p:=fun q=>q∈box (0,0) (wd J n)∧embed J n q=embed J n p) ⟨p,h,rfl⟩
 exact tJ _ hh.1 h hh.2
def cE(r:Ro (CS J))(n:N):=decode J n (r n)
def IN(r:Ro (CS J)):Prop:=∀ᶠ n in U,cE J r n∈box (0,0) (J*n)∧embed J n (cE J r n)=r n
lemma shift{r}(h:IN J r)(x:Index):∀ᶠ n in U,decode J n ((pl J).translate x n (r n))=cE J r n+x:=by
 filter_upwards[h,(EG (rh x)).fm UL] with n hn hk
 have he:(pl J).translate x n (r n)=embed J n (cE J r n+x):=by rw[pl,oU,←hn.2,embed,iD]
 rw[he];apply dcd;apply bm _ (ma (EH _ x) hn.1);unfold wd;grind
def event(E:N->FS Index):Mask (CS J):=fun n x=>x∈(E n).image (embed J n)
lemma eve(E)(n):Fq (event J E n)=(#((E n).image (embed J n)):R)/(2*(wd J n:R)+1)^2:=by
 rw[Fq,Fintype.expect_eq_sum_div_card,gs]
 have he:univ.filter (event J E n)=(E n).image (embed J n):=by ext x;simp[event]
 rw[he,car];simp
structure Pp(E:N->FS Index):Prop where
 inside:∀ᶠ n in U,E n⊆box (0,0) (J*n)
 dense:∃η:R,0<η∧∀ᶠ n:N in U,η*(n:R)^2<=#(E n)
section
variable{J}{E:N->FS Index}
lemma Pp.select(h:Pp J E){P}(hp:TY P):∃r:Ro (CS J),P r∧IN J r∧∀ᶠ n in U,cE J r n∈E n:=by
 obtain⟨η,hη,hf⟩:∃η:R,0<η∧∀ᶠ n in U,η<=Fq (event J E n):=by
  let⟨η,hη,hh⟩:=h.dense
  refine⟨η/(2*((J:R)+1)+1)^2,by positivity,?_⟩;filter_upwards[hh,h.inside,(EG 1).fm UL] with n hn hi ht
  have hinj:Set.InjOn (embed J n) ↑(E n):=(tJ _).mono (show ↑(E n)⊆↑(box (0,0) (wd J n)) from hi.t (inner J n))
  rw[eve,card_image_of_injOn hinj,dD (by positivity) (by positivity)];apply Ln _ (mulR hn (sN _));rw[mA,←mw]
  apply mulL _ hη.le;apply Pw (by positivity);have he:(1:R)<=n:=by exact_mod_cast ht
  unfold wd;grind
 let⟨r,hr,he⟩:=hp.exists _ hη hf
 have hh:∀ᶠ n in U,cE J r n∈E n∧embed J n (cE J r n)=r n:=by
  filter_upwards[he,h.inside] with n hn hi
  let⟨p,hp,hq⟩:=mG.1 hn;unfold cE;rw[←hq,dcd _ (inner _ _ (hi hp))];grind
 exact⟨r,hr,(hh.and h.inside).m (by grind),hh.m fun _ hn=>hn.1⟩
end
lemma Ex{P:N->Index->Prop}(ε)(hε:0<ε)
  (h:∀ᶠ n in U,(#((box 0 (J*n)).filter (P n)):R)<=ε*(n:R)^2):∃B:Mask (CS J),(∀ᶠ n in U,Fq (B n)<=ε)∧∀r:Ro (CS J),IN J r->(∀ᶠ n in U,¬B n (r n))->
    ∀ᶠ n in U,¬P n (cE J r n):=by
 let E:=fun n=>(box 0 (J*n)).filter (P n)
 refine⟨event J E,(by
  filter_upwards[h] with n hn;rw[eve,Di (by positivity)]
  apply Ln (Cl.2 card_image_le) (hn.t _);apply mulL _ hε.le;apply Pw (by positivity)
  have he:(n:R)<=wd J n:=by exact_mod_cast np n (SU J)
  linarith),?_⟩
 intro r hi hr;filter_upwards[hr,hi] with n hn ht;exact fun hp=>hn (mG.2 ⟨_,mf.2 ⟨ht.1,hp⟩,ht.2⟩)
abbrev sparse{Ω:N->Type*}{T:Pl Ω}{r:Ro Ω}{A}
  (h:SpL T r A):=by
 suffices TY (fun s:Ro (CS J)=>∀k,IN J s->∃j,∀ᶠ n in U,¬os T r (A k j) (cE J s n)) by
  exact this.mono fun _ hs hi k=>hs k hi
 apply TY.nat
 intro k ε hε
 have hh:=dZ.cm (8*((J:R)+1)^2)
 rw[mul_zero] at hh
 let⟨j,⟨c,hc,hm⟩,hj⟩:=((h k).and ((TO.1 hh).2 _ hε)).exists
 have he:∀ᶠ n in U,(#((box 0 (J*n)).filter (os T r (A k j))):R)<=ε*(n:R)^2:=by
  filter_upwards[(Sw.eU (fun _=>gA _) hm.1 hc (dP j) J).fm UL]
   with n hn
  rw[gs] at hn
  nlinarith
 let⟨B,hB,hb⟩:=Ex J (P:=fun _=>os T r (A k j)) ε hε he
 exact⟨B,hB,fun s hs hi=>⟨j,hb s hi hs⟩⟩
def Mi(f:Index->R)(k:N)(p:Index):=∀x∈box 0 k,¬0<f (p+x)
lemma fe{f:Index->R}{c}(h:Hm f c)(hc:0<c)
  {ε}(hε:0<ε):∃k:N,∀ᶠ n in U,(#((box 0 (J*n)).filter (Mi f k)):R)<=ε*(n:R)^2:=by
 let t:=ε*c/(8*((J:R)+1)^2);have ht:0<t:=by positivity
 let⟨k,_,d,hd,hm⟩:=h.2 _ ht;refine⟨k,?_⟩
 filter_upwards[(Sw.eU (fun _=>An _) hm hd.le ht J).fm UL]
  with n hn
 have he:8*((J:R)+1)^2*t=ε*c:=dc _ (by positivity);rw[he,uL] at hn;rw[←gs,←mul_le_mul_iff_left₀ hc,SM]
 apply Ln _ hn;apply su;intro p _;by_cases hp:Mi f k p
 ·rw[gO hp,om]
  exact(by linarith only[(show rf f k p<=0 from by
   unfold rf Rg;rw[ee]
   apply div_nonpos_of_nonpos_of_nonneg _ (CN _);apply sum_nonpos;intro b hb;rw[ee]
   apply div_nonpos_of_nonpos_of_nonneg _ (CN _);apply sum_nonpos;intro a ha;change f (((a:ℤ),(b:ℤ))+p)<=0
   rw[Ad]
   exact not_lt.1 (hp _ (Rb k (me.2 (by simp at ha hb;omega)))))]:c<=-(rf f k p-c)).t (neg_le_abs _)
 ·rw[Go hp,zero_mul]
  exact An _
lemma seen{f:Index->R}{c}(h:Hm f c)(hc:0<c):TY (fun s:Ro (CS J)=>IN J s->
   ∃x:Index,∀ᶠ n in U,0<f (cE J s n+x)):=by
 intro ε hε;let⟨k,hk⟩:=fe J h hc hε;let⟨B,hB,hb⟩:=Ex J (P:=fun _=>Mi f k) ε hε hk;refine⟨B,hB,?_⟩
 intro s hs hi;let E:=fun n x=>x∈box 0 k∧0<f (cE J s n+x);let p:=fun n=>Classical.epsilon (E n)
 have he:∀ᶠ n in U,E n (p n):=by
  filter_upwards[hb s hi hs] with n hn;unfold Mi at hn;push Not at hn
  exact Classical.epsilon_spec (p:=E n) hn
 let⟨x,hx⟩:=sT p (he.m fun _ hn=>hn.1);exact⟨x,(he.and hx).m fun _ hn=>hn.2 ▸ hn.1.2⟩
end Wn
namespace Ay
variable{Ω:N->Type*}[∀n,Nonempty (Ω n)]
lemma trTe{ι:Type*}[Countable ι][Nonempty ι]
  (T)(r)(A:ι->Mask Ω)(q:N->Index):∃s:Ro Ω,∀i x,os T s (A i) x↔∀ᶠ n in U,os T r (A i) (q n+x):=Planar.moveLimit T.translate T.translate_add r A q
end Ay
namespace PH.Data
variable{L a δ:ℝ}{S:PH L a δ}(D:S.Data)
def alive(i:F4):Mask S.CS:=fun n x=>D.keep.mask n (S.read n x,i)
def smS(S:PH L a δ)(d:Index)(i:F4):Mask S.CS:=fun n x=>label (F:=S.fam n) (S.read n x,i)=label (F:=S.fam n) (S.read n (S.pl.translate d n x),i)
def lE(i:F4)(c:Fin 3)(a:ℚ):Mask S.CS:=fun n x=>D.attrs n (S.read n x) i c<(a:R)
abbrev Code:=Bool ⊕ F4 ⊕ (Index×F4) ⊕ (F4×Fin 3×ℚ) ⊕ (N×N)
def pb(A:N->N->Mask S.CS):Code->Mask S.CS
 | .inl false=>S.oc
 |.inl true=>D.mC
 |.inr (.inl r)=>D.alive r
 |.inr (.inr (.inl (d,r)))=>smS S d r
 |.inr (.inr (.inr (.inl (r,c,t))))=>D.lE r c t
 |.inr (.inr (.inr (.inr (k,j))))=>A k j
end PH.Data
namespace RD
variable{L a δ:ℝ}{S:PH L a δ}{B B':RD S}{D:S.Data}{G:SH D.tS}{q:N->Index}
open PH.Data
def lk(B:RD S)(B':RD S)(q:N->Index)(M:Mask S.CS):Prop:=∀x:Index,os S.pl B'.root M x↔∀ᶠ n in U,os S.pl B.root M (q n+x)
structure Transport(B B':RD S)(G:SH D.tS)(q:N->Index):Prop where
 source:Admissible G B
 target:Admissible G B'
 aV:lk B B' q S.oc
 mr:lk B B' q D.mC
 lV:∀i,lk B B' q (D.alive i)
 aE:∀d i,lk B B' q (smS S d i)
 lE:∀i c t,lk B B' q (D.lE i c t)
lemma Admissible.transport(h:Admissible G B)(J):TY (fun r:Ro (Wn.CS J)=>Wn.IN J r->(∀ᶠ n in U,os S.pl B.root D.mC (Wn.cE J r n))->∃B':RD S,Transport B B' G (Wn.cE J r)):=by
 let⟨A,hA,hp⟩:=h.pV.list;apply(Wn.sparse J hA).mono;intro r hr hi hm
 let⟨s,hs⟩:=trTe S.pl B.root (D.pb A) (Wn.cE J r)
 have he:=by
  apply(hs (.inl true) (0,0)).2;filter_upwards[hm] with n hn
  rw[show(0,0)=(0:Index) from rfl,add_zero];exact hn
 let B':RD S:=⟨s,(by rw[obZ] at he;exact he.m fun _ hn=>hn.1)⟩
 exact⟨B',h,(by
  refine⟨((B'.oA D.se B'.center).1 he),hp s ?_⟩;intro k;let⟨j,hj⟩:=hr hi k;refine⟨j,?_⟩
  intro he;let⟨n,h1,h2⟩:=(((hs (.inr (.inr (.inr (.inr (k,j))))) (0,0)).1 he).and hj).exists
  rw[show(0,0)=(0:Index) from rfl,add_zero] at h1
  trivial),hs (.inl false),hs (.inl true),fun i=>hs (.inr (.inl i)),fun d i=>hs (.inr (.inr (.inl (d,i)))),fun i c t=>hs (.inr (.inr (.inr (.inl (i,c,t)))))⟩
def CY(B:RD S)(q:N->Index)(x:Index)(n:N):B.Nd:=if h:S.aV (S.atIdx B.root (q n+x)) then⟨q n+x,h⟩ else B.center
namespace Transport
variable(H:Transport B B' G q)
include H in
lemma copy(p:B'.Nd):∀ᶠ n in U,(B.CY q p n).1=q n+p:=by
 have hh:∀ᶠ n in U,S.aV (S.atIdx B.root (q n+p)):=(H.aV p).1 p.2;filter_upwards[hh] with n hn;rw[CY,Dp hn]
include H in
lemma Iv{x}(h:¬S.aV (S.atIdx B'.root x)):∀ᶠ n in U,¬S.aV (S.atIdx B.root (q n+x)):=Ultrafilter.eventually_not.2 (mt (H.aV x).2 h)
include H in
lemma mask(p:B'.Nd){M}(h:lk B B' q M):os S.pl B'.root M p↔∀ᶠ n in U,os S.pl B.root M (B.CY q p n):=by
 rw[h p];exact eventually_congr ((H.copy p).m (by grind))
include H in
lemma Oy(p):B'.se D p↔∀ᶠ n in U,B.se D (B.CY q p n):=by
 rw[se,←B'.oA D.se p]
 exact(H.mask p H.mr).trans
  (eventually_congr (.fa fun _=>B.oA D.se _))
include H in
lemma cY(p)(i):B'.lV D (B'.ra p i)↔∀ᶠ n in U,B.lV D (B.ra (B.CY q p n) i):=by
 rw[ra,H.target.ri.good.vf]
 exact(H.mask p (H.lV i)).trans
  (eventually_congr (.fa fun n=>(H.source.ri.good.vf (B.CY q p n,i)).symm))
lemma shared{C:RD S}(p z:C.Nd)(i:F4){d}
  (hd:d+p.1=z.1):os S.pl C.root (smS S d i) p↔C.ra p i=C.ra z i:=by
 rw[ra,ra,←C.si]
 have he (n):S.pl.translate d n (S.atIdx C.root p n)=S.atIdx C.root z n:=by
  unfold PH.atIdx
  rw[←hd,move,move,S.pl.translate_add,Equiv.Perm.mul_apply]
 apply eventually_congr
 exact .fa fun n=>by
  change label (F:=S.fam n) (S.read n (S.atIdx C.root p n),i)=label (F:=S.fam n) (S.read n (S.pl.translate d n (S.atIdx C.root p n)),i)↔_
  rw[he];rfl
include H in
lemma copy_carrier{p z}{i j}(h:B'.ra p i=B'.ra z j):∀ᶠ n in U,B.ra (B.CY q p n) i=B.ra (B.CY q z n) j:=by
 have he:i=j:=B'.SR (i:=(p,i)) (j:=(z,j)) h;subst j
 exact((show B'.ra p i=B'.ra z i↔∀ᶠ n in U,B.ra (B.CY q p n) i=B.ra (B.CY q z n) i from by
  let d:=z.1-p.1
  have hd:d+p.1=z.1:=ub _ _;rw[←shared p z i hd,H.mask p (H.aE d i)];apply eventually_congr
  filter_upwards[H.copy p,H.copy z] with n hn hk;apply shared;grind)).1 h
section
variable{C:RD S}(h:C.GD D){p:C.Nd}{i:F4}{c:Fin 3}{t:ℚ}
include C h p i c t
lemma lss
  (ht:os S.pl C.root (D.lE i c t) p):C.attr D p i c<=t:=Lt (h.Al p i c) (ht.m fun _ hn=>lF hn)
lemma Gl
  (ht:¬os S.pl C.root (D.lE i c t) p):(t:R)<=C.attr D p i c:=gf (h.Al p i c)
  ((Ultrafilter.eventually_not.2 ht).m fun _ hn=>not_lt.1 hn)
end
include H in
lemma py(p:B'.Nd)(i:F4)(c):Lf (fun n=>B.attr D (B.CY q p n) i c) U (𝓝 (B'.attr D p i c)):=by
 apply TO.2
 constructor
 ·intro a ha
  let⟨t,ht,ht'⟩:=exists_rat_btwn ha;have hh:=mt (lss H.target.ri.good (p:=p) (i:=i) (c:=c) (t:=t)) ht'.neG
  rw[H.mask p (H.lE i c t)] at hh;filter_upwards[Ultrafilter.eventually_not.2 hh] with n hn
  exact ht.te (Gl H.source.ri.good hn)
 ·intro a ha
  let⟨t,ht,ht'⟩:=exists_rat_btwn ha;have hh:=by_contra fun hn=>ht.neG (Gl H.target.ri.good hn)
  rw[H.mask p (H.lE i c t)] at hh;filter_upwards[hh] with n hn;exact LL (lss H.source.ri.good hn) ht'
include H in
lemma Cy(p:B'.Nd)(i):Lf (fun n=>B.SP (B.ra (B.CY q p n) i)) U
   (𝓝 (B'.SP (B'.ra p i))):=H.py p i 0
end Transport
end RD
namespace Ay
open TopologicalSpace
variable{Ω:N->Type*}[∀n,fT (Ω n)][∀n,Nonempty (Ω n)]{T:Pl Ω}
variable{K:Type*}[TopologicalSpace K][CompactSpace K][T2Space K][SecondCountableTopology K](T)(A:Mask Ω)(v:∀n,Ω n->K)
def tv(A:Mask Ω)(v:∀n,Ω n->K)(f:K->R):Vl Ω:=fun n x=>if A n x then f (v n x) else 0
lemma coT:TY (fun r=>∀f:C(K,R),∃c:R,Hm (T.field r (tv A v f)) c∧((∀k,0<=f k)->∀p,0<T.field r (tv A v f) p->0<c)):=Planar.observable Ω T.x T.y T.commute A v
def TF{V:Type*}[TopologicalSpace V](T:Pl Ω)(A:Mask Ω)
  (v:∀n,Ω n->V)(r:Ro Ω):Prop:=∀f:V->R,CT f->∃c:R,Hm (T.field r (tv A v f)) c∧((∀k,0<=f k)->∀p,0<T.field r (tv A v f) p->0<c)
lemma bT{V}[NA V][ProperSpace V]
  [SecondCountableTopology V](v:∀n,Ω n->V)
  {M}(hM:0<M)(h:∀n x,A n x->‖v n x‖<=M):TY (TF T A v):=by
 let W:=cB (0:V) M;have:CompactSpace W:=isCompact_iff_compactSpace.1 (iC _ _)
 let z:W:=⟨0,Metric.mem_closedBall.2 ((dist_self _).le.trans hM.le)⟩
 let u:=fun n x=>if h':A n x then(⟨v n x,by rw[show W=cB (0:V) M from rfl,mB,dz];exact h _ _ h'⟩:W) else z
 apply(coT T A u).mono;intro r hr f hf;let g:C(W,R):=⟨f∘Subtype.val,(by fun_prop)⟩
 have he:tv A u g=tv A v f:=by
  funext n x;by_cases hh:A n x
  ·simp only[tv,u,hh,if_true,Dp]
   rfl
  ·simp only[tv,hh,if_false]
 let⟨c,hc,hp⟩:=hr g;rw[he] at hc hp;exact⟨c,hc,fun hnn=>hp (fun x=>hnn x.1)⟩
end Ay
namespace RD
variable{L a δ:ℝ}{S:PH L a δ}
section
variable(B:RD S)
abbrev Kind:=Option (F4)
abbrev Bu(d:N):=F4->(Fin d->R)×(Fin 3->R)
abbrev Assignment(d:N):=B.Nd->F4->Fin d->R
variable(D:S.Data){d:N}
def SS:Kind->B.Nd->Prop
 | none,p=>B.se D p
 |some i,p=>B.lV D (B.ra p i)
def bu(v:B.Assignment d)(p:B.Nd):Bu d:=fun i=>if B.lV D (B.ra p i) then(v p i,B.attr D p i) else 0
def rB(v:B.DO d):=B.bu D (fun p i=>v (B.ra p i))
def RV(v:B.DO d)(k:Kind)(f:Bu d->R):Index->R:=B.cells fun p=>if B.SS D k p then f (B.rB D v p) else 0
structure Ms(v:B.DO d):Prop where
 bD:∃K:R,0<K∧∀l,∀j,|v l j|<=K
 law:∀k:Kind,∀f:Bu d->R,CT f->
  ∃c:R,Hm (B.RV D v k f) c∧((∀x,0<=f x)->∀p,B.SS D k p->0<f (B.rB D v p)->0<c)
variable{B D}
namespace Ph
variable(P:B.Ph D)
def project{d:N}(x:(Fin d->R)×(Fin 3->R)):Feature d:=(x.1,x.2 0,(P.A ((MH L a)⁻¹•(x.2 1,x.2 2))).1)
lemma Rj:CT (P.project (d:=d)):=by unfold project;fun_prop
lemma pe{p}{r}(v:B.DO d)
  (h:B.lV D (B.ra p r)):P.project (B.rB D v p r)=P.feature v (B.ra p r):=by
 unfold rB bu;rw[ip h];rfl
lemma lvq(v:B.DO d)(r:F4)(f):P.lv v r f=B.RV D v (some r) (fun x=>f (P.project (x r))):=by
 unfold lv RV
 congr 1;funext p;rw[SS];split
 ·exact cA f (P.pe v (by assumption)).s
 ·rfl
lemma maE(v:B.DO d)(f):P.kF v f=B.RV D v none (fun x=>f (P.project∘x)):=by
 unfold kF RV;congr 1;funext p
 rw[SS];split
 ·rename_i h
  exact cA f (funext fun i=>(P.pe v (P.good.CV h i)).s)
 ·rfl
lemma md{v:B.DO d}(h:B.Ms D v):P.Gen v:=by
 refine⟨h.bD,?_,?_⟩
 ·intro r f hf
  let g:=fun x:Bu d=>f (P.project (x r));let⟨c,hc,he⟩:=h.law (some r) g (hf.cp (P.Rj.cp (nY r)))
  refine⟨c,by rw[P.lvq];exact hc,?_⟩;intro hn l hr hl hp;let p:=(B.rep l).1
  have hh:B.ra p r=l:=by rw[←hr];exact B.cR l
  have ha:B.lV D (B.ra p r):=by rwa[hh]
  apply he (fun x=>hn _) p ha;unfold g;rwa[P.pe _ ha,hh]
 ·intro f hf
  let g:=fun x:Bu d=>f (P.project∘x);have hg:=hf.cp (continuous_pi fun i=>P.Rj.cp (nY i))
  let⟨c,hc,he⟩:=h.law none g hg;refine⟨c,by rw[P.maE];exact hc,?_⟩;intro hn p hp hv
  have hh:P.project∘B.rB D v p=P.feature v∘B.ra p:=funext fun i=>P.pe v (P.good.CV hp i)
  apply he (fun x=>hn _) p hp;grind
end Ph
lemma GD.bun(h:B.GD D)
  {K:R}(hK:0<K){v:B.Assignment d}(hv:∀p i j,|v p i j|<=K)
  (p):‖B.bu D v p‖<=K+L+1/PH.threshold L δ:=by
 let c:=K+L+1/PH.threshold L δ;have ht:=S.th;have hL:=(S.pH 0).LP;have hc:0<=c:=by positivity
 apply(PN hc).2
 intro i;rw[bu];split
 ·rename_i hi
  have hh:=h.lB hi;rw[Prod.norm_def];apply max_le
  ·apply(PN hc).2
   intro j;rw[na];grind
  ·apply(PN hc).2
   intro j;rw[na];change|B.attr D p i j|<=c;fin_cases j
   ·exact(B.sB _).t (by grind)
   ·change|B.wx D (B.ra p i)|<=c
    grind
   ·change|B.wy D (B.ra p i)|<=c
    grind
 ·rw[norm_zero]
  exact hc
end
variable{B B':RD S}{D:S.Data}{G:SH D.tS}{q:N->Index}
open PH.Data
section
variable{d J:N}{V:N->B.Assignment d}{v:B'.DO d}
def lookup(B:RD S)(x:Index):B.Nd:=if h:S.aV (S.atIdx B.root x) then⟨x,h⟩ else B.center
def wm(B:RD S)(D:S.Data)(J:N)(k:Kind):Mask (Wn.CS J):=fun n x=>S.aV (S.atIdx B.root (Wn.decode J n x))∧B.SS D k (B.lookup (Wn.decode J n x))
def wD(B:RD S)(D:S.Data){d:N}(J:N)(V:N->B.Assignment d):∀n,Wn.CS J n->Bu d:=fun n x=>B.bu D (V n) (B.lookup (Wn.decode J n x))
def eR(B:RD S)(D:S.Data){d:N}(J:N)(V:N->B.Assignment d)
  (r:Ro (Wn.CS J)):Prop:=∀k:Kind,TF (Wn.pl J) (B.wm D J k) (B.wD D J V) r
lemma GD.Er(h:B.GD D)(J)
  {K}(hK:0<K)(hv:∀n p i j,|V n p i j|<=K):TY (B.eR D J V):=by
 apply TY.all;intro k;apply bT _ _ _ (M:=K+L+1/PH.threshold L δ)
 ·have:=S.th
  have:=(S.pH 0).LP;positivity
 ·intro n x _
  exact h.bun hK (hv n) _
def Nf(B B':RD S)(D:S.Data){d:N}(q:N->Index)
  (V:N->B.Assignment d)(v:B'.DO d):Prop:=∀p:B'.Nd,∀i,B'.lV D (B'.ra p i)->
  Lf (fun n=>V n (B.CY q p n) i) U (𝓝 (v (B'.ra p i)))
namespace Transport
variable(H:Transport B B' G q)
include H in
lemma pY(k)(p:B'.Nd):∀ᶠ n in U,B.SS D k (B.CY q p n)↔B'.SS D k p:=by
 have he:B'.SS D k p↔∀ᶠ n in U,B.SS D k (B.CY q p n):=by cases k with
  |none=>exact H.Oy _
  |some i=>exact H.cY _ _
 rw[he];exact eT _
include H in
lemma yB(h:Nf B B' D q V v)(p:B'.Nd):Lf (fun n=>B.bu D (V n) (B.CY q p n)) U
   (𝓝 (B'.rB D v p)):=by
 apply tendsto_pi_nhds.2;intro i;have he:=H.pY (some i) p;unfold rB bu;by_cases hi:B'.lV D (B'.ra p i)
 ·rw[ip hi]
  have ha:Lf (fun n=>B.attr D (B.CY q p n) i) U
    (𝓝 (B'.attr D p i)):=tendsto_pi_nhds.2 (fun c=>H.py p i c)
  apply((h p i hi).prodMk_nhds ha).congr';filter_upwards[he] with n hn;rw[ip (show B.lV D _ from hn.2 hi)]
 ·rw[iG hi]
  apply Tc.congr';filter_upwards[he] with n hn;rw[iG (by tauto)]
variable{r:Ro (Wn.CS J)}
lemma md(H:Transport B B' G (Wn.cE J r))
  (h:Nf B B' D (Wn.cE J r) V v)(hi:Wn.IN J r)
  (ht:B.eR D J V r)
  (hb:∃K:R,0<K∧∀l,∀j,|v l j|<=K):B'.Ms D v:=by
 refine⟨hb,?_⟩;intro k f hf;obtain⟨c,hc,he⟩:=ht k f hf
 rw[(show(Wn.pl J).field r (tv (B.wm D J k) (B.wD D J V) f)=B'.RV D v k f from by
  funext x
  let s:=move ((Wn.pl J).translate x) r;let g:=tv (B.wm D J k) (B.wD D J V) f
  have he:∀ᶠ n in U,Wn.decode J n (s n)=Wn.cE J r n+x:=Wn.shift J hi x
  suffices Lf (sample s g) U (𝓝 (B'.RV D v k f x)) from this.limUnder_eq
  by_cases hx:S.aV (S.atIdx B'.root x)
  ·let p:B'.Nd:=⟨x,hx⟩
   have hp:∀ᶠ n in U,S.aV (S.atIdx B.root (Wn.cE J r n+x)):=(H.aV x).1 hx;have hh:=H.pY k p
   have hw:=(hf.tendsto _).cp (H.yB h p)
   have hc:B'.RV D v k f x=if B'.SS D k p then f (B'.rB D v p) else 0:=B'.ND _ p;rw[hc]
   by_cases hk:B'.SS D k p
   ·rw[ip hk]
    apply hw.congr';filter_upwards[he,hp,hh] with n hn ha hb;unfold sample g tv wm wD
    rw[hn,ip (show S.aV _∧B.SS D k (B.lookup (Wn.cE J r n+x))
     from⟨ha,hb.2 hk⟩)]
    rfl
   ·rw[iG hk]
    apply Tc.congr';filter_upwards[he,hh] with n hn hb;unfold sample g tv wm;rw[hn,iG (by tauto)]
  ·have hz:B'.RV D v k f x=0:=by rw[RV,cells,dif_neg hx]
   rw[hz];apply Tc.congr';filter_upwards[he,H.Iv hx] with n hn ha;unfold sample g tv wm;grind)] at hc he
 refine⟨c,hc,?_⟩;intro hnn p hp hf';apply he hnn p;rwa[RV,B'.ND,ip hp]
end Transport
end
structure LD(G:SH D.tS)(B:RD S){d:N}(v:B.DO d):Prop where
 root:Admissible G B
 md:B.Ms D v
 redraws:B.RR D v
 Sn:B.SN D v
 one:∃j,∀l,B.lV D l->v l j=1
 SP:∃j,∀l,B.lV D l->v l j=B.SP l
def fP(B:RD S):B.DO 2:=fun l=>![1,B.SP l]
lemma fPB(B:RD S)(l)(j:Fin 2):|B.fP l j|<=L:=by
 fin_cases j
 ·exact abs_one.le.trans (S.pH 0).one_le
 ·exact B.sB _
lemma Admissible.fPS(h:Admissible G B):B.SN D B.fP:=by
 intro θ hh;let m:=fun i=>B.SP (B.ra B.center i)
 have he (i):θ 0+m i*θ 1=0:=by simpa[fP,Fin.sum_univ_two,m] using(hh _ (h.ri.good.CV h.se i))
 have hn:m 0≠m 1:=by
  exact SZ.1 (abs_pos.1 ((S.pH 0).pos.te (B.cross (i:=(B.center,0)) (j:=(B.center,1)) (by simp))))
 have hz:θ 1=0:=by grind
 funext i;fin_cases i
 ·simpa[hz] using he 0
 ·exact hz
lemma Admissible.many(h:Admissible G B):∃E,Wn.Pp 1 E∧∀n,∀p∈E n,os S.pl B.root D.mC p:=by
 let⟨c,hc,hm⟩:=h.ri.density
 refine⟨fun n=>vs (os S.pl B.root D.mC) n n,⟨.fa fun n=>?_,c/2,Hp hc,?_⟩,fun _ _ hp=>(MV.1 hp).2⟩
 ·rw[om]
  exact fun _ hp=>Rb _ (MV.1 hp).1
 ·filter_upwards[(RM.vn hm.1 (Hp hc)).fm UL] with n hn
  grind
lemma fsL(G:SH D.tS):∃B:RD S,LD G B B.fP:=by
 let⟨B,h⟩:=adm G
 let V:N->B.Assignment 2:=fun _ p i=>B.fP (B.ra p i);let⟨E,hE,hm⟩:=h.many
 let⟨r,⟨ht,hr⟩,hi,he⟩:=hE.select ((h.transport 1).and (h.ri.good.Er (V:=V) 1 (S.pH 0).LP
  (fun _ _ _ _=>B.fPB _ _)))
 let⟨B',H⟩:=ht hi (he.m fun n=>hm n _)
 exact⟨B',H.target,H.md (by
  intro p i _;apply tendsto_pi_nhds.2;intro j;fin_cases j
  ·exact Tc
  ·exact H.Cy p i) hi hr ⟨L,(S.pH 0).LP,B'.fPB⟩,(by
   intro p _ j;fin_cases j
   ·exact rI.1 (RO B'.ra B'.SP) p
   ·exact rI.1 (dw B'.ra B'.SP) p),H.target.fPS,⟨0,fun _ _=>rfl⟩,⟨1,fun _ _=>rfl⟩⟩
section
variable{d J t:N}{v:B.DO d}{C ε:ℝ}{E:N->Set Index}{z:N->B.Nd->F4->ℝ}
lemma GN.weaken{x y}{s k}{w}{a b}
  (h:B.GN D w x s a)(hxy:y∈box x k)(hst:t+k<=s)(hab:a<=b):B.GN D w y t b:=by
 have he:box y t⊆box x s:=fun _ hp=>bm hst (ma hp hxy)
 exact⟨fun p hp hc=>(h.1 p (he hp) hc).t hab,fun p u hp hu i hi hl=>(h.2 p u (he hp) (he hu) i hi hl).t hab⟩
lemma FN.reduce{x y}{k}{w}
  (h:B.FN D v C w y (t+k) ε)(hxy:y∈box x k):B.FN D v C w x t ε:=by
 let⟨θ,hθ,hh⟩:=h;exact⟨θ,hθ,fun p hp=>hh p (ma hp (mX.1 hxy))⟩
def Ti(E:N->Set Index)(D:S.Data)(v:B.DO d)(C:R)
  (z:N->B.Nd->F4->R)(J t:N)(ε:R)(n:N):=(box (0,0) (J*n)).filter fun q=>q∈E n∧¬B.FN D v C (z n) q t ε
lemma IY(h:¬MC J E (fun n q=>B.FN D v C (z n) q t ε)):∃η:R,0<η∧∀ᶠ n:N in U,η*(n:R)^2<=#(Ti E D v C z J t ε n):=by
 unfold MC at h;push Not at h;tauto
def NY(B:RD S)(D:S.Data)(F:N->FS Index)(k n:N):=(F n).biUnion fun x=>(box x k).filter (os S.pl B.root D.mC)
lemma nrb{F}(h:Wn.Pp J F)(k)
  (he:∀n,∀x∈F n,∃y∈box x k,os S.pl B.root D.mC y):Wn.Pp (J+k) (B.NY D F k):=by
 have⟨η,hη,hh⟩:=h.dense;refine⟨?_,η/(2*(k:R)+1)^2,by positivity,?_⟩
 ·filter_upwards[h.inside,(EG 1).fm UL] with n hn ht
  intro y hy;have⟨x,hx,hx'⟩:=mem_biUnion.1 hy;apply bm _ (ma (mf.1 hx').1 (hn hx));nlinarith
 ·filter_upwards[hh] with n hn
  let V:=B.NY D F k n
  have hc:#(F n)<=#V*(2*k+1)^2:=by
   have hh:F n⊆V.biUnion (fun y=>box y k):=by
    intro x hx;have⟨y,hy,hz⟩:=he n x hx
    exact mem_biUnion.2 ⟨y,mem_biUnion.2 (by grind),mX.1 hy⟩
   exact((CL hh).t card_biUnion_le).t (by simp only[card_box,sK,sQ,le_refl])
  rw[dm,Di (by positivity)];exact hn.t (by exact_mod_cast hc)
lemma bdR(h:B.RH G)
  (hg:∀s:N,∀b:ℝ,0<b->MC J E (fun n q=>B.GN D (z n) q s b))
  (hf:¬MC J E (fun n q=>B.FN D v C (z n) q t ε)):∃J' t':N,∃F:N->FS Index,Wn.Pp J' F∧(∀n,∀x∈F n,os S.pl B.root D.mC x∧¬B.FN D v C (z n) x t' ε)∧∀m:N,∀b:ℝ,0<b->∀ᶠ n in U,∀x∈F n,B.GN D (z n) x m b:=by
 obtain⟨k,s,hs,X,hX,hh⟩:∃k:N,∃s:N->N,Lf s U aT∧∃F:N->FS Index,Wn.Pp J F∧∀n,∀x∈F n,(¬B.FN D v C (z n) x t ε)∧B.GN D (z n) x (s n) (dY (s n))∧∃y∈box x k,os S.pl B.root D.mC y:=by
  let⟨η,hη,hh⟩:=IY hf;let A:=os S.pl B.root D.mC;let f:=fun x=>gate (A x);let⟨c,hc,hm⟩:=h.density
  have ht:0<η/4:=by positivity
  let⟨k,hk⟩:=Wn.fe J hm hc ht
  let W:=fun n=>(box (0,0) (J*n)).filter (Wn.Mi f k)
  let V:=fun j n=>(box (0,0) (J*n)).filter fun q=>q∈E n∧¬B.GN D (z n) q j (dY j)
  have he (j):∀ᶠ n in U,(#(V j n):ℝ)<η/4*(n:ℝ)^2:=hg j _ (dP j) _ ht;let⟨s,hs,hv⟩:=sw _ he
  let R:=Ti E D v C z J t ε;let F:=fun n=>R n \ (V (s n) n∪W n);refine⟨k,s,hs,F,⟨?_,η/2,Hp hη,?_⟩,?_⟩
  ·exact .fa fun _ _ hp=>(mf.1 (mem_sdiff.1 hp).1).1
  ·filter_upwards[hh,hk,hv] with n hn hw hv'
   have hcard:#(R n)<=#(F n)+(#(V (s n) n)+#(W n)):=by grind
   have hle:=Cl (α:=ℝ)|>.mpr hcard;push_cast at hle;change(#(W n):ℝ)<=_ at hw;change η*(n:ℝ)^2<=#(R n) at hn
   linarith only[hle,hw,hn,hv' (s n) LR]
  ·intro n x hx
   let⟨hx,hb⟩:=mem_sdiff.1 hx;let⟨hi,ha,hf'⟩:=mf.1 hx;refine⟨hf',?_,?_⟩
   ·grind
   ·have hmiss:¬Wn.Mi f k x:=(by grind)
    unfold Wn.Mi at hmiss;push Not at hmiss;let⟨y,hy,hh⟩:=hmiss;refine⟨x+y,bxS _ hy,?_⟩;by_contra he
    exact hh.ne' (Go he)
 let F:=B.NY D X k;refine⟨J+k,t+k,F,nrb hX k (by grind),?_,?_⟩
 ·intro n y hy
  let⟨x,hx,hp⟩:=mem_biUnion.1 hy;let⟨hxy,hm⟩:=mf.1 hp;exact⟨hm,fun he=>(hh n _ hx).1 (he.reduce hxy)⟩
 ·intro m b hb
  filter_upwards[hs.ev (EG (m+k)),(TO.1 (dZ.cp hs)).2 _ hb] with n hn hk;intro y hy
  let⟨x,hx,hp⟩:=mem_biUnion.1 hy;exact(hh n _ hx).2.1.weaken (mf.1 hp).1 hn hk.le
end
variable{d:N}{v:B.DO d}{w:B'.DO d}
def Covers(B B':RD S)(D:S.Data){d:N}(v:B.DO d)(w:B'.DO d):Prop:=∀l,B.lV D l->∀j,∃l',B'.lV D l'∧‖w l'-v l‖<=dY j
lemma Covers.bound(h:Covers B B' D v w){K}{θ:Fin d->R}
  (hb:∀l',B'.lV D l'->|∑j,w l' j*θ j|<=K):∀l,B.lV D l->|∑j,v l j*θ j|<=K:=by
 intro l hl;choose u hu he using h l hl
 have hh:Lf (fun k=>w (u k)) aT (𝓝 (v l)):=by
  apply Metric.tendsto_nhds.2;intro ε hε
  filter_upwards[(TO.1 dZ).2 _ hε] with k hk;rw[de];grind
 have hc:CT (fun x:Fin d->R=>|∑i,x i*θ i|):=by fun_prop
 exact le_of_tendsto' ((hc.tendsto _).cp hh) fun k=>hb _ (hu k)
lemma Covers.Sn(h:Covers B B' D v w)(hs:B.SN D v):B'.SN D w:=by
 intro θ hθ
 exact hs θ fun l hl=>abs_eq_zero.1 (((h.bound (K:=0) (θ:=θ) (by grind)) l hl).antisymm (An _))
def Rcp(B:RD S)(D:S.Data){d:N}(v:B.DO d)(q:N->Index):Prop:=∀l,B.lV D l->∀j,∃x:Index,∀ᶠ n in U,∃p:B.Nd,p.1=q n+x∧B.lV D (B.ra p (B.role l))∧‖v (B.ra p (B.role l))-v l‖<dY j
lemma Ms.rcp(h:B.Ms D v)(J):TY (fun r:Ro (Wn.CS J)=>Wn.IN J r->B.Rcp D v (Wn.cE J r)):=by
 have hh (l:B.Ca)(hl:B.lV D l)(j:N):TY ((fun(l:{l:B.Ca//B.lV D l})(j:N)(r:Ro (Wn.CS J))=>Wn.IN J r->∃x:Index,∀ᶠ n in U,∃p:B.Nd,p.1=Wn.cE J r n+x∧B.lV D (B.ra p (B.role l.1))∧‖v (B.ra p (B.role l.1))-v l.1‖<dY j) ⟨l,hl⟩ j):=by
  let i:=B.role l;let f:=fun x:Bu d=>max (dY j-‖(x i).1-v l‖) 0;have hf:CT f:=by unfold f;fun_prop
  let⟨c,hc,he⟩:=h.law (some i) f hf;have hp:B.ra (B.rep l).1 i=l:=B.cR l
  have hm:B.SS D (some i) (B.rep l).1:=by rw[SS,hp];exact hl
  apply(Wn.seen J hc (by
   apply he (fun _=>lX _ _) _ hm;unfold f rB bu;rw[hp,ip hl]
   simp only[hp,bf,norm_zero,bZ];exact lO (dP _) (Lx _ _))).mono
  intro r hr hi;let⟨x,hx⟩:=hr hi;refine⟨x,?_⟩;filter_upwards[hx] with n hn;unfold RV cells at hn;split at hn
  ·rename_i hq
   let p:B.Nd:=⟨Wn.cE J r n+x,hq⟩;change 0<(if B.SS D (some i) p then f (B.rB D v p) else 0) at hn
   rw[SS] at hn;split at hn
   ·rename_i hu
    refine⟨p,rfl,hu,?_⟩;unfold f rB bu at hn;rw[ip hu,lt_max_iff] at hn;bound
   ·order
  ·order
 exact(TY.all (fun l:{l:B.Ca//B.lV D l}=>TY.nat (fun j=>hh l l.2 j))).mono fun _ hr hi l hl j=>hr ⟨l,hl⟩ j hi
lemma Transport.cover(H:Transport B B' G q)
  (hu:B.Rcp D v q)
  (hv:∀p:B'.Nd,∀i,B'.lV D (B'.ra p i)->
   Lf (fun n=>v (B.ra (B.CY q p n) i)) U (𝓝 (w (B'.ra p i)))):Covers B B' D v w:=by
 intro l hl j;let⟨x,hx⟩:=hu l hl j
 let p:B'.Nd:=⟨x,(by apply(H.aV x).2;filter_upwards[hx] with n hn;aesop)⟩
 let i:=B.role l
 have hh:∀ᶠ n in U,B.lV D (B.ra (B.CY q p n) i)∧‖v (B.ra (B.CY q p n) i)-v l‖<dY j:=by
  filter_upwards[hx,H.copy p] with n hn hk;grind
 have he:=(H.cY p i).2 (hh.m fun _ hn=>hn.1)
 exact⟨_,he,Lt ((hv p i he).sc (v l)).norm
  (hh.m fun _ hn=>hn.2.le)⟩
variable{z:N->B.Nd->F4->ℝ}{g:B'.Ca->ℝ}
def Vi(B:RD S)(D:S.Data)(q:N->Index)(z:N->B.Nd->F4->R):Prop:=∀t:N,∀ε:R,0<ε->∀ᶠ n in U,B.GN D (z n) (q n) t ε
def Od(B B':RD S)(D:S.Data)(q:N->Index)
  (v:B.DO d)(w:B'.DO d):Prop:=∀p:B'.Nd,∀i,B'.lV D (B'.ra p i)->
  Lf (fun n=>v (B.ra (B.CY q p n) i)) U (𝓝 (w (B'.ra p i)))
def NW(B B':RD S)(D:S.Data)(q:N->Index)
  (z:N->B.Nd->F4->R)(g:B'.Ca->R):Prop:=∀p:B'.Nd,∀i,B'.lV D (B'.ra p i)->
  Lf (fun n=>z n (B.CY q p n) i) U (𝓝 (g (B'.ra p i)))
namespace Transport
variable(H:Transport B B' G q)
include H in
lemma cy(p:B'.Nd){t}(ht:rh p<=t):∀ᶠ n in U,(B.CY q p n).1∈box (q n) t:=by
 filter_upwards[H.copy p] with n hn
 rw[hn];exact bm ht (EH _ _)
include H in
lemma olL{K}(hb:∀l,∀j,|v l j|<=K):∃w:B'.DO d,Od B B' D q v w∧∀l,∀j,|w l j|<=K:=by
 let f:=fun l n=>v (B.ra (B.CY q (B'.rep l).1 n) (B'.rep l).2);let w:=fun l j=>limit (fun n=>f l n j)
 have he (l)(j):Lf (fun n=>f l n j) U (𝓝 (w l j)):=lI (.fa fun _=>hb _ _)
 refine⟨w,?_,fun l j=>le_of_tendsto' (he l j).abs fun _=>hb _ _⟩;intro p i _;let l:=B'.ra p i
 apply(show Lf (f l) U (𝓝 (w l)) from tendsto_pi_nhds.2 (he l)).congr'
 exact(H.copy_carrier (B'.cR l)).m fun _ hn=>cA v hn
include H in
lemma vCh(ha:B.Vi D q z){p u}{i j}
  (hl:B'.lV D (B'.ra p i))(he:B'.ra p i=B'.ra u j):Lf (fun n=>z n (B.CY q p n) i-z n (B.CY q u n) j) U (𝓝 0):=by
 have hh:i=j:=B'.SR (i:=(p,i)) (j:=(u,j)) he;subst j;apply Metric.tendsto_nhds.2;intro ε hε
 filter_upwards[ha (max (rh p) (rh u)) _ (Hp hε),H.cy p (Lx _ (rh u)),H.cy u (lX (rh p) _),H.copy_carrier he,(H.cY p i).1 hl]
  with n hn hp hu hk hv
 rw[Dq,bZ];exact(hn.2 _ _ hp hu i hk hv).tl (Hl hε)
include H in
lemma nwL{K}(hb:∀n p i,|z n p i|<=K)(ha:B.Vi D q z):∃g:B'.Ca->R,NW B B' D q z g∧∀l,|g l|<=K:=by
 let f:=fun l n=>z n (B.CY q (B'.rep l).1 n) (B'.rep l).2;let g:=fun l=>limit (f l)
 have he (l):Lf (f l) U (𝓝 (g l)):=lI (.fa fun _=>hb ..)
 refine⟨g,?_,fun l=>le_of_tendsto' (he l).abs fun _=>hb ..⟩;intro p i hp;let l:=B'.ra p i
 have hu:=(H.vCh ha hp ((B'.cR l).s)).add (he l);rw[za] at hu;apply hu.congr';exact .fa fun _=>ub _ _
end Transport
lemma dtL{x y:N->F4->R}{m u}
  (hx:∀i,Lf (fun n=>x n i) U (𝓝 (m i)))
  (hy:∀i,Lf (fun n=>y n i) U (𝓝 (u i))):Lf (fun n=>DT (x n) (y n)) U (𝓝 (DT m u)):=tendsto_pi_nhds.2 fun r=>((((hx 1).sub (hx r)).mul (hy 0)).add (((hx r).sub (hx 0)).mul (hy 1))).add
   (((hx 0).sub (hx 1)).mul (hy r))
namespace Transport
variable(H:Transport B B' G q)
include H in
lemma old(h:Od B B' D q v w)(hv:B.RR D v):B'.RR D w:=by
 intro p hp j;let s:=fun n=>B.CY q p n
 let x:=fun n=>B.SP∘B.ra (s n);let y:=fun n i=>v (B.ra (s n) i) j
 exact Tu (dtL (x:=x) (y:=y) (m:=B'.SP∘B'.ra p)
  (u:=fun i=>w (B'.ra p i) j) (H.Cy p)
   (fun i=>(tendsto_pi_nhds.1 (h p i (H.target.ri.good.CV hp i))) j)) Tc
  (((H.Oy p).1 hp).m fun _ hn=>hv _ hn j)
include H in
lemma nwR(h:NW B B' D q z g)(ha:B.Vi D q z)(p)
  (hp:B'.se D p):DT (B'.SP∘B'.ra p) (g∘B'.ra p)=0:=by
 let s:=fun n=>B.CY q p n;let x:=fun n=>B.SP∘B.ra (s n);let y:=fun n=>z n (s n)
 apply lU (dtL (x:=x) (y:=y) (m:=B'.SP∘B'.ra p)
  (u:=g∘B'.ra p) (H.Cy p)
   (fun i=>h p i (H.target.ri.good.CV hp i)))
 apply Metric.tendsto_nhds.2;intro ε hε
 filter_upwards[ha (rh p) _ (Hp hε),H.cy p LR,(H.Oy p).1 hp]
  with n hn hm hk
 rw[dz];exact(hn.1 _ hm hk).tl (Hl hε)
include H in
lemma olO(h:Od B B' D q v w)
  (hv:∃j,∀l,B.lV D l->v l j=1):∃j,∀l,B'.lV D l->w l j=1:=by
 let⟨j,hj⟩:=hv;refine⟨j,fun l hl=>?_⟩;let p:=(B'.rep l).1;let i:=(B'.rep l).2;have he:B'.ra p i=l:=B'.cR l
 have hh:=he.s ▸ hl;have hw:=tendsto_pi_nhds.1 (h p i hh) j;rw[he] at hw
 exact Tu hw Tc
  (((H.cY p i).1 hh).m fun _ hn=>hj _ hn)
include H in
lemma olS(h:Od B B' D q v w)
  (hv:∃j,∀l,B.lV D l->v l j=B.SP l):∃j,∀l,B'.lV D l->w l j=B'.SP l:=by
 have⟨j,hj⟩:=hv;refine⟨j,fun l hl=>?_⟩;let p:=(B'.rep l).1;let i:=(B'.rep l).2;have he:=B'.cR l
 have hh:=he.s ▸ hl;rw[←he]
 exact Tu (tendsto_pi_nhds.1 (h p i hh) j)
  (H.Cy p i) (((H.cY p i).1 hh).m fun _ hn=>hj _ hn)
end Transport
lemma Transport.IT(H:Transport B B' G q)
  (hv:Od B B' D q v w)(hg:NW B B' D q z g)
  {θ:Fin d->R}(he:∀l,B'.lV D l->g l=∑j,w l j*θ j)
  {C}(hc:∀j,|θ j|<=C)(t){ε}(hε:0<ε):∀ᶠ n in U,B.FN D v C (z n) (q n) t ε:=by
 let P:=fun(n:N)(x:Index)(i:F4)=>∀p:B.Nd,p.1=q n+x->B.lV D (B.ra p i)->|z n p i-∑j,v (B.ra p i) j*θ j|<=ε
 have hh (x:Index)(i:F4):∀ᶠ n in U,P n x i:=by
  by_cases hx:S.aV (S.atIdx B'.root x)
  ·let u:B'.Nd:=⟨x,hx⟩
   by_cases hl:B'.lV D (B'.ra u i)
   ·have ha:CT (fun v:Fin d->R=>∑j,v j*θ j):=by fun_prop
    have hw:=((hg u i hl).sub ((ha.tendsto _).cp (hv u i hl))).abs;rw[he _ hl,bf,aZ] at hw
    filter_upwards[H.copy u,(TO.1 hw).2 _ hε] with n hn hk;grind
   ·have hh:=Ultrafilter.eventually_not.2 (mt (H.cY u i).2 hl)
    filter_upwards[H.copy u,hh] with n hn hk;grind
  ·filter_upwards[H.Iv hx] with n hn
   grind
 have hh':∀ᶠ n in U,∀x∈box (0,0) t,∀i,P n x i:=(ef (box (0,0) t).finite_toSet).2
   fun x _=>Ea.2 (hh x)
 filter_upwards[hh'] with n hn;refine⟨θ,hc,?_⟩;intro p hp i hl
 have hm:p.1-q n∈box (0,0) t:=by rw[mem_box] at hp⊢;simp[Prod.fst_sub,Prod.snd_sub];omega
 grind
def extended(w:B.DO d)(g:B.Ca->R):B.DO (d+1):=fun l=>Fin.cons (g l) (w l)
lemma exS(hw:B'.SN D w)
  (he:¬∃θ:Fin d->R,∀l,B'.lV D l->g l=∑j,w l j*θ j):B'.SN D (extended w g):=by
 intro θ hθ
 have hs (l)(hl:B'.lV D l):g l*θ 0+∑j:Fin d,w l j*θ j.succ=0:=by
  simpa only[Fin.sum_univ_succ,extended,Fin.cons_zero,Fin.cons_succ] using hθ l hl
 have hz:θ 0=0:=by
  by_contra hn;apply he;refine⟨fun j=>-(θ j.succ)/θ 0,?_⟩;intro l hl
  simp[←Md,mul_neg,sum_neg_distrib,←sum_div];grind
 have hu:(fun j:Fin d=>θ j.succ)=0:=by apply hw;grind
 funext i;refine Fin.cases hz ?_ i;intro j;exact CF hu j
def TK(v:B.DO d)(z:N->B.Nd->F4->R):N->B.Assignment (d+1):=fun n p i=>Fin.cons (z n p i) (v (B.ra p i))
lemma SB{K M}(hz:∀n p i,|z n p i|<=K)
  (hv:∀l,∀j,|v l j|<=M):∀n p i j,|TK v z n p i j|<=max K M:=by
 intro n p i j;refine Fin.cases ?_ (fun u=>?_) j
 ·exact(hz ..).t (Lx _ _)
 ·simpa[TK,Fin.cons_succ] using
   (hv (B.ra p i) u).t (lX K M)
lemma eB{K M}(hg:∀l,|g l|<=K)(hw:∀l,∀j,|w l j|<=M):∀l j,|extended w g l j|<=max K M:=by
 intro l j
 refine Fin.cases ?_ (fun u=>?_) j
 ·exact(hg _).t (Lx _ _)
 ·simpa[extended,Fin.cons_succ] using(hw l u).t (lX K M)
lemma sta(hv:Od B B' D q v w)(hg:NW B B' D q z g):Nf B B' D q (TK v z) (extended w g):=by
 intro p i hl
 apply tendsto_pi_nhds.2;intro j;refine Fin.cases ?_ (fun u=>?_) j
 ·exact hg _ _ hl
 ·simpa[TK,extended,Fin.cons_succ] using tendsto_pi_nhds.1 (hv p i hl) u
lemma exR(hw:B'.RR D w)
  (hg:∀p:B'.Nd,B'.se D p->DT (B'.SP∘B'.ra p)
   (g∘B'.ra p)=0):B'.RR D (extended w g):=by
 intro p hp j;refine Fin.cases ?_ (fun u=>?_) j
 ·exact hg _ hp
 ·simpa[extended,Fin.cons_succ] using hw p hp u
lemma Ep{f:B'.Ca->R}
  (h:∃j,∀l,B'.lV D l->w l j=f l):∃j,∀l,B'.lV D l->extended w g l j=f l:=by
 let⟨j,hj⟩:=h;exact⟨j.succ,fun l hl=>by rw[extended,Fin.cons_succ,hj _ hl]⟩
lemma LD.augment(h:LD G B v){K C}(hK:0<K)
  (hC:∀θ:Fin d->R,(∀l,B.lV D l->|∑j,v l j*θ j|<=K)->∀j,|θ j|<=C)
  {J}{E}(hb:∀n p i,|z n p i|<=K)
  (hg:∀t:N,∀ε:R,0<ε->MC J E (fun n q=>B.GN D (z n) q t ε))
  {t}{ε}(hε:0<ε)
  (hf:¬MC J E (fun n q=>B.FN D v C (z n) q t ε)):∃B':RD S,∃w':B'.DO (d+1),LD G B' w':=by
 let⟨J',t',F,hF,hbad,hgood⟩:=bdR h.root.ri hg hf;let⟨M,_,hm⟩:=h.md.bD;have hp:0< max K M:=(by order)
 have he:=h.root.ri.good.Er J' hp (SB hb hm)
 let⟨r,⟨hs,ht,hr⟩,hi,hx⟩:=hF.select ((h.root.transport J').and (he.and (h.md.rcp J')));let q:=Wn.cE J' r
 let⟨B',H⟩:=hs hi (hx.m (by grind));have ha:B.Vi D q z:=fun m b hb=>(hx.and (hgood m b hb)).m (by grind)
 let⟨w,hw,hw'⟩:=H.olL hm;let⟨g,hl,hl'⟩:=H.nwL hb ha;have hv:=H.md (sta hw hl) hi ht ⟨_,hp,eB hl' hw'⟩
 have hc:=H.cover (hr hi) (w:=w) hw
 refine⟨B',extended w g,H.target,hv,exR (H.old hw h.redraws) (H.nwR hl ha),(by
   apply exS (hc.Sn h.Sn)
   rintro⟨θ,hθ⟩;have he:=hC θ (hc.bound (by grind))
   let⟨_,h1,h2⟩:=((hx.m fun n hn=>(hbad n _ hn).2).and (H.IT hw hl hθ he t' hε)).exists;trivial),?_,?_⟩
 ·exact Ep (f:=fun _=>1) (H.olO hw h.one)
 ·exact Ep (H.olS hw h.SP)
end RD
end FL.FR
end
section
open Filter Topology
section
open Finset
open scoped Classical
namespace FL.FR.Sw.Dimension
section
variable{d:N}
abbrev Vec(d:N):=Fin d->R
abbrev Triple(d:N):=F4->Vec d
def dot(x y:Vec d):R:=∑j,x j*y j
def gT(x y:Vec d)(w:Triple d):=∑r,dot (w r) x*dot (w r) y
lemma gra(x y:Vec d):CT (gT x y):=by unfold gT dot;fun_prop
lemma gTN(x:Vec d)(w):0<=gT x x w:=sum_nonneg fun _ _=>mn _
lemma gp{x:Vec d}{w}{r:F4}(hr:dot (w r) x≠0):0<gT x x w:=sum_pos' (fun _ _=>mn _) ⟨r,mem_univ _,mul_self_pos.2 hr⟩
variable{St:Type*}
def mean(S:N->FS St)(w:St->Triple d)(x y:Vec d)(n:N):R:=(∑p∈S n,gT x y (w p))/(n:R)^2
section
variable{S:N->FS St}{w:St->Triple d}{g:Vec d->Vec d->ℝ}
def iM(S:N->FS St)(w:St->Triple d)(g:Vec d->Vec d->R):Prop:=∀x y,Lf (mean S w x y) aT (𝓝 (g x y))
def transform(T:Fin d->Vec d)(x:Vec d):Vec d:=fun j=>dot x (T j)
def trace(w:Triple d):R:=∑r,dot (w r) (w r)
lemma TB(T)(C):∃M:R,0<=M∧∀w:Triple d,(∀r j,|w r j|<=C)->trace (transform T∘w)<=M:=by
 let c (j:Fin d):=∑k,C*|T j k|
 refine⟨∑ _r:F4,∑j,c j*c j,sum_nonneg fun _ _=>sum_nonneg fun _ _=>mn _,fun w hw=>?_⟩
 refine su fun r _=>su fun j _=>?_
 have hh:|dot (w r) (T j)|<=c j:=by apply(AB _ _).t;apply su;intro k _;rw[Am];bound
 rw[←sq,←sq];exact sq_le_sq' (abs_le.1 hh).1 (abs_le.1 hh).2
lemma TW(T){w:Triple d}{m:F4->R}
  (h:∀j,DT m (fun r=>w r j)=0):∀j,DT m (fun r=>transform T (w r) j)=0:=by
 intro j
 have he:(fun r=>transform T (w r) j)=∑k,T j k•(fun r=>w r k):=by
  funext r
  simp[transform,dot,sY,Pi.smul_apply,sQ];grind
 simp_all
def Ip(S:N->FS St)(w:St->Triple d):Prop:=∀i j,Lf (fun n=>(∑p∈S n,∑r,w p r i*w p r j)/(n:R)^2) aT
  (𝓝 (if i=j then(1:R) else 0))
lemma normalize(H:iM S w g)(hp:∀x,x≠0->0<g x x):∃T:Fin d->Vec d,Ip S (fun p=>transform T∘w p):=Planar.Sw.Dimension.normalizeGram S w g H hp
end
def OE(w z:Triple d):=∑r,∑s,dot (w r) (z s)^2
def qS(w:St->Triple d)(V:FS St):=∑p∈V,∑q∈V,OE (w p) (w q)
variable{S:N->FS St}{w:St->Triple d}
lemma Ip.enl(H:Ip S w){K}(hK:0<K):Lf (fun n=>qS w (S (K*n))/((n:R)^2)^2) aT (𝓝 ((K:R)^4*d)):=(Planar.Sw.Dimension.traceLimits S w H).1 hK
lemma Ip.sbT[DecidableEq St](H:Ip S w){V:N->FS St}
  (hv:∀n,V n⊆S n)(hl:Lf (fun n=>(#(S n \ V n):R)/(n:R)^2)
   aT (𝓝 0)){M}(hm:∀p,trace (w p)<=M):Lf (fun n=>(∑p∈V n,trace (w p))/(n:R)^2) aT (𝓝 (d:R)):=(Planar.Sw.Dimension.traceLimits S w H).2 hv hl hm
end
section
variable{St LB:Type*}[DecidableEq LB]{d:N}
def gn(V T:FS St)(a:St->F4->LB)(u:R):Prop:=∀p∈V,∀r,u<=(#(T.filter fun x=>a x r=a p r):R)
def Ir(V:FS St)(a:St->F4->LB):Prop:=∀r s,r≠s->∀i j,#(V.filter fun p=>a p r=i∧a p s=j)<=2
def field(a:St->F4->LB)(v:LB->Vec d)(p:St):Triple d:=v∘a p
variable{V T:FS St}{a:St->F4->LB}{u:ℝ}
end
variable{d:N}{a L:ℝ}{w:Triple d}{m:F4->ℝ}
structure Control(a L:R)(w:Triple d):Prop where
 bound:∃m:F4->R,(∀r,|m r|<=L)∧(∀r s,r≠s->a<=|m r-m s|)∧∀j,DT m (fun r=>w r j)=0
variable{St LB:Type*}{V T:FS St}{ra:St->F4->LB}{v:LB->Vec d}{u:ℝ}[DecidableEq LB]
lemma scB(ha:0<a)(hc:∀p∈V,Control a L (field ra v p))
  {c n}(hu:0<c)(hn:0<n)(hv:(#V:R)<=9*n^2)
  (h:gn V T ra (c*n))(hp:Ir V ra):(c^2*a^2)*((∑p∈V,trace (field ra v p))/n^2)^2<=(12960*L^2)*(qS (field ra v) T/(n^2)^2):=Planar.transverseTrace (ra:=ra) (v:=v) ha
 (fun p h=>(hc p h).bound) hu hn hv h hp
end FL.FR.Sw.Dimension
end
open MeasureTheory Finset
open scoped Classical
namespace FL.FR.Sw
open Ay
section
open RD
variable{ι:Type*}{F:Filter ι}{L a δ:ℝ}{S:PH L a δ}{B:RD S}{D:S.Data}{G:SH D.tS}{P:B.Ph D}{Y:ι->Vw}{d:N}{v:B.DO d}{w:Vw}{J K:N}
def batch(B:RD S)(D:S.Data)(n:N):=((Vw.mk (0,0) n 0).nodes B 1).filter (B.se D)
lemma Mh{n}{p}:p∈batch B D n↔p.1∈box 0 n∧B.se D p:=by simp only[batch,mf,Mn,om];rfl
def expand(_S:PH L a δ):N:=⌈5+(MH L a)⁻¹+(MH L a)⁻¹*(1/PH.threshold L δ)⌉₊
lemma extended(h:B.GD D)(Z:B.RT){i}
  {k}{n j}(hn:0<n)(hi:i.1.1∈box 0 n)
  (hl:B.lV D (B.carrier i))(hb:¬B.bA G j i.1.1)
  (he:dY j<=1)(hk:k∈segment n)(hT:G.start j<=k.natAbs):(Z.pt i k).1∈box 0 (expand S*n):=by
 have hm:=mP S;have hδ:=S.th
 have hs:‖B.vl D (B.carrier i)‖<=1/PH.threshold L δ:=by
  have hu:=h.lB hl;rw[Prod.norm_def,na,na]
  exact max_le (by unfold vl;grind)
   (by unfold vl;grind)
 have hr:(1:R)<=n:=by exact_mod_cast hn
 let c:=(k:R)•((MH L a)⁻¹•B.vl D (B.carrier i))
 have hc:‖c‖<=n*((MH L a)⁻¹*(1/PH.threshold L δ)):=by
  unfold c;rw[nr,nr,na,na,ao (inv_pos.2 hm)]
  exact MM (inside.1 hk) (mulL hs (by positivity))
   (by positivity) (by positivity)
 have he':‖iR ((Z.pt i k).1-i.1.1)-c‖<=4+(MH L a)⁻¹*n:=by
  refine(idE h Z hb hT).t (Aa LR ?_)
  exact mulL (Mo (An _) he
   |>.t (inside.1 hk)) (by positivity)
 rw[←il,cM]
 have hid:iR ((Z.pt i k).1-0)=(iR ((Z.pt i k).1-i.1.1)
   -c+c)+iR (i.1.1-0):=by
  rw[ub,←iRA,sub_add_sub_cancel]
 rw[hid];apply(norm_add_le _ _).t;apply(Aa ((norm_add_le _ _).t (Aa he' hc)) (il.2 hi)).t
 apply Ln _ (mulR (lC _) (CN _));grind
lemma bat(G:SH D.tS):∃K:ℕ,0<K∧∃c:R,0<c∧∀{B:RD S},B.RH G->∃V:ℕ->FS B.Nd,(∀n,V n⊆batch B D n)∧Lf (fun n=>(#(batch B D n \ V n):R)/(n:R)^2) aT (𝓝 0)∧∀ᶠ n in aT,∀p∈V n,∀r,c*n<=(#((batch B D (K*n)).filter fun b=>B.ra b r=B.ra p r):R):=by
 have hc:=S.th
 refine⟨expand S,(by
  have hh:=mP S;have hc:=S.th
  exact Nat.ceil_pos.2 (by positivity)),PH.threshold L δ*1/8,by positivity,?_⟩
 intro B h;obtain⟨Z⟩:=h.good.Ru
 have ht:TH (fun j p=>gate (B.bA G j p)):=⟨.fa fun _ _=>gA _,h.sparse.m fun _ ⟨c,hc,hc'⟩=>⟨c,hc,hc'.1⟩⟩
 obtain⟨ν,hν,hb,hm⟩:=global.thin _ ht G.start;let V (n:ℕ):=(batch B D n).filter (fun p=>¬B.bA G (ν n) p.1)
 refine⟨V,fun _=>fb _ _,?_,?_⟩
 ·apply Sz (.fa fun _=>by positivity) _ (hm 1)
  refine .fa fun n=>dd ?_ (sN _);rw[gs,om];apply Cl.2;apply cI Subtype.val _ Subtype.val_injective.injOn
  intro p hp;obtain⟨hp,he⟩:=mem_sdiff.1 hp
  exact mf.2 ⟨(Mh.1 hp).1,Classical.byContradiction fun hh=>he (mf.2 ⟨hp,hh⟩)⟩
 have hh:=(dZ.cp hν).mc (2*(1:ℕ):R);rw[zero_mul] at hh
 filter_upwards[EG (8:ℕ),hb.ev (gx (by norm_num:(0:R)<1/4)),(dZ.cp hν).ev (gx zo),hh.ev (gx (by positivity:0<PH.threshold L δ*1/16))]
  with n hn hT he hs
 have hn':0<n:=by omega
 intro p hp r;let w:=Vw.mk (0,0) n (ν n);obtain⟨hp,hb'⟩:=mf.1 hp
 obtain⟨hp,hp'⟩:=Mh.1 hp;have hl:=h.good.CV hp' r;have hi:AN w G 1 (p,r):=⟨hl,Mn.2 (by rw[om];exact hp),hb'⟩
 obtain⟨W,hcard,hW⟩:=stI h.good Z hi (N:=1) (u:=0)
  hn' zo (by norm_num) (by rw[om];exact_mod_cast hn)
  ((Di (by positivity:0<(n:R))).1 (lF hT)) (lF hs)
 apply hcard.t;rw[←card_image_of_injective W (Z.Sj (p,r))];apply Cl.2;apply CL;intro b hb
 obtain⟨k,hk,rfl⟩:=mG.1 hb;obtain⟨hk,ht,_,hp'⟩:=hW k hk;rw[om] at hk
 exact mf.2 ⟨Mh.2 ⟨extended h.good Z (i:=(p,r)) hn' hp hl hb'
  (lF he) hk ht,hp'⟩,Z.pT _ _⟩
end
lemma bx{u:Index->R}{M c}(hb:∀p,|u p|<=M)
  (h:RM u c):Lf (fun n:N=>(∑p∈box 0 n,u p)/(n:R)^2) aT (𝓝 (4*c)):=Planar.squareMeans.2.2.2.1 hb h
open RD
section
variable{ι:Type*}{F:Filter ι}{L a δ:ℝ}{S:PH L a δ}{B:RD S}{D:S.Data}{G:SH D.tS}{P:B.Ph D}{Y:ι->Vw}{d:N}{v:B.DO d}{w:Vw}{J K:N}
lemma btc(h:B.ak D v)(f)
  (hf:CT f):∃μ:R,Lf (fun n=>(∑p∈batch B D n,f (v∘B.ra p))/(n:R)^2)
   aT (𝓝 μ)∧((∀x,0<=f x)->(∃p,B.se D p∧0<f (v∘B.ra p))->0<μ):=by
 let⟨C,hC,hc⟩:=h.bD;let⟨c,hc',hp⟩:=h.marks f hf
 let⟨M,hM⟩:=(iC (0:F4->Fin d->R) C).exists_bound_of_continuousOn
  hf.continuousOn
 have hb (p:Index):|B.rk D v f p|<=max 0 M:=by
  unfold rk cells;split
  ·dsimp only
   split
   ·apply Ln _ (lX _ M)
    rw[←na];apply hM;rw[mB,dz];exact(PN hC.le).2 fun r=>(PN hC.le).2 (hc _)
   simp
  simp
 refine⟨4*c,(bx hb hc'.1).congr' ?_,?_⟩
 ·refine .fa fun n=>?_
  dsimp only[batch];rw[sf,Ns,om];rfl
 grind
end
variable{L a δ:ℝ}{S:PH L a δ}{B:RD S}{D:S.Data}{G:SH D.tS}{P:B.Ph D}{d:N}{v:B.DO d}{w:Vw}{J K:N}
namespace Dimension
lemma bh{V:FS B.Nd}{n}(hn:0<n)(hV:V⊆batch B D n):(#V:R)<=9*(n:R)^2:=by
 have hh:#V<=(2*n+1)^2:=by
  rw[←card_box 0]
  exact cI Subtype.val (fun p hp=>(Mh.1 (hV hp)).1)
   (by simp)
 have h1:(1:R)<=n:=by exact_mod_cast hn
 have h2:(#V:R)<=(2*(n:R)+1)^2:=by exact_mod_cast hh
 nlinarith
lemma crC(V):Ir V B.ra:=by
 intro r s hrs i j;by_cases hn:i=j
 ·subst j
  have hh:(V.filter fun p=>B.ra p r=i∧B.ra p s=i)=∅:=by
   apply eq_empty_of_forall_notMem;intro p hp
   have⟨_,h1,h2⟩:=mf.1 hp;exact hrs (B.rln p (by grind))
  grind
 ·apply B.Ia hn
  intro p hp;have⟨_,h1,h2⟩:=mf.1 hp;tauto
lemma trCo(hr:B.RR D v)(T)
  {p}(hp:B.se D p):Control a L (field B.ra (transform T∘v) p):=by
 refine⟨B.SP∘B.ra p,fun r=>B.sB _,fun r s h=>B.cross (i:=(p,r)) (j:=(p,s)) h,?_⟩
 exact TW T (w:=v∘B.ra p) (hr p hp)
lemma BR{c}(hK:0<K)(hc:0<c)
  (h:B.GD D)(hv:B.ak D v)(hr:B.RR D v)(hs:B.SN D v)
  {V:N->FS B.Nd}(hV:∀n,V n⊆batch B D n)
  (hl:Lf (fun n=>(#(batch B D n \ V n):R)/(n:R)^2) aT (𝓝 0))
  (hu:∀ᶠ n in aT,gn (V n) (batch B D (K*n)) B.ra (c*n)):(d:R)<=12960*L^2*(K:R)^4/(c^2*a^2):=by
 obtain⟨T,ht⟩:=by
  choose g hg hp using fun x y:Vec d=>btc hv (gT x y) (gra x y);have hl:=hg
  apply normalize hl;intro x hx;apply hp x x (gTN x);obtain⟨Z⟩:=h.Ru;by_contra! h';apply hx;apply hs
  intro l hl';obtain⟨p,hh,he⟩:=Z.ES h hl';by_contra hn
  have hh':dot ((v∘B.ra p) (B.role l)) x≠0:=by rw[ca,he];exact hn
  exact(gp hh').neG (h' p hh)
 let w:=field B.ra (transform T∘v);let⟨C,_,hC⟩:=hv.bD;let⟨M,_,hM⟩:=TB T C
 have hb (p:B.Nd):trace (w p)<=M:=hM (v∘B.ra p) (fun _ _=>hC _ _);have ha:=(S.pH 0).pos
 have h1:=((ht.sbT hV hl hb).pow 2).cm (c^2*a^2);have h2:=(ht.enl hK).cm (12960*L^2)
 have he:=by
  apply lL h1 h2;filter_upwards[hu,eg 0] with n hn hn'
  exact scB ha
   (fun p hp=>trCo hr T (Mh.1 (hV n hp)).2)
   hc (by positivity) (bh hn' (hV n)) hn (crC _)
 rw[Li (by positivity:0<c^2*a^2)];rcases Nat.eq_zero_or_pos d with hd|hd
 ·rw[hd,cz,zero_mul]
  positivity
 ·apply LM _ (Nat.cast_pos.2 hd:0<(d:R))
  grind
end Dimension
lemma uni(G:SH D.tS):∃dmax:ℕ,∀{B:RD S}{d:ℕ},B.RH G->∀v:B.DO d,B.ak D v->B.RR D v->B.SN D v->d<=dmax:=by
 let⟨K,hK,c,hc,h⟩:=bat G;let⟨N,hN⟩:=eG (12960*L^2*(K:R)^4/(c^2*a^2));refine⟨N,?_⟩;intro B d hb v hv hr hs
 let⟨V,hV,hl,hu⟩:=h hb;exact Cl.1 ((Dimension.BR hK hc hb.good hv hr hs hV hl hu).t hN.le)
end FL.FR.Sw
end
section
open Finset
section
open EuclideanGeometry Filter Topology
open scoped Classical BigOperators
namespace FL.FR
open Ay
namespace RD
variable{L a δ:ℝ}{S:PH L a δ}{B B':RD S}{D:S.Data}{G:SH D.tS}{q:N->Index}
open PH.Data
variable{d:N}{v:B.DO d}{w:B'.DO d}
lemma MC.congr{J}{E}{P Q}
  (h:MC J E P)(he:∀ᶠ n in U,P n=Q n):MC J E Q:=by
 intro ε hε;filter_upwards[h ε hε,he] with n hn hk;rw[←hk];exact hn
lemma LD.rp(h:LD G B v)
  (hmax:¬∃B':RD S,∃w':B'.DO (d+1),LD G B' w'):B.RU D v:=by
 intro K hK
 obtain⟨C,hC,hc⟩:∃C:R,0<C∧∀θ:Fin d->R,(∀l,B.lV D l->|∑j,v l j*θ j|<=K)->∀j,|θ j|<=C:=by
  by_contra! he
  choose θ hb j hj using fun n:N=>he ((n:R)+1) (by positivity)
  have hn (n:N):(n:R)+1<=‖θ n‖:=by exact(hj n).le.trans (norm_le_pi_norm (θ n) (j n))
  have hp (n):0<‖θ n‖:=(by grind);let f:=fun n=>‖θ n‖⁻¹•θ n
  have hf (n):‖f n‖=1:=by
   rw[show f n=_ from rfl,nr,Real.norm_of_nonneg (by simp),inv_mul_cancel₀ (hp n).ne']
  have hl:Lf f U (𝓝 (limit f)):=by apply Lc (iC (0:Fin d->R) 1);aesop
  have hg:Lf (fun n=>‖θ n‖) U aT:=TA U (.fa (by grind))
    (NL.mono_left UL)
  have hz:limit f=0:=by
   apply h.Sn;intro l hh;have hc:CT (fun x:Fin d->R=>|∑i,v l i*x i|):=by fun_prop
   apply abs_eq_zero.1;apply ly _ (An _);apply LO ((hc.tendsto _).cp hl) (hg.const_div_atTop K);intro n
   have h1:∑i,v l i*f n i=(∑i,v l i*θ n i)/‖θ n‖:=by rw[sum_div];apply Sc rfl;intro i _;simp[f,DQ];ring
   simp only[ca,h1,av,ao (hp n)];bound
  have heq:‖limit f‖=1:=Tu hl.norm Tc (.fa hf);aesop
 refine⟨C,hC,?_⟩;intro J E z hz hg t ε hε;let u:=fun n=>if ∀p r,|z n p r|<=K then z n else 0
 have hu (n)(p)(r):|u n p r|<=K:=by
  unfold u;split
  ·tauto
  ·simpa using hK.le
 have he:∀ᶠ n in U,z n=u n:=hz.m (by grind)
 have hh:∀t:N,∀ε:R,0<ε->
   MC J E (fun n q=>B.GN D (u n) q t ε):=fun t ε hε=>(hg t ε hε).congr (he.m (by grind))
 have hfit:MC J E (fun n q=>B.FN D v C (u n) q t ε):=by
  by_contra hf
  exact hmax (h.augment hK hc hu hh hε hf)
 exact hfit.congr (he.m fun _ hn=>by rw[hn])
lemma LD.regular(h:LD G B v):B.ak D v:=by let⟨P,_,_⟩:=h.root.ri.ph h.root.trace;exact(P.md h.md).regular
end RD
end FL.FR
end
open scoped Classical
namespace FL.FR.Slope
variable{St LB σ:Type*}
section
variable{a:St->F4->LB}{m:LB->ℝ}{v:LB->σ->ℝ}
lemma cbc(hu:∀i,∃e r,a e r=i)
  (ht:∀e,Ij (m∘a e))
  (hr:∀j,(fun i=>v i j)∈rr a m)
  (hs:m∈EO v 1):Frm a m v 2:=⟨LR,hu,ht,hr,hs,(by
   intro p hp hz e u;let s:=m∘a e
   have hn:s 0≠s 1:=(ht e).ne (by decide);have hne:=SZ.2 hn.symm;let t (j:F4):=(s j-s 0)/(s 1-s 0)
   have hti:Ij t:=by intro i j h;exact ht e (by grind)
   have hv (r:F4):joinPoint (v (a e 0)) (v (a e 1)) (t r)=v (a e r):=by
    funext j
    exact(dj (rI.1 (hr j) e) hn r).s
   let⟨b,_,hb⟩:=Secants.exF (fun y=>v (a y 0)) (fun y=>v (a y 1)) p 3 hp
   let f:RP:=∑i∈range 4,Polynomial.C (b i e)*Polynomial.X^i
   have he (x:R):f.eval x=MvPolynomial.eval (joinPoint (v (a e 0)) (v (a e 1)) x) p:=by
    rw[hb]
    simp only[f,Polynomial.eval_finsetSum,Polynomial.eval_mul,Polynomial.eval_C,Polynomial.eval_pow,Polynomial.eval_X]
   have hd:f.natDegree<=3:=by apply Polynomial.natDegree_sum_le_of_forall_le;grind
   have hf:f=0:=Polynomial.eq_zero_of_natDegree_lt_card_of_eval_eq_zero _
    hti (by grind) (by rw[cf];omega)
   rw[←he,hf,Polynomial.eval_zero])⟩
end
open Polynomial
variable{ra:St->F4->LB}{m h:LB->ℝ}{v:LB->σ->ℝ}{D d:N}
lemma Rs{u k}(hu:u∈rr ra m)
  (hk:∀e,∃t,∀j,k (ra e j)=t):u*k∈rr ra m:=by
 rw[rI] at hu⊢;intro e;let⟨t,ht⟩:=hk e
 have he:(u*k)∘ra e=t•(u∘ra e):=by funext j;simp[ca,Pi.mul_apply,ht,Pi.smul_apply,sQ,Mc]
 rw[he,Mp,hu e,smul_zero]
variable{Y:St->ℝ×ℝ}
lemma Frm.geO(H:Frm ra m v D)(hi:Inc ra Y m h)
  (hp:AF ra Y m h v D):GO ra Y m h:=fun f g hfg=>
 (Planar.factorSlope ra m h H.used (EO v 1)).2 (rr ra m) H.Ew
 (fun hk=>Rs (dW _ _ _ _ hi) hk) (H.reduce (by have:=H.high;omega) (hp f g hfg))
lemma Frm.gnr(H:Frm ra m v D)
  (hp:nd ra m h v D){f}
  (hf:f∈rr ra m):∃a b:LB->R,a∈EO v 1∧b∈EO v 1∧(∀e,∃t,∀j,b (ra e j)=t)∧f=a+h*b:=(Planar.factorSlope ra m h H.used (EO v 1)).1 (H.reduce (by have:=H.high;omega) (hp f hf))
end FL.FR.Slope
end
section
open Filter Topology
section
open MeasureTheory Finset
open scoped Classical
namespace FL.FR.Sw
open Ay
def SO{T σ:Type*}(x:T->σ->R)(I:FS T)(h:T->R):Prop:=∀f g k:T->R,f∈EO x 4->g∈EO x 4->k∈EO x 4->
  (∀i∈I,f i+h i*g i+(h i)^2*k i=0)->f=0∧g=0∧k=0
lemma st{T σ:Type*}[fT σ](x:T->σ->ℝ)
  (I:N->FS T)(h:N->T->ℝ)
  (hd:∀i,∀t:ℝ,|t|<1->∀ε:ℝ,0<ε->∀ᶠ n in U,∃l∈I n,dist (x l) (x i)<ε∧|h n l-t|<ε):∀ᶠ n in U,SO x (I n) (h n):=(Planar.evaluations T σ).2.2 x I h hd
open RD
variable{ι:Type*}{F:Filter ι}{L a δ:ℝ}{S:PH L a δ}{B:RD S}{D:S.Data}{G:SH D.tS}{P:B.Ph D}{Y:ι->Vw}{d:N}{v:B.DO d}{w:Vw}{J K:N}{ν η:N->N}{Q:N->Lv B D->RP}{ε C:ℝ}{k:N}{θ:Τ->Fin d->ℝ}
namespace Ct
variable(A:Ct P G)
lemma ij(P:B.Ph D)(p):Ij (B.SP∘B.ra p):=by
 intro i j he;by_contra hn
 exact(SZ.2 (show B.SP (B.ra p i)≠B.SP (B.ra p j) from
  SZ.1 (abs_pos.1 ((S.pH 0).pos.te (P.bw.Tv p p hn)))))
   (by grind)
lemma liF(P)(Z:B.RT)(h:LD G B v):Slope.Frm (vR P) (SP B D) (vec D v) 2:=by
 refine Slope.cbc ?_ (fun e=>ij P e.1) ?_ ?_
 ·intro l
  have⟨p,hp,he⟩:=Z.ES P.good l.2;exact⟨⟨p,hp⟩,_,Subtype.ext he⟩
 ·intro j
  rw[rI];exact fun p=>h.redraws p.1 p.2 j
 have⟨j,hj⟩:=h.SP;have he:SP B D=fun l=>vec D v l j:=funext fun l=>(hj l.1 l.2).s;rw[he];exact EC _ _
lemma fnF(h:LD G B v)(hw:A.tb w):Slope.Frm (A.role w) (A.m w) (A.Fe w v) 2:=by
 refine Slope.cbc ((fun l=>by
  have hh:=hw.ri l (Section.fo _ _) (by rw[bf,aZ];exact mN (by norm_num) A.length.le)
  have hr:=hw.posR;have hc:=A.density;have hp:=lO (by positivity:0<A.c*w.R) hh
  obtain⟨p,hp⟩:=card_pos.1 (Nat.cast_pos.1 hp);exact⟨p,(mf.1 hp).2.1⟩)) (fun e=>ij P e.1)
  (A.fiR _ h.redraws) ?_
 obtain⟨j,hj⟩:=h.SP;have he:A.m w=fun l=>A.Fe w v l j:=funext fun l=>(hj l.1 (A.lV l.2)).s;rw[he]
 exact EC _ _
structure Rigid(w:Vw)(v:B.DO d):Prop where
 good:A.tb w
 frame:Slope.Frm (A.role w) (A.m w) (A.Fe w v) 2
 affine:GO (A.role w) (A.X w) (A.m w) (A.h w)
 constant:Slope.nd (A.role w) (A.m w) (A.h w) (A.Fe w v) 2
 st:SO (vec D v) (A.wW w) (w.height P)
lemma stW{Y}(s:Sv P G U Y)(Z:B.RT)(hv:P.Gen v):∀ᶠ i in U,SO (vec D v) (A.wW (Y i)) ((Y i).height P):=by
 apply st;intro l t ht ε he
 filter_upwards[(show ∀ᶠ i in U,∃k∈A.keep (Y i),dist (P.feature v k) (P.feature v l)<ε∧|(Y i).off P k-t|<ε from by
  let r:=B.role l;let f:=Bm (P.feature v l) ε;have hf:CT f:=cb _ _
  let a:=fun p:B.Nd=>if B.lV D (B.ra p r) then f (P.feature v (B.ra p r)) else 0
  have⟨c,hc,h⟩:=hv.flags r f hf;have hh:=h (fun _=>Lx _ _) l rfl l.2 (bz _ he)
  have⟨C,hC,hb⟩:=vF s.geo hv hf r
  have ha (p:B.Nd):|a p|<=C:=by change|(fun p=>a p) p|<=C;simpa only[Ph.lv,ND] using hb p.1
  let z:Pt:=(0,t)
  have hz:len2 z<1:=by simp[len2,z];nlinarith[An t,sa t]
  have hL:=(S.pH 0).one_le;let η:=ε/(1+L);have hη:0<η:=Dv he (by linarith)
  have⟨γ,hγ,hh'⟩:=ric s A Z (u:=a) hh hc hC ha hz hη;filter_upwards[hh',s.pos] with i hi hr
  have⟨V,hcard,hV⟩:=hi;have hpos:(0:R)<#V:=lO (by positivity) hcard
  have⟨p,hp⟩:=card_pos.1 (Nat.cast_pos.1 hpos);have⟨hn,ho,hd,hz',hp'⟩:=hV p hp
  have h1:B.lV D (B.ra p r):=by by_contra h1;simp[a,h1] at hp'
  rw[show a p=_ from ip h1] at hp';refine⟨B.ra p r,A.kp hn hd ho _ h1,Bp.1 hp',?_⟩;let y:=(Y i).site P p
  have hu':=(Y i).tN P (B.iA p r);rw[de] at hz';have hy:|y.2-t|<η:=(snd_le _).tl hz'
  have hx:|y.1|<η:=by have hh:=(fst_le _).tl hz';simpa only[Prod.fst_sub,z,bZ] using hh
  rw[←sub_eq_iff_eq_add'.2 hu',sub_right_comm];apply(AS _ _).tl;rw[Am]
  have hb':=MM (B.sB (B.ra p r)) hx.le (An _) (by linarith:0<=L);have he':(1+L)*η=ε:=dc _ (by linarith)
  exact(add_lt_add_of_lt_of_le hy hb').trans_eq (by linarith))] with i hi
 let⟨k,hk,h1,h2⟩:=hi;rw[Prod.dist_eq] at h1;exact⟨⟨k,A.lV hk⟩,A.MW.2 hk,(max_lt_iff.1 h1).1,h2⟩
end Ct
structure Regular(A:Ct P G)(v:B.DO d)(ν:N->N):Prop where
 list:LD G B v
 reproduce:B.RU D v
 localAcc:Lcc P
 survey:Sv P G aT (bV ν)
 rigid:∀ᶠ n in U,A.Rigid (bV ν n) v
lemma Ol(h:LD G B v)(hrep:B.RU D v):∃(P:B.Ph D)(A:Ct P G)(ν:ℕ->ℕ),Regular A v ν:=by
 let⟨P,hg,_,ha⟩:=h.root.ri.ph h.root.trace;have ht:=fun K J=>ha J K;have hv:=P.md h.md;let⟨Z⟩:=P.good.Ru
 let⟨ν,hν⟩:=glV h.root.ri hg;have s:Sv P G U (bV ν):=hν.mono UL;let J:=ap P.A 4;let N:=max (rD P.A) (J+1)
 let⟨η,u⟩:=mov h.root.ri hg ht J;let⟨A,hA,hw⟩:=s.gdW Z (fun _=>rfl) N (Lx _ _);have hN:J+1<=A.K:=(by grind)
 have hn:=by
  apply Ultrafilter.eventually_not.2;intro hn
  obtain⟨ε,he,k,hk,Q,hq⟩:=A.sequence (fun _=>rfl) h.redraws hw hn;let K:=ap P.A 1
  obtain⟨C,hC,θ,hθ,hfit⟩:=A.IT s Z hN hq hrep K
  apply A.nonzero s u Z hv h.Sn h.redraws he hq (le_refl J) hN LR hC hθ hfit
  apply A.FV s Z (fun _=>rfl) hv h.Sn (Ct.liF P Z h) (by simp at hk;omega) hq;intro g hg hz p
  have hh:=FM s u hv (by omega)
   (le_refl K) hN
  have hl:=hh.toZero (le_refl J) (A.mmp u hv LR hC hθ hq hfit hg hz p);have ht:=hl.congr (A.laM ν Q g p)
  simpa using(A.moF s Z hv hq hg p).add ht
 refine⟨P,A,ν,h,hrep,ht,hν,?_⟩;filter_upwards[hw,hn,A.stW s Z hv] with n hw' hn' ht';have hf:=A.fnF h hw'
 exact⟨hw',hf,hf.geO (A.inc _) (Classical.byContradiction fun he=>hn' (.inl he)),Classical.byContradiction (fun he=>hn' (.inr he)),ht'⟩
end FL.FR.Sw
end
open Finset
open scoped Classical
end
section
open Filter Topology
section
open Finset
open scoped Classical
namespace FL.FR
namespace Gauge
abbrev De:=Derivation ℚ R R
variable{J:Type*}(w:De->J->ℝ)
def Oo(i j:J):Prop:=∃q:R,q≠0∧∀D,D q=(w D i-w D j)*q
def relation:Setoid J where
 r:=Oo w
 iseqv:=by
  refine⟨?_,?_,?_⟩
  ·exact fun i=>⟨1,Oz,fun D=>by simp⟩
  ·rintro i j ⟨q,hq,h⟩
   refine⟨q⁻¹,iz hq,fun D=>?_⟩;rw[D.leibniz_inv,sQ,h];field_simp;ring
  ·rintro i j k ⟨q,hq,h⟩⟨q',hq',h'⟩
   refine⟨q*q',mz hq hq',fun D=>?_⟩;rw[D.leibniz,sQ,sQ,h,h'];ring
lemma al:∃s:J->ℝ,(∀i,s i≠0)∧∀i j (q:ℝ),(∀D,D q=(w D i-w D j)*q)->IA ℚ (q*s j/s i):=by
 let R:=relation w
 let c (i:J):=Quotient.out (Quotient.mk R i)
 have he (i:J):Oo w i (c i):=Quotient.exact (Quotient.out_eq (Quotient.mk R i)).s;choose s hs hD using he
 refine⟨s,hs,?_⟩;intro i j q h;by_cases hq:q=0
 ·apply aO
  grind
 have hc:c i=c j:=cA Quotient.out
  (Quotient.sound ⟨q,hq,h⟩)
 apply aO;intro D;rw[D.leibniz_div,D.leibniz,h,hD,hD,hc];ring
end Gauge
open Gauge
variable{St LB:Type*}{a:St->F4->LB}{X:St->ℝ×ℝ}{m h:LB->ℝ}
def weight(a:St->F4->LB)(m:LB->R)(e:St)(r:F4):=(m (a e r)-m (a e 0))/(m (a e 1)-m (a e 0))
lemma moD(hi:Inc a X m h)(hg:GO a X m h)(D:De):∃w∈rr a m,(D∘m)-m*w∈rr a m:=by
 have ha:Af a X m (D∘h) (D∘m):=by
  intro e
  have hde (r:F4):(D∘h) (a e r)+(D∘m) (a e r)*(X e).1=D (X e).2+(-D (X e).1)*(m∘a e) r:=by
   simp[ca,hi e r,map_add,D.leibniz,sQ];ring
  dsimp only;simp_rw [hde];exact dTA ..
 let⟨_,_,u,hu,w,hw,_,he⟩:=hg _ _ ha;grind
lemma wE(ht:∀e,Ij (m∘a e))
  {z}(hz:z∈rr a m)(e)(r):z (a e r)=z (a e 0)+weight a m e r*(z (a e 1)-z (a e 0)):=dj (rI.1 hz e) ((ht e).ne (by decide)) r
lemma wM(ht:∀e,Ij (m∘a e))(e)(r):m (a e r)-m (a e 0)=weight a m e r*(m (a e 1)-m (a e 0)):=by exact(divC _ (SZ.2 ((ht e).ne (by decide)))).s
lemma wtD(ht:∀e,Ij (m∘a e)){D:De}{w}
  (hw:w∈rr a m)(hu:(D∘m)-m*w∈rr a m)
  (e:St)(r:F4):D (weight a m e r)=(w (a e r)-w (a e 1))*weight a m e r∧D (1-weight a m e r)=(w (a e r)-w (a e 0))*(1-weight a m e r):=by
 have hb:m (a e 1)-m (a e 0)≠0:=SZ.2 ((ht e).ne (by decide));have he:=wE ht hu e r;have hv:=wE ht hw e r
 simp at he;have hh:=cA D (wM ht e r);simp at hh
 have hd:D (weight a m e r)=(w (a e r)-w (a e 1))*weight a m e r:=by
  apply mul_right_cancel₀ hb
  linear_combination he-hh+w (a e r)*wM ht e r+m (a e 0)*hv
 refine⟨hd,?_⟩;rw[mS,D.map_one_eq_zero,hd];linear_combination-hv
lemma alW(hi:Inc a X m h)(hg:GO a X m h)
  (ht:∀e,Ij (m∘a e)):∃s:LB->R,(∀i,s i≠0)∧∀e r,IA ℚ ((1-weight a m e r)*s (a e 0)/s (a e r))∧IA ℚ (weight a m e r*s (a e 1)/s (a e r)):=by
 choose w hw hu using moD hi hg;let⟨s,hs,h⟩:=al w
 exact⟨s,hs,fun e r=>⟨h _ _ _ (fun D=>(wtD ht (hw D) (hu D) e r).2),h _ _ _ (fun D=>(wtD ht (hw D) (hu D) e r).1)⟩⟩
end FL.FR
end
section
open scoped Classical
namespace FL
namespace FR
variable{St LB:Type*}
section
variable{ι:Type*}{l:Filter ι}[fT St][fT LB]{ra:St->F4->LB}{X:St->ℝ×ℝ}{m h:LB->ℝ}
def IF(ra:St->F4->LB)(m u v:LB->R):Prop:=∃b∈rr ra m,(∀i,b i≠0)∧u*b∈rr ra m∧v*b∈rr ra m
set_option maxHeartbeats 800000 in
lemma ej (hi : Inc ra X m h) (hgen : GO ra X m h)
    (Y : ι → St → ℝ × ℝ) (u v : ι → LB → ℝ)
    (hX : ∀ e, Lf (fun n => Y n e) l (𝓝 (X e)))
    (hm : ∀ i, Lf (fun n => u n i) l (𝓝 (m i)))
    (hh : ∀ i, Lf (fun n => v n i) l (𝓝 (h i)))
    (hy : ∀ᶠ n in l, Inc ra (Y n) (u n) (v n)) :
    ∀ᶠ n in l, IF ra m (u n) (v n) :=Planar.localRedrawing ra X m h (fun e=>DT (m∘ra e)) (rr ra m)
 (RO _ _) (dw _ _) (dW _ _ _ _ hi) (fun _ hf=>rI.1 hf) hgen Y u v hX hm hh hy
end
variable{a:St->F4->LB}{X:St->ℝ×ℝ}{m h u v:LB->ℝ}
def cr(a:St->F4->LB)(m:LB->R)(e:St):=weight a m e 2*(1-weight a m e 3)/(weight a m e 3*(1-weight a m e 2))
def SW(a:St->F4->LB)(m s:LB->R)(e:St)(r:F4):=weight a m e r*s (a e 1)/s (a e r)
def sV(a:St->F4->LB)(m s:LB->R)(e:St)(r:F4):=(1-weight a m e r)*s (a e 0)/s (a e r)
lemma crSc(s)(hs:∀i,s i≠0)(e):cr a m e=SW a m s e 2*sV a m s e 3/
   (SW a m s e 3*sV a m s e 2):=by
 let k:=s (a e 1)*s (a e 0)/(s (a e 2)*s (a e 3));have hk:k≠0:=(by grind);rw[cr,←mul_div_mul_right _ _ hk]
 unfold SW sV k;ring
lemma crl(hi:Inc a X m h)(hg:GO a X m h)
  (ht:∀e,Ij (m∘a e))(e):IA ℚ (cr a m e):=by
 let⟨s,hs,hh⟩:=alW hi hg ht;rw[crSc s hs e];rw[DQ]
 exact((hh e 2).2.mul (hh e 3).1).mul
  (IsAlgebraic.inv_iff.2 ((hh e 3).2.mul (hh e 2).1))
lemma crT(ht:∀e,Ij (m∘a e))
  (hu:∀e,Ij (u∘a e))(hl:IF a m u v)(e):cr a u e=cr a m e:=by
 let⟨b,hb,hb',hg,_⟩:=hl
 have he (r:F4):weight a u e r=SW a m b e r:=by
  have hz:=wE ht hg e r;simp at hz
  have hne:u (a e 1)-u (a e 0)≠0:=SZ.2 ((hu e).ne (by decide));unfold SW;unfold weight
  apply(div_eq_div_iff hne (hb' _)).2
  change(u (a e r)-u (a e 0))*b (a e r)=weight a m e r*b (a e 1)*(u (a e 1)-u (a e 0))
  linear_combination hz-u (a e 0)*wE ht hb e r
 have hv (r:F4):1-weight a u e r=sV a m b e r:=by rw[he,SW,sV];field_simp [hb'];linarith only[wE ht hb e r]
 rw[crSc b hb' (m:=m) e,cr,hv,hv,he,he]
end FR
end FL
end
open Finset EuclideanGeometry
open scoped Classical
namespace FL
namespace FR
open Ay
variable{F:FA}{L a δ:ℝ}{S:PH L a δ}
def Gh.tg(P:Gh F L a):Prop:=∀i∈P.labels,∀x:R,|x|<=1->
  P.SP i x=P.SP i 0∧P.graph i x=P.SP i 0*x+P.graph i 0
def Gh.ratio(P:Gh F L a)(z:E2):R:=cr (fun y r=>port F r y) (fun i=>P.SP i 0) z
variable{St LB:Type*}[fT St][fT LB]{ra:St->F4->LB}{X:St->ℝ×ℝ}{m h:LB->ℝ}
namespace Bl
variable(B:Bl S ra X m)
def nX(B:Bl S ra X m)(n:N)(e:St):=my (B.origin n) (B.scale n) ((S.pH n).loc (B.z e n))
def nM(B:Bl S ra X m)(n:N)(i:LB):=(S.pH n).SP (B.i i n) 0
def nH(B:Bl S ra X m)(n:N)(i:LB):=((S.pH n).graph (B.i i n) 0+B.nM n i*(B.origin n).1-(B.origin n).2)/B.scale n
omit [fT LB] in
lemma Rz(hs:∀n,(S.pH n).tg):∀ᶠ n in U,Inc ra (B.nX n) (B.nM n) (B.nH n):=by
 apply Ea.2;intro e;apply Ea.2
 intro r;filter_upwards[B.site e,B.tH e r] with n he ht;let⟨hl,hh⟩:=(S.pH n).tH _ he r;rw[ht] at hl hh
 rw[(hs n _ hl _ ((S.pH n).Hz _ he)).2] at hh;simp[nX,my,nH,nM,←hh];ring
omit [fT LB][fT St] in
lemma nw(hs:∀n,(S.pH n).tg)
  (hu:∀i,∃e r,ra e r=i)(i):Lf (fun n=>B.nM n i) U (𝓝 (m i)):=by
 obtain⟨e,r,rfl⟩:=hu i;apply(B.SP e r).congr';filter_upwards[B.site e,B.label (ra e r)] with n he hl
 exact(hs n _ hl _ ((S.pH n).Hz _ he)).1
omit [fT LB] in
lemma nHL(hs:∀n,(S.pH n).tg)
  (hu:∀i,∃e r,ra e r=i)(hi:Inc ra X m h)(i):Lf (fun n=>B.nH n i) U (𝓝 (h i)):=by
 obtain⟨e,r,rfl⟩:=hu i;rw[show h (ra e r)=(X e).2-m (ra e r)*(X e).1 by linarith only[hi e r]]
 apply((B.lY e).sub ((B.nw hs hu _).mul (B.LX e))).congr';filter_upwards[B.Rz hs] with n hn
 change(B.nX n e).2-_*(B.nX n e).1=_;rw[hn e r,af]
omit [fT LB][fT St] in
lemma rtq(e):∀ᶠ n in U,(S.pH n).ratio (B.z e n)=cr ra (B.nM n) e:=by
 filter_upwards[Ea.2 (B.tH e)] with n hn
 simp[Gh.ratio,cr,weight,nM,hn]
lemma TD(hs:∀n,(S.pH n).tg)
  (hu:∀i,∃e r,ra e r=i)(hi:Inc ra X m h)
  (hg:GO ra X m h)(ht:∀e,Ij (m∘ra e)):∀ᶠ n in U,∀e,(S.pH n).ratio (B.z e n)=cr ra m e∧IA ℚ ((S.pH n).ratio (B.z e n)):=by
 filter_upwards[(show ∀ᶠ n in U,∀e,cr ra (B.nM n) e=cr ra m e∧IA ℚ (cr ra (B.nM n) e) from by
  let hm:=nw B hs hu;let hh:=nHL B hs hu hi
  have hu:∀ᶠ n in U,∀e,Ij (B.nM n∘ra e):=by
   apply Ea.2;intro e
   have hn (r t:F4):∀ᶠ n in U,B.nM n (ra e r)=B.nM n (ra e t)->r=t:=by
    by_cases h:r=t
    ·exact .fa fun _ _=>h
    ·have hh:=((hm (ra e r)).sub (hm (ra e t))).eventually_ne
      (SZ.2 ((ht e).ne h))
     grind
   filter_upwards[Ea.2 fun r=>Ea.2 (hn r)] with n hn';tauto
  filter_upwards[ej hi hg B.nX B.nM B.nH B.loc hm hh (Rz B hs),hu] with n hl hn;intro e;rw[crT ht hn hl]
  exact⟨rfl,crl hi hg ht e⟩),Ea.2 B.rtq] with n hn he
 grind
end Bl
end FR
open FR
end FL
end
open Finset
open Filter
section
open EuclideanGeometry Erdos102
section
open scoped Classical Pointwise
namespace FL.Hm
open FL.Additive
abbrev V:=R×E2
def pt(x:V):E2:=x.1⁻¹•x.2
def Rp(w:R)(p:E2):V:=(w,w•p)
section
variable{a b c d:V}{s t:ℝ}{P:FS E2}{X:FS V}{k:N}
lemma ptR(hs:s≠0)(p):pt (Rp s p)=p:=by simp[pt,Rp,sS,hs]
structure Represents(P:FS E2)(X:FS V):Prop where
 regular:∀x∈X,x.1≠0
 Ht:∀x∈X,pt x∈P
 inj:Set.InjOn pt ↑X
lemma rpS(t)(s)(p):t•Rp s p=Rp (t*s) p:=by simp[Rp,Prod.smul_mk,sS]
end
variable{ι:Type*}{x y z:ι->V}{E:FS ι}{t u:ℝ}{k n:N}{δ:ℝ}
def compatible(x y z:ι->V)(e:ι)(q:R×R):=q.1≠0∧x e+q.1•y e=q.2•z e
lemma fnC(k)(hδ:0<δ)(F:FS (R×R)):∀ᶠ n:N in aT,∀{ι:Type*}(E:FS ι)(P:FS E2)
   (x y z:ι->V),#(E.image x)<=n->#(E.image y)<=n->#(E.image z)<=n->Represents P (E.image x)->maxCollinear P<=k->Set.InjOn (fun e=>(x e,y e)) ↑E->(∀e∈E,∃q∈F,compatible x y z e q)->(#E:R)<δ*(n:R)^2:=by
 filter_upwards[(Planar.coefficientLists).1 k hδ F] with n hn
 intro ι E P x y z hx hy hz hp hk
 exact hn E P x y z hx hy hz ⟨hp.regular,hp.Ht,hp.inj⟩
  (fun L hl=>((le_maxCollinear_iff _ _).2 ⟨L,hl,le_rfl⟩).t hk)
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
def FR.PH.Real(S:PH L a δ)(k:N):=∀n:N,(S.pH n).Real k
end
def Ec(k:N)(r:R):Prop:=∀{L a δ:R}(S:PH L a δ),S.Real k->
  (∀n,∀e∈(S.fam n).cE,(S.pH n).ratio e=r)->False
section
variable{k n:N}{r L a δ:ℝ}
lemma Ec.bD(h:Ec k r)(L a)(hd:0<δ):∃N:ℕ,∀F:FA,∀P:Gh F L a,P.Real k->(∀e∈F.cE,P.ratio e=r)->N<=#F.points->δ*(#F.points:R)^2<=#F.cE->False:=by
 by_contra! hh
 let⟨S,hs⟩:=pOA
  (L:=L) (a:=a)
  (fun{F} P=>P.Real k∧∀e∈F.cE,P.ratio e=r) hd (by intro N;let⟨F,P,hp,hq,hn,he⟩:=hh N;tauto)
 exact h S (fun n=>(hs n).1) (fun n=>(hs n).2)
end
namespace FR
open Ay
variable{F:FA}{k:N}{a L δ:ℝ}{S:PH L a δ}{St LB:Type*}{A:St->F4->LB}{X:St->ℝ×ℝ}{m h:LB->ℝ}{R:LB->V}
structure Model(A:St->F4->LB)(m:LB->ℝ)(k:N)(R:LB->V):Prop where
 regular:∀i,(R i).1≠0
 faithful:Ij (pt∘R)
 bound:∃P:FS E2,maxCollinear P<=k∧∀i,pt (R i)∈P
 pairs:∀i j:F4,i≠j->Ij fun e=>(A e i,A e j)
 linear:∀e r,R (A e r)=(1-weight A m e r)•R (A e 0)+weight A m e r•R (A e 1)
lemma Gh.UP{P:Gh F L a}(hp:P.tg)
  {e f}(he:e∈F.cE)(hf:f∈F.cE)
  {i j:F4}(hi:i≠j)(hu:port F i e=port F i f)(hv:port F j e=port F j f):e=f:=by
 have hh (z)(hz:z∈F.cE)(i:F4):(P.loc z).2=P.SP (port F i z) 0*(P.loc z).1+P.graph (port F i z) 0:=by
  let⟨hl,ht⟩:=P.tH z hz i;exact ht.s.t (hp _ hl _ (P.Hz _ hz)).2
 have h1:=hh e he i;have h2:=hh e he j;rw[hu] at h1;rw[hv] at h2;have ht:=P.pos.te (P.Tv f hf f hf i j hi)
 rw[(hp _ (P.tH f hf i).1 _ (P.Hz _ hf)).1,(hp _ (P.tH f hf j).1 _ (P.Hz _ hf)).1] at ht
 have hx:(P.loc e).1=(P.loc f).1:=by grind
 exact P.inj he hf (by grind)
lemma Bl.UP(B:Bl S A X m)(hs:∀n,(S.pH n).tg)
  {i j}(hi:i≠j):Ij fun e=>(A e i,A e j):=by
 intro e f heq;by_contra hn
 let⟨n,h0,h1,h2,h3,h4,h5,h6⟩:=((B.sepSite e f hn).and ((B.site e).and ((B.site f).and ((B.tH e i).and
   ((B.tH e j).and ((B.tH f i).and (B.tH f j))))))).exists
 apply h0
 exact Gh.UP (hs n) h1 h2 hi
  (by grind)
  (by grind)
lemma combo(ht:∀e,Ij (m∘A e))(x y z)
  {u v w}(hu:u∈rr A m)(hv:v∈rr A m)
  (hw:w∈rr A m)
  (hr:∀i,R i=u i•x+v i•y+w i•z)(e)(r):R (A e r)=(1-weight A m e r)•R (A e 0)+weight A m e r•R (A e 1):=by
 rw[hr,hr,hr,wE ht hu,wE ht hv,wE ht hw];module
lemma Bl.frC(B:Bl S A X m)(n)
  (hb:IF A m (B.nM n) (B.nH n))(x y z:V)
  (f:LB->V)
  (hf:∀l,f l=x+(S.pH n).SP (B.i l n) 0•y+(S.pH n).graph (B.i l n) 0•z):∃b∈rr A m,(∀l,b l≠0)∧B.nM n*b∈rr A m∧B.nH n*b∈rr A m∧∀l,b l•f l=b l•(x+(B.origin n).2•z)+(B.nM n*b) l•(y-(B.origin n).1•z)+(B.nH n*b) l•(B.scale n•z):=by
 let⟨u,hu,hn,hm,hh⟩:=hb;refine⟨u,hu,hn,hm,hh,?_⟩;intro l
 have he:(S.pH n).graph (B.i l n) 0=B.nH n l*B.scale n-B.nM n l*(B.origin n).1+(B.origin n).2:=by
  rw[nH,divC _ (B.positive _).ne',nM];ring
 rw[hf,he,Pi.mul_apply,Pi.mul_apply,show(S.pH n).SP (B.i l n) 0=B.nM n l from rfl];module
lemma Bl.model[fT St][fT LB](B:Bl S A X m)
  (hr:S.Real k)(hu:∀i,∃e r,A e r=i)(hi:Inc A X m h)
  (hg:GO A X m h)(ht:∀e,Ij (m∘A e)):∃R:LB->V,Model A m k R:=by
 have hs:∀n,(S.pH n).tg:=fun n=>(hr n).sg
 have hl:=ej hi hg B.nX B.nM B.nH B.loc
  (B.nw hs hu) (B.nHL hs hu hi) (B.Rz hs)
 have he:∀ᶠ n in U,Ij (fun i=>B.i i n):=by
  have hh (i j):∀ᶠ n in U,B.i i n=B.i j n->i=j:=by
   by_cases h:i=j
   ·exact .fa fun _ _=>h
   ·exact(B.sepLabel i j h).m (by grind)
  filter_upwards[Ea.2 fun i=>Ea.2 (hh i)] with n hn;trivial
 let⟨n,hL,hj,hl⟩:=(hl.and (he.and (Ea.2 B.label))).exists;let⟨x,y,z,hh⟩:=(hr n).Pj
 choose t hn he using(fun i=>hh _ (hl i));let f (i:LB):=Rp (t i) (B.i i n)
 let⟨b,hb,hb',hm,hh',hb''⟩:=B.frC n hL x y z f he;let R (i:LB):=b i•f i
 have hp (i:LB):pt (R i)=B.i i n:=by unfold R f;rw[rpS,ptR (by grind)]
 refine⟨R,fun i=>mz (hb' _) (hn _),?_,⟨(S.fam n).points,(hr n).Cp,?_⟩,fun _ _ he=>B.UP hs he,combo ht _ _ _ hb hm hh' hb''⟩
 ·intro i j h
  apply hj;grind
 ·intro i
  rw[hp];exact(S.pH n).subset (hl i)
structure Sg(S:PH L a δ)(k:N)(r:ℝ):Prop where
 planar:S.Real k
 alg:IA ℚ r
 pos:0<r
 small:r<1
 ratio:∀n,∀e∈(S.fam n).cE,(S.pH n).ratio e=r
section
variable{r:ℝ}
open Sw RD
variable{B:RD S}{D:S.Data}{G:SH D.tS}{P:B.Ph D}{d:N}{v:B.DO d}{T:Ct P G}{ν:N->N}
lemma Sg.mdl(hS:Sg S k r)(g:Regular T v ν):∀ᶠ n in U,let w:=bV ν n
   (∃R:↥(T.keep w)->V,Model (T.role w) (T.m w) k R)∧∀e,cr (T.role w) (T.m w) e=r:=by
 let s:=g.survey.mono UL;filter_upwards[g.rigid,s.scale] with n hn hs
 exact(by
  refine⟨(T.bw _ hs s.geo.oZ).model hS.planar hn.frame.used (T.inc _) hn.affine hn.frame.Tv,?_⟩
  intro e
  let⟨n,he,hn⟩:=(((T.bw _ hs s.geo.oZ).site e).and
   ((T.bw _ hs s.geo.oZ).TD (fun n=>(hS.planar n).sg) hn.frame.used (T.inc _) hn.affine hn.frame.Tv)).exists
  exact(hn e).1.s.t (hS.ratio _ _ he))
def Impossible:Prop:=∀{L a δ:ℝ}{S:PH L a δ}{k:N}{r:ℝ},Sg S k r->
  ∀{B:RD S}{D:S.Data}{G:SH D.tS}
   {P:B.Ph D}{d:N}{v:B.DO d}{T:Ct P G}{ν:N->N},Regular T v ν->False
end
namespace Infinity
section
variable{u v t x y z r:ℝ}{a b c d:V}
def i:F4->F4:=![3,2,1,0]
def j:F4->F4:=![2,3,0,1]
def l:F4->F4:=![1,0,3,2]
lemma apr(w):i w≠j w∧i w≠w∧j w≠w∧l w≠w:=by revert w;decide
def Exa(A:St->F4->LB)(y:LB->ℝ)(w:F4)(e:St):Prop:=y (A e w)=0∧∀j,j≠w->y (A e j)≠0
def SL(R:LB->V)(y:LB->ℝ)(a:LB):=(y a)⁻¹•R a
lemma asq(hR:Model A m k R)(ht:∀e,Ij (m∘A e))
  {y}(hy:y∈rr A m)
  {w}{e}(hr:cr A m e=r)(he:Exa A y w e):SL R y (A e (i w))+(-r)•SL R y (A e (j w))=(1-r)•SL R y (A e (l w)):=by
 let u:=weight A m e 2;let v:=weight A m e 3
 have hv:v≠0:=div_ne_zero (SZ.2 ((ht e).ne (by decide:(3:F4)≠0)))
   (SZ.2 ((ht e).ne (by decide:(1:F4)≠0)))
 have hw:1-u≠0:=by
  intro he;have hu:=wM ht e 2;rw[show weight A m e 2=1 from(by grind),om] at hu
  exact(ht e).ne (by decide:(2:F4)≠1) (by grind)
 have hc:u*(1-v)/(v*(1-u))=r:=hr
 have h1:y (A e 2)=(1-u)*y (A e 0)+u*y (A e 1):=by rw[wE ht hy e 2];unfold u;ring
 have h2:y (A e 3)=(1-v)*y (A e 0)+v*y (A e 1):=by rw[wE ht hy e 3];unfold v;ring
 exact Planar.atInfinity (R∘A e) (y∘A e) u v (w:=w) hv hw hc h1 h2 (hR.linear e 2) (hR.linear e 3) he
end
variable{E:FS St}{P:FS E2}{y:LB->ℝ}{w:F4}{r:ℝ}
lemma sD{i}(hy:y i≠0):pt (SL R y i)=pt (R i):=by simp[pt,SL,sS,hy]
lemma sj(hR:Model A m k R){i j}(hi:y i≠0)(hj:y j≠0)
  (he:SL R y i=SL R y j):i=j:=hR.faithful (show pt (R i)=pt (R j) by
  rw[←sD hi,←sD hj,he])
lemma Re(hR:Model A m k R)(hp:∀i,pt (R i)∈P)
  {f}(hy:∀e∈E,y (f e)≠0):Represents P (E.image (SL R y∘f)):=by
 constructor
 ·intro x hx
  obtain⟨e,he,rfl⟩:=mG.1 hx;exact mz (iz (hy e he)) (hR.regular _)
 ·intro x hx
  obtain⟨e,he,rfl⟩:=mG.1 hx;rw[ca,sD (hy e he)];exact hp _
 ·intro x hx z hz he
  obtain⟨e,hu,rfl⟩:=mG.1 hx;obtain⟨g,hv,rfl⟩:=mG.1 hz;simp[ca,sD (hy _ hu),sD (hy _ hv)] at he
  exact cA (SL R y) (hR.faithful he)
lemma onR(k){r}(hr:0<r)(hd:0<δ):∀ᶠ n:N in aT,∀{St LB:Type*}[fT LB](E:FS St)
   (A:St->F4->LB)(m:LB->ℝ)(R:LB->V)
   (y:LB->ℝ)(w:F4),Fintype.card LB<=n->Model A m k R->(∀e,Ij (m∘A e))->y∈rr A m->(∀e,cr A m e=r)->(∀e∈E,Exa A y w e)->(#E:ℝ)<δ*(n:ℝ)^2:=by
 filter_upwards[fnC k hd {(-r,1-r)}] with n hn;intro St LB _ E A m R y w hc hR ht hy hg he
 obtain⟨P,hP,hp⟩:=hR.bound;let f (z:F4)(e:St):=A e z
 have hb (z:F4):=((show(E.image ((SL R y)∘(f z))).card<=Fintype.card LB from by
  rw[←image_image]
  exact card_image_le.trans (card_le_univ _))).t hc
 obtain⟨h1,h2,h3,_⟩:=apr w
 refine hn E P _ _ _ (hb (i w)) (hb (j w)) (hb (l w))
  (Re hR hp (fun e hu=>(he e hu).2 _ h2)) hP ?_ ?_
 ·intro e hu g hv heq
  apply hR.pairs _ _ h1
  exact Prod.ext (sj hR ((he _ hu).2 _ h2) ((he _ hv).2 _ h2)
   (by grind)) (sj hR ((he _ hu).2 _ h3) ((he _ hv).2 _ h3)
   (cA Prod.snd heq))
 ·intro e hu
  exact⟨_,mem_singleton_self _,(by grind),asq hR ht hy (hg e) (he _ hu)⟩
end Infinity
end FR
end FL
end
section
open Topology EuclideanGeometry
open scoped Classical
namespace FL.FR
namespace Ay
variable{Ω:N->Type*}[∀n,fT (Ω n)][∀n,Nonempty (Ω n)]{J:Type*}[Finite J]
lemma cptr(A:J->N->Mask Ω)(h:∀i j k,j<=k->∀n x,A i k n x->A i j n x)
  (Q:N->N->Prop)(hQ:∀j,∀ᶠ n in U,Q j n):∃ν:N->N,Lf ν U aT∧(∀ᶠ n in U,Q (ν n) n)∧∀i,TY (fun r:Ro Ω=>(∀j,∀ᶠ n in U,A i j n (r n))->∀ᶠ n in U,A i (ν n) n (r n)):=(Planar.regularSamples Ω).2.2.2.2 A h Q hQ
end Ay
section
open Ay RD Sw
variable{L a δ:ℝ}{S:PH L a δ}{B B':RD S}{D:S.Data}{G:SH D.tS}{P:B.Ph D}{d:N}{v:B.DO d}{w:B'.DO d}
section
variable{T:Ct P G}{ν:N->N}{k J:N}{r:ℝ}
abbrev RW(d:N):=(Fin d->R)→ₗ[R] R
abbrev Space(d:N):=Submodule R (Fin d->R)
def Mx(G:SH D.tS)(d:N):Prop:=¬∃C:RD S,∃u:C.DO (d+1),LD G C u
def Block(D:S.Data)(v:B.DO d)(f:RW d)(H:Space d):Prop:=(∀l,B.lV D l->f (v l)=0∨f (v l)=1)∧(∀p,B.se D p->∀i j,f (v (B.ra p i))=f (v (B.ra p j)))∧(∃p,B.se D p∧f (v (B.ra p 0))=1)∧(∀l,B.lV D l->f (v l)=1->v l∈H)
structure MB(G:SH D.tS)(v:B.DO d)(f:RW d)
  (H:Space d):Prop where
 data:LD G B v
 maximal:Mx G d
 block:Block D v f H
 least:∀(C:RD S)(u:C.DO d)(g:RW d)(W:Space d),LD G C u->Block D u g W->Module.finrank R H<=Module.finrank R W
lemma xl(G:SH D.tS):∃d:N,∃B:RD S,∃v:B.DO d,LD G B v∧Mx G d:=by
 let⟨m,hm⟩:=Sw.uni G
 let A:=fun n=>∃B:RD S,∃v:B.DO n,LD G B v
 have hmax {n}(h:A n):n<=m:=by let⟨_,v,hv⟩:=h;exact hm hv.root.ri v hv.regular hv.redraws hv.Sn
 let⟨B,hB⟩:=fsL G;let V:=(range (m+1)).filter A;have hh (n):n∈V↔A n:=(by grind)
 let d:=V.max' (⟨2,(by grind)⟩);let⟨B,v,h⟩:=(hh d).1 (Finset.max'_mem _ _)
 exact⟨d,B,v,h,fun he=>(Nat.lt_succ_self d).neG (Finset.le_max' _ _ ((hh _).2 he))⟩
lemma miB(G:SH D.tS):∃d:N,∃B:RD S,∃v:B.DO d,∃f:RW d,∃H:Space d,MB G v f H:=by
 let⟨d,B,v,h,hm⟩:=xl G
 let R (b:N):=∃(C:RD S)(u:C.DO d)(g:RW d)(W:Space d),LD G C u∧Block D u g W∧Module.finrank ℝ W=b
 have hR:∃b,R b:=by
  let⟨j,hj⟩:=h.one;let f:RW d:=LinearMap.proj j
  have hu (p)(hp:B.se D p)(i):f (v (B.ra p i))=1:=hj _ (h.root.ri.good.CV hp _);have h0:=h.root.se
  exact⟨_,B,v,f,⊤,h,⟨fun l hl=>Or.inr (hj _ hl),(by grind),(by grind),(by simp)⟩,rfl⟩
 let⟨C,u,g,W,hc,hb,hw⟩:=Nat.find_spec hR;refine⟨d,C,u,g,W,hc,hm,hb,?_⟩;intro B' w f H hd ht;rw[hw]
 exact Nat.find_min' hR (by grind)
lemma Mx.linear(hm:Mx G d)(h:LD G B v)
    {g}(hg:B.Ms D (extended v g))
    (hr:∀p:B.Nd,B.se D p->DT (B.SP∘B.ra p)
      (g∘B.ra p)=0):∃f:RW d,∀l,B.lV D l->g l=f (v l):=by
  have he:∃θ:Fin d->R,∀l,B.lV D l->g l=∑j,v l j*θ j:=by
    by_contra ht
    exact hm ⟨B,extended v g,h.root,hg,exR h.redraws hr,exS h.Sn ht,Ep h.one,Ep h.SP⟩
  let⟨θ,hθ⟩:=he
  refine ⟨{ toFun:=fun x=>∑j,x j*θ j
            map_add':=by intro x y;simp[AM,Sa]
            map_smul':=by intro r x;simp[Mu,mA]},hθ⟩
lemma WR(h:B.RR D v)(f:RW d)(p)(hp:B.se D p):DT (B.SP∘B.ra p) (f∘v∘B.ra p)=0:=by
 let u:=B.SP∘B.ra p;funext i
 have he:(u 1-u i)•v (B.ra p 0)+(u i-u 0)•v (B.ra p 1)+(u 0-u 1)•v (B.ra p i)=0:=by
  funext j
  exact CF (h p hp j) i
 have h':=cA f he;rw[map_add,map_add,Mp,Mp,Mp,map_zero] at h';exact h'
lemma Sw.Ct.rwF(T:Ct P G)(w)(h:B.RR D v)(f:RW d):(fun l:T.keep w=>f (v l.1))∈rr (T.role w) (T.m w):=by
 rw[rI];intro e;exact WR h f e.1 (T.mM.1 e.2).2.1
def Bn(D:S.Data)(g:B.Ca->R):=∀l,B.lV D l->g l=0∨g l=1
section
variable{g:B.Ca->ℝ}
lemma Sw.Regular.rpt(h:Regular T v ν)
  (hg:B.Ms D (RD.extended v g))(hb:Bn D g)
  {p}(hp:B.se D p):∃γ:R,0<γ∧∀ᶠ n:N in U,∃E:FS B.Nd,γ*(n:R)^2<=#E∧∀b∈E,b∈T.marks (bV ν n)∧∀i,g (B.ra b i)=g (B.ra p i):=by
 let O:Set (F4->Feature (d+1)):={x|∀i,|(x i).1 0-g (B.ra p i)|<1}
 have ho:IsOpen O:=by
  unfold O;simp only[Set.ofPred_forall]
  exact isOpen_iInter_of_finite fun i=>isOpen_lt (by fun_prop) Cc
 have hh:P.feature (RD.extended v g)∘B.ra p∈O:=by intro i;change|g (B.ra p i)-g (B.ra p i)|<1;simp
 let⟨Z⟩:=P.good.Ru;let⟨γ,hγ,he⟩:=T.EU (h.survey.mono UL) Z (P.md hg) hp ho hh;refine⟨γ,hγ,?_⟩
 filter_upwards[he] with n hn;let⟨E,hc,hE⟩:=hn;refine⟨E,hc,fun b hu=>⟨(hE b hu).1,fun i=>?_⟩⟩
 exact br (hb _ (P.good.CV ((T.mM.1 (hE b hu).1).2.1) i)) (hb _ (P.good.CV hp i))
  ((hE b hu).2 i)
lemma Sw.Regular.kpC(h:Regular T v ν):∃M:N,0<M∧∀ᶠ n in U,Fintype.card ↥(T.keep (bV ν n))<=M*n:=by
 let⟨Z⟩:=P.good.Ru;let⟨C,hC,hc⟩:=(h.survey.mono UL).count Z T.K;let⟨M,hM⟩:=eG C
 refine⟨M,Nat.cast_pos.1 (hC.trans hM),?_⟩;filter_upwards[hc] with n hn;rw[cD];apply Ln (CL (fb _ _))
 apply Cl (α:=R)|>.mp;rw[cM];exact hn.t (mulR hM.le (CN _))
lemma rC{u y}(ht:Ij u)
  (hy:DT u y=0){i j}(hi:i≠j)(he:y i=y j)(b):y b=y i:=by
 let t (r:F4):=(u r-u 0)/(u 1-u 0);have hc:u 0≠u 1:=ht.ne (by decide)
 have hn:t i≠t j:=by grind
 have hh (r):y r=y 0+t r*(y 1-y 0):=dj hy hc r;grind
lemma Sw.Regular.allOrNone(h:Regular T v ν)(hS:Sg S k r)
  (hg:B.Ms D (RD.extended v g))(hb:Bn D g)
  (f:RW d)(he:∀p:B.Nd,B.se D p->∀i j,g (B.ra p i)=1->(g (B.ra p j)=1↔f (v (B.ra p j))=0)):∀p:B.Nd,B.se D p->∀i j,g (B.ra p i)=g (B.ra p j):=by
 intro p hp
 have hp' (i)(hi:g (B.ra p i)=1)(j):g (B.ra p j)=1:=by
  by_contra hn
  have hu (b)(hch:B.se D b)
    (hh:∀i,g (B.ra b i)=g (B.ra p i)):f (v (B.ra b i))=0∧∀l,l≠i->f (v (B.ra b l))≠0:=by
   have hh':=he b hch i;have hb':=(hh i).t hi;have h0:=(hh' i hb').1 hb';refine⟨h0,?_⟩;intro l hl hzero
   have heq:f (v (B.ra b j))=f (v (B.ra b l)):=rC (Ct.ij P b) (WR h.list.redraws f b hch)
     hl (hzero.t h0.s) j
   exact hn ((hh j).s.t ((hh' j hb').2 (heq.t hzero)))
  exact(by
   obtain⟨γ,hγ,he⟩:=h.rpt hg hb hp;obtain⟨M,hm,hc⟩:=h.kpC;obtain⟨ε,hε,hε'⟩:=SQ hγ hm
   obtain⟨n,hs,hh,hn,⟨⟨R,hR⟩,hr⟩,E,hE,hE'⟩:=((gro hm).ev (Infinity.onR k hS.pos hε)|>.and
     (hc.and (h.rigid.and ((hS.mdl h).and he)))).exists
   let w:=bV ν n;let U':=(univ:FS ↥(T.marks w)).filter (fun b=>b.1∈E)
   have ha:#E<=#U':=by
    have hsub:E⊆U'.image Subtype.val:=fun e he=>mG.2 ⟨⟨e,(hE' _ he).1⟩,mf.2 ⟨mem_univ _,he⟩,rfl⟩
    exact(CL hsub).t card_image_le
   have hu:=hs U' _ _ _ _ i hh hR hn.frame.Tv
    (T.rwF w h.list.redraws f) hr (by intro b hb';exact hu _ (T.mM.1 b.2).2.1 (hE' _ (mf.1 hb').2).2)
   rw[hε'] at hu;exact hu.neG (hE.t (Cl.2 ha)))
 intro i j;rcases hb _ (P.good.CV hp i) with hi|hi
 ·rcases hb _ (P.good.CV hp j) with hj|hj
  ·exact hi.t hj.s
  ·exact(hp' j hj i).t hj.s
 ·exact hi.t (hp' i hi j).s
end
variable{f y:RW d}{H:Space d}
def CZ(v:B.DO d)(f y:RW d)(l:B.Ca)(j:N):=f (v l)=1∧|y (v l)|<dY j
lemma flag_mono{l}{j b}(hj:j<=b)(h:CZ v f y l b):CZ v f y l j:=by
 refine⟨h.1,h.2.te ?_⟩
 exact pow_le_pow_of_le_one (by norm_num) (by norm_num) hj
def Tag(v:B.DO d)(f y:RW d)(l:B.Ca):=gate (f (v l)=1∧y (v l)=0)
def steps(v:B.DO d)(f y:RW d)(ν:N->N)(n:N)(p:B.Nd)(i:F4):=gate (CZ v f y (B.ra p i) (ν n))
lemma tgB(v)(f y:RW d)(l:B.Ca):Tag v f y l=0∨Tag v f y l=1:=by unfold Tag gate;split<;>simp
lemma Tq(v)(f y:RW d)(l:B.Ca):Tag v f y l=1↔f (v l)=1∧y (v l)=0:=by simp[Tag,gate]
lemma EB(v:B.DO d)(f y:RW d)(ν)(n:N)(p:B.Nd)
  (i:F4):|steps v f y ν n p i|<=1:=by unfold steps gate;grind
def Det(B:RD S)(v:B.DO d)(f y:RW d)(q:N->Index)(ν:N->N):=∀(x:Index)(i:F4),(∀j,∀ᶠ n in U,CZ v f y (B.ra (B.lookup (q n+x)) i) j)->∀ᶠ n in U,CZ v f y (B.ra (B.lookup (q n+x)) i) (ν n)
lemma Ee(v)(f y:RW d)(J:N)
  (Q:N->N->Prop)(hQ:∀j,∀ᶠ n in U,Q j n):∃ν:N->N,Lf ν U aT∧(∀ᶠ n in U,Q (ν n) n)∧TY (fun t:Ro (Wn.CS J)=>Wn.IN J t->
    Det B v f y (Wn.cE J t) ν):=by
 let A (i:F4)(j:N):Mask (Wn.CS J):=fun n a=>CZ v f y (B.ra (B.lookup (Wn.decode J n a)) i) j
 let⟨ν,hν,hν',hc⟩:=cptr A (fun _ _ _ h _ _=>flag_mono h) Q hQ;refine⟨ν,hν,hν',?_⟩
 apply(TY.all (fun x:Index=>TY.all (fun i=>(hc i).move ((Wn.pl J).translate x)))).mono;intro t hh hi x i hu
 filter_upwards[(hh x i (by
  intro j;filter_upwards[hu j,Wn.shift J hi x] with n hn he;unfold A move
  grind)),Wn.shift J hi x] with n hn he
 unfold A move at hn;rwa[he] at hn
variable{q:N->Index}
lemma RD.Transport.copied(h:Transport B B' G q)(p:B'.Nd):∀ᶠ n in U,B.lookup (q n+p)=B.CY q p n:=by
 filter_upwards[h.copy p] with n hn;rfl
lemma RD.Transport.trTa(h:Transport B B' G q)
  (hu:Lf ν U aT)(hc:Det B v f y q ν)(hw:Od B B' D q v w)
  (hb:Block D v f H)(p)(i)(hl:B'.lV D (B'.ra p i)):∀ᶠ n in U,steps v f y ν n (B.CY q p n) i=Tag w f y (B'.ra p i):=by
 let l:=B'.ra p i;let L' (n:N):=B.ra (B.CY q p n) i;have hy:=(((wC y).tendsto _).cp (hw p i hl)).abs
 have h0:=(Bt (((wC f).tendsto _).cp (hw p i hl)) ((h.cY p i).1 hl|>.m fun n hn=>hb.1 _ hn)).2
 by_cases ht:f (w l)=1∧y (w l)=0
 ·have hc':=hc p i (by
   intro j
   filter_upwards[(hy.ev (gx (show|y (w l)|<dY j by rw[ht.2,aZ];exact dP _))),h0,h.copied p] with n hn he hq
   rw[hq];exact⟨he.t ht.1,hn⟩)
  filter_upwards[hc',h.copied p] with n hn hq;rw[hq] at hn;exact(gO hn).t (gO ht).s
 ·have hh:∀ᶠ n in U,¬CZ v f y (L' n) (ν n):=by
   by_cases he:f (w l)=1
   ·have hy':=abs_pos.2 (fun h=>ht ⟨he,h⟩)
    exact((dZ.cp hu).eventually_lt hy hy').m fun n hn hh=>(not_lt_of_ge hn.le hh.2)
   ·exact h0.m fun _ hn hh=>he (hn.s.t hh.1)
  exact hh.m fun _ hn=>(Go hn).t (Go ht).s
lemma RD.LD.translate(h:LD G B v)(J):TY (fun t:Ro (Wn.CS J)=>Wn.IN J t->(∀ᶠ n in U,os S.pl B.root D.mC (Wn.cE J t n))->∃(B':RD S)(w:B'.DO d),Transport B B' G (Wn.cE J t)∧Od B B' D (Wn.cE J t) v w∧LD G B' w∧Covers B B' D v w):=by
 let V:N->B.Assignment d:=fun _ p i=>v (B.ra p i);let⟨M,hM,hm⟩:=h.md.bD
 apply((h.root.transport J).and ((h.root.ri.good.Er (V:=V) J hM (by grind)).and (h.md.rcp J))).mono
 rintro t ⟨hs,ht,hr⟩ hi hp;let⟨B',H⟩:=hs hi hp;let⟨w,hw,hw'⟩:=H.olL hm;have hc:=H.cover (hr hi) (w:=w) hw
 exact⟨B',w,H,hw,⟨H.target,(H.md (V:=V) (v:=w) hw hi ht ⟨_,hM,hw'⟩),H.old hw h.redraws,hc.Sn h.Sn,H.olO hw h.one,H.olS hw h.SP⟩,hc⟩
lemma RD.Transport.olB(h:Transport B B' G q)
  (hu:Od B B' D q v w)(hb:Block D v f H):Bn D (f∘w)∧(∀p,B'.se D p->∀i j,f (w (B'.ra p i))=f (w (B'.ra p j)))∧(∀l,B'.lV D l->f (w l)=1->w l∈H):=by
 have ht (p:B'.Nd)(i)(hl:B'.lV D (B'.ra p i)):=(wC f).continuousAt.tendsto.cp (hu p i hl)
 have he (l)(hl:B'.lV D l):(f (w l)=0∨f (w l)=1)∧(f (w l)=1->w l∈H):=by
  let p:=(B'.rep l).1
  let i:=(B'.rep l).2;have hh:=B'.cR l;have hh':=hh.s ▸ hl;have ht':=(h.cY p i).1 hh'
  have⟨ha,hc⟩:=Bt (ht p i hh') (ht'.m fun _ hn=>hb.1 _ hn);rw[←hh];refine⟨ha,fun hf=>?_⟩
  exact(H.closed_of_finiteDimensional).mem_of_tendsto (hu p i hh')
   ((ht'.and hc).m fun _ hn=>hb.2.2.2 _ hn.1 (hn.2.t hf))
 refine⟨fun l hl=>(he l hl).1,?_,(by grind)⟩;intro p hp i j;have hl:=h.target.ri.good.CV hp
 exact Tu (ht p i (hl i)) (ht p j (hl j))
  (((h.Oy p).1 hp).m fun _ hn=>hb.2.1 _ hn i j)
lemma RD.LD.gg(h:LD G B v)(hb:Block D v f H)
  (Q:N->N->Prop)(hQ:∀j,∀ᶠ n in U,Q j n)(y)(J):∃ν:N->N,(∀ᶠ n in U,Q (ν n) n)∧TY (fun t:Ro (Wn.CS J)=>Wn.IN J t->(∀ᶠ n in U,os S.pl B.root D.mC (Wn.cE J t n))->∃(B':RD S)(w:B'.DO d),Transport B B' G (Wn.cE J t)∧Od B B' D (Wn.cE J t) v w∧LD G B' w∧B'.Ms D (RD.extended w (Tag w f y))∧∀i,∀ᶠ n in U,steps v f y ν n (B.lookup (Wn.cE J t n)) i=Tag w f y (B'.ra B'.center i)):=by
 let⟨ν,hν,hν',hc⟩:=Ee v f y J Q hQ;obtain⟨M,_,hm⟩:=h.md.bD;have hM:0< max 1 M:=(by simp)
 have ht:=h.root.ri.good.Er J hM (SB (EB v f y ν) hm);refine⟨ν,hν',?_⟩
 apply((h.translate J).and (hc.and ht)).mono;rintro t ⟨ha,hc',ht'⟩ hi he;obtain⟨C,w,H',hw,hl,_⟩:=ha hi he
 have hu:=H'.trTa hν (hc' hi) hw hb;have hh:=fun p i hi=>Tc.congr' ((hu p i hi).m fun _ hn=>hn.s)
 obtain⟨K,hK,hk⟩:=hl.md.bD;have hp:0< max 1 K:=(by simp)
 refine⟨C,w,H',hw,hl,H'.md (sta hw hh) hi ht'
  ⟨_,hp,eB ((fun l=>by rcases tgB w f y l with h|h<;>rw[h]<;>norm_num)) hk⟩,?_⟩
 intro i;filter_upwards[hu C.center i (hl.root.ri.good.CV hl.root.se i),H'.copied C.center] with n hn hq
 have h0:C.center.1=0:=rfl;grind
lemma RD.Transport.mkB(tr:Transport B B' G q)(hS:Sg S k r)
  (hu:Od B B' D q v w)(hb:Block D v f H)(hw:LD G B' w)
  (hm:Mx G d)(hg:B'.Ms D (RD.extended w (Tag w f y)))
  {i}(hi:Tag w f y (B'.ra B'.center i)=1):∃h:RW d,Block D w h (H ⊓ LinearMap.ker y):=by
 let⟨P,T,ν,hR⟩:=Ol hw (hw.rp hm);let⟨_,hc,he⟩:=tr.olB hu hb;have ht:Bn D (Tag w f y):=fun l _=>tgB w f y l
 have hall:=hR.allOrNone hS hg ht y (by intro p hp a b ha;rw[Tq];rw[hc p hp b a,((Tq ..).1 ha).1];simp)
 have hr (p)(hp:B'.se D p):DT (B'.SP∘B'.ra p) (Tag w f y∘B'.ra p)=0:=by funext j;rw[dE,Pi.zero_apply];grind
 let⟨h,hh⟩:=hm.linear hw hg hr;refine⟨h,?_,?_,⟨B'.center,hw.root.se,?_⟩,?_⟩
 ·intro l hl
  rw[←hh _ hl];exact ht _ hl
 ·intro p hp i j
  rw[←hh _ (P.good.CV hp i),←hh _ (P.good.CV hp j),hall _ hp i j]
 ·rw[←hh _ (P.good.CV hw.root.se 0),hall _ hw.root.se 0 i,hi]
 ·intro l hl ha
  let⟨h1,h2⟩:=(Tq w f y l).1 (by grind);tauto
def Ck(D:S.Data)(v:B.DO d)(f y:RW d)(i:F4)
  (J j n:N):FS Index:=(box (0,0) (J*n)).filter fun x=>os S.pl B.root D.mC x∧CZ v f y (B.ra (B.lookup x) i) j
end
section
variable{ν:N->N}{k J:N}{r:ℝ}
open scoped BigOperators
open Average PH.Data
variable(Z:B.RT)(G)
lemma fw(i)(j)(t):Lf (fun n=>Fw G j n ((S.shift n^t) (B.flag i n))) U
   (𝓝 (gate (B.bA G j (Z.pt i t).1))):=by
 let p:=Z.pt i t;apply(gL (fun n=>BC G j n (S.atIdx B.root p n))).congr'
 filter_upwards[Z.fZ i t,p.2] with n hn hp;rw[←hn];exact cA gate (propext (and_iff_right hp))
def FW(i:B.Inc)(j:N)(t:ℤ):=gate (B.bA G j (Z.pt i t).1)
lemma wg(hc:Ce G B.root)(i):∀ᶠ j in aT,∀k:N,(∑t∈segment k,FW G Z i j t)<=2*dY j*(k+1):=by
 filter_upwards[(show ∀ᶠ j in aT,∀k:N,(∑t∈range (k+1),FW G Z i j (t:ℤ))<=dY j*(k+1)∧(∑t∈range (k+1),FW G Z i j (-(t:ℤ)))<=dY j*(k+1) from by
  obtain⟨hp,hm⟩:=hc i.1.1 i.1.2 i.2;filter_upwards[hp,hm] with j hj hj';intro k
  have he (f:N->R)(hh:(𝔼 t∈range (k+1),f t)<=dY j):∑t∈range (k+1),f t<=dY j*(k+1):=by
   rw[ee,Cd,Nat.cast_succ,Di (by positivity)] at hh;exact hh
  constructor
  ·apply he
   refine Lt (f:=fun n=>shift (S.shift n) (k+1) (Fw G j n)
    (B.flag i n)) ?_ (hj (k+1))
   apply ta;intro t;simpa only[FW,zn] using fw G Z i j t
  ·apply he
   refine Lt (f:=fun n=>shift ((S.shift n)⁻¹) (k+1) (Fw G j n)
    (B.flag i n)) ?_ (hj' (k+1))
   apply ta;intro t;simpa only[FW,zpow_neg,zn,inv_pow] using fw G Z i j (-(t:ℤ)))] with j hj
 intro k;let f:=FW G Z i j;let X:=(range (k+1)).image (fun t:N=>(t:ℤ))
 let Y:=(range (k+1)).image (fun t:N=>-(t:ℤ))
 have hs:segment k⊆X∪Y:=by
  intro t ht;obtain⟨hl,hu⟩:=mem_Icc.1 ht;rcases la 0 t with hh|hh
  ·apply mU;apply mG.2;exact⟨t.toNat,(by grind),by omega⟩
  ·apply ur;apply mG.2;exact⟨(-t).toNat,(by grind),by omega⟩
 have nn (t):0<=f t:=gA _;apply(Sl hs (fun t _ _=>nn t)).t
 have he:∑t∈X∪Y,f t+∑t∈X∩Y,f t=∑t∈X,f t+∑t∈Y,f t:=sum_union_inter
 have ht:=sum_nonneg (s:=X∩Y) (fun t _=>nn t)
 have hx:∑t∈X,f t<=dY j*(k+1):=by aesop
 have hy:∑t∈Y,f t<=dY j*(k+1):=by aesop
 grind
end
variable{T:Ct P G}{ν:N->N}{k J:N}{r:ℝ}
lemma fX(ν){K}(hK:0<K)(p):∀ᶠ n in aT,p∈(bV ν n).nodes B K:=by
 filter_upwards[EG (rh p.1)] with n hn
 apply Mn.2;apply bm (hn.t (np n hK));simpa[bV,za] using EH 0 p.1
lemma fxn(s:Sv P G aT (bV ν))(p):∀ᶠ n in aT,len2 ((bV ν n).site P p)<1:=by
 have ht:Lf (fun n:N=>P.sR 0 n p.1) aT (𝓝 0):=by
  simpa[Ph.sR,zero_smul,Pi.inv_apply] using
   (NL (R:=ℝ)).inv_tendsto_atTop.smul_const
    (P.A (iR (p.1-0)))
 have ht':=ht.norm.ev (gx (show ‖(0:Pt)‖<1/4 by norm_num))
 filter_upwards[ht',fX ν (by decide:0<1) p,s.Ae 1 (1/4) (by norm_num)] with n hn hp ha
 have h:‖(bV ν n).site P p‖<=1/2:=by
  have hh:=(nR _).t (ha.site p (Or.inl (Mn.1 hp)))
  exact(norm_le_norm_sub_add _ (P.sR 0 n p.1)).t
   ((Aa hh hn.le).t (by norm_num))
 rw[Prod.norm_def,na,na,max_le_iff] at h;have hx:=Pw (An _) h.1 2;have hy:=Pw (An _) h.2 2;rw[sa] at hx hy
 unfold len2;linarith
lemma dam(Z){w}{i}
  (hR:0<w.R)(hi:i.1∈w.nodes B T.K):(#(T.Dd w (B.carrier i)):ℝ)<=∑t∈segment (stepBound L T.K T.K*w.R),FW G Z i w.j t:=by
 unfold FW;rw[gs];apply Cl.2;apply Ln _ (card_image_le (f:=Z.pt i));apply CL;intro p hp;let⟨hp',hh⟩:=mf.1 hp
 let⟨hn,hb⟩:=mD.1 hp';obtain⟨t,rfl⟩:=thO Z hh;exact mG.2 ⟨t,mf.2 ⟨tx Z hR hi hn,hb⟩,rfl⟩
lemma Sw.Ct.KP(T:Ct P G):0<T.K:=lO (SU _) T.big
section
variable(h:Regular T v ν)
include h
lemma Sw.Regular.DG(l):∀ᶠ n in aT,(#(T.Dd (bV ν n) l):R)<=T.c*n:=by
 let⟨Z⟩:=P.good.Ru;let i:=B.rep l
 let M:=stepBound L T.K T.K
 filter_upwards[h.survey.late.ev (by
  have ht:=(dZ.cm 2).mc ((M:R)+1);rw[mul_zero,zero_mul] at ht
  exact ht.ev (ge_mem_nhds T.density)),h.survey.late.ev
  (wg G Z (h.list.root.pV.base.1.2) i),fX ν T.KP i.1,eg 0] with n hn hf hi hp
 have hd:=dam (T:=T) (i:=i) Z hp hi;rw[show B.carrier i=l from B.cR l] at hd;apply(hd.t (hf (M*n))).t
 apply Ln _ (mulR hn (CN n));rw[cM,mA (2*_),AM,om]
 exact mulL (by gcongr;exact_mod_cast hp)
  (mN (by norm_num) (dP _).le)
lemma Sw.Regular.fK{l}(hl:B.lV D l):∀ᶠ n in aT,l∈T.keep (bV ν n):=by
 let i:=B.rep l
 have he:B.inc l i.1:=⟨i.2,B.cR l⟩
 filter_upwards[(by
  let i:=B.rep l
  filter_upwards[fX ν T.KP i.1,h.survey.late.ev
   (h.list.root.ri.tail i.1.1)] with n hi hn
  exact MA.2 ⟨hl,i,B.cR l,hi,hn⟩),h.DG l,fxn h.survey i.1] with n ha hd hi
 refine(T.mK).2 ⟨ha,?_,fun hr=>hd.not_gt (T.mv.1 hr).2⟩
 exact(radius2_le ((bV ν n).tN P he)).tl (hi.te T.lower)
lemma Sw.Regular.Fx{p}(hp:B.se D p):∀ᶠ n in aT,p∈T.marks (bV ν n):=by
 filter_upwards[fX ν T.KP p,fxn h.survey p,(Ea.2 fun i=>h.fK (P.good.CV hp i))] with n hn hi ha
 exact T.mM.2 ⟨hn,hp,(hi.le.trans T.lower).t (AR
  (by unfold Sw.Mg;positivity)),ha⟩
end
open MeasureTheory
variable{ι:Type*}{F:Filter ι}{Y:ι->Vw}{K:N}{u:Vw}{ε t b:ℝ}
abbrev Attribute(m:N):=Fin m->R
def pb(c b:R)(x:Pt):R:=Sw.ct (b⁻¹•(x-(0,c)))
lemma prN(c b)(x):0<=pb c b x:=cN _
lemma PO{c}(hb:0<b){x}(hx:‖x-(0,c)‖<=3*b):pb c b x=1:=by apply cO;rwa[nr,na,ao (inv_pos.2 hb),iq,Di hb]
lemma prI(c b):(∫x,pb c b x)=b^2*∫x,Sw.ct x:=by
 unfold pb
 rw[integral_sub_right_eq_self (fun x:Pt=>Sw.ct (b⁻¹•x)) (0,c),Measure.integral_comp_inv_smul,show Module.finrank R Pt=2 by
   simp,Ao (sN _),sQ]
def RA(D:S.Data)(v:B.DO d)(i:F4)
  (g:Attribute d->R)(p:B.Nd):=if B.se D p then g (v (B.ra p i)) else 0
def rM(D:S.Data)(v:B.DO d)(i:F4)(g:Attribute d->R):=Pa (B.cells (RA D v i g))
lemma wt(P:B.Ph D)(hv:P.Gen v)(i:F4)
  {g}(hg:CT g):Hm (B.cells (RA D v i g)) (rM D v i g):=by
 let⟨c,hc,_⟩:=hv.marks (fun x=>g (x i).1) (by fun_prop);change Hm (B.cells (RA D v i g)) c at hc
 rwa[rM,Mv hc.1]
def UT{E:Type*}[TopologicalSpace E](g:E->R):=CT g∧∀x,0<=g x∧g x<=1
lemma rAN(D:S.Data)(v:B.DO d)(i:F4)
  {g}(hg:UT g)(p:B.Nd):0<=RA D v i g p:=by
 unfold RA;split
 ·exact(hg.2 _).1
 ·exact LR
lemma Rd(D)(v)(i)
  {g:Attribute d->R}(hg:UT g)(p):|B.cells (RA D v i g) p|<=1:=by
 apply CB zl _ p;intro a;rw[Ao (rAN D v i hg a),RA];split
 ·exact(hg.2 _).2
 ·exact zl
def pU(u:Vw)(P:B.Ph D)(v:B.DO d)(i:F4)
  (g:Attribute d->R)(J:N)(c b:R):=∑p∈u.nodes B J,RA D v i g p*pb c b (u.pos P p)
lemma Sw.Sv.BL(s:Sv P G F Y)(hv:P.Gen v)(i)
  {g}(hg:UT g)(c)(hb:0<b)
  (hj:ap P.A (4*b+|c|)<=J):Lf (fun j=>pU (Y j) P v i g J c b/((Y j).R:ℝ)^2) F
   (𝓝 (jac P.A*rM D v i g*(b^2*∫x,Sw.ct x))):=by
 have h:=s.al.Hy P (Rd D v i hg) (wt P hv i hg.1)
  (show CT (pb c b) from nC.cp (by fun_prop)) ((by
   intro x hx;apply OC;have he:‖((0,c):Pt)‖=|c|:=by simp
   rw[nr,na,ao (inv_pos.2 hb),iq,Li hb];linarith only[nN x ((0,c):Pt),hx,he])) hj
 simp only[ndm,prI] at h;exact h
lemma Sw.Sv.nrCt(s:Sv P G F Y)(c)(hb:0<b):∀ᶠ i in F,∀p:B.Nd,‖(Y i).site P p-(0,c)‖<=b->
   p∈(Y i).nodes B (ap P.A (4*b+|c|))∧pb c b ((Y i).pos P p)=1:=by
 let M:=⌈2*(b+|c|)⌉₊;filter_upwards[s.pos,s.Ae M b hb] with i hr ha;intro p hp
 have he:‖((0,c):Pt)‖=|c|:=by simp
 have hs:‖(Y i).site P p‖<=b+|c|:=(norm_le_norm_sub_add _ ((0,c):Pt)).t (Aa hp he.le)
 have hl:l1 ((Y i).site P p)<=M:=(l1LeNorm _).t ((mulL hs (by norm_num)).t (lC _))
 have hh:‖(Y i).site P p-(Y i).pos P p‖<=b:=(nR _).t (ha.site p (.inr hl));rw[norm_sub_rev] at hh
 have h1:‖(Y i).pos P p‖<=4*b+|c|:=(norm_le_norm_sub_add _ _).t ((Aa hh hs).t (by linarith))
 refine⟨Mn.2 (Sk hr h1),PO hb ?_⟩
 exact(norm_sub_le_norm_sub_add_norm_sub _ _ _).t ((Aa hh hp).t
  (by linarith))
def bW(L b t:R):=(L+b+1)*t
lemma bWP(hL:0<L)(hb:0<b)(ht:0<t):0<bW L b t:=MP (by positivity) ht
lemma Ib{c}(hb:0<b)(ht:0<t){l}{p}
  (ho:|u.off P l-c|<=b*t)(hp:B.inc l p)(hx:|(u.site P p).1|<=t):‖u.site P p-(0,c)‖<=bW L b t:=by
 have hL:=(S.pH 0).LP;simp only[Prod.norm_def,Prod.fst_sub,Prod.snd_sub,bZ,na,max_le_iff];unfold bW
 constructor
 ·nlinarith
 rw[u.tN P hp,add_sub_assoc];apply(aA ..).t;rw[Am]
 exact(Aa (MM (B.sB _) hx (An _) hL.le) ho).t
  (by linarith)
def strip(u:Vw)(G:SH D.tS)(P:B.Ph D)(v:B.DO d)
  (K:N)(i:F4)(g:Attribute d->R)(c b t:R):=∑l∈lines u G B K i,if|u.off P l-c|<=b*t then g (v l) else 0
def tu(u:Vw)(P:B.Ph D)(v:B.DO d)
  (i:F4)(g:Attribute d->R)(c z:R):=pU u P v i g (ap P.A (4*z+|c|)) c z
def arF(P:B.Ph D)(b:R):=jac P.A*(L+b+1)^2*∫x,Sw.ct x
lemma arP(P:B.Ph D)(hb:0<b):0<arF P b:=by
 exact MP (MP (jP _) (pow_pos (add_pos (add_pos (S.pH 0).LP
  hb) oP) _)) (iP nC
    (nC.icp OC.Cm)
    cN (by rw[cO (z:=0) (by simp)];norm_num))
lemma Sw.Sv.TI(s:Sv P G F Y)(Z:B.RT)(hv:P.Gen v)
  (K)(i)(hb:0<b):∃C:ℝ,0<C∧∀t:ℝ,0<t->t<=1->∀(I:FS ℝ)(g:ℝ->Attribute d->ℝ),(∀c,UT (g c))->∀ε:ℝ,0<ε->∀ᶠ j in F,(∑c∈I,strip (Y j) G P v K i (g c) c b t)<
     (C*t*(∑c∈I,rM D v i (g c))+ε)*(Y j).R:=by
 obtain⟨a0,h0,hstrip⟩:∃a0:ℝ,0<a0∧∀(c b t:ℝ),0<b->0<t->t<=1->∀ᶠ j in F,∀(i:F4)(g:Attribute d->ℝ),UT g->a0*t*(Y j).R*strip (Y j) G P v K i g c b t<=tu (Y j) P v i g c (bW L b t):=by
  obtain⟨a0,ha0,hsel⟩:=s.el Z K;refine⟨a0,ha0,?_⟩;intro c b t hb ht ht';let z:=bW L b t
  let N:=ap P.A (4*z+|c|)
  filter_upwards[hsel t ht ht',s.nrCt c (bWP (S.pH 0).LP hb ht)]
   with j hj hq
  intro i g hg;let w:=Y j;let W:=fun(p:B.Nd)=>RA D v i g p*pb c z (w.pos P p)
  have hn (p):0<=W p:=mN (rAN D v i hg _) (prN _ _ _);apply Ln (b:=∑l∈lines w G B K i,∑p∈w.tH N l,W p)
  ·rw[strip,Mu]
   apply su;intro l hl;split
   ·rename_i ho
    obtain⟨V,hV,hv⟩:=hj _ (ML.1 hl).1 0 (by norm_num)
    have hd (p)(hp:p∈V):p∈w.tH N l∧W p=g (v l):=by
     obtain⟨hp',hi,hx⟩:=hv _ hp;rw[bZ] at hx
     obtain⟨hp'',he⟩:=hq p (Ib hb ht ho hi hx);refine⟨mh.2 ⟨hp'',hi⟩,?_⟩
     have hr:B.ra p i=l:=by rw[←(ML.1 hl).2];exact B.ir hi
     unfold W RA w;rw[ip hp',hr,he,mo]
    apply(mulR hV (hg.2 _).1).t;rw[←nE,←sK]
    exact(su (fun p hp=>(hd p hp).2.ge)).t
     (Sl (fun p hp=>(hd p hp).1) (fun p _ _=>hn p))
   rw[mul_zero];exact sum_nonneg (fun p _=>hn p)
  rw[lines,um w N _ i (fun _ p=>W p)];exact su fun p _=>by split<;>first|exact LR|exact hn p
 let C:=arF P b/a0;refine⟨C,Dv (arP P hb) h0,?_⟩;intro t ht ht' I g hg ε he;let z:=bW L b t
 let m:=∑c∈I,rM D v i (g c);have hz:0<z:=bWP (S.pH 0).LP hb ht
 have hlim:Lf (fun j=>(∑c∈I,tu (Y j) P v i (g c) c z)/((Y j).R:ℝ)^2) F
   (𝓝 (a0*t*(C*t*m))):=by
  have hh:=tF I (fun c _=>s.BL hv i (hg c) c hz LR);simp only[←sum_div,←SM,←Mu] at hh;unfold tu
  convert hh using 2;unfold C arF m z bW;field_simp
 have hs:∀ᶠ j in F,∀c∈I,a0*t*(Y j).R*strip (Y j) G P v K i (g c) c b t<=tu (Y j) P v i (g c) c z:=(eF I).2 (fun c _=>(hstrip c b t hb ht ht').m fun _ hj=>hj i (g c) (hg c))
 filter_upwards[s.pos,hs,hlim.ev (gx
  (show a0*t*(C*t*m)<a0*t*(C*t*m+ε) from
   mul_lt_mul_of_pos_left (lt_add_of_pos_right _ he) (MP h0 ht)))] with j hR hs' hh
 have hR':0<((Y j).R:ℝ):=by exact_mod_cast hR
 have h1:=(su hs').tl ((DI (pow_pos hR' 2)).1 hh);rw[←Mu] at h1
 apply lt_of_mul_lt_mul_left _ (MP (MP h0 ht) hR').le;exact h1.trans_eq (by unfold m;ring)
lemma paA{a}(ha:CT a)(R)
  (ht:0<t):∃(I:FS ℝ)(g:ℝ->Attribute d->ℝ),(∀c,UT (g c))∧(∀x,(∑c∈I,g c x)<=1)∧(∀x,‖x‖<=R->(∑c∈I,g c x)=1)∧∀c x,0<g c x->|a x-c|<=t:=Planar.partition ha R ht
lemma Sw.Sv.ofD(s:Sv P G F Y)(Z:B.RT)(hv:P.Gen v)
  (K)(i){a₁:Attribute d->ℝ}(ha:CT a₁)(he:0<ε):∃t:ℝ,0<t∧∀ᶠ j in F,(#((lines (Y j) G B K i).filter fun l=>|(Y j).off P l-a₁ (v l)|<=t):ℝ)<ε*(Y j).R:=by
 let⟨C,hC,h⟩:=s.TI Z hv K i (by norm_num:(0:ℝ)<2);let t:=min 1 (ε/2/(3*C));have ht:0<t:=by positivity
 have ht':t*(3*C)<=ε/2:=(Li (by positivity)).1 (mH _ _);let⟨M,hM,hm⟩:=hv.bD
 let⟨I,g,hg,hi,hu,hs⟩:=paA ha M ht
 have hm':(∑c∈I,rM D v i (g c))<=3:=by
  have ht:=tF I (fun c _=>bx (Rd D v i (hg c))
   (wt P hv i (hg c).1).1)
  simp[←sum_div,←Mu] at ht
  have hn:4*(∑c∈I,rM D v i (g c))<=Cp 1:=by
   apply Lt ht;filter_upwards[eg 0] with n hn
   rw[Di (by positivity),sum_comm];have hb:=bX 1 hn 0;rw[om,←mo (#(box 0 n):ℝ),←nE,←sK] at hb;apply Ln _ hb
   apply su;intro p _;unfold cells;split
   ·unfold RA
    split
    ·exact hi _
    ·simp
   ·simp
  norm_num[Cp] at hn;linarith
 refine⟨t,ht,?_⟩;filter_upwards[h t ht (mL _ _) I g hg (ε/2) (Hp he)] with j hj
 apply LL _ (hj.te (mulR
  (by nlinarith only[ht',mulL hm' (MP hC ht).le]) (CN _)))
 unfold strip;rw[←gs,sum_comm];apply su;intro l _
 have hn (c:ℝ):0<=if|(Y j).off P l-c|<=2*t then g c (v l) else 0:=by split;exact(hg c).2 _|>.1;exact LR
 by_cases hh:|(Y j).off P l-a₁ (v l)|<=t
 ·rw[gO hh,←hu (v l) ((PN hM.le).2 (hm l))]
  apply su;grind
 rw[Go hh];exact sum_nonneg fun c _=>hn c
section
variable{f y:RW d}{H:Space d}
def Lw(f y:RW d)(j:N)(x:Attribute d):=max 0 (min 1 (min (f x) (2-2*|y x|/dY j)))
lemma LU(f y:RW d)(j):UT (Lw f y j):=by
 refine⟨?_,fun _=>⟨Lx _ _,max_le zl (mL _ _)⟩⟩;have hf:=wC f
 have hy:=wC y;unfold Lw;fun_prop
lemma LW{j}{x:Attribute d}(hf:f x=1)(hy:|y x|<=dY j/2):Lw f y j x=1:=by
 have hh:2*|y x|/dY j<=1:=(div_le_one (dP _)).2 (by linarith)
 simp[Lw,hf,min_eq_left (show 1<=2-2*|y x|/dY j by linarith)]
lemma lwR(h:MB G v f H)(i)(y)(j)(x):B.cells (RA D v i (Lw f y j)) x<=gate (os S.pl B.root D.mC x∧CZ v f y (B.ra (B.lookup x) i) j):=by
 by_cases ha:S.aV (S.atIdx B.root x)
 ·let p:B.Nd:=⟨x,ha⟩
  have hl:B.lookup x=p:=Dp ha;rw[hl,show x=p.1 from rfl,B.ND,RA];split
  ·rename_i hp
   let l:=B.ra p i;by_cases hg:0<Lw f y j (v l)
   ·have hh:=(lt_max_iff.1 hg).resolve_left (lt_irrefl _)
    let⟨hf,hy⟩:=lt_min_iff.1 (lt_min_iff.1 hh).2
    have hf':=(h.block.1 l (h.data.root.ri.good.CV hp i)).resolve_left hf.ne'
    have hy':|y (v l)|<dY j:=by have ht:=(DI (dP j)).1 (sub_pos.1 hy);grind
    erw [gO (And.intro ((B.oA D.se p).2 hp)
     (show CZ v f y l j from⟨hf',hy'⟩))]
    exact((LU f y j).2 _).2
   exact(lN hg).t (gA _)
  ·exact gA _
 rw[cells,dif_neg ha];exact gA _
lemma Cg{α:Type*}(A)[DecidablePred A](X:FS α):(#(X.filter A):R)=∑x∈X,gate (A x):=by
 rw[gs];congr 2;ext x
 simp
lemma MB.lwM(h:MB G v f H)(hS:Sg S k r)
  (P:B.Ph D)(hy:¬H<=LinearMap.ker y)(i)(he:0<ε):∃j:N,rM D v i (Lw f y j)<=ε:=by
 obtain⟨j,hj⟩:∃j:N,∀ᶠ n:N in U,(#(Ck D v f y i 1 j n):R)<ε*(n:R)^2:=by
  by_contra! hbad
  let Q (j n:N):=ε*(n:R)^2<=(#(Ck D v f y i 1 j n):R);have hh (j):∀ᶠ n in U,Q j n:=hbad j
  let⟨ν,hν,hv⟩:=h.data.gg h.block Q hh y 1;let E (n):=Ck D v f y i 1 (ν n) n
  have hp:Wn.Pp 1 E:=⟨.fa fun _=>fb _ _,ε,he,hν⟩;let⟨t,ht,hi,hx⟩:=hp.select hv
  let⟨C,w,tr,hu,hw,hg,hθ⟩:=ht hi (hx.m fun _ hn=>(mf.1 hn).2.1)
  have hb:Tag w f y (C.ra C.center i)=1:=by
   let⟨n,hn,hs⟩:=(hx.and (hθ i)).exists
   exact hs.s.t (gO (mf.1 hn).2.2)
  let⟨z,hz⟩:=tr.mkB hS hu h.block hw h.maximal hg hb
  exact(Submodule.finrank_lt_finrank_of_lt (by order)).neG
   (h.least C w z _ hw hz)
 have hg:=LU f y j;have hv:=P.md h.data.md;have ht:=bx (Rd D v i hg) (wt P hv i hg.1).1
 have hh:4*rM D v i (Lw f y j)<=ε:=by
  apply Lt (ht.mono_left UL)
  filter_upwards[hj,(eg 0).fm UL] with n hn hp;unfold Ck at hn;rw[om,Cg] at hn;rw[Di (by positivity)]
  exact(su (fun p _=>lwR h i y j p)).t hn.le
 grind
lemma MB.atD(h:MB G v f H)(hS:Sg S k r)
  (s:Sv P G F Y)(Z:B.RT)(hy:¬H<=LinearMap.ker y)
  (K)(i)(he:0<ε):∃t:ℝ,0<t∧∀ᶠ j in F,(#((lines (Y j) G B K i).filter fun l=>f (v l)=1∧|y (v l)|<=t):ℝ)<ε*(Y j).R:=by
 let b:=(1+L)*Sw.rh P.A K;have hb:0<b:=MP (add_pos oP (S.pH 0).LP) (eH _ _);have hv:=P.md h.data.md
 have⟨C,hC,hh⟩:=s.TI Z hv K i hb;have⟨m,hm⟩:=h.lwM hS P hy i (show 0<ε/2/C by positivity)
 have hc:=(Li hC).1 hm;let g:=Lw f y m;have hg:=LU f y m;refine⟨dY m/2,Hp (dP m),?_⟩
 have hs:=hh 1 oP LR {0} (fun _=>g) (fun _=>hg) (ε/2) (Hp he);filter_upwards[s.OB K,hs] with j hj ht
 rw[sum_singleton,sum_singleton,mo] at ht;unfold g at ht;have hmid:C*rM D v i (Lw f y m)+ε/2<=ε:=by grind
 apply LL _ (ht.te (mulR hmid (CN _)));unfold strip;rw[Cg];apply su;intro l hl
 rw[bZ,mo,ip (hj l (ML.1 hl).1)];by_cases ha:f (v l)=1∧|y (v l)|<=dY m/2
 ·rw[gO ha,LW ha.1 ha.2]
 rw[Go ha];exact(hg.2 _).1
end
section
variable{E:Type*}[NA E][NormedSpace ℝ E]{α:Type*}{X:FS α}{x:α->E}
def HS(X:FS α)(x:α->E)(M:R):=∀y:E→ₗ[R] R,y≠0->(#(X.filter fun l=>y (x l)=0):R)<M
lemma HS.unique{M}(h:HS X x M){Z}
  (hz:Z⊆X)(hm:M<=#Z)
  {y:E→ₗ[R] R}(hy:∀l∈Z,y (x l)=0):y=0:=by
 by_contra hn
 exact(h y hn).neG (hm.t (Cl.2 (CL
  (by grind))))
variable[FD ℝ E]
lemma unf{Z:ι->FS α}{W:ι->α->E}{M:ι->R}
  (hb:∃C:R,0<C∧∀ᶠ i in F,∀l∈Z i,‖W i l‖<=C)
  (ht:∀y:E→ₗ[R] R,y≠0->∃t:R,0<t∧∀ᶠ i in F,(#((Z i).filter fun l=>|y (W i l)|<=t):R)<M i):∀ᶠ i in F,HS (Z i) (W i) (M i):=Planar.uniformSections hb ht
end
abbrev LS(H:Space d):=H×R
def Ra(H:Space d):Attribute d→ₗ[R] H:=(H.subtype.exists_leftInverse_of_injective
  (LinearMap.ker_eq_bot.2 H.injective_subtype)).choose
lemma rO{H:Space d}(x):Ra H x.1=x:=by
 exact DFunLike.congr_fun ((H.subtype.exists_leftInverse_of_injective
   (LinearMap.ker_eq_bot.2 H.injective_subtype)).choose_spec) x
lemma AC{H}{x:Attribute d}(hx:x∈H):(Ra H x).1=x:=cA Subtype.val (rO (H:=H) ⟨x,hx⟩)
def oI(P:B.Ph D)(v:B.DO d)(H:Space d)(u:Vw)
  (l:B.Ca):LS H:=(Ra H (v l),u.off P l)
def tagged(v:B.DO d)(f:RW d)(X:FS B.Ca):=X.filter fun l=>f (v l)=1
variable{f:RW d}{H:Space d}
lemma spl(y:LS H→ₗ[R] R)(hy:y≠0):∃(z:RW d)(b:R),(b=0->¬H<=LinearMap.ker z)∧∀(x:Attribute d)(t:R),y (Ra H x,t)=z x+b*t:=by
 let z:=(y.comp (LinearMap.inl R H R)).comp (Ra H);let b:=y (0,1)
 have he (x:Attribute d)(t:R):y (Ra H x,t)=z x+b*t:=by
  rw[show(Ra H x,t)=((Ra H x,0):LS H)+t•((0,1):LS H)
   by simp,map_add,Mp,sQ,Mc t]
  rfl
 refine⟨z,b,?_,he⟩;intro hb hu;apply hy;apply LinearMap.ext;rintro⟨x,t⟩;change y (x,t)=0
 simpa[rO,(LinearMap.mem_ker.1 (hu x.2)),hb,zero_mul,za] using he x.1 t
section
variable(h:MB G v f H)(hS:Sg S k r)(s:Sv P G F Y)(Z:B.RT)
include h hS s Z
lemma MB.loR(K)(i)(he:0<ε):∀ᶠ j in F,HS (tagged v f (lines (Y j) G B K i))
   (oI P v H (Y j)) (ε*(Y j).R):=by
 have hv:=P.md h.data.md;apply unf
 ·have⟨C,hC,hc⟩:=hv.bD
  let A:=(1+L)*Sw.rh P.A K;refine⟨max C A,(by order),?_⟩;filter_upwards[s.OB K] with j hj;intro l hl
  have⟨hl',hh⟩:=mf.1 hl;have hl'':=(ML.1 hl').1;have hu:=h.block.2.2.2 l (MA.1 hl'').1 hh
  have hb:‖Ra H (v l)‖<=C:=by change ‖(Ra H (v l)).1‖<=C;rw[AC hu];exact(PN hC.le).2 (hc l)
  exact max_le_max hb ((na _).trans_le (hj _ hl''))
 intro y hy;have⟨z,b,hb,hyz⟩:=spl y hy;by_cases hz:b=0
 ·have⟨t,ht,hu⟩:=h.atD hS s Z (hb hz) K i he
  refine⟨t,ht,?_⟩;filter_upwards[hu] with j hj;apply LL _ hj;apply Cl.2;apply CL;intro l hl
  have⟨hl',h'⟩:=mf.1 hl;have⟨hl'',hl'''⟩:=mf.1 hl';rw[oI,hyz,hz,zero_mul,add_zero] at h';grind
 have hc:CT (fun x=>-z x/b):=(by fun_prop);have⟨t,ht,hu⟩:=s.ofD Z hv K i hc he
 refine⟨|b| *t,(by positivity),?_⟩;filter_upwards[hu] with j hj;apply LL _ hj;apply Cl.2;apply CL;intro l hl
 have⟨hl',h'⟩:=mf.1 hl;rw[oI,hyz] at h';refine mf.2 ⟨(mf.1 hl').1,?_⟩
 rw[←mul_le_mul_iff_right₀ (abs_pos.2 hz),←Am,Ml,dc _ hz,sub_neg_eq_add,Ad];exact h'
lemma MB.loS(K)(he:0<ε):∀ᶠ j in F,HS (tagged v f ((Y j).aV G B K))
   (oI P v H (Y j)) (ε*(Y j).R):=by
 filter_upwards[Ea.2 (fun i=>h.loR hS s Z K i (show 0<ε/4 by positivity))] with j hj;intro y hy
 let X:=(tagged v f ((Y j).aV G B K)).filter fun l=>y ((oI P v H (Y j)) l)=0
 have ht (i:F4):(#(rl B X i):ℝ)<ε/4*(Y j).R:=by
  apply LL _ (hj i y hy);apply Cl.2;apply CL;intro l hl
  let⟨h1,h2⟩:=Mr.1 hl;let⟨h3,h4⟩:=mf.1 h1;let⟨h5,h6⟩:=mf.1 h3;exact mf.2 ⟨mf.2 ⟨ML.2 ⟨h5,h2⟩,h6⟩,h4⟩
 have hp:=sum_lt_sum_of_nonempty univ_nonempty (fun i _=>ht i);have hc:=Sw.rU X (fun _=>(1:ℝ));simp at hp hc
 grind
end
def gb(P:B.Ph D)(v:B.DO d)(H:Space d)
  (l:B.Ca):LS H:=(Ra H (v l),P.offset l)
def bH(H:Space d)(i j:Fin d)(a b c:R):LS H→ₗ[R] LS H where
 toFun x:=(x.1,x.2*c-x.1.1 i*a+x.1.1 j*b)
 map_add' x y:=by
  refine Prod.ext rfl ?_;simp only[Prod.snd_add,Prod.fst_add,Submodule.coe_add,Pi.add_apply]
  ring
 map_smul' t x:=by
  refine Prod.ext rfl ?_
  change t*x.2*c-(t*x.1.1 i)*a+(t*x.1.1 j)*b=t*(x.2*c-x.1.1 i*a+x.1.1 j*b);ring
lemma MB.back(h:MB G v f H)(hu:0<P.scale u.q u.R):∃T:LS H→ₗ[ℝ] LS H,SJ T∧∀l,B.lV D l->f (v l)=1->
    T (oI P v H u l)=gb P v H l:=by
 let⟨i,hi⟩:=h.data.SP;let⟨j,hj⟩:=h.data.one;let a:=(P.origin u.q).1;let b:=(P.origin u.q).2
 let c:=P.scale u.q u.R;refine⟨bH H i j a b c,?_,?_⟩
 ·rintro⟨x,t⟩
  refine⟨(x,(t+x.1 i*a-x.1 j*b)/c),Prod.ext rfl ?_⟩;change(t+x.1 i*a-x.1 j*b)/c*c-x.1 i*a+x.1 j*b=t;grind
 intro l hl h1;refine Prod.ext rfl ?_
 change((P.offset l+B.SP l*a-b)/c)*c-(Ra H (v l)).1 i*a+(Ra H (v l)).1 j*b=P.offset l
 rw[divC _ hu.ne',AC (h.block.2.2.2 l hl h1),hi _ hl,hj _ hl];ring
end
section
variable{St LB:Type*}{A:St->F4->LB}{X:St->ℝ×ℝ}{m h:LB->ℝ}{E:Type*}[AddCommGroup E][Module ℝ E]
structure Slice(A:St->F4->LB) where
 ok:LB->Prop
 together:∀e i j,ok (A e i)->ok (A e j)
namespace Slice
variable(s:Slice A)
abbrev Lb:={l//s.ok l}
abbrev MK:={e//s.ok (A e 0)}
def role(e:s.MK)(i:F4):s.Lb:=⟨A e.1 i,s.together e.1 0 i e.2⟩
def expand(g:s.Lb->R)(l:LB):=if h:s.ok l then g ⟨l,h⟩ else 0
lemma Ob(g)(l):s.expand g l.1=g l:=Dp l.2
lemma Rr{g}(hg:g∈rr A m):(fun l:s.Lb=>g l.1)∈rr s.role (fun l=>m l.1):=by tauto
lemma er{g}
  (hg:g∈rr s.role (fun l=>m l.1)):s.expand g∈rr A m:=by
 apply rI.2;intro e;by_cases h:s.ok (A e 0)
 ·let z:s.MK:=⟨e,h⟩
  rw[show s.expand g∘A e=g∘s.role z from funext (fun i=>s.Ob g (s.role z i))];exact rI.1 hg z
 have he:s.expand g∘A e=0:=funext fun i=>dif_neg (mt (s.together e i 0) h);rw[he,map_zero]
lemma generated(hg:GO A X m h):GO s.role (fun e=>X e.1) (fun l=>m l.1) (fun l=>h l.1):=by
 intro f g hfg
 obtain⟨a,ha,b,hb,c,hc,h1,h2⟩:=hg _ _ ((by
  intro e;by_cases h:s.ok (A e 0)
  ·let z:s.MK:=⟨e,h⟩
   refine Eq.trans ?_ (hfg z);congr 1;funext i
   exact congrArg₂ (·+·) (s.Ob f (s.role z i))
    (cA (·*(X e).1) (s.Ob g (s.role z i)))
  have he (k:s.Lb->R)(i):s.expand k (A e i)=0:=dif_neg (mt (s.together e i 0) h);simp only[he,zero_mul,za]
  exact map_zero _))
 refine⟨_,s.Rr ha,_,s.Rr hb,_,s.Rr hc,?_,?_⟩
 ·funext i
  exact(s.Ob f i).s.t (CF h1 i.1)
 funext i;exact(s.Ob g i).s.t (CF h2 i.1)
end Slice
def El(x:LB->E):(E→ₗ[R] R)→ₗ[R](LB->R) where
 toFun y l:=y (x l);map_add' _ _:=rfl;map_smul' _ _:=rfl
structure RZ(A:St->F4->LB)(m:LB->R)(x:LB->E):Prop where
 span:Ij (El x)
 redraw:∀y,El x y∈rr A m
def oE(A:St->F4->LB)(m:LB->R)(x:LB->E):Prop:=rr A m<=(El x).range
variable{d:N}{u:LB->Attribute d}{i:Fin d}(hi:∀l,u l i=1)
include d u i hi
lemma EL:EO u 1<=(El u).range:=by
 apply Slope.Il
 ·exact⟨LinearMap.proj i,funext hi⟩
 ·exact fun j=>⟨LinearMap.proj j,rfl⟩
lemma lD{z}(hz:z∈EO u 1):∃y:RW d,∀l,y (u l)=z l:=by let⟨y,hy⟩:=EL hi hz;exact⟨y,CF hy⟩
end
section
variable{St LB:Type*}{A:St->F4->LB}{X:St->ℝ×ℝ}{m h:LB->ℝ}{E:Type*}[AddCommGroup E][Module ℝ E]
def constraints(A:St->F4->LB)(m:LB->R):(LB->R)→ₗ[R](St->F4->R) where
 toFun z e:=DT (m∘A e) (z∘A e);map_add' _ _:=funext fun _=>map_add _ _ _
 map_smul' t x:=funext fun e=>Mp (DT (m∘A e)) t (x∘A e)
lemma kC:(constraints A m).ker=rr A m:=by ext f;rw[LinearMap.mem_ker,funext_iff,rI];rfl
section
variable{ι:Type*}{l:Filter ι}{u:ι->LB->ℝ}{a:LB->ℝ}
lemma cns(A:St->F4->LB)
  (hu:∀i,Lf (fun n=>u n i) l (𝓝 (m i)))(g):Lf (fun n=>constraints A (u n) g) l (𝓝 (constraints A m g)):=by
 apply tendsto_pi_nhds.2;intro e;apply tendsto_pi_nhds.2;intro r
 exact((((hu (A e 1)).sub (hu (A e r))).mc (g (A e 0))).add
  (((hu (A e r)).sub (hu (A e 0))).mc (g (A e 1)))).add
  (((hu (A e 0)).sub (hu (A e 1))).mc (g (A e r)))
def wh(A:St->F4->LB)(m h:LB->R)(e:St):R×R:=let x:=(h (A e 0)-h (A e 1))/(m (A e 1)-m (A e 0))
 (x,m (A e 0)*x+h (A e 0))
lemma wME(ht:∀e,Ij (m∘A e))(hi:Inc A X m h)
  (e):wh A m h e=X e:=by
 have hn:m (A e 1)-m (A e 0)≠0:=SZ.2 ((ht e).ne (by decide))
 have he:(h (A e 0)-h (A e 1))/(m (A e 1)-m (A e 0))=(X e).1:=by
  apply(dQ hn).2
  linear_combination hi e 1-hi e 0
 unfold wh;simp[he];exact Prod.ext rfl (hi e 0).s
lemma mee(ht:∀e,Ij (m∘A e))
  (hh:h∈rr A m):Inc A (wh A m h) m h:=by
 intro e r;have hh':=wE ht hh e r;have hn:m (A e 1)-m (A e 0)≠0:=SZ.2 ((ht e).ne (by decide))
 unfold weight at hh';simp[wh,hh'];ring
variable[FD ℝ E][fT St][fT LB]
lemma oE.rft{x:LB->E}(hc:oE A m x)
  (hi:Inc A X m h)(hg:GO A X m h)
  (ht:∀e,Ij (m∘A e))
  (hu:∀i,Lf (fun n=>u n i) l (𝓝 (m i)))(w:ι->LB->E)
  (hw:∀ᶠ n in l,RZ A (u n) (w n)):∀ᶠ n in l,∃b∈rr A m,(∀i,b i≠0)∧u n*b∈rr A m:=by
 have ha:∀ᶠ n in l,∀e,Ij (u n∘A e):=by
  have hh:∀ᶠ n in l,∀e i j,i≠j->u n (A e i)≠u n (A e j):=by
   refine Ea.2 fun e=>Ea.2 fun i=>Ea.2 fun j=>?_
   by_cases hj:i=j
   ·aesop
   filter_upwards[((hu (A e i)).sub (hu (A e j))).ev
    (isOpen_ne.mem_nhds (SZ.2 (show m (A e i)≠m (A e j) from(ht e).ne hj)))] with n hn
   grind
  exact hh.m fun _ h e i j he=>by_contra fun hn=>h e i j hn he
 have hb:∀ᶠ n in l,Ij (El (w n))∧(El (w n)).range<=(constraints A (u n)).ker:=by
  filter_upwards[hw] with n hn;rw[kC];exact⟨hn.span,fun _ ⟨z,hz⟩=>hz ▸ hn.redraw z⟩
 obtain⟨z,hz,hz'⟩:=Refit.prss (constraints A m) (El x)
  (by rw[kC];exact hc) (fun n=>constraints A (u n))
  (cns A hu) (fun n=>El (w n)) hb (x:=h)
  (by rw[kC];exact dW _ _ _ _ hi)
 have hy:∀ᶠ n in l,Inc A (wh A (u n) (z n)) (u n) (z n):=by
  filter_upwards[ha,hz'] with n ht' hh
  rw[kC] at hh;exact mee ht' hh
 filter_upwards[ej hi hg _ u z ((fun e=>by
  have hn:m (A e 1)-m (A e 0)≠0:=SZ.2 ((ht e).ne (by decide))
  have h:=tendsto_pi_nhds.1 hz;have hx:=((h (A e 0)).sub (h (A e 1))).div ((hu (A e 1)).sub (hu (A e 0))) hn
  rw[←wME ht hi e];exact hx.prodMk_nhds (((hu (A e 0)).mul hx).add (h (A e 0))))) hu
  (tendsto_pi_nhds.1 hz) hy] with n hn
 obtain⟨b,hb,hb',hv,_⟩:=hn;grind
end
section
variable{u b:LB->ℝ}{x w:LB->E}
lemma tws(hu:∀e,Ij (u∘A e))
  (hb:b∈rr A m)(hh:u*b∈rr A m)
  {g}(hg:g∈rr A u):g*b∈rr A m:=by
 apply rI.2;intro e;let r:=(g (A e 1)-g (A e 0))/(u (A e 1)-u (A e 0));let t:=g (A e 0)-r*u (A e 0)
 have he:(g*b)∘A e=(t•b+r•(u*b))∘A e:=by funext j;have hc:=wE hu hg e j;unfold weight at hc;simp;rw[hc];ring
 rw[he]
 exact rI.1 (Submodule.add_mem _ (Submodule.smul_mem _ _ hb)
  (Submodule.smul_mem _ _ hh)) e
def wR(w:LB->E)(b:LB->R):(E→ₗ[R] R)→ₗ[R](LB->R) where
 toFun y:=El w y*b;map_add' _ _:=by rw[map_add,AM]
 map_smul' t y:=by rw[Mp,smul_mul_assoc];rfl
variable[FD ℝ E]
lemma sam(hx:Ij (El x))(hw:Ij (El w))
  (hb:∀l,b l≠0)(hh:(wR w b).range<=(El x).range):∃T:E≃ₗ[ℝ] E,∀i,T (x i)=b i•w i:=(Planar.coordinates LB E).2 hx hw hb hh
end
open Module
lemma rOW(ht:∀e,Ij (m∘A e)){z}
  (hz:∀e r,z (A e r)=(1-weight A m e r)*z (A e 0)+weight A m e r*z (A e 1)):z∈rr A m:=by
 apply rI.2;intro e;funext r;rw[dE,Pi.zero_apply];simp
 have hn:m (A e 1)-m (A e 0)≠0:=SZ.2 ((ht e).ne (by decide));rw[hz e r];unfold weight;grind
def bt(A:St->F4->LB)(m s:LB->R):=(∀i,s i≠0)∧∀e r,IA ℚ (sV A m s e r)∧IA ℚ (SW A m s e r)
lemma bt.deriv{s}(hs:bt A m s)
  (ht:∀e,Ij (m∘A e))(D:Gauge.De)
  {g}(hg:g∈rr A m):(fun i=>s i*D (g i/s i))∈rr A m:=by
 apply rOW ht;intro e r
 have he:g (A e r)/s (A e r)=sV A m s e r*(g (A e 0)/s (A e 0))+SW A m s e r*(g (A e 1)/s (A e 1)):=by
  rw[wE ht hg e r,sV,SW];field_simp [hs.1];ring
 let⟨hl,hr⟩:=hs.2 e r
 rw[he,map_add,D.leibniz,D.leibniz,der D hl,der D hr,smul_zero,smul_zero,add_zero,add_zero,sQ,sQ,sV,SW]
 field_simp [hs.1]
section
variable{x:LB->E}{s:LB->ℝ}
lemma bI[FD R E](hx:Ij (El x)):∃B:Basis (Fin (finrank R E)) R E,∀i,∃l,B i=x l:=(Planar.coordinates LB E).1 hx
lemma spa(hx:Ij (El x))(hs:∀i,s i≠0):Ij (El fun i=>s i•x i):=by
 intro y z he;apply hx;funext i
 have hh:y (s i•x i)=z (s i•x i):=CF he i;aesop
end
abbrev Tb(E:Type*)[AddCommGroup E][Module R E]:=Fin (finrank R E)->R
def Uses(U:FS R)(C:E≃ₗ[R] Tb E)(x:E):=∃t:R,t≠0∧∀i,C (t•x) i∈U
def HT(U:FS R)(x:LB->E)(Z:FS LB):=∃C:E≃ₗ[R] Tb E,∀l∈Z,Uses U C (x l)
lemma HT.mono{U V}{x:LB->E}{Z Y}
  (h:HT U x Z)(hu:U⊆V)(hy:Y⊆Z):HT V x Y:=by
 let⟨C,hC⟩:=h;refine⟨C,fun l hl=>?_⟩;let⟨t,ht,he⟩:=hC _ (hy hl);exact⟨t,ht,fun i=>hu (he i)⟩
def ag(n:N):=(range n).image Gb.choose
lemma tbl:Monotone ag:=fun _ _ h=>image_mono _ (range_mono h)
variable[FD ℝ E][fT LB]{x:LB->E}
lemma oE.tables(hc:oE A m x)(hx:RZ A m x)
  (hi:Inc A X m h)(hg:GO A X m h)
  (ht:∀e,Ij (m∘A e)):∀ᶠ n in aT,HT (ag n) x univ:=by
 obtain⟨C,s,hs,hh⟩:∃(C:E≃ₗ[R](Fin (finrank R E)->R))(s:LB->R),(∀i,s i≠0)∧∀l i,IA ℚ (C (s l•x l) i):=by
  let⟨s,hs,hh⟩:=alW hi hg ht;have hs' (l):=iz (hs l);have hc':bt A m s:=⟨hs,hh⟩
  let⟨B,hB⟩:=bI (spa hx.span hs');refine⟨B.equivFun,_,hs',fun l i=>?_⟩;let g:=El x (B.coord i)
  have he (j):B.equivFun ((s j)⁻¹•x j) i=g j/s j:=by rw[Mp,Pi.smul_apply,sQ,div_eq_inv_mul];rfl
  rw[he];apply aO;intro D;let⟨y,hy⟩:=hc (hc'.deriv ht D (hx.redraw (B.coord i)))
  have hy' (j):y (x j)=s j*D (g j/s j):=CF hy j
  have hz:y=0:=by
   apply B.ext;intro j;let⟨a,ha⟩:=hB j;change y (B j)=0;rw[ha,Mp,hy',←he,←ha,B.equivFun_self]
   split<;>simp
  simp_all
 filter_upwards[Ea.2 (fun l=>Ea.2 (fun i=>(by
  let⟨k,hk⟩:=(Gb.choose_spec (C (s l • x l) i)).1 (hh l i)
  filter_upwards[eg k] with n hn;exact mG.2 ⟨k,mem_range.2 hn,hk⟩)))] with n hn
 exact⟨C,fun l _=>⟨s l,hs l,hn l⟩⟩
variable[fT St]
lemma oE.moT{ι:Type*}{l}
  (hc:oE A m x)(hx:RZ A m x)
  (hi:Inc A X m h)(hg:GO A X m h)
  (ht:∀e,Ij (m∘A e)){u:ι->LB->R}
  (hu:∀i,Lf (fun n=>u n i) l (𝓝 (m i))){w:ι->LB->E}
  (hw:∀ᶠ n in l,RZ A (u n) (w n))
  (hin:∀ᶠ n in l,∀e,Ij (u n∘A e))
  {j:ι->N}(hj:Lf j l aT):∀ᶠ n in l,HT (ag (j n)) (w n) univ:=by
 filter_upwards[(show ∀ᶠ n in l,∃(T:E≃ₗ[R] E)(b:LB->R),(∀i,b i≠0)∧∀i,T (x i)=b i•w n i from by
  filter_upwards[hc.rft hi hg ht hu w hw,hw,hin] with n hn hn' hj;let⟨b,hb,hb',hb''⟩:=hn
  have hh:(wR (w n) b).range<=(El x).range:=by rintro _ ⟨y,rfl⟩;exact hc (tws hj hb hb'' (hn'.redraw y))
  let⟨T,hT⟩:=sam hx.span hn'.span hb' hh;exact⟨T,b,hb',hT⟩),hj.ev (hc.tables hx hi hg ht)] with n hn hj'
 let⟨T,b,hb,he⟩:=hn;let⟨C,hC⟩:=hj';refine⟨T.symm.trans C,fun i hi=>?_⟩;let⟨t,ht,hu⟩:=hC i hi
 refine⟨t*b i,mz ht (hb _),fun j=>?_⟩;rw[mul_smul,←he i,←Mp,LinearEquiv.trans_apply,T.symm_apply_apply]
 exact hu j
end
section
open Ay RD Sw
variable{L a δ:ℝ}{S:PH L a δ}{B B':RD S}{D:S.Data}{G:SH D.tS}{P:B.Ph D}{d:N}{v:B.DO d}{w:B'.DO d}{T:Ct P G}{ν:N->N}{k J:N}{r:ℝ}
open MeasureTheory
variable{ι:Type*}{F:Filter ι}{Y:ι->Vw}{K:N}{u:Vw}{ε t b:ℝ}
section
variable{f:RW d}{H:Space d}
def Block.slice(h:Block D v f H)(T:Ct P G)(u:Vw):Slice (T.role u) where
 ok l:=f (v l.1)=1;together p i j hi:=(h.2.1 _ (T.mM.1 p.2).2.1 j i).t hi
def Hi(T:Ct P G)(u:Vw)(h:Block D v f H)
  (l:(h.slice T u).Lb):=oI P v H u l.1.1
def mW(T:Ct P G)(u:Vw)(v:B.DO d)(f:RW d)(H:Space d):=HS (tagged v f (u.aV G B T.K)) (oI P v H u) (T.c/2*u.R)
lemma Sw.Ct.frc(h:T.Rigid u v)(hs:mW T u v f H)
  (E:↥(T.keep u)->Prop)(hu:∀p i j,E (T.role u p i)->E (T.role u p j))
  {l:T.keep u}(hl:E l){y:LS H→ₗ[ℝ] ℝ}
  (hy:∀j,E j->f (v j.1)=1∧y (oI P v H u j.1)=0):y=0:=by
 by_contra hn;apply(hs y hn).neG
 apply((show T.c/2*u.R<=(#(univ.filter E):ℝ) from by
  let A:=T.role u
  let F (i j):=univ.filter fun p=>Section.Cs A i p∧Section.Cs A j p;let Z:=(univ.filter E).erase l
  let Q:=univ.filter fun p=>Section.Cs A l p
  have hh:T.c*u.R<=(#Q:ℝ):=by
   apply(h.good.ri l (Section.fo _ _) (by rw[bf,aZ];exact mN (by norm_num) T.length.le)).t
   apply Cl.2;exact CL fun _ hp=>mf.2 ⟨mem_univ _,(mf.1 hp).2.1⟩
  have hs:Q⊆Z.biUnion (F l):=by
   intro p hp;obtain⟨r,hr⟩:=(mf.1 hp).2;obtain⟨s,hs⟩:=exists_ne r
   have hn:A p s≠l:=fun he=>hs (h.frame.Tv p
    (cA (T.m u) (he.t hr.s)))
   exact mem_biUnion.2 ⟨A p s,mem_erase.2 ⟨hn,mf.2 ⟨mem_univ _,hu _ r _ ((cA E hr).mpr hl)⟩⟩,mf.2 ⟨mem_univ _,⟨r,hr⟩,s,rfl⟩⟩
  have ht:#Q<=#(univ.filter E)*2:=by
   apply(CL hs).t;apply card_biUnion_le.trans
   have hp:(∑j∈Z,#(F l j))<=∑ _j∈Z,2:=su fun j hj=>h.good.pairs l j (mem_erase.1 hj).1.symm;rw[sK,sQ] at hp
   exact hp.t (NM _ (CL (erase_subset _ _)))
  have ht':=Cl (α:=ℝ)|>.mpr ht;push_cast at ht';linarith only[hh,ht'])).t
 apply Cl.2;apply cI Subtype.val _ Subtype.val_injective.injOn;intro j hj;obtain⟨hf,h1⟩:=hy _ (mf.1 hj).2
 exact mf.2 ⟨mf.2 ⟨(T.mK.1 j.2).1,hf⟩,h1⟩
def lW(H:Space d)(a:RW d)(t:R):LS H→ₗ[R] R:=(a.comp H.subtype).comp (LinearMap.fst R H R)+t•LinearMap.snd R H R
lemma fY{l}(hv:v l∈H)(u:Vw)(P:B.Ph D)
  (a:RW d)(t:R):lW H a t (oI P v H u l)=a (v l)+t*u.off P l:=by
 change a (Ra H (v l)).1+t*u.off P l=_;rw[AC hv]
section
variable(h:T.Rigid u v)(hs:mW T u v f H)(hb:Block D v f H)
include h hs hb
lemma Sw.Ct.OF(hd:LD G B v)(hne:Nonempty (hb.slice T u).Lb):oE (hb.slice T u).role (fun l=>T.m u l.1) (Hi T u hb):=by
 let s:=hb.slice T u;intro g hg;have hg':=s.er (m:=T.m u) hg
 let⟨a,b,ha,hb',hc,he⟩:=h.frame.gnr h.constant hg';let⟨i,hi⟩:=hd.one
 have h1 (x:T.keep u):T.Fe u v x i=1:=hi _ (T.lV x.2);let⟨y,hy⟩:=lD h1 ha;let⟨z,hz⟩:=lD h1 hb'
 have hz' (p:T.marks u)(i j):z (v (B.ra p.1 i))=z (v (B.ra p.1 j)):=by
  let⟨t,ht⟩:=hc p
  exact(hz (T.role u p i)).t ((ht i).t ((ht j).s.t (hz (T.role u p j)).s))
 obtain⟨t,ht⟩:∃t:R,∀l:(hb.slice T u).Lb,z (v l.1.1)=t:=by
  let⟨l⟩:=hne;let t:=z (v l.1.1)
  let E:=fun x:T.keep u=>f (v x.1)=1∧z (v x.1)=t
  have he (p:T.marks u)(i j)(hi:E (T.role u p i)):E (T.role u p j):=⟨(hb.slice T u).together p i j hi.1,(hz' p j i).t hi.2⟩
  let y:=lW H (z-t•f) 0
  have hy:y=0:=by
   apply frc h hs E he (l:=l.1) ⟨l.2,rfl⟩;intro x hx;refine⟨hx.1,?_⟩
   rw[show y=_ from rfl,fY (hb.2.2.2 _ (T.lV x.2) hx.1),LinearMap.sub_apply,LinearMap.smul_apply,sQ,hx.2,hx.1,mo,bf,zero_mul,add_zero]
  refine⟨t,fun x=>?_⟩;have hh:lW H (z-t•f) 0 (oI P v H u x.1.1)=0:=DFunLike.congr_fun hy _;have hx:=x.2
  rw[fY (hb.2.2.2 _ (T.lV x.1.2) hx),LinearMap.sub_apply,LinearMap.smul_apply,sQ,hx,mo,zero_mul,add_zero] at hh
  linarith
 refine⟨lW H y t,?_⟩;funext l;have hu:=hb.2.2.2 _ (T.lV l.1.2) l.2;change lW H y t (oI P v H u l.1.1)=g l
 rw[fY hu,←s.Ob g l,he,Pi.add_apply,Pi.mul_apply,←hy l.1,←hz l.1,Mc (T.h u l.1)]
 exact cA (fun b=>y (v l.1.1)+b*u.off P l.1.1) (ht l).s
end
lemma rL{St LB:Type*}{A:St->F4->LB}
  (h:B.RR D v)(H:Space d)(ι:LB->B.Ca)(b:LB->R)
  (hb:b∈rr A (B.SP∘ι))
  (hf:∀e,∃p,B.se D p∧∀i,ι (A e i)=B.ra p i)
  (y:LS H→ₗ[R] R):El (fun l=>(Ra H (v (ι l)),b l)) y∈rr A (B.SP∘ι):=by
 by_cases hz:y=0
 ·aesop
 let⟨z,t,_,he⟩:=spl y hz
 rw[show El (fun l=>(Ra H (v (ι l)),b l)) y=(fun l=>z (v (ι l)))+t•b from funext fun _=>he _ _]
 exact Submodule.add_mem _ (by
  apply rI.2;intro e;let⟨p,hp,ha⟩:=hf e;simp only[CD,ha]
  exact WR h z p hp) (Submodule.smul_mem _ _ hb)
lemma Sw.Ct.lz(h:T.Rigid u v)(hs:mW T u v f H)
  (hb:Block D v f H)(hd:LD G B v)(hne:Nonempty (hb.slice T u).Lb):RZ (hb.slice T u).role (fun l=>T.m u l.1) (Hi T u hb):=by
 let s:=hb.slice T u
 refine⟨(by
  let⟨l⟩:=hne;intro a b he;apply sub_eq_zero.1
  apply frc h hs (hb.slice T u).ok (hb.slice T u).together l.2;intro j hj;refine⟨hj,sub_eq_zero.2 ?_⟩
  exact CF he ⟨j,hj⟩),?_⟩
 have ho:=s.Rr (dW _ _ _ _ (T.inc u))
 exact rL hd.redraws H (fun l:s.Lb=>l.1.1) (fun l=>T.h u l.1)
  (A:=s.role) ho (fun e=>⟨e.1.1,(T.mM.1 e.1.2).2.1,fun _=>rfl⟩)
lemma gW{St LB:Type*}{A:St->F4->LB}
  (h:B.RR D v)(P:B.Ph D)(H:Space d)(ι:LB->B.Ca)
  (hf:∀e,∃p,B.se D p∧∀i,ι (A e i)=B.ra p i)
  (y:LS H→ₗ[R] R):El (gb P v H∘ι) y∈rr A (B.SP∘ι):=by
 apply rL h H ι (P.offset∘ι) _ hf y;apply rI.2;intro e;let⟨p,hp,ha⟩:=hf e;simp[CD,ha]
 exact rI.1 (dW _ _ _ _ P.inc) p
variable{q:N->Index}
def nb(D:S.Data)(v:B.DO d)(f:RW d)(p:Index)(t:N):=tagged v f ((((⟨p,t,0⟩:Vw).nodes B 1).biUnion fun z=>univ.image (B.ra z)).filter (B.lV D))
lemma MN{p}{t}{l}:l∈nb D v f p t↔(∃z:B.Nd,z.1∈box p t∧B.inc l z)∧B.lV D l∧f (v l)=1:=by simp[nb,tagged,mf,mem_biUnion,Mn,om,mG,mem_univ,true_and,inc,and_assoc]
lemma NS{p p'}{t z}(h:box p t⊆box p' z):nb D v f p t⊆nb D v f p' z:=by
 intro l hl
 let⟨⟨x,hx,he⟩,hl',hf⟩:=MN.1 hl;exact MN.2 (by grind)
lemma acS(u:Vw)(G:SH D.tS)(K):tagged v f (u.aV G B K)⊆nb D v f u.q (K*u.R):=by
 intro l hl
 let⟨hl',hh⟩:=mf.1 hl;let⟨ha,i,hi,hx,_⟩:=MA.1 hl';exact MN.2 ⟨⟨i.1,Mn.1 hx,i.2,hi⟩,ha,hh⟩
def oY(B:RD S)(B':RD S)(q:N->Index)(n:N)
  (l:B'.Ca):=B.ra (B.CY q (B'.rep l).1 n) (B'.rep l).2
namespace RD.Transport
variable(tr:Transport B B' G q)
include tr
lemma oy(p)(i):∀ᶠ n in U,oY B B' q n (B'.ra p i)=B.ra (B.CY q p n) i:=tr.copy_carrier (p:=(B'.rep (B'.ra p i)).1)
  (i:=(B'.rep (B'.ra p i)).2) (B'.cR _)
lemma slL(l):Lf (fun n=>B.SP (oY B B' q n l)) U (𝓝 (B'.SP l)):=by
 have he:B'.ra (B'.rep l).1 (B'.rep l).2=l:=B'.cR _;have ht:=tr.Cy (B'.rep l).1 (B'.rep l).2;rw[he] at ht
 exact ht
variable(hu:Od B B' D q v w)
include hu
lemma coB(hb:Block D v f H)
  (p)(i)(hl:B'.lV D (B'.ra p i)):∀ᶠ n in U,f (v (B.ra (B.CY q p n) i))=f (w (B'.ra p i)):=(Bt (((wC f).tendsto _).cp (hu p i hl))
  (((tr.cY p i).1 hl).m fun _ hn=>hb.1 _ hn)).2
lemma cvr(hb:Block D v f H)
  (t):∀ᶠ n in U,nb D v f (q n) t⊆
   (nb D w f 0 t).image (oY B B' q n):=by
 filter_upwards[(eF (box 0 t)).2 (fun x _=>Ea.2 (fun i=>(show ∀ᶠ n in U,∀z:B.Nd,z.1=q n+x->B.lV D (B.ra z i)-> f (v (B.ra z i))=1->∃p:B'.Nd,p.1=x∧B'.lV D (B'.ra p i)∧f (w (B'.ra p i))=1∧oY B B' q n (B'.ra p i)=B.ra z i from by
  by_cases hx:S.aV (S.atIdx B'.root x)
  ·let p:B'.Nd:=⟨x,hx⟩
   by_cases hl:B'.lV D (B'.ra p i)
   ·filter_upwards[tr.copy p,tr.coB hu hb p i hl,tr.oy p i] with n hn he hc
    grind
   filter_upwards[tr.copy p,(Ultrafilter.eventually_not.2 (mt (tr.cY p i).2 hl))] with n hn he;grind
  filter_upwards[tr.Iv hx] with n hn;grind)))] with n hn
 intro l hl;obtain⟨⟨z,hz,i,rfl⟩,hl',hf⟩:=MN.1 hl
 have hx:z.1-q n∈box 0 t:=by rw[mem_box] at hz⊢;simp;omega
 obtain⟨p,hp,h1,h2,h3⟩:=hn _ hx i z (by simp) hl' hf;exact mG.2 ⟨_,MN.2 ⟨⟨p,hp.s ▸ hx,i,rfl⟩,h1,h2⟩,h3⟩
end RD.Transport
end
section
variable{E:Type*}[AddCommGroup E][Module ℝ E]{α β:Type*}
def Sp(X:FS α)(x:α->E):=∀y:E→ₗ[R] R,(∀l∈X,y (x l)=0)->y=0
lemma Sp.mono{X Z}{x:α->E}(h:Sp X x)
  (hx:X⊆Z):Sp Z x:=fun y hy=>h y (by grind)
lemma Sp.inj{X}{x:α->E}(h:Sp X x)
  {g:β->α}(hu:∀i∈X,∃l,g l=i):Ij (El (x∘g)):=by
 intro a b he;apply sub_eq_zero.1;apply h;intro i hi;obtain⟨l,rfl⟩:=hu i hi;exact sub_eq_zero.2 (CF he l)
end
lemma HS.Sn{E:Type*}[NA E][NormedSpace R E]
  {α:Type*}{X}{x:α->E}(h:HS X x t)(hx:t<=#X):Sp X x:=fun _ hz=>h.unique (Subset.refl _) hx hz
variable{f:RW d}{H:Space d}
section
variable{q:N->Index}
lemma MB.IC(h:MB G v f H)(hS:Sg S k r)
  (g:Regular T v ν)(t:N):∃n:N,let u:=bV ν n
   T.Rigid u v∧mW T u v f H∧Nonempty (h.block.slice T u).Lb∧∀l∈nb D v f 0 t,l∈T.keep u:=by
 let⟨Z⟩:=P.good.Ru;let⟨p,hp,hf⟩:=h.block.2.2.1
 have hh:∀ᶠ n in aT,∀l∈nb D v f 0 t,l∈T.keep (bV ν n):=(eF _).2 fun _ hl=>g.fK (MN.1 hl).2.1
 have hs:=h.loS hS g.survey Z T.K (Hp T.density)
 let⟨n,hn,hs',hl,hh'⟩:=(g.rigid.and
  ((hs.and ((g.fK (P.good.CV hp 0)).and hh)).fm UL)).exists
 exact⟨n,hn,hs',⟨⟨⟨_,hl⟩,hf⟩⟩,hh'⟩
namespace RD.Transport
variable{P':B'.Ph D}{T':Ct P' G}(tr:Transport B B' G q){j:N->N}
def transfer(B:RD S)(q:N->Index)(s:Slice (T'.role u))
  (n:N)(l:s.Lb):=oY B B' q n l.1.1
include tr
lemma trR(s:Slice (T'.role u)):∀ᶠ n in U,∀e:s.MK,∃p,B.se D p∧∀i,transfer B q s n (s.role e i)=B.ra p i:=by
 apply Ea.2;intro e;let p:=e.1.1
 filter_upwards[(tr.Oy p).1 ((T'.mM.1 e.1.2).2.1),Ea.2 (tr.oy p)] with n hn hi;exact⟨_,hn,hi⟩
set_option maxHeartbeats 300000 in
lemma mvT(P:B.Ph D)(hv:B.RR D v)(hw:MB G w f H)
  (hr:T'.Rigid u w)(hs:mW T' u w f H)
  (he:Nonempty (hw.block.slice T' u).Lb)
  {Z:N->FS B.Ca}(hZ:∀ᶠ n in U,∀i∈Z n,∃l,transfer B q (hw.block.slice T' u) n l=i)
  (hz:∀ᶠ n in U,Sp (Z n) (gb P v H))(hj:Lf j U aT):∀ᶠ n in U,HT (ag (j n)) (gb P v H) (Z n):=by
 let s:=hw.block.slice T' u;let X:=fun e:s.MK=>T'.X u e.1;let m:=fun l:s.Lb=>T'.m u l.1
 let a:=fun l:s.Lb=>T'.h u l.1;let g:=transfer B q s;let y (n):=gb P v H∘g n;let b (n):=B.SP∘g n
 have ht (e):Ij (m∘s.role e):=hr.frame.Tv e.1;have ha:FL.FR.Inc s.role X m a:=fun e=>T'.inc u e.1
 have hg:=s.generated hr.affine;have hlim (l:s.Lb):Lf (fun n=>b n l) U (𝓝 (m l)):=tr.slL l.1.1
 have hy:∀ᶠ n in U,RZ s.role (b n) (y n):=by
  filter_upwards[hZ,hz,tr.trR s] with n hn h1 h2
  exact⟨h1.inj (g:=g n) hn,gW (A:=s.role) hv P H (g n) h2⟩
 have hin:∀ᶠ n in U,∀e,Ij (b n∘s.role e):=by
  filter_upwards[tr.trR s] with n hn;intro e;let⟨p,_,hp⟩:=hn e
  have hh:b n∘s.role e=B.SP∘B.ra p:=funext fun i=>cA B.SP (hp i);rw[hh];exact Ct.ij P p
 have hl:=(Ct.OF hr hs hw.block hw.data he).moT
  (Ct.lz hr hs hw.block hw.data he) ha hg ht hlim hy hin hj
 filter_upwards[hl,hZ] with n hn hsub;let⟨C,hC⟩:=hn;refine⟨C,fun i hi=>?_⟩;grind
end RD.Transport
end
def MT(D:S.Data)(v:B.DO d)(f:RW d)(x:Index):=os S.pl B.root D.mC x∧f (v (B.ra (B.lookup x) 0))=1
def nf(P:B.Ph D)(v:B.DO d)(f:RW d)(H:Space d)
  (t j:N)(x:Index):=Sp (nb D v f x t) (gb P v H)∧¬HT (ag j) (gb P v H) (nb D v f x t)
lemma MB.tgh(h:MB G v f H)(hS:Sg S k r)
  (P:B.Ph D)(t J)(he:0<ε):∃j:N,∀ᶠ n in U,(#((box 0 (J*n)).filter fun x=>MT D v f x∧nf P v f H t j x):R)<ε*(n:R)^2:=by
 by_contra! hfail;let E (j n:N):=(box 0 (J*n)).filter fun x=>MT D v f x∧nf P v f H t j x
 have ha (j):∀ᶠ n:N in U,ε*(n:R)^2<=#(E j n):=hfail j;let⟨ν,hν,hb⟩:=sw _ ha
 have hp:Wn.Pp J (fun n=>E (ν n) n):=⟨.fa fun _=>fb _ _,ε,he,hb.m fun n hn=>hn (ν n) LR⟩
 let⟨s,hp',hi,hs⟩:=hp.select (h.data.translate J);let q:=Wn.cE J s
 have hx:∀ᶠ n in U,MT D v f (q n)∧nf P v f H t (ν n) (q n):=hs.m (by grind)
 let⟨B',w,tr,hu,hw,_⟩:=hp' hi (hx.m fun _ hn=>hn.1.1)
 have hc:MB G w f H:=by
  obtain⟨h1,h2,h3⟩:=tr.olB hu h.block;have hl:=tr.target.ri.good.CV tr.target.se 0
  obtain⟨n,hf,he,hc⟩:=((hx.m fun _ hn=>hn.1.2).and ((tr.coB hu h.block B'.center 0 hl).and
   (tr.copied B'.center))).exists
  change B.lookup (q n+0)=_ at hc;rw[add_zero] at hc;rw[hc,he] at hf
  exact⟨hw,h.maximal,⟨h1,h2,⟨B'.center,tr.target.se,hf⟩,h3⟩,h.least⟩
 obtain⟨P',T',b,hR⟩:=Ol hw (hw.rp h.maximal);obtain⟨m,hr,hl,hr',hh⟩:=hc.IC hS hR t
 let a:=hc.block.slice T' (bV b m);let Z:=fun n=>nb D v f (q n) t
 have he':∀ᶠ n in U,∀i∈Z n,∃l,Transport.transfer B q a n l=i:=by
  filter_upwards[tr.cvr hu h.block t] with n hn;intro l hx';obtain⟨z,hz,rfl⟩:=mG.1 (hn hx')
  let j:a.Lb:=⟨⟨z,hh z hz⟩,(MN.1 hz).2.2⟩;exact⟨j,rfl⟩
 have hz:=hx.m fun _ hn=>hn.2.1;have hres:=tr.mvT P h.data.redraws hc hr hl hr' he' hz hν
 obtain⟨_,hn,hx'⟩:=(hres.and hx).exists;exact hx'.2.2 hn
variable{η:ℕ->ℕ}{N:ℕ}
lemma mTA(D:S.Data)(v)(f:RW d)(p:B.Nd):MT D v f p.1↔B.se D p∧f (v (B.ra p 0))=1:=by
 have hh:B.lookup p.1=p:=Dp p.2;exact and_congr (B.oA D.se p) (by rw[hh])
lemma mT{x}(h:MT D v f x):(B.lookup x).1=x∧B.se D (B.lookup x):=by
 obtain⟨p,rfl,hp⟩:=B.OS h.1
 have hh:B.lookup p.1=p:=Dp p.2;rw[hh];trivial
section
variable(h:MB G v f H)
section
include h
lemma MB.tgG(x):gate (MT D v f x)=B.cells (RA D v 0 f) x:=by
 by_cases hx:S.aV (S.atIdx B.root x)
 ·let p:B.Nd:=⟨x,hx⟩
  change gate (MT D v f p.1)=B.cells (RA D v 0 f) p.1;rw[mTA,B.ND,RA];by_cases hp:B.se D p
  ·rcases h.block.1 _ (h.data.root.ri.good.CV hp 0) with hz|hz<;>simp[gate,hp,hz]
  ·simp[gate,hp]
 rw[Go (by intro ht;exact hx ((mT ht).1 ▸ (by grind))),cells,dif_neg hx]
lemma MB.tgD(P:B.Ph D):∃c:R,0<c∧Hm (fun x=>gate (MT D v f x)) c:=by
 let g (x:Attribute d):=max 0 (f x)
 let⟨p,hp,hf⟩:=h.block.2.2.1;have hg:CT g:=(by fun_prop)
 let⟨c,hc,he⟩:=(P.md h.data.md).marks (fun a=>g (a 0).1) (by fun_prop)
 have ht:0<g (v (B.ra p 0)):=by simp[g,hf]
 refine⟨c,he (fun _=>Lx _ _) p hp ht,?_⟩
 have hu:RA D v 0 f=RA D v 0 g:=by
  funext a;unfold RA g;split
  ·rename_i ha
   rcases h.block.1 _ (h.data.root.ri.good.CV ha 0) with hz|hz<;>simp[hz]
  ·rfl
 simp_rw [h.tgG,hu];exact hc
end
variable(hS:Sg S k r)
include h hS
lemma MB.tyT
  (P:B.Ph D)(J K):∃b:ℕ->ℕ,∀ᶠ x in Ty J,∀Z⊆nb D v f x.2.2 (K*x.1),Sp Z (gb P v H)->HT (ag (b x.1)) (gb P v H) Z:=by
 obtain⟨b,hb⟩:∃b:ℕ->ℕ,∀ᶠ x in Ty J, ∀p∈box x.2.2 (2*x.1),MT D v f p-> ¬nf P v f H ((K+2)*x.1) (b x.1) p:=by
  let c(t:ℕ):=(((2*(2*t)+1)^2:ℕ):R);have hc(t):0<c t:=by positivity
  choose b hb using fun t=>h.tgh hS P ((K+2)*t) (J+1) (Dv (dP t) (hc t));refine⟨b,Et.2 fun ε he=>?_⟩
  filter_upwards[dZ.ev (gx he)] with t ht;filter_upwards[hb t,(EG (2*t)).fm UL] with n hn hn'
  let X:=(box 0 ((J+1)*n)).filter fun p=>
   MT D v f p∧nf P v f H ((K+2)*t) (b t) p
  apply LL (b:=(#X:R)*c t)
  ·unfold c
   rw[←cM];apply Cl.2
   apply Ln _ (show(X.biUnion (fun p=>box p (2*t))).card<=
    #X*(2*(2*t)+1)^2 from card_biUnion_le.trans
    (by simp only[card_box,sK,sQ,le_refl]))
   apply CL;intro q hq;simp only[mf] at hq;let⟨hq,hb'⟩:=hq;push Not at hb';let⟨p,hp,h1,h2⟩:=hb'
   exact mem_biUnion.2 ⟨p,mf.2 ⟨da LR hn' hq hp,h1,h2⟩,mX.1 hp⟩
  apply (mul_lt_mul_of_pos_right hn (hc t)).te;rw [uL,divC _ (hc t).ne'];exact mulR ht.le (sN _)
 refine⟨b,?_⟩
 filter_upwards[hb,(by
  obtain⟨c,hc,hh⟩:=h.tgD P;filter_upwards[Hm.wide hh hc 1 J] with x hx
  exact hx _ LR _ (cx _ _))] with x hx hy
 let⟨p,hp,hp'⟩:=hy;intro Z hZ hs
 have hh:Z⊆nb D v f p ((K+2)*x.1):=by apply hZ.t;apply NS;rw[AM];exact fun _ hl=>ma hl (mX.1 hp)
 have he:HT (ag (b x.1)) (gb P v H)
   (nb D v f p ((K+2)*x.1)):=Classical.byContradiction fun ht=>hx p hp hp' ⟨hs.mono hh,ht⟩
 exact he.mono (Subset.refl _) hh
lemma MB.mvn
  (s:Sv P G (Ty J) (mV η))(K:ℕ):∃b:ℕ->ℕ,(∀ᶠ x in Ty J,let Z:=tagged v f ((mV η x).aV G B K)
   Sp Z (gb P v H)->HT (ag (b x.1)) (gb P v H) Z)∧∀ε:R,0<ε->∀ᶠ x in Ty J,HS (tagged v f ((mV η x).aV G B K))
    (gb P v H) (ε*x.1):=by
 let⟨b,hb⟩:=h.tyT hS P J K;let⟨Z⟩:=P.good.Ru
 exact⟨b,hb.m fun _ hx=>hx _ (acS ..),fun _ he=>(by
  filter_upwards[h.loS hS s Z K he,s.scale] with j hj hu
  let⟨A,hA,hA'⟩:=h.back hu;intro y hy
  have hn:y.comp A≠0:=by
   intro he;apply hy;apply LinearMap.ext;intro x;obtain⟨z,rfl⟩:=hA x
   exact DFunLike.congr_fun he z
  apply LL _ (hj _ hn);apply Cl.2;apply CL;intro l hl;let⟨hl',hz⟩:=mf.1 hl;let⟨h1,h2⟩:=mf.1 hl'
  exact mf.2 ⟨hl',by rw[LinearMap.comp_apply,hA' l (MA.1 h1).1 h2,hz]⟩)⟩
end
section
variable{α:Type*}{E:Type*}[NA E][NormedSpace ℝ E]
def Aw(M:R)(U:FS R)(x:α->E)(c:α->Bool):=∀(I:FS α)(t:R),0<t->(∀i∈I,x i≠0)->
  HT U x I->HS I x t->
  ∃b:Bool,(#(I.filter fun l=>c l≠b):R)<=M*t
abbrev Aw.My{M}{U}{x:α->E}{c:α->Bool}
  (h:Aw M U x c)(hM:1<=M)
  {I}(hn:∀i∈I,x i≠0)(hh:Sp I x->HT U x I)
  (ht:0<t)(hs:HS I x t):=by
 by_cases hi:t<=#I
 ·exact h I t ht hn (hh (hs.Sn hi)) hs
 exact⟨false,(Cl.2 (by grind)).t
  ((le_of_not_ge hi).t (lu ht.le hM))⟩
lemma Block.nonzero(h:Block D v f H)(P:B.Ph D){l}
  (hl:B.lV D l)(hf:f (v l)=1):gb P v H l≠0:=by
 intro he;have hz:(Ra H (v l)).1=0:=cA (fun x:LS H=>x.1.1) he;rw[AC (h.2.2.2 l hl hf)] at hz;aesop
variable{M:ℝ}
def oO(M:R)(P:B.Ph D)(v:B.DO d)(H:Space d)(j:ℕ):={c|Aw M (ag j) (gb P v H) c}
lemma MB.mnr(h:MB G v f H)(hS:Sg S k r)
  (s:Sv P G (Ty J) (mV η))(hM:1<=M)(K):∃b:ℕ->ℕ,∀ε:R,0<ε->∀ᶠ x in Ty J,∀c∈oO M P v H (b x.1),∃z:Bool,(#((tagged v f ((mV η x).aV G B K)).filter fun l=>c l≠z):R)<=ε*x.1:=by
 have⟨b,hb,hh⟩:=h.mvn hS s K;refine⟨b,fun ε he=>?_⟩;have hm:=one_pos.te hM
 filter_upwards[hb,hh _ (Dv he hm),s.pos] with x hx hx' h₀;intro c hc
 have⟨z,hz⟩:=Aw.My hc hM (by
  intro l hl;have⟨hl',hz⟩:=mf.1 hl
  exact h.block.nonzero P (MA.1 hl').1 hz) hx (by positivity) hx'
 rw[←mA,dc _ hm.ne'] at hz;exact⟨z,hz⟩
end
namespace Sw
section
variable{α:Type*}{loc:α->Index}{W:ℕ->FS α}{V:Τ->FS α}{a₁:α->ℝ}{c:ℝ}{ok:Τ->Prop}
def aU(P:B.Ph D)(loc:α->Index)(W:ℕ->FS α)(V:Τ->FS α)
  (ok:Τ->Prop)(b:α->R)(x:Τ):=if ok x∧V x⊆W x.2.1 then
  Lu P loc V (fun n i=>front P n (loc i)*b i) x else 0
def oh(P:B.Ph D)(loc:α->Index)(W:ℕ->FS α)(V:Τ->FS α)
  (ok:Τ->Prop)(b:α->R)(x:Τ):=covered P loc W (fun _=>b) x-aU P loc W V ok b x
lemma ove{x}(h:∀i∈W x.2.1,0<=a₁ i):0<=oh P loc W V ok a₁ x:=by
 rw[oh,sub_nonneg,aU];split
 ·rename_i hu
  exact dd (Sl hu.2
   (fun i hi _=>mN (kN _) (mN (cN _) (h i hi))))
   (sN _)
 ·exact cvN (f:=fun _=>a₁) h x.2.2
lemma coU{x}{g}
  (hg:∀i∈W x.2.1,0<=g i∧g i<=a₁ i)(he:0<=ε)
  (hh:ok x->V x⊆W x.2.1->Lu P loc V (fun _=>g) x<=ε):covered P loc W (fun _=>g) x<=oh P loc W V ok a₁ x+ε:=by
 have hn:=ove (P:=P) (loc:=loc) (V:=V) (ok:=ok) (a₁:=a₁-g)
  (x:=x) (fun i hi=>sub_nonneg.2 (hg i hi).2)
 have hc:aU P loc W V ok g x<=ε:=by
  unfold aU;split
  ·rename_i hu
   apply Ln _ (hh hu.1 hu.2);apply dd _ (sN _);apply su;intro i hi
   exact mulL
    (mO (by grind) (uo _)) (kN _)
  ·exact he
 have hd:oh P loc W V ok (a₁-g) x=oh P loc W V ok a₁ x-oh P loc W V ok g x:=by
  simp only[oh,aU,covered,Lu,Pi.sub_apply,Ml,Sd,SD];split<;>ring
 rw[hd,show oh P loc W V ok g x=covered P loc W (fun _=>g) x-aU P loc W V ok g x from rfl] at hn;grind
lemma caC(hm:Ma P J loc W V a₁ c)
  (ho:∀ᶠ x in Ty J,ok x)(he:0<ε):∀ᶠ x in Ty J,target P (fun _=>c) x<=aU P loc W V ok a₁ x+ε:=by
 let⟨d,hd,hd'⟩:=eb (Hp he) (c*(∫z,kernel z)+ε/2)
 filter_upwards[ho,hm.included,(tG J).ev hm.positive,tf P J hd,Metric.tendsto_nhds.1 hm.small (ε/2) (Hp he)] with x hx hv hf hu h
 rw[Dq] at h;let⟨h1,h2⟩:=abs_lt.1 h;rw[aU,ip (And.intro hx hv)]
 have hc:=Vr (W:=fun _=>V x) (V:=V) (loc:=loc) (f:=fun _=>a₁)
  (by grind) (Subset.refl _) hu
 let k:=front P x.2.1 x.2.2;have hk:0<=k:=cN _;have hk':k<=1:=uo _
 have hs:Lu P loc V (fun _=>a₁) x<=c*(∫z,kernel z)+ε/2:=by grind
 have hh:=mO (Hp he).le hk';change(k-d)*_<=Lu P loc V (fun n i=>front P n (loc i)*a₁ i) x at hc
 change k*_<=_;nlinarith
lemma ovS(hm:Ma P J loc W V a₁ c)(hj:ap P.A 4<=J)
  (ho:∀ᶠ x in Ty J,ok x)(he:0<ε):∀ᶠ b in nested,vM J (oh P loc W V ok a₁) b<=ε:=by
 have hh:=vol (mN (An c) kP.le)
  (taB (P:=P) (m:=fun _=>c) (An c) (fun _=>LA _))
  (w:=aU P loc W V ok a₁)
  (hm.positive.m fun _ h _ _=>(by
   unfold aU;split
   ·rename_i hu
    exact dn (sum_nonneg fun i hi=>mN (kN _)
     (mN (cN _) (h i (hu.2 hi)))) (sN _)
   ·exact LR)) (fun _=>caC hm ho)
  (ε/2) (Hp he)
 have hc:=(((maL P).cp Nl).mul (hm.lG.cp nG)).sub
  ((mnC P hj c).cm (κ P))
 rw[bf] at hc;filter_upwards[hh,nG.ev hm.positive,Nl.ev (eg 0),hc.ev (gx (Hp he))] with b ht hb hn ha
 change _-_<ε/2 at ha;simp at ha;rw[tar] at ht
 have hd:vM J (oh P loc W V ok a₁) b=vM J (covered P loc W (fun _=>a₁)) b-vM J (aU P loc W V ok a₁) b:=by
  simp only[oh,vM,aM,Sd,SD]
 rw[hd];have hw:=vr (P:=P) (J:=J) (loc:=loc) (f:=fun _=>a₁) hn hb;grind
end
variable{M C:ℝ}{i j:F4}{c:B.Ca->Bool}
def Lh(J K:ℕ)(g:Τ->R)(ε:R)(x:Τ):=∀r:ℕ,0<r->box x.2.2 (K*r)⊆box 0 (J*x.2.1)->
  ∑z∈box x.2.2 (K*r),g (x.1,x.2.1,z)<=ε*(r:R)^2
lemma Tf{W:Τ->Prop}(J K N)(he:0<ε)
  (h:∀a:R,0<a->∃g:Τ->R,(∀x,0<=g x)∧(∀ᶠ b in nested,vM N g b<=a)∧∀ᶠ b in nested,∀q∈box 0 (J*b.2),Lh N K g ε (b.1,b.2,q)->W (b.1,b.2,q)):∀ᶠ x in Ty J,W x:=(Planar.densityControl Ty (@Et) (@eU)).1 J K N he h
abbrev LH{g}(hg:∀x,0<=g x)
  (hl:∀a:R,0<a->∀ᶠ b in nested,vM N g b<=a)
  (J K)(he:0<ε):=Tf J K N he (fun a ha=>⟨g,hg,hl a ha,.fa fun _ _ _ h=>h⟩)
section
variable{q:Index}{R m:ℕ}
lemma roR(s:Sv P G U (bV ν))(J K N)
  (he:0<ε):∀ᶠ x in Ty J,Lh N K (fun y=>gate (B.bA G (ν y.2.1) y.2.2)) ε x:=by
 refine LH (fun _=>gA _) (fun a ha=>?_) J K he;exact nG.ev (((s.small N).ev (gx ha)).m fun _ h=>h.le)
lemma HY{g:Index->ℝ}(hg:∀z,0<=g z)
  (hb:0<b)(hh:Hm g b)(J):∀ᶠ x in Ty J,∀R:ℕ,x.1<=R->R<=x.2.1->b/2*(R:ℝ)^2<=∑z∈box x.2.2 (2*R),g z:=(Planar.densityControl Ty (@Et) (@eU)).2 hg hb hh J
end
section
variable{q z:Index}{R n:ℕ}
def green(ν:ℕ->ℕ)(G:SH D.tS)(v:B.DO d)
  (f:RW d)(n:ℕ)(z:Index):=MT D v f z∧¬B.bA G (ν n) z
def Po(g:Index->Prop)(q:Index)(R:ℕ):=(box q (2*R)).filter g
lemma Me{g}:z∈Po g q R↔z∈box q (2*R)∧g z:=mf
lemma pL{g h:Index->Prop}{C}
  (ht:b*(R:ℝ)^2<=∑z∈box q (2*R),gate (g z))
  (hf:∑z∈box q (2*R),gate (h z)<=C*(R:ℝ)^2):(b-C)*(R:ℝ)^2<=(#(Po (fun z=>g z∧¬h z) q R):ℝ):=by
 rw[Po,←gs,sM];apply(sub_le_sub ht hf).t;rw[←Sd];apply su;intro z _;by_cases hh:h z
 ·rw[gO hh]
  exact(sub_nonpos.2 (gl _)).t (gA _)
 simp[hh,Go]
def Pln(g:Index->Prop)(b:ℝ)(x:Τ):=∀R:ℕ,x.1<=R->R<=x.2.1->b*(R:ℝ)^2<=(#(Po g x.2.2 R):ℝ)
lemma pln(h:MB G v f H)(s:Sv P G U (bV ν))
  (J):∃b:ℝ,0<b∧∀ᶠ x in Ty J,Pln (green ν G v f x.2.1) b x:=by
 let⟨c,hc,hh⟩:=h.tgD P;refine⟨c/2-c/4,by linarith,?_⟩
 filter_upwards[HY (fun _=>gA _) hc hh J,yC J,(tY J).ev (eg 0),roR s J 2 (J+2) (by positivity:0<c/4)] with x hx hq ht hu
 intro R hl hr;apply pL (hx R hl hr);apply hu R (ht.te hl);intro z hz;apply bm _ (ma hz hq);rw[AM];omega
def To(B:RD S)(i:F4)(z:Index):=B.ra (B.lookup z) i
lemma toT(h:Block D v f H)(hz:MT D v f z)(i):f (v (To B i z))=1:=(h.2.1 _ (mT hz).2 i 0).t hz.2
lemma Ta{w:Vw}(P:B.Ph D)(hz:MT D v f z)
  (hb:¬B.bA G w.j z)(hq:z∈box w.q (K*w.R))(i):To B i z∈w.aV G B K:=by
 let⟨he,hp⟩:=mT hz
 exact MA.2 ⟨P.good.CV hp _,⟨B.lookup z,i⟩,rfl,Mn.2 (by rw[he];exact hq),by rw[he];exact hb⟩
end
def AlS(P:B.Ph D):=∀J K:ℕ,∀ε:ℝ,0<ε->∀ᶠ x in Ty J,∀R≥x.1,P.AU x.2.2 R K ε
lemma aSO(h:B.RH G):∃P:B.Ph D,P.Ge∧AlS P:=by
 have⟨A⟩:=h.anchor;have⟨Y⟩:=B.drw A;have⟨C⟩:=Y.ch A
 refine⟨Y.ph C,Y.Gm C,fun J K ε he=>?_⟩;apply A.Ot (fun q T=>∀R≥T,(Y.ph C).AU q R K ε) _ J;intro q R hr
 by_contra ht
 have hh:∀ᶠ n in U,∃t≥R n,¬(Y.ph C).AU (q n) t K ε:=by
  filter_upwards[Ultrafilter.eventually_not.2 ht] with n hn;push Not at hn;exact hn
 let T (n:ℕ):=Classical.epsilon (fun t=>R n<=t∧¬(Y.ph C).AU (q n) t K ε)
 have hh':∀ᶠ n in U,R n<=T n∧¬(Y.ph C).AU (q n) (T n) K ε:=hh.m fun _ hn=>Classical.epsilon_spec hn
 have⟨_,hn,ha⟩:=(hh'.and (Y.eu C
  (hr.gR (hh'.m fun _ hn=>hn.1)) K he)).exists
 exact hn.2 ha
lemma NV{m h m' h'}(ha:0<a)(hL:0<L)
  (hm:|m|<=L)(hs:a<=|m-m'|)(hh:|h|<=C)(hh':|h'|<=C):l1 (TV.Ht m h m' h')<=(1+L)*((C+C)/a)+C:=by
 let x:=(h'-h)/(m-m')
 have hx:|x|<=(C+C)/a:=by
  rw[show x=_ from rfl,av]
  exact(dd (by grind)
   (An _)).t (div_le_div_of_nonneg_left
    (by grind) ha hs)
 change|x|+|m*x+h|<=_;rw[AM,om,add_assoc];refine Aa hx ((aA ..).t (Aa ?_ hh));rw[Am];bound
section
variable{m n R:ℕ}{p q:Index}
def NY(P:B.Ph D)(K:ℕ)(q:Index)(R:ℕ):=∀l j:Lv B D,B.role l.1≠B.role j.1->
  (∃p:B.Nd,p.1∈box q (2*R)∧B.inc l.1 p)->
  (∃p:B.Nd,p.1∈box q (2*R)∧B.inc j.1 p)->
  P.assign l.1 j.1∈box q (K*R)
lemma nea(hp:AlS P)(J):∃K:ℕ,∀ᶠ x in Ty J,∀R≥x.1,NY P K x.2.2 R:=by
 let c:=(1+L)*rh P.A 2
 let d:=(1+L)*((c+c)/a)+c;refine⟨ap P.A (d+1),?_⟩
 filter_upwards[hp J 2 1 oP,hp J ⌈d⌉₊ 1 oP,(tY J).ev (eg 0)] with x hx hy ht;intro R hr l j hlj hl hj
 let w:Vw:=⟨x.2.2,R,0⟩;have hR:=ht.te hr
 have hoff (l:Lv B D)(hl:∃p:B.Nd,p.1∈box x.2.2 (2*R)∧B.inc l.1 p):|w.height P l|<=c:=by
  let⟨p,hp',i,hi⟩:=hl
  unfold Vw.height;rw[←hi]
  exact(show|w.off P (B.ra p i)|<=(1+L)*rh P.A 2 from by
   have ht:=nN (w.site P p) (w.pos P p)
   have hu:‖w.pos P p‖<=‖P.A.toContinuousLinearMap‖*(↑(2:ℕ):ℝ):=rK hR hp'
   have hk:‖w.site P p‖<=rh P.A 2:=by
    have hh:‖w.site P p-w.pos P p‖<=1:=(nR _).t ((hx R hr).site p (.inl hp'));unfold rh;grind
   have he:=w.tN P (B.iA p i);rw[←sub_eq_iff_eq_add'.2 he,AM,om];apply(AS _ _).t;rw[Am]
   exact Aa ((snd_le _).t hk)
    (MM (B.sB _) ((fst_le _).t hk) (An _) (S.pH 0).LP.le))
 have hb:l1 (PP w P l j)<=d:=NV (S.pH 0).pos (S.pH 0).LP (B.sB _)
   (vP hlj) (hoff _ hl) (hoff _ hj)
 rw[pPE _ _ hlj] at hb;have he:=(nR _).t ((hy R hr).pair _ _ hlj (.inr (hb.t (lC _))))
 have hn:=sub_le_iff_le_add.1 ((nN
  (P.sR x.2.2 R (P.assign l.1 j.1)) (P.scH x.2.2 R l.1 j.1)).t
  ((norm_sub_rev ..).le.trans he))
 apply Sk hR;rw[Ad];exact hn.t (Aa LR ((nR _).t hb))
def IN(P:B.Ph D)(J N A m n:ℕ):=2*m<=n∧∀q∈box 0 m,∀R≤2*m,box q (2*R)⊆box 0 (N*n)∧box q (A*R)⊆box 0 (J*n)∧∀z∈box q (A*R),front P n z=1
lemma interior(P:B.Ph D)(A)(hj:1<=J)(hn:1<=N):∃u:ℕ,1<=u∧∀n:ℕ,0<n->IN P J N A (n/u) n:=by
 let h:=2*A+5
 obtain⟨u,hu⟩:=eG (‖P.A.toContinuousLinearMap‖*(h:ℝ));refine⟨u+h,by omega,fun n hpos=>?_⟩;let m:=n/(u+h)
 have he:(u+h)*m<=n:=Nat.mul_div_le n _;have hh:h*m<=n:=(by grind);have hh':5*m<=n:=(by grind)
 change IN P J N A m n;refine⟨by omega,fun q hq R hr=>?_⟩
 have hR:A*R+m<=h*m:=by unfold h;have:=ml A hr;nlinarith
 refine⟨fun z hz=>bm ?_ (ma hz hq),fun z hz=>bm (hR.t (hh.t (np n hj))) (ma hz hq),?_⟩
 ·nlinarith
 intro z hz;apply cO
 rw[Ph.sR,nr,Real.norm_of_nonneg (by positivity:0<=(n:ℝ)⁻¹),inv_mul_le_iff₀ (by positivity:0<(n:ℝ))]
 apply(P.A.toContinuousLinearMap.le_opNorm _).t;apply(mulL (il.2 (bm hR (ma hz hq))) (Nm _)).t;rw[cM,←mA]
 apply(mulR hu.le (CN m)).t
 have h':(u:ℝ)*m<=n:=by exact_mod_cast(by grind)
 grind
end
def od(v:B.DO d)(f:RW d)(c:B.Ca->Bool)(p:Ordered B D):=f (v p.2.1)=1∧c p.2.1=true∧f (v p.1.1)=1∧c p.1.1=false
def cT(v:B.DO d)(f:RW d)(c:B.Ca->Bool)(p:Ordered B D):=if od v f c p then 1/(2*L) else(0:R)
lemma oT{I:FS (Lv B D)}{p}(hij:i≠j)
  (hp:p∈pairSet I i j):0<=cT v f c p∧cT v f c p<=pB p:=by
 have hL:=(S.pH 0).LP;unfold cT;split
 ·refine⟨by positivity,one_div_le_one_div_of_le
   (((S.pH 0).pos).te (vP (pD hij hp))) ?_⟩
  rw[two_mul];exact(AS _ _).t (Aa (B.sB _) (B.sB _))
 ·exact⟨LR,pN p⟩
def Hd(G:SH D.tS)(K:ℕ)(u:Vw)
  (v:B.DO d)(f:RW d)(c:B.Ca->Bool)(z:Bool):=(u.pop G B K).filter (fun l=>f (v l.1)=1∧c l.1=z)
lemma HA(z):#(Hd G K u v f c z)<=#(u.aV G B K):=(card_filter_le _ _).t (OP ..)
lemma sha(z):#(Hd G K u v f c (!z))<=((tagged v f (u.aV G B K)).filter
   fun l=>c l≠z).card:=by
 refine cI Subtype.val ?_ (by simp);intro l hl;let⟨hp,hf,hc⟩:=mf.1 hl
 exact mf.2 ⟨mf.2 ⟨ME.1 hp,hf⟩,by simp[hc]⟩
lemma cS{p}(hp:p∈pairSet (u.pop G B K) i j)
  (ho:od v f c p):p∈Hd G K u v f c false×ˢ Hd G K u v f c true:=by
 let⟨hj,hi⟩:=PS.1 hp;exact mem_product.2 ⟨mf.2 ⟨(MG.1 hj).1,ho.2.2⟩,mf.2 ⟨(MG.1 hi).1,ho.1,ho.2.1⟩⟩
lemma krL(x):kernel x<=1:=max_le zl (by linarith[sN x.1,sN x.2])
lemma cstS{x}{z}
  (ht:0<x.1)(hC:0<C)(he:0<ε)
  (hc:(#((mV η x).aV G B K):R)<=C*x.1)
  (hz:(#((tagged v f ((mV η x).aV G B K)).filter fun l=>c l≠z):R)<=(ε*(2*L)/C)*x.1)(i j):Lu P (PL P) (oa η G B K i j) (fun _=>cT v f c) x<=ε:=by
 let I:=oa η G B K i j x;let A:=Hd G K (mV η x) v f c;have hx:(0:R)<x.1:=by exact_mod_cast ht
 have hL:=(S.pH 0).LP;have hc' (b):(#(A b):R)<=C*x.1:=(Cl.2 (HA b)).t hc
 have hz':(#(A (!z)):R)<=(ε*(2*L)/C)*x.1:=(Cl.2 (sha z)).t hz
 have hprod:(#(A false):R)*(#(A true):R)<=(ε*(2*L)/C*x.1)*(C*x.1):=by
  cases z
  ·rw[Mc]
   exact MM hz' (hc' false) (by positivity) (by positivity)
  ·exact MM hz' (hc' true) (by positivity) (by positivity)
 have hsub:I.filter (od v f c)⊆A false×ˢ A true:=fun p hp=>cS (mf.1 hp).1 (mf.1 hp).2
 have hcard:(#(I.filter (od v f c)):R)<=(ε*(2*L)/C*x.1)*(C*x.1):=by
  apply(Cl.2 (CL hsub)).t;rw[Cr,cM]
  exact hprod
 unfold Lu;rw[Di (by positivity)]
 calc
  _<=∑p∈I,if od v f c p then 1/(2*L) else(0:R):=by
   apply su;intro p _
   exact mO (show 0<=cT v f c p by unfold cT;split<;>positivity)
    (krL _)
  _=(#(I.filter (od v f c)):R)*(1/(2*L)):=by rw[←sf,sK,nE]
  _<=_:=(mulR hcard (by positivity:0<=1/(2*L))).t
   (by field_simp;exact LR)
def loC(η:ℕ->ℕ)(G:SH D.tS)(P:B.Ph D)
  (v:B.DO d)(f:RW d)(H:Space d)(K:ℕ)
  (M:R)(b:ℕ->ℕ)(ε:R)(x:Τ):=∀c∈oO M P v H (b x.1),∀i j:F4,Lu P (PL P) (oa η G B K i j) (fun _=>cT v f c) x<=ε
def db(ν:ℕ->ℕ)(G:SH D.tS)(P:B.Ph D)
  (v:B.DO d)(f:RW d)(N:ℕ)(i j:F4)
  (c:B.Ca->Bool):=covered P (PL P) (rG ν G B N i j) (fun _=>cT v f c)
def Frg(ν:ℕ->ℕ)(G:SH D.tS)(P:B.Ph D)
  (v:B.DO d)(f:RW d)(H:Space d)(N:ℕ)
  (M:R)(b:ℕ->ℕ)(J K:ℕ)(ε:R)(x:Τ):=∀i j:F4,i≠j->∀c∈oO M P v H (b x.1),Lh J K (db ν G P v f N i j c) ε x
lemma frg(h:MB G v f H)(hS:Sg S k r)
  (s:Sv P G U (bV ν))(u:Sv P G (Ty J) (mV η))
  (hM:1<=M)(hj:ap P.A 4<=J)(hn:J+1<=N)(hk:ap P.A 1<=K):∃b:ℕ->ℕ,∀A:ℕ,∀ε:R,0<ε->∀ᶠ x in Ty J,Frg ν G P v f H N M b J A ε x:=by
 obtain⟨b,hb⟩:∃b:ℕ->ℕ,∀ε:R,0<ε->∀ᶠ x in Ty J,loC η G P v f H K M b ε x:=by
  let⟨b,hb⟩:=h.mnr hS u hM K
  let⟨Z⟩:=P.good.Ru;let⟨C,hC,hc⟩:=u.count Z K;refine⟨b,fun ε he=>?_⟩;have hL:=(S.pH 0).LP
  filter_upwards[u.pos,hc,hb (ε*(2*L)/C) (by positivity)] with x ht hu hx;intro c hc';let⟨z,hz⟩:=hx c hc'
  exact cstS ht hC he hu hz
 let⟨Z⟩:=P.good.Ru;refine⟨b,fun A ε he=>?_⟩;let⟨e,he',hc⟩:=eb (Hp he) (Cp A);unfold Frg
 refine Ea.2 fun i=>Ea.2 fun j=>?_;by_cases hij:i=j
 ·aesop
 have hm:=paM s u Z (P.md h.data.md) (by omega) hk
  (s.includes K hn η) hij
 let ok:=loC η G P v f H K M b e
 let w:=oh P (PL P) (rG ν G B N i j) (oa η G B K i j)
  ok pB
 have hw:∀x,0<=w x:=fun _=>ove fun _ _=>pN _
 filter_upwards[LH hw (fun _=>ovS hm hj (hb e he')) J A
  (Hp he)] with x hx
 intro _ c hcol r hr hs
 have hh (q:Index):db ν G P v f N i j c (x.1,x.2.1,q)<=w (x.1,x.2.1,q)+e:=coU (fun _ hp=>oT hij hp) he'.le (fun hu _=>hu c hcol i j)
 apply(su (fun q _=>hh q)).t;rw[Sa,sK,nE];have hc':=mulR (bX A hr x.2.2) he'.le
 linarith only[hx r hr hs,hc',mulR hc (sN (r:R))]
variable{m n R:ℕ}
section
variable{p q:Index}
lemma Mw{Z}(n)
  (hz:box p (ap P.A 1*m)⊆Z):Mt P m<=(∑z∈Z,mI P (m,n,z) p)/(m:ℝ)^2:=by
 let V:=box 0 (ap P.A 1*m)
 have he:∑i∈V,kernel (P.sR 0 m i)=∑z∈V.image (fun i=>p-i),mI P (m,n,z) p:=by
  rw[sum_image]
  ·simp[mI,Ph.sR,bZ,sub_sub_cancel]
  simp
 unfold Mt;rw[he];refine dd ?_ (sN _);apply Sl _ (fun _ _ _=>kN _);intro z h;obtain⟨i,hi,rfl⟩:=mG.1 h
 apply hz;rw[mX,←il,sub_sub_cancel];rw[←il,bZ] at hi;exact hi
def gI(P:B.Ph D):=κ P/2*(1/(2*L))
lemma gai(P:B.Ph D):0<gI P:=by have:=κPos P;have:=(S.pH 0).LP;unfold gI;positivity
lemma dbt{Z}{I}
  (hij:i≠j)(hm:κ P/2<=Mt P m)
  (hi:I⊆rG ν G B N i j n)(ho:∀p∈I,od v f c p)
  (hf:∀p∈I,front P n (PL P p)=1)
  (hz:∀p∈I,box (PL P p) (ap P.A 1*m)⊆Z):(#I:ℝ)*gI P<=∑z∈Z,db ν G P v f N i j c (m,n,z):=by
 unfold db covered Lu;dsimp only;rw[←sum_div,sum_comm,sum_div,←nE,←sK];apply Ln _ (Sl hi ?_)
 ·apply su
  intro p hp;rw[←SM,←dm,hf p hp,om,cT,ip (ho p hp)]
  exact mulR (hm.t (Mw n (hz p hp)))
   (by have:=(S.pH 0).LP;positivity)
 intro p hp _
 exact dn (sum_nonneg fun _ _=>mN (kN _)
  (mN (cN _) (oT hij hp).1)) (sN _)
end
variable{p q z:Index}{X Y':FS Index}{a₁:Bool}
def wd(L:ℝ):ℝ:=((2*stepBound L 2 2+1:ℕ):ℝ)
lemma wP(L):0<wd L:=by unfold wd;positivity
lemma OH(Z:B.RT)(hr:0<R)
  (hx:∀z∈X,z∈box q (2*R)∧MT D v f z)(i)
  {I:FS B.Ca}(hi:∀z∈X,To B i z∈I):(#X:ℝ)<=wd L*R*#I:=by
 let w:Vw:=⟨q,R,0⟩;unfold wd
 exact_mod_cast(by
  refine Rm hi _ fun l _=>?_;apply Ln _ (thC (w:=w) Z l hr 2);apply cI B.lookup
  ·intro z hz
   let⟨hz,he⟩:=mf.1 hz;let⟨hq,hz'⟩:=hx z hz;exact mh.2 ⟨Mn.2 (by rw[(mT hz').1];exact hq),i,he⟩
  intro x h y k he;have hu:=cA Subtype.val he
  rw[(mT (hx x (mf.1 h).1).2).1,(mT (hx y (mf.1 k).1).2).1] at hu;exact hu)
def seen(D:S.Data)(B:RD S)(i:F4)(X:FS Index):=(X.image (To B i)).subtype (B.lV D)
lemma snC(P:B.Ph D)(hr:0<R)
  (hx:∀z∈X,z∈box q (2*R)∧MT D v f z)(i)
  (hX:ε*(R:ℝ)^2<=#X):ε/wd L*R<=(#(seen D B i X):ℝ):=by
 let⟨Z⟩:=P.good.Ru
 rw[seen,card_subtype,filter_true_of_mem (by
  intro l hl;obtain⟨z,hz,rfl⟩:=mG.1 hl
  exact P.good.CV (mT (hx _ hz).2).2 _)]
 apply LM _ (MP (wP L) (by positivity:0<(R:ℝ)))
 rw[show wd L*(R:ℝ)*(ε/wd L*R)=ε*(R:ℝ)^2 from by have:=wP L;field_simp]
 exact hX.t (OH Z hr hx i (I:=X.image (To B i))
  (by grind))
def vs(B:RD S)(c:B.Ca->Bool)(X:FS Index)(i:F4)(a:Bool):=X.filter fun z=>c (To B i z)=a
lemma vT(B:RD S)(c)(X:FS Index)(i:F4)
  (z:Bool):(#(vs B c X i z):ℝ)+(#(vs B c X i (!z)):ℝ)=#X:=by
 rw[←CA,vs,vs]
 have hh:(fun p=>c (To B i p)=!z)=(fun p=>¬c (To B i p)=z):=by funext p;cases z<;>simp
 have he:(X.filter fun p=>c (To B i p)=!z)=(X.filter fun p=>¬c (To B i p)=z):=filter_congr (fun p _=>Iff.of_eq (CF hh p))
 rw[he];exact cA Nat.cast (card_filter_add_card_filter_not _)
def No(B:RD S)(c:B.Ca->Bool)(X:FS Index)(t:ℝ):=∀i j:F4,i≠j->t<=#(vs B c X i true)->t<=#(vs B c X j false)->False
def Dm(B:RD S)(c:B.Ca->Bool)(X:FS Index)(z:Bool)(t:ℝ):=∀i:F4,(#(vs B c X i (!z)):ℝ)<=t
section
variable{T₀:ℕ}
def uP(D:S.Data)(B:RD S)(c:B.Ca->Bool)
  (X:FS Index)(i:F4)(z:Bool):=seen D B i (vs B c X i z)
lemma suE(P:B.Ph D)
  (hx:X=Po (green ν G v f n) q R)(hr:0<R)
  (hv:ε*(R:ℝ)^2<=#(vs B c X i a₁)):ε/wd L*R<=(#(uP D B c X i a₁):ℝ):=by
 subst X;refine snC (D:=D) (v:=v) (f:=f) (q:=q) P hr ?_ i hv;intro z hz;let⟨hl,hh,_⟩:=Me.1 (mf.1 hz).1;grind
lemma suI(P:B.Ph D)(hb:Block D v f H)
  (hx:X=Po (green ν G v f n) q R)(hz:box q (2*R)⊆box 0 (N*n))
  {l:Lv B D}(hl:l∈uP D B c X i a₁):l∈group ((bV ν n).pop G B N) i∧(f (v l.1)=1∧c l.1=a₁)∧∃p:B.Nd,p.1∈box q (2*R)∧B.inc l.1 p:=by
 subst X;let⟨p,hp,he⟩:=(mem_subtype.trans mG).1 hl;let⟨hp,hc⟩:=mf.1 hp;let⟨h1,h2,h3⟩:=Me.1 hp
 refine⟨MG.2 ⟨ME.2 ?_,?_⟩,?_,?_⟩
 ·rw[←he]
  exact Ta (w:=bV ν n) P h2 h3 (hz h1) i
 ·rw[←he,To,B.rA]
 ·rw[←he]
  exact⟨toT hb h2 i,hc⟩
 ·exact⟨B.lookup p,by rw[(mT h2).1];exact h1,i,he⟩
def tL(P:B.Ph D)(ε:ℝ):=(ε/wd L)^2*gI P/2
lemma tol(P:B.Ph D)(he:0<ε):0<tL P ε:=by have:=gai P;have:=wP L;unfold tL;positivity
lemma nSp(hb:Block D v f H)
  (hx:X=Po (green ν G v f n) q R)
  (hi:IN P J N (ap P.A 1+K) m n)(hq:q∈box 0 m)
  (hnear:NY P K q R)(hT:κ P/2<=Mt P T₀)
  (hr:0<R)(h1:T₀<=R)(h2:R<=2*m)(he:0<ε)
  (hcost:∀i j:F4,i≠j->Lh J (ap P.A 1+K) (db ν G P v f N i j c) (tL P ε) (T₀,n,q)):No B c X (ε*(R:ℝ)^2):=by
 intro i j hij hu hv;let I:=uP D B c X j false×ˢ uP D B c X i true;let Z:=box q ((ap P.A 1+K)*R)
 obtain⟨hbig,hs,hfr⟩:=hi.2 q hq R h2
 have hinfo (p:Ordered B D)(hp:p∈I):p∈rG ν G B N i j n∧od v f c p∧PL P p∈box q (K*R):=by
  obtain⟨h3,h4⟩:=mem_product.1 hp;obtain⟨hl,hl',hl''⟩:=suI P hb hx hbig h4
  obtain⟨hk,hk',hk''⟩:=suI P hb hx hbig h3;have hh:=PS.2 ⟨hk,hl⟩
  exact⟨hh,⟨hl'.1,hl'.2,hk'⟩,hnear _ _ (pD hij hh) hl'' hk''⟩
 have hl:=dbt (Z:=Z) hij hT (I:=I) (ν:=ν) (G:=G) (N:=N) (n:=n)
  (fun p hp=>(hinfo p hp).1) (fun p hp=>(hinfo p hp).2.1)
  (fun p hp=>hfr _ (bm (NM _ (Nat.le_add_left _ _))
   (hinfo p hp).2.2))
  (fun p hp z hz=>by
   unfold Z;rw[AM]
   exact bm (aa (ml _ h1) LR)
    (ma hz (hinfo p hp).2.2))
 have hh:=hl.t (hcost i j hij R hr hs);have hw:=wP L;have hg:=gai P
 have hcard:(ε/wd L*R)^2<=(#I:ℝ):=by
  unfold I;rw[sq,Cr,cM]
  exact MM (suE P hx hr hv) (suE P hx hr hu)
   (by positivity) (by positivity)
 have hh':=(mulR hcard hg.le).t hh;have hpos:0<(ε/wd L*R)^2*gI P:=by positivity
 change _<=(ε/wd L)^2*gI P/2*(R:ℝ)^2 at hh';linarith only[hh',hpos]
end
lemma No.other(h:No B c X t)(hij:i≠j)
  (hi:t<=#(vs B c X i a₁)):(#(vs B c X j (!a₁)):ℝ)<=t:=by
 apply le_of_not_ge;cases a₁
 ·tauto
 exact h i j hij hi
lemma No.Da(h:No B c X t)(hx:2*t<=#X):∃z,Dm B c X z t:=by
 obtain⟨z,hz⟩:∃z,t<=#(vs B c X 0 z):=by
  by_cases hz:t<=#(vs B c X 0 false)
  ·grind
  have he:=vT B c X 0 false;grind
 refine⟨z,fun i=>?_⟩;by_cases hi:(0:F4)=i
 ·subst i
  have hh:=h.other (by decide:(0:F4)≠1) hz
  exact h.other (by decide:(1:F4)≠0)
   (by linarith only[hx,hh,vT B c X 1 z])
 exact h.other hi hz
lemma Dm.agree{a2}(h1:Dm B c X a₁ t)
  (h2:Dm B c Y' a2 b)(h:X⊆Y')(hx:t+b<#X):a₁=a2:=by
 by_contra hn;have he:(!a2)=a₁:=by cases a₁<;>cases a2<;>simp_all
 have hh:(#(vs B c X 0 a₁):ℝ)<=b:=by rw[←he];exact(Cl.2 (CL (ff _ h))).t (h2 0)
 linarith only[h1 0,hx,hh,vT B c X 0 a₁]
section
variable{g:Index->Prop}{T₀:ℕ}
def SY(B:RD S)(c:B.Ca->Bool)(g:Index->Prop)(q:Index)
  (T₀ m:ℕ)(b:ℝ):=∀R:ℕ,T₀<=R->R<=2*m->b*(R:ℝ)^2<=#(Po g q R)∧No B c (Po g q R) (b/16*(R:ℝ)^2)
lemma SY.some(h:SY B c g q T₀ m b)(hb:0<b)
  (hl:T₀<=R)(hr:R<=2*m):∃z,Dm B c (Po g q R) z (b/16*(R:ℝ)^2):=by
 let⟨hx,hh⟩:=h R hl hr;apply hh.Da;have hnn:=mN hb.le (sN (R:ℝ));linarith only[hx,hnn]
lemma SY.extend(h:SY B c g q T₀ m b)(hb:0<b)(ht:0<T₀)
  (hd:Dm B c (Po g q T₀) a₁ (b/16*(T₀:ℝ)^2))
  (hl:T₀<=R)(hr:R<=2*m):Dm B c (Po g q R) a₁ (b/16*(R:ℝ)^2):=by
 induction R,hl using Nat.le_induction with
 |base=>exact hd
 |succ k hk ih=>
  let⟨z,hz⟩:=h.some hb (by omega:T₀<=k+1) hr
  have he:=(ih (by omega)).agree hz ((fun _ hz=>Me.2 ⟨bm (by simp) (Me.1 hz).1,(Me.1 hz).2⟩))
   (ovL hb (by omega) (by omega) (h k hk (by omega)).1)
  grind
lemma SY.aE{p q}
  (h:SY B c g q T₀ m b)
  (hq:q∈box 0 m)(hp:p∈box 0 m)(hb:0<b)
  (ht:0<T₀)(hm:T₀<=m)
  (hd:Dm B c (Po g p (2*m)) a₁ (b/16*(↑(2*m:ℕ):ℝ)^2)):Dm B c (Po g q T₀) a₁ (b/16*(T₀:ℝ)^2):=by
 let⟨z,hz⟩:=h.some hb (le_refl _) (by omega)
 exact((h.extend hb ht hz hm (by omega)).agree hd (by
  intro x hx;let⟨hx,hx'⟩:=Me.1 hx;refine Me.2 ⟨?_,hx'⟩
  exact bm (by omega) (ma hx (ma hq (mX.1 hp))))
  (ovL hb (by omega) LR (h m hm (by omega)).1)) ▸ hz
end
variable{T₀ U₀:ℕ}{j₀:ℕ->ℕ}
def Center(ν:ℕ->ℕ)(G:SH D.tS)(P:B.Ph D)
  (v:B.DO d)(f:RW d)(H:Space d)(U₀:ℕ)(M b:ℝ)
  (j₀:ℕ->ℕ)(x:Τ):=0<x.1∧x.1<=x.2.1/U₀∧b*(x.1:ℝ)^2<=#(Po (green ν G v f x.2.1) x.2.2 x.1)∧(x.2.2∈box 0 (x.2.1/U₀)->∀c∈oO M P v H (j₀ x.1),SY B c (green ν G v f x.2.1) x.2.2 x.1 (x.2.1/U₀) b)
lemma ctT(h:MB G v f H)(hS:Sg S k r)
  (hp:AlS P)(s:Sv P G U (bV ν))
  (u:Sv P G (Ty J) (mV η))
  (hM:1<=M)(hj:ap P.A 4<=J)(hj':1<=J):∃b:ℝ,0<b∧∃U₀:ℕ,1<=U₀∧∃j₀:ℕ->ℕ,∀ᶠ x in Ty J,Center ν G P v f H U₀ M b j₀ x:=by
 let⟨b,hb,hx⟩:=pln h s J;let⟨K,hK⟩:=nea hp J;let A:=ap P.A 1+K
 let⟨U₀,h0,hU⟩:=interior P A hj' (show 1<=J+1 by omega)
 let⟨j₀,hj0⟩:=frg h hS s u hM hj (le_refl _) (le_refl _);have he:0<b/16:=by positivity
 have hh:∀ᶠ t in nested,t.1<=t.2/U₀:=eventually_curry_iff.2 (.fa fun t=>(EG t).fm ((Nat.tendsto_div_const_atTop
    (by omega)).mono_left UL))
 refine⟨b,hb,U₀,h0,j₀,?_⟩
 filter_upwards[hx,hK,hj0 A _ (tol P he),ny J hh,(tG J).ev ((eg 0).fm UL),(tY J).ev (eg 0),(tY J).ev ((maL P).ev
   (lt_mem_nhds (Hl (κPos P))))] with x hx' hK' hc hm hn ht hmass
 have hi:=hU _ hn;refine⟨ht,hm,hx' _ LR (hm.t (Nat.div_le_self _ _)),?_⟩;intro hq c hcol R hR hR'
 refine⟨hx' R hR (hR'.t hi.1),?_⟩
 exact nSp h.block rfl hi hq (hK' R hR) hmass.le (ht.te hR) hR hR' he
  (fun i j hij=>hc _ _ hij c hcol)
end Sw
end
namespace Atlas
open Module NumberField
variable{E:Type*}[NA E][NormedSpace ℝ E]{K:IntermediateField ℚ ℝ}{a b d t ε:ℝ}{α:Type*}{x:α->E}{U V:FS ℝ}{X Y:FS α}
abbrev Ch(E:Type*)[NA E][NormedSpace R E]:=E≃ₗ[R] Tb E
abbrev Idx(E:Type*)[NA E][NormedSpace R E]:=Fin (finrank R E)
def RI(K:IntermediateField ℚ R)(C:Ch E)(x:E):=∀i,C x i∈K
def Ray(K:IntermediateField ℚ R)(C:Ch E)(x:E):=∃t:R,t≠0∧RI K C (t•x)
lemma tab(j):∃K:IntermediateField ℚ R,NumberField K∧∀u∈ag j,u∈K:=by
 let L:Set R:=↑(ag j)
 let K:=IntermediateField.adjoin ℚ L;let:Finite L:=inferInstanceAs (Finite ↥(ag j))
 let:FD ℚ K:=IntermediateField.finiteDimensional_adjoin
  fun u hu=>((show IA ℚ u from by obtain⟨k,_,rfl⟩:=mG.1 hu;grind)).isIntegral
 exact⟨K,NumberField.mk,fun _ hu=>IntermediateField.subset_adjoin ℚ L hu⟩
def tK(K:IntermediateField ℚ R):=(projection K).choose
@[simp] lemma tKC(x:K):tK K x=x:=(projection K).choose_spec x
lemma cK{u}(hu:u∈K):(tK K u:R)=u:=cA Subtype.val (tKC (⟨u,hu⟩:K))
lemma KM{u}(hu:u∈K)(v):tK K (u*v)=tK K u*tK K v:=by
 have hh:=Mp (tK K) (⟨u,hu⟩:K) v
 change tK K (u*v)=(⟨u,hu⟩:K)*tK K v at hh;exact hh.t (cA (·*tK K v) (tKC (⟨u,hu⟩:K)).s)
variable{C D A:Ch E}{u w:E}{s:α->ℝ}
lemma pJ{ι}{z:ι->E}{I:FS ι}
  (h:∀i∈I,RI K C (z i))(hu:RI K C u)
  {r:ι->R}(he:u=∑i∈I,r i•z i):u=∑i∈I,(tK K (r i):R)•z i:=by
 apply C.injective;funext j;have hh:=cA (fun x=>tK K (C x j)) he;simp at hh⊢;rw[←cK (hu j),hh]
 rw[show(↑(∑i∈I,tK K (r i*C (z i) j)):R)=∑i∈I,(tK K (r i*C (z i) j):R) from map_sum K.val _ _];apply Sc rfl
 intro i hi;rw[Mc (r i),KM (h i hi j)];change(tK K (C (z i) j):R)*(tK K (r i):R)=_;rw[cK (h i hi j),Mc]
section
variable{ι:Type*}[fT ι]{B:Basis (Idx E) ℝ E}
def solve(W:ι->Tb E)(y:Tb E):ι->R:=Classical.epsilon (fun v=>y=∑i,v i•W i)
def Ar(ι:Type*)[fT ι](E:Type*)[NA E]
  [NormedSpace R E](U:FS R):FS R:=let Z:FS (Tb E):=Fintype.piFinset (fun _=>U)
 let W:FS (ι->Tb E):=Fintype.piFinset (fun _=>Z)
 W.biUnion fun A=>Z.biUnion fun y=>univ.image (solve (E:=E) A y)
lemma entries{r}{y:ι->E}(h:∀i j,C (y i) j∈U)
  (hu:∀j,C u j∈U)(he:u=∑i,r i•y i)
  (hi:∀a:ι->R,u=∑i,a i•y i->a=r)(i:ι):r i∈Ar ι E U:=by
 let W:=fun i=>C (y i)
 have he' (a:ι->R):C u=∑i,a i•W i↔u=∑i,a i•y i:=by
  rw[←C.injective.eq_iff (a:=u) (b:=∑i,a i•y i)]
  simp[map_sum,Mp,W]
 exact mem_biUnion.2 ⟨W,(by grind),mem_biUnion.2 ⟨C u,(by grind),mG.2 ⟨i,mem_univ _,CF (hi _ ((he' _).1 (Classical.epsilon_spec (p:=fun v:ι->R=>C u=∑i,v i•W i)
    ⟨r,(he' r).2 he⟩))) i⟩⟩⟩
def cache(E:Type*)[NA E][NormedSpace R E](U:FS R):=let V:=insert (0:R) (insert 1 U)
 V∪Ar (Idx E) E V∪Ar Bool E V
lemma ea(h:a∈U)(E)[NA E][NormedSpace R E]:a∈cache E U:=mU _ (by grind)
lemma bC(h:∀i j,C (B i) j∈U)(hu:∀j,C u j∈insert 0 (insert 1 U))
  (i):B.equivFun u i∈cache E U:=by
 refine mU _ (ur _ ?_)
 refine entries (C:=C) (y:=B) (fun j k=>mem_insert_of_mem (mem_insert_of_mem (h j k)))
  hu (B.sum_equivFun u).s ?_ i
 intro a ha;have he:u=B.equivFun.symm a:=by rw[Basis.equivFun_symm_apply];exact ha
 exact(B.equivFun.eq_symm_apply.1 he).s
end
section
variable{v:AbsoluteValue K ℝ}{M N:ℝ}{B:Basis (Idx E) ℝ E}
def sA(v:AbsoluteValue K R)(x:R):R:=v (tK K x)
structure Ce(E:Type*)[NA E][NormedSpace R E]
  (U:FS R)(v:AbsoluteValue K R)(M:R):Prop where
 one:1<=M
 above:∀a∈cache E U,a∈K->sA v a<=M
 below:∀a∈cache E U,a∈K->a≠0->1<=M*sA v a
 total:∀(f:Idx E->K)(b:R),0<=b->(∀i,v (f i)<=b)->
  v (∑i,f i)<=M*b
lemma Ng(v:AbsoluteValue K R)(U)
  (E:Type*)[NA E][NormedSpace R E]:∀ᶠ M:R in aT,Ce E U v M:=by
 filter_upwards[(Planar.placeBounds E K (cache E U)).1 v] with M h
 exact ⟨h.1,h.2.1,h.2.2.1,h.2.2.2⟩
variable[NumberField K]
lemma gdP(K:IntermediateField ℚ R)[NumberField K](U:FS R)
  (E:Type*)[NA E][NormedSpace R E]:∃S:FS (FinitePlace K),∀v:FinitePlace K,v∉S->Ce E U v.1 1:=by
 let⟨S,hS⟩:=(Planar.placeBounds E K (cache E U)).2
 refine⟨S,fun v hv=>?_⟩;let h:=hS v hv;exact ⟨h.1,h.2.1,h.2.2.1,h.2.2.2⟩
end
def bg(E:Type*)[NA E][NormedSpace R E]:R:=(finrank R E:R)+1
lemma oN(E)[NA E][NormedSpace R E]:1<=bg E:=by unfold bg;simp
lemma bO[FD R E](h:Sp X x)(hs:∀i∈X,s i≠0):∃B:Basis (Idx E) R E,∀j,∃l∈X,B j=s l•x l:=by
 let⟨B,hB⟩:=bI (spa (h.inj (g:=(Subtype.val:X->α)) (by simp))
  (s:=fun l=>s l.1) (by grind))
 exact⟨B,fun j=>by let⟨l,hl⟩:=hB j;exact(by grind)⟩
def LI(U:FS R)(C:Ch E)(x:α->E)(X:FS α)(s:α->R):=(∀i∈X,s i≠0)∧∀l∈X,∀i,C (s l•x l) i∈U
lemma Ik(h:HT U x X):∃(C:Ch E)(s:α->R),LI U C x X s:=by
 let⟨C,h⟩:=h;unfold Uses at h;choose! s hs h1 using h
 tauto
section
variable{v:AbsoluteValue K ℝ}{M N:ℝ}{B:Basis (Idx E) ℝ E}
def Pk{ι:Type*}[fT ι](g:ι->R):=(insert (0:R) (univ.image g)).max' (insert_nonempty ..)
def mg(v:AbsoluteValue K R)(C:Ch E)(u:E):=Pk fun i=>sA v (C u i)
end
def qt(E:Type*)[NA E][NormedSpace R E]:R:=2*bg E
lemma qG(E)[NA E][NormedSpace R E]:2<=qt E:=by unfold qt;linarith only[oN E]
section
variable[FD ℝ E]
def Joined(U:FS R)(x:α->E)(t:R)(X Y:FS α):=∀c,Aw (qt E) U x c->∃z:Bool,bg E*t<(#(X.filter fun i=>c i=z):R)∧bg E*t<(#(Y.filter fun i=>c i=z):R)
end
variable{v:AbsoluteValue K ℝ}{M N:ℝ}{B:Basis (Idx E) ℝ E}
def divides(U:FS R):=(U×ˢ U).image (fun p=>p.1/p.2)
def refined(E:Type*)[NA E][NormedSpace R E](U:FS R):=divides (divides (cache E U))
end Atlas
end FL.FR
end
section
open EuclideanGeometry Erdos102
open scoped Classical Pointwise
namespace FL.Hm
open FL.Additive
def SC{ι:Type*}(E:FS ι)(a b c:ι->V)(p q:ι->R)
  (F:FS R):Prop:=∀e∈E,∀h∈E,∀f∈E,∀g∈E,a f=a g->b f=b e->b g=b h->
  (a e=a h->(p f/p e)/(p g/p h)∈F)∧(c e=c h->(p f/p e*q e)/(p g/p h*q h)∈F)
section
variable{ι:Type*}{E D:FS ι}{a b c:ι->V}{s t p q:ι->ℝ}{P:FS E2}{F:FS ℝ}{k n:N}{δ:ℝ}
lemma sho (k)(hδ:0<δ)(F):
  ∀ᶠ n:N in aT,∀{ι:Type*}(E:FS ι)(P:FS E2)
   (a b c:ι->V)(p q:ι->R),#(E.image a)<=n->#(E.image b)<=n->
   #(E.image c)<=n->Represents P (E.image a)->Represents P (E.image b)->
   maxCollinear P<=k->Set.InjOn (fun e=>(a e,b e)) ↑E->
   (∀e∈E,p e≠0)->(∀e∈E,q e≠0)->
   (∀e∈E,a e+p e•b e=q e•c e)->SC E a b c p q F->
   (#E:R)<δ*(n:R)^2:=by
 filter_upwards[(Planar.coefficientLists).2 k hδ F] with n hn
 intro ι E P a b c p q ha hb hc hA hB hk
 exact hn E P a b c p q ha hb hc ⟨hA.regular,hA.Ht,hA.inj⟩ ⟨hB.regular,hB.Ht,hB.inj⟩
  (fun L hl=>((le_maxCollinear_iff _ _).2 ⟨L,hl,le_rfl⟩).t hk)
end
section
variable{F:Type*}[Field F]{v:AbsoluteValue F ℝ}{a b c d C:ℝ}{p q:F}
structure Step(v:AbsoluteValue F R)(C:R)(p:F)(a b:R):Prop where
 start:0<a
 finish:0<b
 nonzero:p≠0
 above:v p*a<=C*b
 below:b<=C*(v p*a)
variable{ι:Type*}{E:FS ι}{A B D:ι->V}{P Q:ι->F}
def Balanced(E:FS ι)(A B D:ι->V)(P Q:ι->F)(v:AbsoluteValue F R)
  (C:R):=∃w:V->R,∀e∈E,Step v C (P e) (w (B e)) (w (A e))∧Step v C (P e/Q e) (w (B e)) (w (D e))
end
open NumberField Height
variable{F:Type*}[Field F][NumberField F]{C:ℝ}{S:FS (FinitePlace F)}{ι:Type*}{E:FS ι}{a b c:ι->V}{p q:ι->F}{δ:ℝ}
def Cn(E:FS ι)(a b c:ι->V)(p q:ι->F)
  (S:FS (FinitePlace F))(C:R):=(∀v:InfinitePlace F,Balanced E a b c p q v.1 C)∧∀v:FinitePlace F,Balanced E a b c p q v.1 (if v∈S then C else 1)
lemma ON(σ:F→+*R)(S)
  (hC:1<=C)(k:N)(hδ:0<δ):∀ᶠ n:N in aT,∀{ι:Type*}(E:FS ι)(P:FS E2)
   (a b c:ι->V)(p q:ι->F),#(E.image a)<=n->#(E.image b)<=n->#(E.image c)<=n->Represents P (E.image a)->Represents P (E.image b)->maxCollinear P<=k->Set.InjOn (fun e=>(a e,b e)) ↑E->(∀e∈E,a e+σ (p e)•b e=σ (q e)•c e)->Cn E a b c p q S C->(#E:R)<δ*(n:R)^2:=by
 let⟨T,cycles⟩:=Planar.cycleHeights σ Step (by
  intro v C p a b
  constructor
  ·exact fun h=>⟨h.start,h.finish,h.nonzero,h.above,h.below⟩
  ·rintro ⟨x,y,z,s,t⟩;exact ⟨x,y,z,s,t⟩) S hC
 filter_upwards[sho k hδ T] with n hn;intro ι E P a b c p q ha hb hc hA hB hk hi he h
 let⟨v⟩:=(inferInstance:Nonempty (InfinitePlace F));let⟨_,ht⟩:=h.1 v
 refine hn E P _ _ _ _ _ ha hb hc hA hB hk hi ?_ ?_ he (cycles E a b c p q h)
 ·intro e he'
  exact(map_ne_zero σ).2 (ht _ he').1.nonzero
 ·intro e he'
  exact(map_ne_zero σ).2 (fun h0=>(ht _ he').2.nonzero (by rw[h0,div_zero]))
end FL.Hm
end
open Topology EuclideanGeometry
open scoped Classical
namespace FL.FR
namespace Atlas
open Module NumberField
variable{E:Type*}[NA E][NormedSpace ℝ E]{K:IntermediateField ℚ ℝ}{a b d t ε:ℝ}{α:Type*}{x:α->E}{U V:FS ℝ}{X Y:FS α}{C D A:Ch E}{u w:E}{s:α->ℝ}{v:AbsoluteValue K ℝ}{M N:ℝ}{B:Basis (Idx E) ℝ E}{z:E}{r p q:ℝ}
open FL.Hm
structure CE(u w z:E)(a b:R):Prop where
 left:a≠0
 right:b≠0
 line:z=a•u+b•w
 unique:∀c d:R,z=c•u+d•w->c=a∧d=b
lemma CE.scale(h:CE u w z a b)(hp:p≠0)(hq:q≠0)(hr:r≠0):CE (p•u) (q•w) (r•z) (r*a/p) (r*b/q):=by
 refine⟨div_ne_zero (mz hr h.left) hp,div_ne_zero (mz hr h.right) hq,?_,?_⟩
 ·rw[h.line,smul_add,sS,sS,sS,sS,divC _ hp,divC _ hq]
 intro c d he;have hh:=cA (r⁻¹•·) he
 rw[iV hr,smul_add,sS,sS,sS,sS] at hh;let⟨h1,h2⟩:=h.unique _ _ hh;grind
lemma CE.TN(h:CE u w z a b)
  (hu:RI K C u)(hw:RI K C w)(hz:RI K C z):a∈K∧b∈K:=by
   have hp:=pJ (I:=univ) (z:=fun s:Bool=>if s then u else w)
    (r:=fun s:Bool=>if s then a else b)
    (by grind) hz (by simpa using h.line)
   simp at hp;let⟨ha,hb⟩:=h.unique _ _ hp;grind
lemma CE.mem(h:CE u w z a b)
  (hu:∀i,C u i∈U)(hw:∀i,C w i∈U)(hz:∀i,C z i∈U):a∈cache E U∧b∈cache E U:=by
   let r:=fun s:Bool=>if s then a else b;let y:=fun s:Bool=>if s then u else w
   have hh (i:Bool):r i∈cache E U:=by
    refine ur _ (entries (C:=C) (u:=z) (r:=r) (y:=y) ?_ ?_ ?_ ?_ i)
    ·grind
    ·grind
    ·simpa[r,y,Fintype.sum_bool] using h.line
    intro f hf;rw[Fintype.sum_bool] at hf
    let⟨ha,hb⟩:=h.unique _ _ hf;grind
   exact⟨hh true,hh false⟩
def ep(v:AbsoluteValue K R)(C:Ch E)(M:R)(u w z:E)(a b:R):=Step v M (tK K a) (mg v C u) (mg v C z)∧Step v M (tK K b) (mg v C w) (mg v C z)
def aF(v:AbsoluteValue K R)(C:Ch E)(M:R)(u w z:E):=∀p q r:R,p≠0->q≠0->r≠0->RI K C (p•u)->RI K C (q•w)->RI K C (r•z)->∀a b,CE (p•u) (q•w) (r•z) a b->ep v C M (p•u) (q•w) (r•z) a b
def lM(v:AbsoluteValue K R)(C:Ch E)(x:α->E)(X:FS α)(M:R):=∀i∈X,∀j∈X,∀k∈X,aF v C M (x i) (x j) (x k)
lemma Ce.calm(h:Ce E U v M)
  (hl:LI U D x X s)(hn:∀i∈X,x i≠0)
  (hr:∀i∈X,RI K C (s i•x i))
  (hm:∀i∈X,∀j∈X,mg v C (s i•x i)<=M^2*mg v C (s j•x j)):lM v C x X (M^3):=by
 exact Planar.projectiveControl E K α (cache E) CE Step (by
  intro v C p a b
  constructor
  ·exact fun h=>⟨h.start,h.finish,h.nonzero,h.above,h.below⟩
  ·rintro ⟨x,y,z,s,t⟩;exact ⟨x,y,z,s,t⟩)
  (fun h=>⟨h.left,h.right⟩) (fun h=>h.scale) (fun h=>h.TN) (fun h=>h.mem)
  ⟨h.one,h.above,h.below,h.total⟩ hl hn hr hm
section
variable[NumberField K]{S:FS (FinitePlace K)}
def extras(S:FS (FinitePlace K)):FS (AbsoluteValue K R):=(univ.image (fun v:InfinitePlace K=>v.1))∪(S.image (fun v=>v.1))
structure Py(S:FS (FinitePlace K))(C:Ch E)(u w z:E):Prop where
 left:Ray K C u
 right:Ray K C w
 result:Ray K C z
 good:∀v:FinitePlace K,v∉S->aF v.1 C 1 u w z
structure RY(S:FS (FinitePlace K))(C:Ch E)(M:R)(u w z:E):Prop where
 base:Py S C u w z
 other:∀v∈extras S,aF v C M u w z
lemma RY.finite(h:RY S C M u w z)(v):aF v.1 C (if v∈S then M else 1) u w z:=by
 split
 ·rename_i hv
  exact h.other v.1 (ur _ (mi _ hv))
 exact h.base.good v (by assumption)
abbrev RY.arch(h:RY S C M u w z)(v:InfinitePlace K):=h.other v.1 (mU _ (by grind))
lemma prm[FD R E]{s'}
  (h:Joined U x t X Y)(hU:∀a∈U,a∈K)(ht:0<t)
  (hc:LI U C x X s)(hd:LI U D x Y s')
  (hx:HS X x t)(hy:HS Y x t)
  (hx':∀l∈X,x l≠0)(hy':∀l∈Y,x l≠0)
  (hv:∀v:FinitePlace K,v∉S->Ce E U v.1 1):∀i∈Y,∀j∈Y,∀k∈Y,Py S C (x i) (x j) (x k):=by
 obtain ⟨_,pass⟩:=Planar.chartTransfer E K α (cache E)
  (fun h hu=>bC h hu) (fun h hs=>bO h hs) (fun h=>ea h E)
  (fun v C m u w z=>aF v C m u w z)
  (fun {U C D x X s M v} hv hl hn hr hm=>
   (show Ce E U v M from ⟨hv.1,hv.2.1,hv.2.2.1,hv.2.2.2⟩).calm hl hn hr hm)
 obtain ⟨hr,hs⟩:=pass h hU ht hc hd hx hy hx' hy'
 intro i hi j hj k hk
 refine ⟨hr _ hi,hr _ hj,hr _ hk,?_⟩
 intro v hn
 have T:=hv v hn
 exact hs v.1 ⟨T.one,T.above,T.below,T.total⟩ i hi j hj k hk
lemma evC(S:FS (FinitePlace K))(U)
  (E:Type*)[NA E][NormedSpace R E]:∀ᶠ M:R in aT,∀v∈extras S,Ce E (refined E U) v M:=(eF _).2 fun _ _=>Ng ..
lemma scn[FD R E]
  (hv:∀v∈extras S,Ce E (refined E U) v M)
  (ht:0<t)(hh:Sp X x->HT U x X)(hx:HS X x t)
  (hn:∀i∈X,x i≠0)(C):∃Z:FS α,(#Z:R)<=(bg E+#(extras S))*t∧∀i∈X \ Z,∀j∈X \ Z,∀k∈X \ Z,Py S C (x i) (x j) (x k)->RY S C (M^3) (x i) (x j) (x k):=by
 obtain ⟨cover,_⟩:=Planar.chartTransfer E K α (cache E)
  (fun h hu=>bC h hu) (fun h hs=>bO h hs) (fun h=>ea h E)
  (fun v C m u w z=>aF v C m u w z)
  (fun {U C D x X s M v} hv hl hn hr hm=>
   (show Ce E U v M from ⟨hv.1,hv.2.1,hv.2.2.1,hv.2.2.2⟩).calm hl hn hr hm)
 let Y:=X.filter fun i=>Ray K C (x i)
 let⟨Z,hz,he⟩:=cover (U:=U) (M:=M) (W:=extras S) (C:=C)
  (fun v h=>⟨(hv _ h).one,(hv _ h).above,(hv _ h).below,(hv _ h).total⟩) ht hh hx hn (show Y⊆X from fb _ _)
  (fun _ hi=>(mf.1 hi).2)
 have hy (i)(hi:i∈X \ Z)(hr:Ray K C (x i)):i∈Y \ Z:=(by grind)
 exact⟨Z,hz,fun i hi j hj k hk hp=>⟨hp,fun v hw=>he v hw _ (hy _ hi hp.left) _ (hy _ hj hp.right) _ (hy _ hk hp.result)⟩⟩
end
section
variable{I L:Type*}{R:L->Hm.V}{f g h:I->L}{T:FS I}{y:L->E}{l m:I->ℝ}
lemma baM(hR:Ij R)(hM:1<=M)
  (hs:∀i∈T,ep v C M (y (f i)) (y (g i)) (y (h i)) (l i) (m i)):Balanced T (R∘f) (R∘g) (R∘h) (fun i=>tK K (m i)/tK K (l i))
   (fun i=>(tK K (l i))⁻¹) v (M^2):=by
 refine⟨Function.extend R (fun i=>mg v C (y i)) (fun _=>0),fun i hi=>?_⟩;simp only[ca,hR.extend_apply]
 let hu:=(hs i hi).1;let hw:=(hs i hi).2;have hm:=zl.t hM;have h':=v.pos hu.nonzero
 have he:M<=M^2:=by nlinarith
 refine⟨⟨hw.start,hu.start,div_ne_zero hw.nonzero hu.nonzero,?_,?_⟩,?_⟩
 ·rw[map_div₀,dm,Di h']
  apply(hw.above.t (mulL hu.below hm)).tq;ring
 ·rw[map_div₀,dm,←Md,Li h']
  rw[Mc (mg v C (y (f i)))];apply(hu.above.t (mulL hw.below hm)).tq;ring
 rw[div_inv_eq_mul,divC _ hu.nonzero]
 exact⟨hw.start,hw.finish,hw.nonzero,hw.above.t (mulR he hw.finish.le),hw.below.t (mulR he
   (mN (v.nonneg _) hw.start.le))⟩
def pick(K:IntermediateField ℚ ℝ)(C:Ch E)(x:E):ℝ:=if h:Ray K C x then h.choose else 1
lemma iK(K)(C:Ch E)(x:E):pick K C x≠0:=by unfold pick;grind
lemma Ray.pc(h:Ray K C u):RI K C (pick K C u•u):=by rw[pick,Dp h];grind
lemma eQ{x y z:Hm.V}(ha:a∈K)(hb:b∈K)
  (hn:a≠0)(he:z=a•x+b•y):x+K.val.toRingHom (tK K b/tK K a)•y=K.val.toRingHom ((tK K a)⁻¹)•z:=by
 rw[map_div₀,map_inv₀,he];change x+((tK K b:ℝ)/(tK K a:ℝ))•y=(tK K a:ℝ)⁻¹•(a•x+b•y)
 rw[cK ha,cK hb,smul_add,iV hn,sS,div_eq_inv_mul]
variable[NumberField K]{S:FS (FinitePlace K)}
abbrev RY.steps(h:RY S C M u w z)
  (he:CE (pick K C u•u) (pick K C w•w) (pick K C z•z) a b)
  (hv:aF v C N u w z):=hv _ _ _ (iK K C u) (iK K C w) (iK K C z)
  h.base.left.pc h.base.right.pc h.base.result.pc _ _ he
lemma OM(hR:Ij R)(hM:1<=M)
  (hs:∀i∈T,RY S C M (y (f i)) (y (g i)) (y (h i)))
  (he:∀i∈T,CE (pick K C (y (f i))•y (f i)) (pick K C (y (g i))•y (g i))
   (pick K C (y (h i))•y (h i)) (l i) (m i)):Cn T (R∘f) (R∘g) (R∘h) (fun i=>tK K (m i)/tK K (l i))
   (fun i=>(tK K (l i))⁻¹) S (M^2):=by
 let y' (l):=pick K C (y l)•y l;constructor
 ·exact fun v=>baM (y:=y') (C:=C) hR hM
   (fun i hi=>(hs _ hi).steps (he _ hi) ((hs _ hi).arch v))
 intro v;have hn:1<=(if v∈S then M else 1):=by grind
 have hh:=baM (T:=T) (y:=y') (C:=C) (f:=f) (g:=g) (h:=h)
  (l:=l) (m:=m) (v:=v.1) hR hn
  (fun i hi=>(hs _ hi).steps (he _ hi) ((hs _ hi).finite v))
 grind
end
open Infinity
variable{I L:Type*}{R:L->Hm.V}{A':I->F4->L}{m:L->ℝ}{k:ℕ}[NumberField K]{S:FS (FinitePlace K)}
def Fh(A':I->F4->L)(m:L->ℝ)(x:L->E)(i:I):=CE (x (A' i 0)) (x (A' i 1)) (x (A' i 2)) (1-weight A' m i 2) (weight A' m i 2)
lemma spR(S:FS (FinitePlace K))(E:Type*)[NA E][NormedSpace ℝ E]
  (hM:1<=M)(k:ℕ)(he:0<ε):∀ᶠ n:ℕ in aT,∀(C:Ch E){I L:Type*}(T:FS I)(A':I->F4->L)
   (m:L->ℝ)(R:L->Hm.V)(x:L->E),Model A' m k R->(∀j,#(T.image (fun i=>A' i j))<=n)->(∀i∈T,Fh A' m x i)->(∀i∈T,RY S C M (x (A' i 0)) (x (A' i 1)) (x (A' i 2)))->(#T:ℝ)<ε*(n:ℝ)^2:=by
 filter_upwards[ON K.val.toRingHom S (one_le_pow₀ (n:=2) hM) k he]
  with n hn
 intro C I L T A' m R x hR ht hh hs;let⟨P,hP,hp⟩:=hR.bound;let g (j:F4) i:=A' i j
 let f (l:L):=pick K C (x l);have hf (l):f l≠0:=iK _ _ _;let y (l):=(f l)⁻¹;have hy (l):y l≠0:=iz (hf _)
 let Y:=SL R y;have hY:=fun l l' h=>sj hR (hy l) (hy l') h
 have hZ (j:F4):#(T.image (Y∘g j))<=n:=by rw[←image_image];exact card_image_le.trans (ht j)
 let a i:=f (g 2 i)*(1-weight A' m i 2)/f (g 0 i);let b i:=f (g 2 i)*weight A' m i 2/f (g 1 i)
 have ha (i)(hi:i∈T):CE (f (g 0 i)•x (g 0 i)) (f (g 1 i)•x (g 1 i))
    (f (g 2 i)•x (g 2 i)) (a i) (b i):=CE.scale (hh _ hi) (hf _) (hf _) (hf _)
 refine hn T P _ _ _ _ _ (hZ 0) (hZ 1) (hZ 2)
  (Re hR hp (fun _ _=>hy _)) (Re hR hp (fun _ _=>hy _)) hP ?_ ?_ (OM (T:=T) (y:=x) (f:=g 0) (g:=g 1) (h:=g 2)
   (l:=a) (m:=b) hY hM hs ha)
 ·intro i _ j _ he
  exact hR.pairs 0 1 (by decide) (by grind)
 intro i hi;have h0:=(hs _ hi).base;let⟨h1,h2⟩:=(ha i hi).TN h0.left.pc h0.right.pc h0.result.pc
 apply eQ h1 h2 (ha i hi).left;have he (l):Y l=f l•R l:=by simp[Y,SL,y]
 simp only[ca,he,a,b,g]
 rw[hR.linear i 2,smul_add,sS,sS,sS,sS,divC _ (hf _),divC _ (hf _)]
end Atlas
open Ay RD Sw
section
variable{L a δ:ℝ}{S:PH L a δ}{B B':RD S}{D:S.Data}{G:SH D.tS}{P:B.Ph D}{d:N}{v:B.DO d}{w:B'.DO d}{T:Ct P G}{ν:N->N}{k J:N}{r:ℝ}
open MeasureTheory
variable{ι:Type*}{F:Filter ι}{Y:ι->Vw}{K:ℕ}{u:Vw}{ε t b:ℝ}{f:RW d}{H:Space d}{η:ℕ->ℕ}{N:ℕ}
namespace Sw
variable{M C:ℝ}{i j:F4}{c:B.Ca->Bool}{m n R:ℕ}{p q z:Index}{X Y':FS Index}{a₁:Bool}
section
open Atlas NumberField
variable{F₀:IntermediateField ℚ ℝ}[NumberField F₀]{places:FS (FinitePlace F₀)}{W:Atlas.Ch (LS H)}{P':B.Ph D}{T':Ct P' G}
def tp(P:B.Ph D)(v:B.DO d)(H:Space d)(z:Index)(i:F4):=gb P v H (To B i z)
def Pe(P:B.Ph D)(v:B.DO d)(H:Space d)
  (places:FS (FinitePlace F₀))(W:Atlas.Ch (LS H))(M:ℝ)(z:Index):=RY places W M (tp P v H z 0) (tp P v H z 1) (tp P v H z 2)
def wT(P:B.Ph D)(v:B.DO d)(H:Space d)
  (places:FS (FinitePlace F₀))(W:Atlas.Ch (LS H))(z:Index):=Py places W (tp P v H z 0) (tp P v H z 1) (tp P v H z 2)
lemma mF{I L:Type*}{A}{m:L->ℝ}
  {E:Type*}[NA E][NormedSpace ℝ E][FD ℝ E]{x:L->E}
  (ht:∀i,Ij (m∘A i))
  (hr:∀y,El x y∈rr A m)
  (i:I)(hc:∀a b:ℝ,x (A i 2)=a•x (A i 0)+b•x (A i 1)->
   a+b=1∧a*m (A i 0)+b*m (A i 1)=m (A i 2)):Fh A m x i:=by
 let t:=weight A m i 2
 have he:x (A i 2)=(1-t)•x (A i 0)+t•x (A i 1):=by
  let B:=Module.finBasis ℝ E;apply B.ext_elem;intro j
  have hh:=wE ht (hr (B.coord j)) i 2
  change B.coord j (x (A i 2))=B.coord j (x (A i 0))+t*(B.coord j (x (A i 1))-B.coord j (x (A i 0))) at hh
  change B.coord j _=B.coord j _;rw[map_add,Mp,Mp,sQ,sQ,hh];ring
 have h1:m (A i 0)≠m (A i 1):=(ht i).ne (by decide);have h2:m (A i 2)≠m (A i 0):=(ht i).ne (by decide)
 have h3:m (A i 2)≠m (A i 1):=(ht i).ne (by decide);have h4:=(hc _ _ he).2;change CE _ _ _ (1-t) t
 refine⟨?_,?_,he,?_⟩
 ·grind
 ·grind
 grind
lemma onM(h:MB G v f H)(P:B.Ph D)
  (ht:∀e,Ij (T'.m u∘T'.role u e))
  (e)(he:MT D v f e.1.1):Fh (T'.role u) (T'.m u) (gb P v H∘Subtype.val) e:=by
 have hh:∀g:T'.marks u,∃p,B.se D p∧∀i,(T'.role u g i).1=B.ra p i:=fun g=>⟨g.1,(T'.mM.1 g.2).2.1,fun _=>rfl⟩
 apply mF ht (gW h.data.redraws P H Subtype.val hh);let⟨p,hp⟩:=h.data.SP;let⟨j,hj⟩:=h.data.one
 let⟨hc,he⟩:=(mTA ..).1 he;have hl (i):=P.good.CV hc i
 have hm (i):=h.block.2.2.2 _ (hl i) ((h.block.2.1 _ hc i 0).t he);intro a b hab
 have eq (k:Fin d):v (B.ra e.1 2) k=a*v (B.ra e.1 0) k+b*v (B.ra e.1 1) k:=by
  have heq:=cA (fun x:LS H=>x.1.1 k) hab
  simp only[ca,gb,Ct.role,Prod.fst_add,Prod.smul_fst,Submodule.coe_add,Submodule.coe_smul,Pi.add_apply,Pi.smul_apply,sQ,AC (hm 2),AC (hm 1),AC (hm 0)] at heq
  exact heq
 have h1:=eq j;have h2:=eq p;rw[hj _ (hl 2),hj _ (hl 0),hj _ (hl 1),mo,mo] at h1
 rw[hp _ (hl 2),hp _ (hl 0),hp _ (hl 1)] at h2;tauto
lemma roo(h:MB G v f H)(hS:Sg S k r)
  (P:B.Ph D)(places:FS (FinitePlace F₀))(hM:1<=M)(he:0<ε):∀ᶠ n:ℕ in aT,∀(W:Atlas.Ch (LS H))(X:FS Index),(∀j,#(X.image (To B j))<=n)->(∀z∈X,MT D v f z∧Pe P v H places W M z)->(#X:ℝ)<ε*(n:ℝ)^2:=by
 obtain⟨P',T',ν',g⟩:=Ol h.data (h.data.rp h.maximal);filter_upwards[spR places (LS H) hM k he] with n hn
 intro W X hx hz;have hh:=(eF _).2 fun x h1=>g.Fx (mT (hz x h1).1).2
 obtain⟨m,hm,hu,hmodel⟩:=((hh.fm UL).and (g.rigid.and (hS.mdl g))).exists;let w:=bV ν' m
 let Z:FS ↥(T'.marks w):=univ.filter (fun p=>p.1.1∈X)
 have he:X⊆Z.image fun p=>p.1.1:=by
  intro x h1;have hl:=(mT (hz x h1).1).1
  refine mG.2 ⟨⟨B.lookup x,hm x h1⟩,mf.2 ⟨mem_univ _,?_⟩,hl⟩;grind
 obtain⟨R,hR⟩:=hmodel.1;apply LL (Cl.2 ((CL he).t card_image_le))
 apply hn W Z (T'.role w) (T'.m w) R (gb P v H∘Subtype.val) hR
 ·intro j
  apply Ln _ (hx j);apply cI Subtype.val _ (by simp);intro l hl
  obtain⟨p,hp,rfl⟩:=(@mG _ _ (Classical.typeDecidableEq _) _ _ _).1 hl;refine mG.2 ⟨p.1.1,(mf.1 hp).2,?_⟩
  change B.ra (B.lookup p.1.1) j=B.ra p.1 j;rw[show B.lookup p.1.1=p.1 from Dp p.1.2]
 ·intro p hp
  exact onM h P hu.frame.Tv p (hz _ (mf.1 hp).2).1
 intro p hp;have ha:=(hz _ (mf.1 hp).2).2;unfold Pe tp To at ha
 rw[show B.lookup p.1.1=p.1 from Dp p.1.2] at ha;exact ha
def Eb(ν:ℕ->ℕ)(G:SH D.tS)(P:B.Ph D)
  (v:B.DO d)(f:RW d)(H:Space d)(n:ℕ)
  (places:FS (FinitePlace F₀))(W:Atlas.Ch (LS H))(M:ℝ):=(box 0 (3*n)).filter fun z=>green ν G v f n z∧Pe P v H places W M z
lemma elg(h:MB G v f H)(hS:Sg S k r)
  (s:Sv P G U (bV ν))(places:FS (FinitePlace F₀))
  (hM:1<=M)(he:0<ε):∀ᶠ n in U,∀W:Atlas.Ch (LS H),(#(Eb ν G P v f H n places W M):ℝ)<ε*(n:ℝ)^2:=by
 let⟨c,hc,hh⟩:=(show ∃c:ℕ,1<=c∧∀ᶠ n in U,∀X:FS Index,(∀z∈X,z∈box 0 (3*n)∧green ν G v f n z)-> ∀j,#(X.image (To B j))<=c*n from by
  obtain⟨Z⟩:=P.good.Ru;obtain⟨C,hC,hc⟩:=s.count Z 3;obtain⟨c,hc'⟩:=eG C
  refine⟨c,(Nat.cast_pos.1 (hC.trans hc')),?_⟩;filter_upwards[hc] with n hn;intro X hx j
  apply(CL (by
   intro l hl;obtain⟨z,hz,rfl⟩:=mG.1 hl;obtain⟨hq,hg,hb⟩:=hx z hz
   exact Ta (w:=bV ν n) P hg hb hq j)).t
  apply Cl (α:=ℝ)|>.mp;rw[cM];exact hn.t (mulR hc'.le (CN _)))
 have hc':=by exact_mod_cast hc
 filter_upwards[hh,(TA U (.fa fun n=>np n hc) UL).ev (roo h hS P places hM
  (Dv he (by positivity:0<(c:ℝ)^2)))] with n hn he'
 intro W;let X:=Eb ν G P v f H n places W M;have hh' (z)(hz:z∈X):=mf.1 hz
 apply(he' W X (by grind)
  (fun z hz=>⟨(hh' z hz).2.1.1,(hh' z hz).2.2⟩)).te
 change _*(↑(c*n:ℕ):ℝ)^2<=_;rw[cM,mw,←mA,divC _ (by positivity)]
def oC(η:ℕ->ℕ)(G:SH D.tS)(v:B.DO d)
  (f:RW d)(x:Τ):=tagged v f ((mV η x).aV G B 2)
def Df(η:ℕ->ℕ)(G:SH D.tS)(B:RD S)(x:Τ):=(box x.2.2 (2*x.1)).filter (B.bA G (η x.1))
def Format(η:ℕ->ℕ)(G:SH D.tS)(P:B.Ph D)(v:B.DO d)
  (f:RW d)(H:Space d)(j:ℕ)(ε t:ℝ)(x:Τ):=0<x.1∧(#(Df η G B x):ℝ)<=ε*(x.1:ℝ)^2∧HS (oC η G v f x) (gb P v H) (t*x.1)∧(Sp (oC η G v f x) (gb P v H)->HT (ag j) (gb P v H) (oC η G v f x))
section
variable(h:MB G v f H)
include h
lemma Fm(hS:Sg S k r)
  (s:Sv P G (Ty J) (mV η))(he:0<ε)(ht:0<t)(b:ℕ->ℕ):∃j:ℕ->ℕ,(∀m,b m<=j m)∧∀ᶠ x in Ty J,Format η G P v f H (j x.1) ε t x:=by
 let⟨j,hj,hj'⟩:=h.mvn hS s 2;refine⟨fun m=>max (b m) (j m),fun _=>Lx _ _,?_⟩
 filter_upwards[hj,hj' t ht,(s.small 2).ev (gx he),s.pos] with x hx hy hh hp
 refine⟨hp,?_,hy,fun hu=>(hx hu).mono (tbl (lX _ _)) (Subset.refl _)⟩
 change(∑z∈box x.2.2 (2*x.1),gate (B.bA G (η x.1) z))/(x.1:ℝ)^2<ε at hh
 rw[gs,DI (by positivity:0<(x.1:ℝ)^2)] at hh;exact hh.le
lemma oL(P:B.Ph D){x}
  (hz:z∈box x.2.2 (2*x.1))(hg:MT D v f z)
  (hd:z∉Df η G B x)(i):To B i z∈oC η G v f x:=mf.2 ⟨Ta (w:=mV η x) P hg
  (fun hb=>hd (mf.2 ⟨hz,hb⟩)) hz i,toT h.block hg i⟩
lemma It(P:B.Ph D)(η)(x:Τ):∀l∈oC η G v f x,gb P v H l≠0:=by
 intro l hl;let⟨ha,hf⟩:=mf.1 hl
 exact h.block.nonzero P (MA.1 ha).1 hf
end
lemma cu{Z:FS B.Ca}(Z':B.RT)(hm:0< m)
  (hx:∀z∈X,z∈box q (2*m)∧MT D v f z):(#(X.filter fun z=>∃j,To B j z∈Z):ℝ)<=4*(wd L*m*#Z):=by
 let T (j:F4):=X.filter fun z=>To B j z∈Z
 have hh (j):(#(T j):ℝ)<=wd L*m*#Z:=OH Z' hm (fun z hz=>hx z (mf.1 hz).1) j
   (by simp)
 apply(Cl.2 ((CL (by
  intro z hz;let⟨hz,j,hj⟩:=mf.1 hz
  exact mem_biUnion.2 ⟨j,mem_univ _,mf.2 ⟨hz,hj⟩⟩)).t card_biUnion_le)).t
 rw[Nat.cast_sum];exact(su (fun j _=>hh j)).tq (by simp)
variable{u₀:ℕ}{j₀ j₁:ℕ->ℕ}{x:Τ}
def Seed(ν η:ℕ->ℕ)(G:SH D.tS)(P:B.Ph D)(v:B.DO d)
  (f:RW d)(H:Space d)(u₀:ℕ)(j₀ j₁:ℕ->ℕ)(b t:ℝ)(x:Τ):=Center ν G P v f H u₀ (qt (LS H)) b j₀ x∧Format η G P v f H (j₁ x.1) (b/4) t x
lemma Seed.lG(h:Seed ν η G P v f H u₀ j₀ j₁ b t x)(hb:0<b):b/2*(x.1:ℝ)^2<=(#(Po (green ν G v f x.2.1) x.2.2 x.1 \ Df η G B x):ℝ):=by
 have hh:=Cl (α:=ℝ)|>.mpr
  (card_le_card_sdiff_add_card (s:=Po (green ν G v f x.2.1) x.2.2 x.1)
   (t:=Df η G B x))
 rw[CA] at hh;have hn:=mN hb.le (sN (x.1:ℝ));linarith only[hh,h.1.2.2.1,h.2.2.1,hn]
section
variable(h:Seed ν η G P v f H u₀ j₀ j₁ b t x)(hh:MB G v f H)(hb:0<b)(ht:wd L*bg (LS H)*t<=b/4)
include h hh hb ht
lemma Seed.vt
  (hc:Dm B c (Po (green ν G v f x.2.1) x.2.2 x.1) a₁ (b/16*(x.1:ℝ)^2)):
  bg (LS H)*(t*x.1)<
   (#((oC η G v f x).filter (fun l=>c l=a₁)):ℝ):=by
 let V:=Po (green ν G v f x.2.1) x.2.2 x.1;let X:=vs B c V 0 a₁;let I:=(oC η G v f x).filter (fun l=>c l=a₁)
 let Y:=X \ Df η G B x
 have hX:b/2*(x.1:ℝ)^2<=(#Y:ℝ):=by
  have hu:=Cl (α:=ℝ) |>.mpr
   (card_le_card_sdiff_add_card (s:=X) (t:=Df η G B x))
  rw[CA] at hu;dsimp only[Y,X,V] at hu⊢
  linarith only[h.1.2.2.1,h.2.2.1,hu,hc 0,vT B c V 0 a₁,(mN hb.le (sN (x.1:ℝ)))]
 have hy(z)(hz:z∈Y):(z∈box x.2.2 (2*x.1)∧MT D v f z)∧To B 0 z∈I:=by
  let⟨hl,hd⟩:=mem_sdiff.1 hz
  let⟨hl,he⟩:=mf.1 hl;let⟨hq,hg,_⟩:=Me.1 hl;exact⟨⟨hq,hg⟩,mf.2 ⟨oL hh P hq hg hd 0,he⟩⟩
 let⟨Z⟩:=P.good.Ru;have hw:=wP L;have hx:=h.1.1;change _<(#I:ℝ)
 apply lt_of_mul_lt_mul_left _ (by positivity:0<=wd L*x.1);have hn:0<b*(x.1:ℝ)^2:=by positivity
 linarith only[(OH Z h.1.1 (fun z hz=>(hy z hz).1) 0 (fun z hz=>(hy z hz).2)),hX,mulR ht (sN (x.1:ℝ)),hn]
abbrev Seed.table
  (ht':0<t):=by
 have hc:Dm B (fun _=>true) (Po (green ν G v f x.2.1) x.2.2 x.1)
   true (b/16*(x.1:ℝ)^2):=by
  intro i
  simp[vs]
  positivity
 apply h.2.2.2.2
 apply h.2.2.2.1.Sn
 exact(lu (by positivity) (oN _)).t
  ((h.vt hh hb ht hc).le.trans (Cl.2 (by simp)))
end
lemma jnd(h:MB G v f H)(hb:0<b)
  (ht:wd L*bg (LS H)*t<=b/4)(hj:j₀ m<=j₁ m)
  (hp:p∈box 0 (n/u₀))(hq:q∈box 0 (n/u₀))
  (h1:Seed ν η G P v f H u₀ j₀ j₁ b t (m,n,p))
  (h2:Seed ν η G P v f H u₀ j₀ j₁ b t (m,n,q)):Joined (ag (j₁ m)) (gb P v H) (t*m)
   (oC η G v f (m,n,p)) (oC η G v f (m,n,q)):=by
 intro c hc
 have hcol:c∈oO (qt (LS H)) P v H (j₀ m):=fun I t ht hn hh=>hc I t ht hn (hh.mono (tbl hj) (Subset.refl _))
 obtain⟨z,hz⟩:∃z,∀q∈box 0 (n/u₀),Center ν G P v f H u₀ (qt (LS H)) b j₀ (m,n,q)-> Dm B c (Po (green ν G v f n) q m) z (b/16*(m:ℝ)^2):=by
  by_cases hh:∃q∈box 0 (n/u₀),Center ν G P v f H u₀ (qt (LS H)) b j₀ (m,n,q)
  ·let⟨p,hp,ht,hm,_,hh⟩:=hh
   change m<=n/u₀ at hm;let⟨z,hz⟩:=(hh hp c hcol).some hb (show m<=2*(n/u₀) by omega) LR
   exact⟨z,fun q hq h=>(h.2.2.2 hq c hcol).aE hq hp hb ht hm hz⟩
  aesop
 exact⟨z,h1.vt h hb ht (hz p hp h1.1),h2.vt h hb ht (hz q hq h2.1)⟩
end
def IB(X:FS Index)(q:Index)(m:ℕ):=X.filter fun z=>z∈box q (2*m)
lemma maC(hb:0<b)(hm:0< m)
  (hx:C*(n:ℝ)^2<=#X)
  (hy:∀q∈X,b*(m:ℝ)^2<=#(IB Y' q m)):(C*b/Cp 2)*(n:ℝ)^2<=#Y':=Planar.squareCounts.1 hb hm hx hy
lemma fwn(hj:4<=J)(hm:0< m)(hm':2*m<=n)
  (hx:X⊆box 0 (3*n))(hb:0<b)
  {ok:Index->Prop}
  (ho:(#((box 0 (J*n)).filter fun q=>¬ok q):ℝ)<=b*(n:ℝ)^2)
  (hy:∀q∈box 0 (J*n),ok q->(#(IB X q m):ℝ)<=b*(m:ℝ)^2):(#X:ℝ)<=(Cp J+Cp 2)*b*(n:ℝ)^2:=Planar.squareCounts.2.1 hj hm hm' hx hb ho hy
section
variable{u₀:ℕ}{ok:Τ->Prop}
lemma inC(hu:1<=u₀)(n:ℕ):(1/(u₀:ℝ)^2)*(n:ℝ)^2<=(#(box 0 (n/u₀)):ℝ):=by
 have hh:n<u₀*(n/u₀+1):=by rw[MD,mo];have:=Nat.mod_add_div n u₀;have:=Nat.mod_lt n hu;omega
 have hp:=by exact hu
 rw[card_box,dm,om,Di (by positivity:0<(u₀:ℝ)^2),Mc,Nat.cast_pow,←mw]
 exact_mod_cast Nat.pow_le_pow_left (by grind) 2
def inner(u₀:ℕ):=(1/(u₀:ℝ)^2)/2
lemma IP(hu:1<=u₀):0< inner u₀:=by unfold inner;positivity
lemma inM(hu:1<=u₀)(hj:1<=J)(ho:∀ᶠ x in Ty J,ok x):∀ᶠ m:ℕ in aT,∀ᶠ n:ℕ in U,inner u₀*(n:ℝ)^2<=(#((box 0 (n/u₀)).filter (fun q=>ok (m,n,q))):ℝ):=by
 filter_upwards[Et.1 ho (inner u₀) (IP hu)] with m hm;filter_upwards[hm] with n hn
 have he:box 0 (n/u₀)⊆box 0 (J*n):=bm ((Nat.div_le_self _ _).t (np _ hj))
 have hs:=LL (Cl.2 (CL (ff _ he))) hn
 have hh:=cA (Nat.cast:ℕ->ℝ)
  (card_filter_add_card_filter_not (s:=box 0 (n/u₀)) (fun q=>ok (m,n,q)))
 rw[CA] at hh;unfold inner at hs⊢;linarith only[hs,hh,inC hu n]
lemma innr(hq:q∈box 0 (n/u₀))(hm:m<=n)(hz:z∈box q (2*m)):z∈box 0 (3*n):=by
 have:=Nat.div_le_self n u₀
 exact bm (by omega) (ma hz hq)
end
open Atlas NumberField
variable{F₀:IntermediateField ℚ ℝ}[NumberField F₀]{places:FS (FinitePlace F₀)}{W:Atlas.Ch (LS H)}{P':B.Ph D}{T':Ct P' G}{u₀:ℕ}{j₀ j₁:ℕ->ℕ}{x:Τ}
def Raw(ν:ℕ->ℕ)(G:SH D.tS)(P:B.Ph D)
  (v:B.DO d)(f:RW d)(H:Space d)(n:ℕ)
  (places:FS (FinitePlace F₀))(W:Atlas.Ch (LS H)):=(box 0 (3*n)).filter fun z=>green ν G v f n z∧wT P v H places W z
lemma mIW(h:MB G v f H)
  (ht:0<t)(ht':4*wd L*(bg (LS H)+#(extras places))*t<=b/2)
  (hw:Format η G P v f H N (b/2) t x)
  (hv:∀v∈extras places,Atlas.Ce (LS H) (refined (LS H)
   (ag N)) v M)
  (hx:∀z∈X,z∈box x.2.2 (2*x.1)∧MT D v f z∧wT P v H places W z∧¬Pe P v H places W (M^3) z):(#X:ℝ)<=b*(x.1:ℝ)^2:=by
 have hm:=hw.1
 have⟨Z,hz,he⟩:=scn hv (by bound)
  hw.2.2.2 hw.2.2.1 (It h P η x) W
 let Y:=X.filter fun z=>∃j,To B j z∈Z
 have hs:X⊆Df η G B x∪Y:=by
  intro z h1;have⟨hq,hg,hr,hp⟩:=hx z h1;by_cases hd:z∈Df η G B x
  ·exact mU _ hd
  apply ur;refine mf.2 ⟨h1,?_⟩;by_contra! h2;unfold wT tp at hr;unfold Pe tp at hp;apply hp
  refine he (To B 0 z) ?_ (To B 1 z) ?_ (To B 2 z) ?_ hr
  all_goals
   exact(@mem_sdiff _ (Classical.typeDecidableEq _) _ _ _).2 ⟨oL h P hq hg hd _,h2 _⟩
 have⟨Z'⟩:=P.good.Ru;have hY:(#Y:ℝ)<=4*(wd L*x.1*#Z):=cu Z' hm fun z hu=>⟨(hx z hu).1,(hx z hu).2.1⟩
 have hh:=Cl (α:=ℝ)|>.mpr ((CL hs).t (card_union_le _ _));rw[CA] at hh;have:=wP L
 have hZ:=mulL hz (by positivity:0<=wd L*x.1);linarith only[hh,hw.2.1,hY,hZ,mulR ht' (sN (x.1:ℝ))]
lemma WS(h:MB G v f H)(hS:Sg S k r)
  (s:Sv P G U (bV ν))(u:Sv P G (Ty J) (mV η))
  (hj:4<=J)(places:FS (FinitePlace F₀))(he:0<ε):∀ᶠ n in U,∀W:Atlas.Ch (LS H),(#(Raw ν G P v f H n places W):ℝ)<ε*(n:ℝ)^2:=by
 obtain⟨b,hb,hb'⟩:=eb (Hp he) (Cp J+Cp 2)
 obtain⟨t,ht,ht'⟩:=eb (Hp hb)
  (4*wd L*(bg (LS H)+#(extras places)))
 obtain⟨j,_,hh⟩:=Fm h hS u (Hp hb) ht (fun _=>0);obtain⟨m,hm,hu⟩:=((eg 0).and (Et.1 hh b hb)).exists
 obtain⟨M,hM,hv⟩:=((EG (1:ℝ)).and
  (evC places (ag (j m)) (LS H))).exists
 filter_upwards[hu,elg h hS s places (one_le_pow₀ (n:=3) hM) (Hp he),(EG (2*m)).fm UL] with n hn hs hmn
 intro W;let Z:=Raw ν G P v f H n places W;let V:=Eb ν G P v f H n places W (M^3);let X:=Z \ V
 have hl:(#X:ℝ)<=(Cp J+Cp 2)*b*(n:ℝ)^2:=by
  apply fwn hj hm hmn ((sdiff_subset.t (fb _ _))) hb (ok:=fun q=>Format η G P v f H (j m) (b/2) t (m,n,q)) hn.le
  intro q _ hw;apply mIW (W:=W) h ht ht' hw hv;intro z hz;obtain⟨hz,hq⟩:=mf.1 hz
  obtain⟨hr,he⟩:=mem_sdiff.1 hz;obtain⟨hr,hg,hr'⟩:=mf.1 hr;exact⟨hq,hg.1,hr',fun ha=>he (mf.2 ⟨hr,hg,ha⟩)⟩
 have hh:(#Z:ℝ)<=(#X:ℝ)+#V:=by rw[←CA];exact Cl.2 card_le_card_sdiff_add_card
 change(#Z:ℝ)<_;linarith only[hl,hh,(hs W),mulR hb' (sN (n:ℝ))]
lemma cnn(h:MB G v f H)(hS:Sg S k r)
  (s:Sv P G U (bV ν))(u:Sv P G (Ty J) (mV η))
  (hj:4<=J)(h0:1<=u₀)(hb:0<b)
  (hc:∀ᶠ x in Ty J,Center ν G P v f H u₀ (qt (LS H)) b j₀ x):False:=by
 obtain⟨t,ht,ht'⟩:=eb (by positivity:0<b/4)
  (wd L*bg (LS H))
 obtain⟨j₁,hj1,hf⟩:=Fm h hS u (by positivity:0<b/4) ht j₀
 have hs:∀ᶠ x in Ty J,Seed ν η G P v f H u₀ j₀ j₁ b t x:=hc.and hf
 obtain⟨m,hm,hu⟩:=((eg 0).and
  (inM h0 (by omega:1<=J) hs)).exists
 obtain⟨K,hK,hU⟩:=tab (j₁ m);let:NumberField K:=hK;obtain⟨places,hv⟩:=gdP K (ag (j₁ m)) (LS H);have:=IP h0
 have:=aP 2;have hr:=WS h hS s u hj places (by positivity:0< inner u₀*(b/2)/Cp 2)
 obtain⟨n,hn,hX,hy⟩:=(((eg 0).fm UL).and (hu.and hr)).exists
 obtain⟨W,hW⟩:∃W:Atlas.Ch (LS H),(inner u₀*(b/2)/Cp 2)*(n:ℝ)^2<=#(Raw ν G P v f H n places W):=by
  have hp:=IP h0
  obtain⟨p,hp⟩:=card_pos.1 (Nat.cast_pos.1
   (lO (by positivity:0< inner u₀*(n:ℝ)^2) hX))
  obtain⟨hp,hp'⟩:=(fun q hq=>mf.1 hq) p hp;obtain⟨W,a,ha⟩:=Ik (hp'.table h hb ht' ht)
  refine⟨W,maC (Hp hb) hm hX ?_⟩;intro q hq;obtain⟨hq,hq'⟩:=(fun q hq=>mf.1 hq) q hq
  obtain⟨W',a',ha'⟩:=Ik (hq'.table h hb ht' ht);have hj':=jnd h hb ht' (hj1 m) hp hq hp' hq'
  have hu:=prm hj' hU (MP ht (by positivity)) ha ha'
   hp'.2.2.2.1 hq'.2.2.2.1 (It h P η _) (It h P η _) (S:=places) hv
  have hm':m<=n:=hq'.1.2.1.t (Nat.div_le_self _ _);apply(hq'.lG hb).t;apply Cl.2;apply CL;intro z hz
  obtain⟨hz,hd⟩:=mem_sdiff.1 hz;obtain⟨hz,hg⟩:=Me.1 hz;have hl (j):=oL (x:=(m,n,q)) h P hz hg.1 hd j
  exact mf.2 ⟨mf.2 ⟨innr hq hm' hz,hg,hu _ (hl 0) _ (hl 1) _ (hl 2)⟩,hz⟩
 exact(hy W).neG hW
end Sw
end
lemma impossible{L a δ:ℝ}{S:PH L a δ}{k:N}{r:ℝ}(hS:Sg S k r):False:=by
 let⟨D⟩:=S.dtx;let⟨G⟩:=D.teV.Su;let⟨d,B,v,f,H,h⟩:=miB G
 let⟨P,hg,hp⟩:=aSO h.data.root.ri;let⟨ν,hν⟩:=glV h.data.root.ri hg;have s:=hν.mono UL
 let J:=max (ap P.A 4) 4;have hj:4<=J:=lX _ _
 let⟨η,hη⟩:=mov h.data.root.ri hg (fun K J e he=>(hp J K e he).m (by grind)) J;have u:=hη
 have he:1<=Atlas.qt (LS H):=Ln (by norm_num) (Atlas.qG _)
 let⟨b,hb,u0,h0,j0,hc⟩:=ctT h hS hp s u he (Lx _ _) (by omega);exact cnn h hS s u hj h0 hb hc
end FL.FR
end
theorem OMA.solution : OMA.R_Erdos102_erdos_102_R3.H2:=by
 intro k r ha hb hc L a δ hd
 have h0:FL.Ec k r:=by
  intro L' a' δ' S hs hr
  exact FL.FR.impossible (show FL.FR.Sg S k r from ⟨hs,ha,hb,hc,hr⟩)
 obtain⟨n,h⟩:=h0.bD L a hd
 refine⟨n,?_⟩
 intro P C I j p g m H hk hr hs' hn he
 obtain ⟨hl,ha,hs,hi,hx,hb,hg,hz,ht,hp⟩:=H
 let F:FL.FA:=⟨P,C,j⟩
 let Q:FL.FR.Gh F L a:=
  ⟨hl,ha,hs,I,hi,p,hx,hb,g,m,fun i h x hx=>(hg i h x hx).1,
   fun i h x hx=>(hg i h x hx).2.1,(by
    intro i hi x y hx hy
    rw[(hg i hi y hy).2.2.1,(hg i hi x hx).2.2.1,sub_self,abs_zero]
    exact mul_nonneg (by linarith) (abs_nonneg _)),(by
    intro i hi x y hx hy
    rw[(hg i hi y hy).2.2.2,(hg i hi x hx).2.2.2,(hg i hi x hx).2.2.1]
    rw[show m i 0*y+g i 0-(m i 0*x+g i 0)-m i 0*(y-x)=0 by ring,abs_zero]
    exact mul_nonneg (by linarith) (sq_nonneg _)),hz,ht,hp⟩
 have straight:Q.tg:=fun i h x hx=>(hg i h x hx).2.2
 exact h F Q ⟨straight,hk,hr⟩ hs' hn he
