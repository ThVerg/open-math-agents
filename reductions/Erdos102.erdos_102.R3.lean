import FormalConjectures.ErdosProblems.«102»

/- Four-point lines. The first claim forces an algebraic ratio in a
dense family of transverse lines. The second excludes positive density
at one fixed algebraic ratio in a projective chart with a bound on
collinearity. The third uses order and projective normalization to pass
from these two transverse estimates to the plane.

The four labels are in roles 0,1,2,3. Write each affine graph on the
unit interval using its height and derivative. The first two slopes
give the coordinates 0 and 1 used to compute the cross-ratio. -/

namespace OMA.R_Erdos102_erdos_102_R3
open scoped EuclideanGeometry Classical Topology Finset
open Filter Set Erdos102
open _root_ renaming Nat → N, Real → R, Finset → F

def H1 : Prop :=
let fit := fun (L a:R) (P C I:F ℝ²) (j:ℝ²→Fin 4→ℝ²)
 (p:ℝ²→R×R) (g m:ℝ²→R→R) =>
  1≤L∧0<a∧a≤1∧I⊆P∧InjOn p ↑C∧
  (∀z∈C,|(p z).1|≤1)∧
  (∀i∈I,∀x:R,|x|≤1→|g i x|≤L∧|m i x|≤L∧m i x=m i 0∧g i x=m i 0*x+g i 0)∧
  (∀z∈C,∀r,j z r∈I∧g (j z r) (p z).1=(p z).2)∧
  (∀z∈C,∀w∈C,∀r s,r≠s→a≤|m (j z r) (p z).1-m (j w s) (p w).1|)∧
  ∀i∈I,∀l∈I,i≠l→∀T:F R,(∀x∈T,|x|≤1∧g i x=g l x)→#T≤2
let cr := fun (j:ℝ²→Fin 4→ℝ²) (m:ℝ²→R→R) (z:ℝ²) =>
  let b:=fun r=>m (j z r) 0
  let t:=fun r=>(b r-b 0)/(b 1-b 0)
  t 2*(1-t 3)/(t 3*(1-t 2))
∀L a δ:R,0<δ→∃n:N,∃U:F R,(∀r∈U,IsAlgebraic ℚ r)∧
∀(P C I:F ℝ²)(j:ℝ²→Fin 4→ℝ²)(p:ℝ²→R×R)(g m:ℝ²→R→R),fit L a P C I j p g m→
 n≤#P→δ*(#P:R)^2≤#C→∃z∈C,cr j m z∈U

def H2 : Prop :=
let fit := fun (L a:R) (P C I:F ℝ²) (j:ℝ²→Fin 4→ℝ²)
 (p:ℝ²→R×R) (g m:ℝ²→R→R) =>
  1≤L∧0<a∧a≤1∧I⊆P∧InjOn p ↑C∧
  (∀z∈C,|(p z).1|≤1)∧
  (∀i∈I,∀x:R,|x|≤1→|g i x|≤L∧|m i x|≤L∧m i x=m i 0∧g i x=m i 0*x+g i 0)∧
  (∀z∈C,∀r,j z r∈I∧g (j z r) (p z).1=(p z).2)∧
  (∀z∈C,∀w∈C,∀r s,r≠s→a≤|m (j z r) (p z).1-m (j w s) (p w).1|)∧
  ∀i∈I,∀l∈I,i≠l→∀T:F R,(∀x∈T,|x|≤1∧g i x=g l x)→#T≤2
let cr := fun (j:ℝ²→Fin 4→ℝ²) (m:ℝ²→R→R) (z:ℝ²) =>
  let b:=fun r=>m (j z r) 0
  let t:=fun r=>(b r-b 0)/(b 1-b 0)
  t 2*(1-t 3)/(t 3*(1-t 2))
∀(k:N)(r:R),IsAlgebraic ℚ r → 0 < r → r < 1 →
∀L a δ:R,0<δ→∃n:N,
∀(P C I:F ℝ²)(j:ℝ²→Fin 4→ℝ²)(p:ℝ²→R×R)(g m:ℝ²→R→R),fit L a P C I j p g m→
 maxCollinear P≤k→
 (∃x y v:R×ℝ²,∀i∈I,∃s:R,s≠0∧(s,s•i)=x+m i 0•y+g i 0•v)→
 (∀z∈C,cr j m z=r)→n≤#P→δ*(#P:R)^2≤#C→False

def H3 : Prop :=
let fit := fun (L a:R) (P C I:F ℝ²) (j:ℝ²→Fin 4→ℝ²)
 (p:ℝ²→R×R) (g m:ℝ²→R→R) =>
  1≤L∧0<a∧a≤1∧I⊆P∧InjOn p ↑C∧
  (∀z∈C,|(p z).1|≤1)∧
  (∀i∈I,∀x:R,|x|≤1→|g i x|≤L∧|m i x|≤L∧m i x=m i 0∧g i x=m i 0*x+g i 0)∧
  (∀z∈C,∀r,j z r∈I∧g (j z r) (p z).1=(p z).2)∧
  (∀z∈C,∀w∈C,∀r s,r≠s→a≤|m (j z r) (p z).1-m (j w s) (p w).1|)∧
  ∀i∈I,∀l∈I,i≠l→∀T:F R,(∀x∈T,|x|≤1∧g i x=g l x)→#T≤2
let cr := fun (j:ℝ²→Fin 4→ℝ²) (m:ℝ²→R→R) (z:ℝ²) =>
  let b:=fun r=>m (j z r) 0
  let t:=fun r=>(b r-b 0)/(b 1-b 0)
  t 2*(1-t 3)/(t 3*(1-t 2))
(∀L a δ:R,0<δ→∃n:N,∃U:F R,(∀r∈U,IsAlgebraic ℚ r)∧
∀(P C I:F ℝ²)(j:ℝ²→Fin 4→ℝ²)(p:ℝ²→R×R)(g m:ℝ²→R→R),fit L a P C I j p g m→
 n≤#P→δ*(#P:R)^2≤#C→∃z∈C,cr j m z∈U)→
(∀(k:N)(r:R),IsAlgebraic ℚ r → 0 < r → r < 1 →
∀L a δ:R,0<δ→∃n:N,
∀(P C I:F ℝ²)(j:ℝ²→Fin 4→ℝ²)(p:ℝ²→R×R)(g m:ℝ²→R→R),fit L a P C I j p g m→
 maxCollinear P≤k→
 (∃x y v:R×ℝ²,∀i∈I,∃s:R,s≠0∧(s,s•i)=x+m i 0•y+g i 0•v)→
 (∀z∈C,cr j m z=r)→n≤#P→δ*(#P:R)^2≤#C→False)→
∀k:N,∀δ:R,0<δ→∀ᶠ n:N in atTop,∀P:F ℝ²,#P=n→maxCollinear P≤k→
 (richLineCount P:R)<δ*(n:R)^2

theorem main : H1 → H2 → H3 → type_of% @Erdos102.erdos_102 := by
 intro templates fixed normalize c hc
 have h := normalize templates fixed
 apply (tendsto_h_iff c).2
 intro M
 filter_upwards [h M c hc] with n hn
 intro P hP hu
 apply (le_maxCollinear_iff P M).1
 grind

end OMA.R_Erdos102_erdos_102_R3

/- Supporting estimates for finite sums, limits and linear algebra. -/
noncomputable section
open scoped EuclideanGeometry
open scoped Finset
lemma Continuous.cp:type_of% @Continuous.comp:=@Continuous.comp
lemma Continuous.icp:type_of% @Continuous.integrable_of_hasCompactSupport:=@Continuous.integrable_of_hasCompactSupport
lemma Eq.s:type_of% @Eq.symm:=@Eq.symm
lemma Eq.t:type_of% @Eq.trans:=@Eq.trans
lemma Filter.Eventually.fa:type_of% @Filter.Eventually.of_forall:=@Filter.Eventually.of_forall
lemma Filter.Eventually.fm:type_of% @Filter.Eventually.filter_mono:=@Filter.Eventually.filter_mono
lemma Filter.Eventually.m:type_of% @Filter.Eventually.mono:=@Filter.Eventually.mono
lemma Filter.Tendsto.cm:type_of% @Filter.Tendsto.const_mul:=@Filter.Tendsto.const_mul
lemma Filter.Tendsto.cp:type_of% @Filter.Tendsto.comp:=@Filter.Tendsto.comp
lemma Filter.Tendsto.ev:type_of% @Filter.Tendsto.eventually:=@Filter.Tendsto.eventually
lemma Filter.Tendsto.mc:type_of% @Filter.Tendsto.mul_const:=@Filter.Tendsto.mul_const
lemma Filter.Tendsto.sc:type_of% @Filter.Tendsto.sub_const:=@Filter.Tendsto.sub_const
lemma LE.le.t:type_of% @LE.le.trans:=@LE.le.trans
lemma LE.le.tl:type_of% @LE.le.trans_lt:=@LE.le.trans_lt
lemma LE.le.tq:type_of% @LE.le.trans_eq:=@LE.le.trans_eq
lemma LT.lt.neG:type_of% @LT.lt.not_ge:=@LT.lt.not_ge
lemma LT.lt.te:type_of% @LT.lt.trans_le:=@LT.lt.trans_le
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
 mul_left_cancel₀ → ue,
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
 add_le_add_right → Na,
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
 expect_sub_distrib → Ed,
 sum_apply → sY,
 card_product → Cr,
 induction_on → iO,
 sum_filter → sf,
 expect_congr → ec,
 sum_mul → SM,
 card_eq_sum_card_fiberwise → cq,
 card_range → Cd,
 mem_product → mm,
 single_le_sum → oS,
 expect_nonneg → En,
 abs_expect_le → AE,
 mul_expect → mx,
 filter_subset_filter → ff
open Function renaming comp_apply → ca,
 iterate_succ_apply' → ia,
 iterate_succ_apply → IS,
 comp_def → CD,
 uncurry → uc
open Set renaming mem_univ → MU,
 finite_Iic → fI,
 indicator_of_notMem → Io
open Fintype renaming card_fin → cf,
 expect_const → eK,
 card_prod → rd,
 card_coe → cD,
 sum_prod_type → Sy
open MeasureTheory renaming integral_pos_of_integrable_nonneg_nonzero → iP,
 setIntegral_eq_integral_of_forall_compl_eq_zero → sF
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
section
open Finset EuclideanGeometry
section
open scoped Classical BigOperators
namespace FL.FR.Average
variable{α:Type*}
lemma PM[Fintype α](π:Equiv.Perm α)(f:α->R):𝔼 x,f (π x)=𝔼 x,f x:=Fintype.expect_equiv π _ _ (fun _=>rfl)
lemma sx{S:Finset α}(hs:S.Nonempty)(f:α->R):(𝔼 x∈S,f x)^2<=𝔼 x∈S,(f x)^2:=by
 let a:=𝔼 x∈S,f x
 have ht:𝔼 x∈S,(2*a*f x-a^2)<=𝔼 x∈S,(f x)^2:=by exact EE fun x _=>by nlinarith only[sN (f x-a)]
 rw[Ed,←mx,expect_const hs] at ht;grind
lemma sLS{x y d M:R}(hb:|y|<=M)(he:|x-y|<=d):y^2<=x^2+2*M*d:=by
 have h:y*(y-x)<=M*d:=by apply(LA _).t;rw[Am,aC y];exact MM hb he (An _) (by grind)
 nlinarith only[h,sN (x-y)]
lemma juP[Fintype α](π:Equiv.Perm α)(j:N)(g:α->R):(𝔼 x,|g ((π^j) x)-g x|)<=j*𝔼 x,|g (π x)-g x|:=by
 induction j with
 |zero=>simp
 |succ j ih=>
  simp only[pW,Equiv.Perm.mul_apply]
  have h:=EE (s:=(univ:Finset α))
   fun x _=>aL (g (π ((π^j) x))) (g ((π^j) x)) (g x)
  rw[ED,PM (π^j) (fun x=>|g (π x)-g x|)] at h;grind
lemma ji[Fintype α](π:Equiv.Perm α)(g:α->R):(𝔼 x,|g (π⁻¹ x)-g x|)=𝔼 x,|g (π x)-g x|:=by
 apply Fintype.expect_equiv π⁻¹;intro x;rw[←Equiv.Perm.mul_apply,ic,Equiv.Perm.one_apply,aC]
lemma ePS[Fintype α]{f:α->R}(g h:α->R){M}
  (hb:∀x,|f x|<=M):|(𝔼 x,f x*g x)-𝔼 x,f x*h x|<=M*𝔼 x,|g x-h x|:=by
 rw[←Ed,mx];apply(AE _ _).t;apply EE;intro x _;rw[←Ml,Am];exact mulR (hb x) (An _)
end FL.FR.Average
end
section
open Filter Topology
open scoped Classical BigOperators
namespace FL.FR.Ay
lemma UL:(↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ)<=aT:=Ultrafilter.of_le _
lemma sw(p:N->N->Prop)(h:∀j,∀ᶠ n in (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ),p j n):∃ν:N->N,Filter.Tendsto ν (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ) aT∧∀ᶠ n in (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ),∀j≤ν n,p j n:=by
 let q:=fun n k=>∀j≤k,p j n
 have hq (k:N):∀ᶠ n in (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ),q n k:=by exact(ef (fI k)).2 fun j _=>h j
 refine⟨(fun n=>Nat.findGreatest (q n) n),tendsto_atTop.2 ?_,?_⟩
 ·intro k
  filter_upwards[hq k,(EG k).fm UL] with n hn hkn;exact Nat.le_findGreatest hkn hn
 ·filter_upwards[hq 0] with n hn
  exact Nat.findGreatest_spec (Nat.zero_le n) hn
variable{Ω:N->Type*}
section
lemma small_mul{ε}(hε:0<ε)(M):∃t:R,0<t∧M*t<ε:=by
 refine⟨ε/(|M|+1),by positivity,?_⟩
 rw[←Md,DI (by positivity)];have he:=mulR (LA M) hε.le;linarith
end
variable{M:ℝ}
end FL.FR.Ay
end
section
open scoped Classical
namespace FL.FR
lemma fc{x y:R}(he:⌊x⌋=⌊y⌋):|y-x|<1:=by
 have ha:=Int.floor_le x;have hb:=Int.lt_floor_add_one x
 rw[he] at ha hb
 exact abs_lt.2 ⟨by linarith only[hb,Int.floor_le y],by linarith only[ha,Int.lt_floor_add_one y]⟩
lemma fC{h}(hh:0<h){x y:R}(he:⌊x/h⌋=⌊y/h⌋):|y-x|<h:=by
 have ht:=fc he;rw[←SD,av,ao hh,DI hh,om] at ht
 exact ht
namespace Gh
variable{L a:ℝ}
lemma Ni{n:N}(i:Fin n)(h:i.1+1≠n):(finRotate n i).1=i.1+1:=by cases n with
 |zero=>omega
 |succ n=>rw[finRotate_apply,Fin.val_add_one,iG (by intro hi;apply h;rw[hi];rfl)]
end Gh
end FL.FR
end
open Filter Topology
open scoped Classical BigOperators
namespace FL.FR
namespace Ay
section
variable{Ω:N->Type*}
lemma ta{α}(S:Finset α){f:α->N->R}{a:α->R}
  (h:∀i,Filter.Tendsto (f i) (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ) (𝓝 (a i))):Filter.Tendsto (fun n=>𝔼 i∈S,f i n) (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ) (𝓝 (𝔼 i∈S,a i)):=by
 simp[ee];exact(tF S (fun i _=>h i)).div_const _
variable{M:ℝ}
end
variable{Ω:N->Type*}{M:ℝ}
end Ay
namespace Ay
section
variable{α:Type*}
lemma rU[Fintype α](f:α×(Fin 4)->R):(𝔼 x:α×(Fin 4),∑i:(Fin 4),f (x.1,i))=4*𝔼 x,f x:=by
 rw[Fintype.expect_eq_sum_div_card,Fintype.expect_eq_sum_div_card,Sy,Sy f];simp[sK,card_univ,cf,nE,←Mu];ring
end
variable{Ω:N->Type*}
variable{b K:ℝ}
end Ay
lemma car(d:ℕ):Fintype.card ((ZMod (2*d+1)×ZMod (2*d+1)))=(2*d+1)^2:=by rw[rd,ZMod.card,sq]
lemma TP{G}[AddCommGroup G](u:G)(z:ℤ)(x:G):(Equiv.addRight u^z) x=x+z•u:=by simp
lemma sT{α}(f:N->α){K:Finset α}
  (h:∀ᶠ n in (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ),f n∈K):∃a:α,∀ᶠ n in (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ),f n=a:=by induction K using iO with
 |empty=>let⟨_,hn⟩:=h.exists;simp at hn
 |insert a K _ ih=>
  simp at h;rcases Ultrafilter.eventually_or.1 h with h|h
  ·exact⟨a,h⟩
  ·exact ih h
end FL.FR
end
section
open Filter Topology MeasureTheory Finset
section
open scoped Classical
namespace FL.FR.Sw
lemma ie{f:R->R}{a b K}(hK:0<=K)(ha:a<=-K)(hb:K<=b)
  (hs:∀x,K<=|x|->f x=0):(∫x in a..b,f x)=∫x,f x:=by
 rw[intervalIntegral.integral_of_le (by linarith)];apply sF;grind
lemma ID{f g}{K ε:R}(hK:0<=K)
  (hf:Continuous f)(hg:Continuous g)
  (hs:∀x,K<=|x|->f x=0)(ht:∀x,K<=|x|->g x=0)
  (he:∀x,|f x-g x|<=ε):|(∫x,f x)-(∫x,g x)|<=ε*(2*K):=by
 rw[←ie hK LR LR hs,←ie hK LR LR ht,←intervalIntegral.integral_sub (hf.intervalIntegrable _ _) (hg.intervalIntegrable _ _),←na]
 simpa[sub_neg_eq_add,←two_mul,Ao (by positivity:0<=2*K)] using
  (intervalIntegral.norm_integral_le_of_norm_le_const (a:=-K) (b:=K)
   (f:=fun x=>f x-g x) (C:=ε) (by tauto))
lemma iN:Filter.Tendsto (fun n:N=>(n:R)⁻¹) aT (𝓝 0):=tendsto_inv_atTop_zero.cp NL
lemma SE{α}(S:Finset α)(f g:α->R)(M:R)
  (h:∀i∈S,|f i-g i|<=M):|(∑i∈S,f i)-∑i∈S,g i|<=(#S:R)*M:=by
 rw[←Sd,←nE,←sK];exact(AB _ _).t (su h)
section
variable{ι:Type*}{F:Filter ι}{f g:ι->ℝ}{a:ℝ}
lemma Ci(hg:Filter.Tendsto g F (𝓝 a))(C)
  (h:∀ε:R,0<ε->∀ᶠ i in F,|f i-g i|<=C*ε):Filter.Tendsto f F (𝓝 a):=by
 apply Metric.tendsto_nhds.2;intro ε hε;let t:=(ε/2)/(|C|+1);have ht:0<t:=by positivity
 filter_upwards[h t ht,Metric.tendsto_nhds.1 hg _ (Hp hε)] with i hi hi';rw[Dq];rw[Dq] at hi'
 have he:(|C|+1)*t=ε/2:=(by grind);have hm:=mulR (LA C) ht.le;grind
lemma toZero(C)
  (h:∀ε:R,0<ε->∀ᶠ i in F,|f i|<=C*ε):Filter.Tendsto f F (𝓝 0):=by
 apply Ci Tc C;simpa using h
end
lemma uM{α β}[DecidableEq α](S:Finset α)(T:Finset β)(g:β->Finset α)
  (f:α->R)(hf:∀i,0<=f i)(hs:S⊆T.biUnion g):∑i∈S,f i<=∑j∈T,∑i∈g j,f i:=by
 apply Ln (b:=∑i∈S,∑j∈T,if i∈g j then f i else 0)
 ·apply su
  intro i hi;let⟨j,hj,hij⟩:=mem_biUnion.1 (hs hi);refine Ln (b:=if i∈g j then f i else 0) (by rw[ip hij]) ?_
  exact oS (f:=fun j=>if i∈g j then f i else 0)
   (by grind) hj
 rw[sum_comm];apply su;intro j _;rw[←sf];exact Sl (by grind) (fun i _ _=>hf i)
section
variable{ι:Type*}{F:Filter ι}{q:ι->(ℤ×ℤ)}{R:ι->N}
lemma ltr{P:N->N->Prop}(hp:∀ᶠ j in aT,∀ᶠ n in aT,P j n):∃j:N->N,Filter.Tendsto j aT aT∧∀ᶠ n in aT,P (j n) n:=by
 let⟨m,hm⟩:=eventually_atTop.1 hp;refine⟨(fun n=>Nat.findGreatest (fun k=>P k n) n),tendsto_atTop.2 ?_,?_⟩
 ·intro l
  filter_upwards[hm (max l m) (lX _ _),EG (max l m)] with n hn h;exact(Lx _ _).t (Nat.le_findGreatest h hn)
 filter_upwards[hm m LR,EG m] with n hn h;exact Nat.findGreatest_spec (P:=fun k=>P k n) h hn
end
end FL.FR.Sw
end
section
open scoped Classical BigOperators
namespace FL.FR.Sw
lemma avB{α}{S:Finset α}(hs:S.Nonempty)
  {f:α->R}{a C:R}(h:∀i∈S,|a-f i|<=C):|a-𝔼 i∈S,f i|<=C:=by
 have hh:(𝔼 _i∈S,(a-C))<=𝔼 i∈S,f i:=EE (f:=fun _=>a-C) (g:=f) (by grind);rw[expect_const hs] at hh
 have ht:(𝔼 i∈S,f i)<=a+C:=expect_le hs (by grind);grind
variable{ι:Type*}{F:Filter ι}{q:ι->(ℤ×ℤ)}{R:ι->N}
end FL.FR.Sw
end
open scoped Classical
namespace FL.FR.Sw
lemma dtN(A:((ℝ×ℝ)≃L[ℝ](ℝ×ℝ))):LinearMap.det A.toLinearEquiv.toLinearMap≠0:=by
 rw[←LinearEquiv.coe_det]
 exact Units.ne_zero _
variable{ι:Type*}{F:Filter ι}{q:ι->(ℤ×ℤ)}{R:ι->N}{L a δ:ℝ}
end FL.FR.Sw
end
section
open Finset EuclideanGeometry Filter Topology
open scoped Classical BigOperators
namespace FL.FR
lemma sUB{ι α:Type*}[DecidableEq α](S:Finset ι)(V:ι->Finset α)
  {f:α->R}(hf:∀x,0<=f x):∑p∈S.biUnion V,f p<=∑i∈S,∑p∈V i,f p:=by
 induction S using iO with
 |empty=>simp
 |insert i S hi ih=>
  rw[biUnion_insert,sum_insert hi];apply Ln _ (Aa LR ih)
  have h:=sum_union_inter (s₁:=V i) (s₂:=S.biUnion V) (f:=f)
  have hh:0<=∑p∈V i∩S.biUnion V,f p:=sum_nonneg fun x _=>hf x;linarith
end FL.FR
end
section
open Filter Topology
section
open MeasureTheory Finset
section
open scoped Classical
namespace FL.FR.Sw
section
variable{ι:Type*}{F:Filter ι}{L a δ:ℝ}{d:N}
variable{J K:N}
lemma fst_le(p:(ℝ×ℝ)):|p.1|<=‖p‖:=by simp[Prod.norm_def,na]
lemma snd_le(p:(ℝ×ℝ)):|p.2|<=‖p‖:=by simp[Prod.norm_def,na]
end
variable{ι:Type*}{F:Filter ι}{L a δ:ℝ}{d:N}{J K:N}
end FL.FR.Sw
end
open scoped Classical
namespace FL.FR.Sw
lemma Gc{B c C}(hb:0<B)(hc:0<c)(hC:0<C):∃(t:R)(N:ℕ),0<t∧t<=1/2∧0<N∧C<N*(c*t)∧2*(B*t^2)<1/N:=by
 let D:=2*B+2
 have hd:2<D:=by grind
 have hD:0<D:=by linarith
 have⟨k,hk⟩:=eG (C*D/c);have hk':=lt_trans (by positivity) hk
 let t:=1/(D*k);have ht:0<t:=by positivity
 refine⟨t,k^2,ht,?_,by exact_mod_cast(sq_pos_of_pos hk'),?_,?_⟩
 ·unfold t
  gcongr;exact hd.le.trans (lR hD.le (by exact_mod_cast(show 0<k by exact_mod_cast hk')))
 ·apply lt_of_mul_lt_mul_right _ hD.le
  exact((DI hc).1 hk).trans_eq (by grind)
 ·have hh:2*B<D^2:=by unfold D;nlinarith[sN B]
  unfold t;push_cast;field_simp;exact hh
variable{ι:Type*}{F:Filter ι}{L a δ:ℝ}{d:N}{J K:N}
end FL.FR.Sw
end
open scoped Classical
end
section
open MvPolynomial
section
open scoped Classical
namespace FL
variable{T U σ:Type*}
lemma sMM{A B C D:Submodule R (T->R)}
  (h:A<=B)(h':C<=D):A*C<=B*D:=Submodule.mul_le.2 fun _ hf _ hg=>Submodule.mul_mem_mul (h hf) (h' hg)
end FL
end
open Finset Module
open scoped Classical
end
section
open Finset
section
open MvPolynomial
open scoped Classical
namespace FL.FR.Mm
variable{σ:Type*}
lemma DP(i)(p:(MvPolynomial (Fin 2) ℝ)):(pderiv i p).totalDegree<=p.totalDegree-1:=by
 unfold totalDegree;apply Finset.sup_le
 intro s hs
 have he:(s+Finsupp.single i 1).degree<=p.totalDegree:=le_totalDegree (by
  rw[mem_support_iff,coeff_pderiv] at hs;grind)
 rw[map_add,Finsupp.degree_single] at he;change s.degree<=p.totalDegree-1;omega
lemma ud{p:(Polynomial ℝ)}{d:N}
  (h:Polynomial.derivative^[d+1] p=0):p.natDegree<=d:=by induction d generalizing p with
 |zero=>aesop
 |succ d ih=>
  rw[IS] at h;have hh:=ih h;simp_all
end FL.FR.Mm
end
open MeasureTheory
section
open Filter Topology
open scoped Classical
namespace FL.FR.TV
variable{C M a ρ ε:ℝ}
lemma vg{LB}{I:Finset LB}{R:N}(hr:0<R)
  (hc:0<=C)(hI:(#I:ℝ)<=C*R){g f f':LB->ℝ}{e:ℝ}(he:0<=e)
  (hg:∀l∈I,|g l|<=C)(hf:∀l∈I,|f l-f' l|<=e):|(∑l∈I,g l*f l)/(R:ℝ)-(∑l∈I,g l*f' l)/(R:ℝ)|<=C^2*e:=by
 have hp:(0:ℝ)<R:=by positivity
 rw[←SD,av,ao hp,Di hp];refine(Sw.SE _ _ _ (C*e) ?_).t ?_
 ·intro l hl
  rw[←Ml,Am];bound
 exact(mulR hI (mN hc he)).tq (by ring)
end FL.FR.TV
end
open scoped Classical
end
section
open Filter Topology MeasureTheory Finset
open scoped Classical
namespace FL.FR.Sw
variable{ι:Type*}{F:Filter ι}{L a δ:ℝ}{d:N}{J K:N}
lemma sb{α}{S:Finset α}(f:α->R)
  {C:R}(h:∀i∈S,f i<=C):∑i∈S,f i<=(#(S.filter fun i=>0<f i):R)*C:=by
 rw[←sum_filter_add_sum_filter_not S (fun i=>0<f i),←nE,←sK]
 exact(add_le_of_nonpos_right (sum_nonpos (by simp))).t
  (su (by grind))
end FL.FR.Sw
end
section
open Finset
section
open MvPolynomial
open scoped Classical
namespace FL.FR.Mm
variable{σ:Type*}
section
open Filter Topology MeasureTheory
lemma ctD{b f g:R->R}(hb:Continuous b)
  (hf:∀x,HasDerivAt f (g x) x)
  (hz:∀x,b x=0->f x=0∧g x=0)(x:R):HasDerivAt ({x|0<b x}.indicator f) ({x|0<b x}.indicator g x) x:=by
 let S:={t|0<b t};rcases lt_trichotomy 0 (b x) with h|h|h
 ·rw[Set.indicator_of_mem (by grind)]
  apply(hf x).congr_of_eventuallyEq
  exact((isOpen_lt Cc hb).eventually_mem h).m fun _ ht=>Set.indicator_of_mem ht _
 ·have hn:x∉S:=h.not_lt
  let⟨he,hg⟩:=hz x h.s;have hh:=hf x;rw[Io hn,hasDerivAt_iff_isLittleO]
  rw[hg,hasDerivAt_iff_isLittleO] at hh;rw[Io hn];simp only[he,smul_zero,bZ] at hh⊢
  exact(Asymptotics.isBigO_of_le _ (norm_indicator_le_norm_self f)).trans_isLittleO hh
 ·have hn:x∉S:=h.not_gt
  rw[Io hn];apply(hasDerivAt_const x (0:R)).congr_of_eventuallyEq
  exact((isOpen_lt hb Cc).eventually_mem h).m fun t ht=>Io (by grind) _
end
open MeasureTheory
variable[Fintype σ]{ρ:ℝ}{M:σ->σ->ℝ}
variable{LB St:Type*}{ra:St->(Fin 4)->LB}{m:LB->ℝ}{v:LB->σ->ℝ}{d:N}
end FL.FR.Mm
end
open MeasureTheory Filter Topology
open scoped Classical
namespace FL.FR
namespace Fi
variable{LB σ:Type*}{G:Subalgebra ℝ (LB->ℝ)}{Λ:(LB->ℝ)->ℝ}{v:LB->σ->ℝ}
variable[Fintype σ]
variable{w:N->Finset LB}{m:LB->ℝ}{h:N->LB->ℝ}{Q:N->LB->(Polynomial ℝ)}{ρ:ℝ}{d:N}
variable{F:σ->((ℝ×ℝ)->ℝ)->ℝ}
lemma CM{ι}(T:(MvPolynomial (Fin 2) ℝ)→ₗ[R] R)(s:Finset ι)(c:ι->R)
  (q:ι->(MvPolynomial (Fin 2) ℝ)):T (∑k∈s,c k•q k)=∑k∈s,c k*T (q k):=by simp
end Fi
end FL.FR
end
section
open Finset MeasureTheory
open scoped Classical
namespace FL.FR.Section
lemma pv{E}[TopologicalSpace E]{S}
  (hs:IsCompact S)(f:E->R)(hf:Continuous f)
  (hp:∀x∈S,0<f x):∃ε:R,0<ε∧∀x∈S,ε<=f x:=by
 by_cases hn:S.Nonempty
 ·let⟨x,hx,hu⟩:=hs.exists_isMinOn hn hf.continuousOn
  tauto
 ·exact⟨1,oP,fun y hy=>(hn ⟨y,hy⟩).elim⟩
variable{St LB σ:Type*}[Fintype σ]{m h:LB->ℝ}{v:LB->σ->ℝ}{a:St->(Fin 4)->LB}{X:St->ℝ×ℝ}{I:Finset LB}{d R:N}{ρ ε:ℝ}
end FL.FR.Section
end
section
open Finset MeasureTheory Filter Topology
open scoped Classical
namespace FL.FR.TV
variable{C M a ρ ε:ℝ}
variable{ι LB:Type*}{F:Filter ι}{I:ι->Finset LB}{R:ι->N}{m g:LB->ℝ}{h:ι->LB->ℝ}{Q:ι->LB->(Polynomial ℝ)}{Ω:Set (ℝ×ℝ)}{A:ℝ}{φ:(ℝ×ℝ)->ℝ}
variable{Other:Type*}{J:ι->Finset Other}{g' m':Other->ℝ}{h':ι->Other->ℝ}{Q':ι->Other->(Polynomial ℝ)}{B:ℝ}
lemma OI(hc:0<=C)
  (hj:∀ᶠ i in F,0<R i∧(#(J i):ℝ)<=C*R i∧∀j∈J i,|g' j|<=C)
  (W:ι->LB->Other->ℝ)(Y:ι->Other->ℝ)
  (hw:∀ε:ℝ,0<ε->∀ᶠ i in F,∀j∈J i,|(∑l∈I i,W i l j)/(R i:ℝ)-Y i j|<=ε)
  (hy:Filter.Tendsto (fun i=>(∑j∈J i,g' j*Y i j)/(R i:ℝ)) F (𝓝 B)):Filter.Tendsto (fun i=>(∑j∈J i,∑l∈I i,g' j*W i l j)/(R i:ℝ)^2) F (𝓝 B):=by
 refine Sw.Ci hy (C^2) fun ε hε=>?_;filter_upwards[hj,hw ε hε] with i hj' hw'
 simpa[sq,←div_div,←Mu,←Md,←sum_div] using(vg hj'.1 hc hj'.2.1 hε.le hj'.2.2 hw')
end FL.FR.TV
end
section
open Filter Topology MeasureTheory Finset
open scoped Classical
namespace FL.FR.Sw
section
lemma eb{ε}(h:0<ε)(C):∃η:R,0<η∧C*η<=ε:=by
 refine⟨ε/(|C|+1),by positivity,?_⟩
 exact(mulR (by grind)
  (by positivity)).tq (dc _ (by positivity))
variable{ι:Type*}{F:Filter ι}{L a δ:ℝ}{d:N}{J K:N}{ν η:N->N}{ε C:ℝ}{k:N}
end
section
variable{ι:Type*}{F:Filter ι}{L a δ:ℝ}{d:N}
variable{J K N:ℕ}{r t:(Fin 4)}{ν η:ℕ->ℕ}{M C ε:ℝ}{φ:(ℝ×ℝ)->ℝ}
lemma pTB{T U c a b x y u v s}
  (hc:0<=C)(he:0<=ε)(hs:0<=s)
  (hm:|c|<=M)(ha:|a|<=C)(hb:|b|<=C)(hy:|y|<=T)(hu:|u|<=U)
  (h:c≠0->|x-u|<=ε∧|y-v|<=ε):|c*(a*b*x*y*s)-c*(a*u*(b*v))*s|<=M*C^2*(T+U)*ε*s:=by
 have hM:=(An _).t hm;have hT:=(An _).t hy;have hU:=(An _).t hu;by_cases hz:c=0
 ·rw[hz,zero_mul,zero_mul,zero_mul,bf,aZ]
  positivity
 let⟨hx,hv⟩:=h hz
 have hh:|x*y-u*v|<=(T+U)*ε:=by rw[show x*y-u*v=y*(x-u)+u*(y-v) by ring,AM];apply(aA _ _).t;rw[Am,Am];bound
 rw[show c*(a*b*x*y*s)-c*(a*u*(b*v))*s=c*(a*b)*(x*y-u*v)*s by ring,Am,Am,Am,Am,Ao hs,sq,mA (M*(C*C))];bound
variable{k:ℕ}
end
section
variable{L a δ:ℝ}{d:ℕ}{J K:ℕ}{ι:Type*}{F:Filter ι}{N:ℕ}{ν η:ℕ->ℕ}{C ε:ℝ}{k:ℕ}
section
variable{T:Type*}[Fintype T]
lemma fMZ{f c:ι->R}(hf:Filter.Tendsto f F (𝓝 0))(hc:0<=C)
  (hu:∀i,|c i|<=C):Filter.Tendsto (fun i=>c i*f i) F (𝓝 0):=by
 refine toZero C fun e he=>?_
 filter_upwards[hf.abs.ev (gx (show|(0:R)|<e by simpa using he))]
  with i hi
 rw[Am];bound
end
lemma FE{s t e M:R}(hm:|s|<=M)
  (h1:|s-t|<=1)(he:|s-t|<=e):|s^2-t^2|<=(2*M+1)*e:=by
 have ht:|t|<=M+1:=by grind
 rw[sq_sub_sq,Am]
 exact MM (by grind) he (An _)
  (by grind)
lemma fPE{a b s t u e M T W:R}
  (hm:|u|<=M)(hs:|s|<=T)(hb:|b|<=W)
  (ha:|a-b|<=e)(ht:|s-t|<=e):|u*a*s-b*(u*t)|<=M*(T+W)*e:=by
 rw[show u*a*s-b*(u*t)=u*((a-b)*s+b*(s-t)) by ring,Am,mA M];refine MM hm ((aA _ _).t ?_) (An _) (by grind)
 rw[Am,Am]
 exact(Aa (MM ha hs (An _) (by grind))
  (MM hb ht (An _) (by grind))).tq (by ring)
end
variable{ι:Type*}{F:Filter ι}{L a δ:ℝ}{d:N}{J K:N}{ν η:N->N}{ε C:ℝ}{k:N}
end FL.FR.Sw
end
section
open Finset
section
open EuclideanGeometry Filter Topology
open scoped Classical BigOperators
namespace FL.FR
namespace RD
variable{L a δ:ℝ}
namespace AN
variable{q:N->(ℤ×ℤ)}{T:N->N}{r:N->ℝ}
variable{y:(ℝ×ℝ)}
lemma CR{x y e}{a:R}(hy:Filter.Tendsto y (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ) (𝓝 a))
  (he:Filter.Tendsto e (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ) (𝓝 0))(h:∀ᶠ n in (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ),|x n-y n|<=e n):Filter.Tendsto x (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ) (𝓝 a):=by
 have ht:=hy.sub he;have ht':=hy.add he;rw[bZ] at ht;rw[add_zero] at ht'
 apply tendsto_of_tendsto_of_tendsto_of_le_of_le' ht ht'
 ·filter_upwards[h] with n hn
  grind
 ·filter_upwards[h] with n hn
  grind
namespace DW
lemma Fl(s)(hr:Filter.Tendsto r (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ) aT):Filter.Tendsto (fun n=>(⌊s*r n⌋:R)/r n) (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ) (𝓝 s):=by
 apply CR Tc (hr.const_div_atTop 1)
 filter_upwards[hr.ev (eg 0)] with n hn;have he:((⌊s*r n⌋:R)/r n-s)=((⌊s*r n⌋:R)-s*r n)/r n:=by field_simp
 rw[he,av,ao hn]
 exact dd
  (abs_le.2 ⟨by linarith only[Int.lt_floor_add_one (s*r n)],by linarith only[Int.floor_le (s*r n)]⟩) hn.le
end DW
end AN
end RD
lemma eA{α}(f:α->R)
  (h:∀t,{x|f x<=t}.Finite)(E:α->Prop)(he:∃x,E x):∃x,E x∧∀y,E y->f x<=f y:=by
 let⟨x,hx⟩:=he;let W:=(h (f x)).toFinset.filter E;have mem (y:α):y∈W↔f y<=f x∧E y:=by simp[W]
 let⟨z,hz,hh⟩:=W.exists_min_image f (by grind);grind
namespace Pd
variable{R:(ℝ×ℝ)->(ℝ×ℝ)->Prop}{w:(Fin 4)->(ℝ×ℝ)}{m:(Fin 4)->ℝ}
lemma tn{P:(ℝ×ℝ)->Prop}(h:∀ᶠ x in residual (ℝ×ℝ),P x)(t):∀ᶠ x in residual (ℝ×ℝ),P (x+t):=(show Filter.Tendsto (Homeomorph.addRight t) (residual (ℝ×ℝ)) (residual (ℝ×ℝ)) from
  (Homeomorph.addRight t).residual_map_eq.le).ev h
end Pd
namespace Pd
variable{R:(ℝ×ℝ)->(ℝ×ℝ)->Prop}{w:(Fin 4)->(ℝ×ℝ)}{m:(Fin 4)->ℝ}
lemma axl:∃f:Ultrafilter (ℝ×ℝ),(f:Filter (ℝ×ℝ))<=𝓝 0∧(f:Filter (ℝ×ℝ))<=residual (ℝ×ℝ):=by
 have:(𝓝 (0:(ℝ×ℝ)) ⊓ residual (ℝ×ℝ)).NeBot:=by
  apply inf_neBot_iff.2;intro s hs t ht
  exact frequently_iff.1 (mem_closure_iff_frequently.1 ((dense_of_mem_residual ht) 0)) hs
 exact⟨Ultrafilter.of _,(Ultrafilter.of_le _).t inf_le_left,(Ultrafilter.of_le _).t inf_le_right⟩
lemma smL{f:Ultrafilter (ℝ×ℝ)}(hf:(f:Filter (ℝ×ℝ))<=𝓝 0)(x:(ℝ×ℝ)):Filter.Tendsto (fun t=>t+x) f (𝓝 x):=by simpa using(show Filter.Tendsto id (f:Filter (ℝ×ℝ)) (𝓝 0) from tendsto_id.mono_left hf).add_const x
end Pd
namespace Pb
variable{R:(ℝ×ℝ)->(ℝ×ℝ)->Prop}{w:(Fin 4)->(ℝ×ℝ)}{m:(Fin 4)->ℝ}{F:(ℝ×ℝ)->(ℝ×ℝ)}
lemma Tl{x:(ℝ×ℝ)}{a b}(h:a≠b)(hx:x.2=a*x.1)(hy:x.2=b*x.1):x=0:=by
 have he:x.1=0:=by grind
 exact Prod.ext he (by rw[hx,he,mul_zero];rfl)
lemma Rg(x p q)(F:(ℝ×ℝ)->(ℝ×ℝ)):F (x+q+p)-F (x+q)-(F (x+p)-F x)=F (x+p+q)-F (x+p)-(F (x+q)-F x):=by
 rw[add_right_comm x q p];abel
lemma others(i):∃j k:(Fin 4),i≠j∧i≠k∧j≠k:=by
 fin_cases i
 ·trivial
 ·trivial
 ·trivial
 ·trivial
end Pb
end FL.FR
end
open EuclideanGeometry Filter Topology
open scoped Classical BigOperators
namespace FL.FR
namespace Ay
variable{Ω:N->Type*}
lemma eT(P:N->Prop):∀ᶠ n in (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ),P n↔∀ᶠ m in (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ),P m:=by
 by_cases h:∀ᶠ n in (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ),P n
 ·aesop
 ·exact(Ultrafilter.eventually_not.2 h).m (by grind)
end Ay
namespace Ay
lemma aSB(a b:R):|a|<=|b|+|a-b|:=by grind
open TopologicalSpace
variable{Ω:N->Type*}
variable{K:Type*}[TopologicalSpace K][CompactSpace K][T2Space K][SecondCountableTopology K]
end Ay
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
variable{St:Type*}
lemma exchange{α β γ η}(s:Finset α)(t:Finset β)
  (u:Finset γ)(v:Finset η)(f:α->β->γ->η->R):∑a∈s,∑b∈t,∑i∈u,∑j∈v,f a b i j=∑i∈u,∑j∈v,∑a∈s,∑b∈t,f a b i j:=by
 rw[←sum_product' s t,sum_comm];refine Sc rfl fun i _=>?_;rw[sum_comm]
 exact Sc rfl fun j _=>sum_product' s t (fun a b=>f a b i j)
variable{S:N->Finset St}
end
section
variable{St LB:Type*}[DecidableEq LB]{d:N}
lemma Eg(V T:Finset St)(a b:St->LB)(f:LB->LB->ℝ)
  (hf:∀i j,0<=f i j){u:ℝ}(hu:0<=u)
  (ha:∀p∈V,u<=(#(T.filter fun x=>a x=a p):ℝ))
  (hb:∀p∈V,u<=(#(T.filter fun x=>b x=b p):ℝ))
  (hp:∀i j,#(V.filter fun p=>a p=i∧b p=j)<=2):u^2*(∑p∈V,f (a p) (b p))<=2*∑x∈T,∑y∈T,f (a x) (b y):=by
 let R (p:St)(w:St×St):=a p=a w.1∧b p=b w.2;let F (w:St×St):=f (a w.1) (b w.2)
 have he (p:St)(h:p∈V):u^2*f (a p) (b p)<=∑w∈T×ˢ T,if R p w then F w else 0:=by
  rw[←sf]
  have hr:((T×ˢ T).filter (R p))=(T.filter fun x=>a x=a p)×ˢ (T.filter fun y=>b y=b p):=by grind
  have hi:∑w∈(T×ˢ T).filter (R p),F w=∑ _w∈(T×ˢ T).filter (R p),f (a p) (b p):=by
   refine Sc rfl fun w hw=>?_
   grind
  rw[hi,sK,nE,hr,Cr,cM,sq];exact mulR (MM (ha _ h) (hb _ h) hu (by positivity)) (hf _ _)
 rw[Mu];apply(su he).t;rw[sum_comm,←sum_product' T T,Mu];refine su fun w _=>?_;rw[←sf,sK,nE]
 exact mulR (by exact_mod_cast hp (a w.1) (b w.2)) (hf _ _)
variable{V T:Finset St}{a:St->(Fin 4)->LB}{u:ℝ}
end
variable{d:N}{a L:ℝ}{m:(Fin 4)->ℝ}
lemma sW{u v t x y z}(hu:a<=|u|)(hv:|v|<=2*L)(ht:|t|<=2*L)
  (hx:0<=x)(he:u*x+v*y+t*z=0):a*x<=2*L*(|y|+|z|):=by
 calc
  _<=|u| *x:=mulR hu hx
  _=|v*y+t*z|:=by rw[←Ao hx,←Am,show u*x=-(v*y+t*z) by grind,abs_neg]
  _<=|v*y|+|t*z|:=aA _ _
  _<=_:=by rw[Am,Am,MD];bound
lemma thS(x y z:R):(|x|+|y|+|z|)^2<=3*(x^2+y^2+z^2):=by
 nlinarith only[sN (|x|-|y|),sN (|y|-|z|),sN (|z|-|x|),sa x,sa y,sa z]
lemma fvS(x y z u v:R):(2*(|x|+|y|+|z|)+|u|+|v|)^2<=36*(x^2+y^2+z^2+u^2+v^2):=by
 have hh:=thS (2*(|x|+|y|+|z|)) u v;rw[Ao (by positivity:0<=2*(|x|+|y|+|z|))] at hh
 linarith only[hh,thS x y z,sN u,sN v]
variable{St LB:Type*}{V T:Finset St}{ra:St->(Fin 4)->LB}{u:ℝ}[DecidableEq LB]
end FL.FR.Sw.Dimension
end
open MeasureTheory Finset
open scoped Classical
end
section
open Filter Topology
section
open MeasureTheory Finset
open scoped Classical
namespace FL.FR.Sw
lemma qdC(a b c)
  (h:∀t:R,|t|<1->a+t*b+t^2*c=0):a=0∧b=0∧c=0:=by
 have h0:=h 0 (by norm_num);have h1:=h (1/2) (by norm_num);have h2:=h (-1/2) (by norm_num);grind
variable{ι:Type*}{F:Filter ι}{L a δ:ℝ}{d:N}{J K:N}{ν η:N->N}{ε C:ℝ}{k:N}
end FL.FR.Sw
end
open Finset
open scoped Classical
end
section
open scoped Classical IntermediateField.algebraAdjoinAdjoin
namespace FL
variable{L:Type*}[Field L][CharZero L]
lemma smt(S:Set L):Algebra.FormallySmooth (Algebra.adjoin ℚ S) L:=by
 let R:=Algebra.adjoin ℚ S
 let K:=IntermediateField.adjoin ℚ S
 have:Algebra.FormallySmooth R K:=Algebra.FormallySmooth.of_isLocalization (nonZeroDivisors R)
 have:Algebra.FormallySmooth K L:=by
  let⟨B,hB⟩:=exists_isTranscendenceBasis K L;have:=hB.isAlgebraic_field
  exact Algebra.FormallySmooth.of_algebraicIndependent_of_isSeparable hB.1
 exact Algebra.FormallySmooth.comp R K L
open TrivSqZeroExt in
lemma liD (R : Subalgebra ℚ L)
    [Algebra.FormallySmooth R L] (φ : R →ₐ[ℚ] TrivSqZeroExt L L)
    (hφ : ∀ a : R, (φ a).fst = (a : L)) :
    ∃ D : Derivation ℚ L L, ∀ a : R, D a = (φ a).snd := by
  let _:=φ.toRingHom.toAlgebra
  let g : TrivSqZeroExt L L →ₐ[R] L :=
    { (fstHom ℚ L L).toRingHom with commutes' := hφ }
  have hg : SJ g := fun x => ⟨inl x, rfl⟩;have hk : IsNilpotent (RingHom.ker g) := ⟨2, kerIdeal_sq L L⟩
  let F := Algebra.FormallySmooth.liftOfSurjective (AlgHom.id R L) g hg hk
  have hF (x : L) : (F x).fst = x :=
    Algebra.FormallySmooth.liftOfSurjective_apply (AlgHom.id R L) g hg hk x
  let d : L →ₗ[ℚ] L :=
    ((sndHom L L).toAddMonoidHom.comp F.toRingHom.toAddMonoidHom).toRatLinearMap
  have h1 : d 1 = 0 := by change (F 1).snd = 0;simp
  have hm (x y : L) : d (x * y) = x • d y + y • d x := by
    change (F (x * y)).snd = x • (F y).snd + y • (F x).snd;rw [map_mul, snd_mul, hF, hF, op_smul_eq_smul]
  refine ⟨⟨d,h1,hm⟩, fun a => ?_⟩;change (F (algebraMap R L a)).snd = (φ a).snd;rw [F.commutes];rfl
lemma eD{ι}{v}
  (hv:AlgebraicIndependent ℚ v)(f:ι->L):∃D:Derivation ℚ L L,∀i,D (v i)=f i:=by
 let R:=Algebra.adjoin ℚ (Set.range v);have:Algebra.FormallySmooth R L:=smt _
 let M:ι->TrivSqZeroExt L L:=fun i=>⟨v i,f i⟩
 let H:MvPolynomial ι ℚ→ₐ[ℚ] TrivSqZeroExt L L:=MvPolynomial.aeval M
 let φ:=H.comp hv.aevalEquiv.symm.toAlgHom;have hX (i:ι):H (MvPolynomial.X i)=M i:=MvPolynomial.aeval_X M i
 have hH:(TrivSqZeroExt.fstHom ℚ L L).comp H=MvPolynomial.aeval v:=by aesop
 have hφ (a:R):(φ a).fst=(a:L):=by
  obtain⟨p,rfl⟩:=hv.aevalEquiv.surjective a
  change(H (hv.aevalEquiv.symm (hv.aevalEquiv p))).fst=_
  rw[AlgEquiv.symm_apply_apply,hv.aevalEquiv_apply_coe];exact DFunLike.congr_fun hH p
 let⟨D,hD⟩:=liD R φ hφ;refine⟨D,fun i=>?_⟩;have hi:=hD (hv.aevalEquiv (MvPolynomial.X i));aesop
lemma aO{x}(h:∀D:Derivation ℚ L L,D x=0):IA ℚ x:=by
 by_contra ht
 have ha:AlgebraicIndependent ℚ (fun _:Unit=>x):=algebraicIndependent_unique_type_iff.2 ht
 let⟨D,hD⟩:=eD ha (fun _=>1);exact zO ((h D).s.t (hD ()))
end FL
end
section
open Filter Topology
section
open scoped Classical
namespace FL
namespace Correction
variable{E F G:Type*}[NA E][NormedSpace ℝ E][NA F][NormedSpace ℝ F][NA G][NormedSpace ℝ G]
lemma dv(D:E→ₗ[ℝ] F):∃R:F→ₗ[ℝ] E,∀e,D (R (D e))=D e:=by
 have⟨A,hA⟩:=D.rangeRestrict.exists_rightInverse_of_surjective (by simp)
 have⟨B,hB⟩:=D.range.subtype.exists_leftInverse_of_injective (by simp);refine⟨A.comp B,fun e=>?_⟩
 have hh:B (D e)=D.rangeRestrict e:=LinearMap.congr_fun hB (D.rangeRestrict e);rw[LinearMap.comp_apply,hh]
 exact cA Subtype.val (LinearMap.congr_fun hA (D.rangeRestrict e))
variable[FD ℝ E]{ι:Type*}{l:Filter ι}
lemma OL(A:ι->E→ₗ[R] E)(h:∀e,Filter.Tendsto (fun n=>A n e) l (𝓝 e)):Filter.Tendsto (fun n=>(A n).toContinuousLinearMap) l (𝓝 (1:E→L[R] E)):=by
 let b:=Module.finBasis R E
 let Φ:(Fin (Module.finrank R E)->E)→ₗ[R](E→L[R] E):=LinearMap.toContinuousLinearMap.toLinearMap.comp (b.constr R).toLinearMap
 have he (f:E→ₗ[R] E):Φ (fun i=>f (b i))=f.toContinuousLinearMap:=by
  change LinearMap.toContinuousLinearMap (b.constr R _)=_;rw[b.constr_self]
 have hid:Φ b=1:=he LinearMap.id;have hh:=tendsto_pi_nhds.2 fun i=>h (b i)
 have ht:=(Φ.continuous_of_finiteDimensional.tendsto b).cp hh;simpa[CD,he,hid] using ht
lemma sNI(A:ι->E→ₗ[R] E)(h:∀e,Filter.Tendsto (fun n=>A n e) l (𝓝 e))
  (v)(u:E)(hv:Filter.Tendsto v l (𝓝 u)):∃w:ι->E,Filter.Tendsto w l (𝓝 u)∧∀ᶠ n in l,A n (w n)=v n:=by
 let:CompleteSpace E:=FD.complete R E;let B (n):=(A n).toContinuousLinearMap;have hb:=OL A h
 have hu:=hb.ev (Units.isOpen.eventually_mem isUnit_one)
 have hi:Filter.Tendsto (fun n=>Ring.inverse (B n)) l (𝓝 1):=by
  have hc:ContinuousAt Ring.inverse (1:E→L[R] E):=NormedRing.inverse_continuousAt (1:(E→L[R] E)ˣ)
  simpa only[CD,Ring.inverse_one] using hc.tendsto.cp hb
 have happ:Continuous (fun p:(E→L[R] E)×E=>p.1 p.2):=(by fun_prop)
 refine⟨fun n=>Ring.inverse (B n) (v n),(happ.tendsto _).cp (hi.prodMk_nhds hv),?_⟩
 filter_upwards[hu] with n hn;change(B n*Ring.inverse (B n)) (v n)=v n
 rw[Ring.mul_inverse_cancel _ hn,one_apply_eq_self]
variable[FD ℝ G]
lemma kerLift(D:E→ₗ[ℝ] G)(J:F→ₗ[ℝ] E)(h:D.ker<=J.range)
  (A:ι->E→ₗ[ℝ] G)(B:ι->F→ₗ[ℝ] E)
  (ha:∀x,Filter.Tendsto (fun n=>A n x) l (𝓝 (D x)))
  (hb:∀x,Filter.Tendsto (fun n=>B n x) l (𝓝 (J x)))
  (hc:∀ᶠ n in l,∀z,A n (B n z)=0)
  (x:ι->E)(hx:Filter.Tendsto x l (𝓝 0))(hg:∀ᶠ n in l,A n (x n)=0):∃z:ι->F,Filter.Tendsto z l (𝓝 0)∧∀ᶠ n in l,B n (z n)=x n:=by
 obtain⟨R,Q,hR,hQ⟩:∃(R:G→ₗ[ℝ] E)(Q:E→ₗ[ℝ] F),(∀e,D (R (D e))=D e)∧∀e,R (D e)+J (Q e)=e:=by
  let⟨R,hR⟩:=dv D
  let⟨K,hK⟩:=dv J;refine⟨R,K.comp (LinearMap.id-R.comp D),hR,fun e=>?_⟩
  have hm:e-R (D e)∈D.ker:=LinearMap.mem_ker.2 (by rw[mS,hR,bf]);let⟨u,hu⟩:=h hm
  change R (D e)+J (K (e-R (D e)))=e;grind
 let W (n):=R.comp D+(B n).comp Q
 have hw (e):Filter.Tendsto (fun n=>W n e) l (𝓝 e):=by have ht:=(Tc (x:=R (D e))).add (hb (Q e));rw[hQ] at ht;exact ht
 let⟨y,hy,hy'⟩:=sNI W hw x 0 hx;let Z (n):=LinearMap.id+(A n-D).comp R
 have hz (v:G):Filter.Tendsto (fun n=>Z n v) l (𝓝 v):=by
  have ht:=(Tc (x:=v)).add ((ha (R v)).sub (Tc (x:=D (R v))))
  rw[bf,add_zero] at ht;exact ht
 have hq:Filter.Tendsto (fun n=>Q (y n)) l (𝓝 0):=by
  simpa only[map_zero,CD] using
   (Q.continuous_of_finiteDimensional.tendsto _).cp hy
 have hi:∀ᶠ n in l,Ij (Z n):=by
  let:CompleteSpace G:=FD.complete ℝ G
  have ht:=(OL Z hz).ev (Units.isOpen.eventually_mem isUnit_one);filter_upwards[ht] with n hn;intro a b he
  let C:=(Z n).toContinuousLinearMap;have hi:=cA (fun g:G=>Ring.inverse C g) he
  change(Ring.inverse C*C) a=(Ring.inverse C*C) b at hi
  rwa[Ring.inverse_mul_cancel C hn,one_apply_eq_self,one_apply_eq_self] at hi
 refine⟨fun n=>Q (y n),hq,?_⟩;filter_upwards[hi,hy',hc,hg] with n hin he hb' hx'
 have hz:D (y n)=0:=by
  apply hin;rw[map_zero,←hx',←he]
  simp only[W,Z,LinearMap.add_apply,LinearMap.comp_apply,LinearMap.id_apply,LinearMap.sub_apply,hR,map_add,hb']
  abel
 simpa only[W,LinearMap.add_apply,LinearMap.comp_apply,hz,map_zero,za] using he
end Correction
end FL
end
open Finset EuclideanGeometry
open scoped Classical
namespace FL
namespace FR
variable{L a δ:ℝ}
variable{St LB:Type*}[Fintype St][Fintype LB]{ra:St->(Fin 4)->LB}{X:St->ℝ×ℝ}{m h:LB->ℝ}
lemma Gb:∃f:N->R,∀r:R,IA ℚ r↔∃k,f k=r:=by
 let V:={r:R|IA ℚ r}
 have hi:Ij (fun p:Polynomial ℚ=>(p.toFinsupp.coeff:N→₀ ℚ)):=by intro p q he;aesop
 let:Countable (Polynomial ℚ):=hi.countable
 have hv:V.Countable:=by
  refine Set.Countable.mono (s₂:=⋃p:Polynomial ℚ,{r:R|r∈p.aroots R}) ?_ (Set.countable_iUnion fun p=>?_)
  ·rintro r ⟨p,hp,h⟩
   aesop
  ·exact(p.aroots R).finite_toSet.countable
 let⟨f,hf⟩:=hv.exists_eq_range ⟨0,aO (fun _=>by simp)⟩;exact⟨f,fun r=>show r∈V↔r∈Set.range f by rw[hf]⟩
end FR
open FR
end FL
end
open Finset
open Filter
section
open scoped Classical Pointwise
namespace FL.Additive
variable{G:Type*}[AddCommGroup G][DecidableEq G]{X Y Z A B:Finset G}{n k:N}{ε γ δ K:ℝ}
lemma Fv(ha:A.Nonempty)(hK:1<=K)(h:(#(A-A):R)<=K*#A)
  (l)(j:Fin l):∃F:Finset G,#F<=⌈K^l⌉₊∧∀x:A,∃t:F,j.1•x.1-t.1∈A-A:=by
 have hn:(0:R)<#A:=by positivity
 have hp:=NNRat.cast_mono (K:=R) (pluennecke_ruzsa_inequality_nsmul_sub ha A (j.1+1));push_cast at hp
 obtain⟨F,_,hf,hs⟩:=ruzsa_covering_add ha (by
  rw[←succ_nsmul]
  exact hp.t (mulR
   ((Pw (by positivity) ((Di hn).2 h) _).t (pow_le_pow_right₀ hK j.2))
    hn.le))
 refine⟨F,Cl.1 (hf.t (lC _)),?_⟩;intro x;let⟨t,ht,u,hu,hu'⟩:=mem_add.1 (hs (nsmul_mem_nsmul x.2))
 exact⟨⟨t,ht⟩,by simp[←hu',af];exact hu⟩
lemma pD{x y t}(hx:x-t∈A-A)(hy:y-t∈A-A):x-y∈(2:N)•A-(2:N)•A:=by
 let⟨a,ha,b,hb,hx⟩:=mem_sub.1 hx
 let⟨c,hc,d,hd,hy⟩:=mem_sub.1 hy;rw[two_nsmul]
 refine mem_sub.2 ⟨_,mem_add.2 ⟨_,ha,_,hd,rfl⟩,_,mem_add.2 ⟨_,hc,_,hb,rfl⟩,?_⟩;grind
end FL.Additive
end
section
open EuclideanGeometry Erdos102
open scoped Classical
namespace FL
namespace FR
variable{k:N}{a L δ:ℝ}{St LB:Type*}{A:St->(Fin 4)->LB}{X:St->ℝ×ℝ}{m h:LB->ℝ}{R:LB->(ℝ×ℝ²)}
namespace Infinity
section
variable{u v t x y z r:ℝ}{a b c d:(ℝ×ℝ²)}
section
variable(hv:v≠0)(hw:1-u≠0)(hx:x≠0)(hy:y≠0)(hz:z≠0)(hr:u*(1-v)/(v*(1-u))=r)
include hv hw hx hy hz hr
lemma thi
  (he:(1-v)*x+v*y=0)(hh:z=(1-u)*x+u*y)
  (h:c=(1-u)•a+u•b):x⁻¹•a+(-r)•(y⁻¹•b)=(1-r)•(z⁻¹•c):=by
 have hc:u*y=-r*((1-u)*x):=by have:=(dQ (mz hv hw)).1 hr;grind
 have hz':z=(1-r)*((1-u)*x):=by rw[hh,hc];ring
 have h0:(1-r)*z⁻¹*(1-u)=x⁻¹:=by grind
 have h1:(1-r)*z⁻¹*u=-r*y⁻¹:=by grind
 rw[h,sS,sS,smul_add,sS,sS,h0,h1]
lemma first
  (he:y=u*x)(hh:z=v*x)
  (h:c=(1-u)•a+u•b)(h':d=(1-v)•a+v•b):z⁻¹•d+(-r)•(y⁻¹•c)=(1-r)•(x⁻¹•b):=by
 have h0:z⁻¹*(1-v)=r*y⁻¹*(1-u):=by have:=(dQ (mz hv hw)).1 hr;grind
 have h1:z⁻¹*v=x⁻¹:=by grind
 have h2:y⁻¹*u=x⁻¹:=by grind
 rw[h,h',smul_add,smul_add,sS,sS,sS,sS,h0,h1,h2]
 module
end
end
variable{E:Finset St}{P:Finset ℝ²}{y:LB->ℝ}{w:(Fin 4)}{r:ℝ}
end Infinity
end FR
end FL
end
section
open Topology EuclideanGeometry
open scoped Classical
namespace FL.FR
section
variable{L a δ:ℝ}{d:N}
section
variable{ν:N->N}{k J:N}{r:ℝ}
section
lemma br{x y:R}(hx:x=0∨x=1)(hy:y=0∨y=1)(h:|x-y|<1):x=y:=by aesop
lemma SQ{γ}(hγ:0<γ){M}(hm:0<M):∃ε:R,0<ε∧∀n:N,ε*((M*n:N):R)^2=γ*(n:R)^2:=by
 refine⟨γ/(M:R)^2,by positivity,fun n=>?_⟩;rw[cM,mw,←mA,divC _ (by positivity)]
lemma gro{M}(hm:0<M):Filter.Tendsto (fun n=>M*n) (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ) aT:=tendsto_atTop_mono (fun n=>np n hm) (tendsto_id.mono_left Ay.UL)
end
variable{f y:((Fin d->ℝ)→ₗ[ℝ] ℝ)}
variable{q:N->(ℤ×ℤ)}
lemma wC(f:((Fin d->ℝ)→ₗ[ℝ] ℝ)):Continuous f:=(by fun_prop)
lemma Bt{u}{a:R}(h:Filter.Tendsto u (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ) (𝓝 a))
  (hb:∀ᶠ n in (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ),u n=0∨u n=1):(a=0∨a=1)∧∀ᶠ n in (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ),u n=a:=by
 rcases Ultrafilter.eventually_or.1 hb with ha|ha
 ·have he:=lU h (Tc.congr' (ha.m fun _ h=>h.s))
  grind
 ·have he:=lU h (Tc.congr' (ha.m fun _ h=>h.s))
  grind
end
variable{ν:N->N}{k J:N}{r:ℝ}
open MeasureTheory
variable{ι:Type*}{F:Filter ι}{K:N}{ε t b:ℝ}
variable{f:((Fin d->ℝ)→ₗ[ℝ] ℝ)}
end
namespace Refit
variable{E F W:Type*}[NA E][NormedSpace ℝ E][NA F][NormedSpace ℝ F][AddCommGroup W][Module ℝ W]{ι:Type*}{l:Filter ι}[FD ℝ E][FD ℝ W][FD ℝ F]
lemma prss(D:E→ₗ[ℝ] F)(J:W→ₗ[ℝ] E)(h:D.ker<=J.range)
  (A:ι->E→ₗ[ℝ] F)(ha:∀x,Filter.Tendsto (fun n=>A n x) l (𝓝 (D x)))
  (B:ι->W→ₗ[ℝ] E)
  (hb:∀ᶠ n in l,Ij (B n)∧(B n).range<=(A n).ker)
  {x:E}(hx:x∈D.ker):∃z:ι->E,Filter.Tendsto z l (𝓝 x)∧∀ᶠ n in l,z n∈(A n).ker:=by
 obtain⟨R,Q,hQ⟩:∃(R:F→ₗ[ℝ] E)(Q:E→ₗ[ℝ] W),∀e,R (D e)+J (Q e)=e:=by
  let⟨R,hR⟩:=Correction.dv D
  let⟨A,hA⟩:=J.rangeRestrict.exists_rightInverse_of_surjective (by simp)
  have he (e):((LinearMap.id:E→ₗ[ℝ] E)-R.comp D) e∈J.range:=h (LinearMap.mem_ker.2 (by
    rw[LinearMap.sub_apply,LinearMap.id_apply,LinearMap.comp_apply,mS,hR,bf]))
  refine⟨R,A.comp (((LinearMap.id:E→ₗ[ℝ] E)-R.comp D).codRestrict J.range he),fun e=>?_⟩
  exact(cA (R (D e)+·) (cA Subtype.val (LinearMap.congr_fun hA (⟨_,he e⟩)))).t (add_sub_cancel _ _)
 let T (n):=R.comp (A n)+J.comp Q
 have hh (e):Filter.Tendsto (fun n=>T n e) l (𝓝 e):=by
  have hu:=((R.continuous_of_finiteDimensional.tendsto _).cp (ha e)).add_const (J (Q e));rw[hQ] at hu
  exact hu
 obtain⟨z,hz,he⟩:=Correction.sNI T hh (fun _=>x) x Tc;refine⟨z,hz,?_⟩;obtain⟨y,hy⟩:=h hx
 filter_upwards[hb,he,(show ∀ᶠ n in l,Ij (T n) from by
  let:CompleteSpace E:=FD.complete ℝ E
  filter_upwards[((Correction.OL T hh).ev (Units.isOpen.eventually_mem isUnit_one))] with n hn;intro a b he
  let C:=(T n).toContinuousLinearMap;have hi:=cA (fun g:E=>Ring.inverse C g) he
  change(Ring.inverse C*C) a=(Ring.inverse C*C) b at hi
  rwa[Ring.inverse_mul_cancel C hn,one_apply_eq_self,one_apply_eq_self] at hi)] with n hn he' hi
 have hc (w):T n (B n w)=J (Q (B n w)):=by
  have hk:=LinearMap.mem_ker.1 (hn.2 ⟨w,rfl⟩)
  simp[T,LinearMap.add_apply,LinearMap.comp_apply,hk,map_zero,za]
 have hin:Ij (Q.comp (B n)):=by intro w w' hw;exact hn.1 (hi ((hc w).t ((cA J hw).t (hc w').s)))
 obtain⟨w,hw⟩:=LinearMap.injective_iff_surjective.1 hin y
 have hw':=hi ((hc w).t
  ((cA J hw).t (hy.t he'.s)))
 exact hn.2 ⟨w,hw'⟩
end Refit
section
variable{St LB:Type*}{A:St->(Fin 4)->LB}{X:St->ℝ×ℝ}{m h:LB->ℝ}{E:Type*}[AddCommGroup E][Module ℝ E]
open Module
lemma der(D:(Derivation ℚ ℝ ℝ)){z}(hz:IA ℚ z):D z=0:=by
 have he:=D.map_aeval (minpoly ℚ z) z
 rw[minpoly.aeval,D.map_zero,sQ] at he
 exact(mul_eq_zero.1 he.s).resolve_left ((minpoly.irreducible hz.isIntegral).separable.aeval_derivative_ne_zero
  (by simp))
variable[FD ℝ E][Fintype LB]{x:LB->E}
variable[Fintype St]
end
section
variable{L a δ:ℝ}{d:N}{ν:N->N}{k J:N}{r:ℝ}
open MeasureTheory
variable{ι:Type*}{F:Filter ι}{K:N}{ε t b:ℝ}
variable{f:((Fin d->ℝ)→ₗ[ℝ] ℝ)}
variable{η:ℕ->ℕ}{N:ℕ}
namespace Sw
variable{M C:ℝ}{i j:(Fin 4)}
variable{m n R:ℕ}
variable{p q z:(ℤ×ℤ)}{X Y':Finset (ℤ×ℤ)}{a₁:Bool}
section
variable{g:(ℤ×ℤ)->Prop}{T₀:ℕ}
lemma ovL(hb:0<b)(hr:0<R)(hm:m<=2*R)
  (hx:b*(R:ℝ)^2<=#X):b/16*(R:ℝ)^2+b/16*(m:ℝ)^2<#X:=by
 have hn:(m:ℝ)^2<=(2*(R:ℝ))^2:=by gcongr;exact_mod_cast hm
 have hp:0<b*(R:ℝ)^2:=by positivity
 nlinarith
end
variable{T₀ U₀:ℕ}{j₀:ℕ->ℕ}
end Sw
end
namespace Atlas
open Module NumberField
variable{E:Type*}[NA E][NormedSpace ℝ E]{K:IntermediateField ℚ ℝ}{a b d t ε:ℝ}{α:Type*}{x:α->E}{U V:Finset ℝ}{X Y:Finset α}
lemma projection(K:IntermediateField ℚ R):∃g:R→ₗ[K] K,∀u:K,g u=u:=by
 let⟨g,hg⟩:=(Algebra.linearMap K R).exists_leftInverse_of_injective
  (LinearMap.ker_eq_bot.2 (fun x y h=>Subtype.ext h))
 exact⟨g,fun u=>DFunLike.congr_fun hg u⟩
variable{C D A:(E≃ₗ[ℝ](Fin (finrank ℝ E)->ℝ))}{u w:E}{s:α->ℝ}
lemma ey(C:(E≃ₗ[ℝ](Fin (finrank ℝ E)->ℝ)))(hu:u≠0):∃i,C u i≠0:=by by_contra! h;exact hu (C.injective (by rw[map_zero];exact funext h))
variable{v:AbsoluteValue K ℝ}{M N:ℝ}{B:Basis ((Fin (finrank ℝ E))) ℝ E}
end Atlas
end FL.FR
end
section
open EuclideanGeometry Erdos102
open scoped Classical Pointwise
namespace FL.Hm
section
variable{ι:Type*}{E D:Finset ι}{a b c:ι->(ℝ×ℝ²)}{s t p q:ι->ℝ}{P:Finset ℝ²}{F:Finset ℝ}
lemma gE{u v w s t:R}{a b c:(ℝ×ℝ²)}(hu:u≠0)(hw:w≠0)
  (hs:s≠0)(ht:t≠0)(he:a+u•b=v•c):s•a+(w/u/s)⁻¹•(w•b)=((w/u/s)⁻¹*(w/u*v/t))•(t•c):=by
 have h1:(w/u/s)⁻¹*w=s*u:=by field_simp
 have h2:(w/u/s)⁻¹*(w/u*v/t)*t=s*v:=by field_simp
 rw[sS,sS,h1,h2,←sS,←sS,←smul_add,he]
end
open NumberField Height
variable{F:Type*}[Field F][NumberField F]{C:ℝ}{S:Finset (FinitePlace F)}{ι:Type*}{E:Finset ι}{a b c:ι->(ℝ×ℝ²)}{p q:ι->F}{δ:ℝ}
end FL.Hm
end
open Topology EuclideanGeometry
open scoped Classical
end
noncomputable section
lemma Eq.te:type_of% @Eq.trans_le:=@Eq.trans_le
lemma Ne.s:type_of% @Ne.symm:=@Ne.symm
open _root_ renaming abs_sub_comm → aB,
 abs_sub_le → Al,
 mul_div_cancel₀ → MD,
 sub_zero → SZ,
 mul_comm → mc,
 mul_div_assoc → Md,
 one_mul → om,
 mul_pos → Mp,
 sub_self → Sb,
 dist_zero_right → dz,
 lt_of_lt_of_le → oL,
 continuous_const → Cc,
 le_abs_self → La,
 tendsto_nhds_unique → Tq,
 div_eq_mul_inv → dm,
 abs_zero → Az,
 abs_div → Ad,
 abs_add_le → Aa,
 zero_add → za,
 mul_ne_zero → Mz,
 congrFun → cG,
 add_sub_cancel_left → aS,
 le_of_sq_le_sq → lQ,
 min_le_right → mr,
 pow_ne_zero → pZ,
 mul_one → mo,
 abs_sub → As,
 pi_norm_le_iff_of_nonneg → pN,
 if_neg → If,
 tendsto_finsetSum → tf,
 min_le_left → Ml,
 le_of_eq → lq,
 map_smul → Mm,
 sub_div → Sd,
 one_ne_zero → oz,
 add_mul → AM,
 mul_sub → Ms,
 div_lt_iff₀ → DI,
 add_sub_cancel_right → Ac,
 squeeze_zero → Sq,
 lt_of_not_ge → LN,
 one_pos → oP,
 sq_abs → sQ,
 le_of_lt → Ll,
 add_comm → AC,
 zero_ne_one → zN,
 map_sub → mb,
 le_antisymm → lA,
 continuous_apply → nt,
 mul_add → MA,
 mul_right_comm → ug,
 add_nonneg → an,
 pow_succ' → ps,
 div_nonneg → dN,
 half_lt_self → Hs,
 pow_succ → pw,
 sq_pos_of_ne_zero → po,
 mul_self_nonneg → MN,
 sq_pos_of_pos → So,
 sub_eq_add_neg → se,
 mul_inv_cancel → iC,
 HasDerivAt → HA,
 le_mul_of_one_le_right → lR,
 zero_div → zd,
 max_eq_left → mQ,
 sub_mul → sm
open Nat renaming cast_mul → CM,
 le_of_lt_succ → nL,
 lt_succ_of_le → nS,
 zero_le → nZ,
 le_mul_of_pos_left → np
open Real renaming dist_eq → de,
 sq_sqrt → SQ
open Metric renaming mem_closedBall → Mb,
 closedBall → cB
open Finset renaming mul_sum → MS,
 mem_insert_self → Mi,
 expect_add_distrib → Ed,
 expect_sub_distrib → ed,
 sum_apply → sa,
 induction_on → iu,
 expect_congr → Ec,
 sum_mul → Sm,
 card_range → cr,
 expect_nonneg → EN,
 abs_expect_le → Ae,
 mul_expect → Mx
open Function renaming comp_apply → Cy,
 iterate_succ_apply' → Iy,
 iterate_succ_apply → iy,
 uncurry → uC
open Set renaming mem_univ → Mu,
 indicator_of_notMem → Io
open Fintype renaming card_fin → cf,
 expect_const → eK
open MeasureTheory renaming integral_pos_of_integrable_nonneg_nonzero → Ip,
 setIntegral_eq_integral_of_forall_compl_eq_zero → IZ
open _root_ renaming mul_le_mul_of_nonneg_right → mulR,
 mul_le_mul_of_nonneg_left → mulL,
 abs_nonneg → An,
 add_le_add → aA,
 tendsto_const_nhds → tN,
 smul_eq_mul → sE,
 mul_nonneg → mn,
 div_le_div_of_nonneg_right → DO,
 le_trans → ln,
 sq_nonneg → sP,
 div_le_iff₀ → di,
 le_add_of_nonneg_right → Lh,
 le_add_of_nonneg_left → LA,
 nsmul_eq_mul → nm,
 div_mul_cancel₀ → divC,
 abs_of_nonneg → ao,
 congrArg → cA,
 NormedAddCommGroup → Nc,
 le_max_left → Lx,
 le_max_right → LX,
 half_pos → Hp,
 abs_mul → Am,
 mul_assoc → ma,
 FiniteDimensional → FD,
 zero_le_one → zo,
 abs_of_pos → bO,
 lt_of_le_of_lt → Lo,
 le_of_not_gt → Lg,
 div_mul_eq_mul_div → du,
 mul_left_comm → ml,
 isCompact_closedBall → iB,
 mul_le_mul → mM
open Function renaming Surjective → Sj
open Real renaming norm_eq_abs → na
open Finset renaming mem_filter → mf,
 mem_union_left → MU,
 mem_union_right → ur,
 card_le_card → Cl,
 sum_congr → um,
 sum_le_sum → Su,
 expect_le_expect → EL,
 expect_eq_sum_div_card → ee,
 sum_const → sK,
 sum_sub_distrib → SD,
 sum_add_distrib → Sa,
 sum_le_sum_of_subset_of_nonneg → SO
open Filter renaming eventually_all_finite → eF,
 atTop → aT
open MeasureTheory renaming Integrable → iG
open Finset
open scoped Classical BigOperators
namespace Planar.Average
section
variable{α:Type*}
lemma Sx{S:Finset α}(hs:S.Nonempty)(f:α->ℝ):(𝔼 x∈S,f x)^2<=𝔼 x∈S,(f x)^2:=by
 let a:=𝔼 x∈S,f x
 let ht:𝔼 x∈S,(2*a*f x-a^2)<=𝔼 x∈S,(f x)^2:=EL fun x _=>by nlinarith[sP (f x-a)]
 rw[ed,←Mx,expect_const hs] at ht
 unfold a at ht
 linarith
end
set_option maxHeartbeats 2600000 in
lemma timeAverages (α:Type*) :
  let shift(π:Equiv.Perm α)(m:ℕ)(f:α->ℝ)(x:α):ℝ:=𝔼 k∈range m,f ((π^k) x)
  let maximal(π:Equiv.Perm α)(K:ℕ)(f:α->ℝ)(x:α):ℝ:=(range (K+1)).sup' (nonempty_range_iff.2 (by omega)) (fun m=>shift π m f x)
  (((((∀(π:Equiv.Perm α)(m:ℕ)(f:α->ℝ)(x:α),shift π m f x=(∑k∈range m,f ((π^k) x))/m) ∧
  (∀(π:Equiv.Perm α)(f:α->ℝ)(x:α),shift π 0 f x=0)) ∧
  ((∀(π:Equiv.Perm α)(m:ℕ)(f:α→ℝ)(x:α),|shift π m f x|<=shift π m (fun y=>|f y|) x) ∧
  (∀(π:Equiv.Perm α)(m:ℕ)(f g:α→ℝ)(x:α),shift π m (fun y=>f y-g y) x=shift π m f x-shift π m g x))) ∧
  (((∀(π:Equiv.Perm α)(m:ℕ){f g:α→ℝ}(_:∀x,f x<=g x)(x:α),shift π m f x<=shift π m g x) ∧
  (∀(π:Equiv.Perm α)(m:ℕ){f:α→ℝ}(_:∀x,0<=f x)(x:α),0<=shift π m f x)) ∧
  ((∀(π:Equiv.Perm α)(m:ℕ){f:α→ℝ}{M:ℝ}(_:0<=M)(_:∀x,|f x|<=M)(x:α),|shift π m f x|<=M) ∧
  (∀[Fintype α](π:Equiv.Perm α){m:ℕ}(_:0< m)(f:α->ℝ),𝔼 x,|shift π m f x|<=𝔼 x,|f x|)))) ∧
  ((((∀(π:Equiv.Perm α){m K:ℕ}(_:m<=K)(f:α->ℝ)(x:α),shift π m f x<=maximal π K f x) ∧
  (∀(π:Equiv.Perm α)(K:ℕ)(f:α->ℝ)(x:α),0<=maximal π K f x)) ∧
  ((∀[Fintype α](π:Equiv.Perm α)(K:ℕ){f:α->ℝ}(_:∀x,0<=f x){t:ℝ}(_:0<t),(𝔼 x,if t< maximal π K f x then t else 0)<=𝔼 x,f x) ∧
  (∀[Fintype α][Nonempty α](π:Equiv.Perm α)(K:ℕ){f:α->ℝ}{M t:ℝ}(_:0<=M)(_:∀x,0<=f x)(_:∀x,f x<=M)(_:0<t),𝔼 x,maximal π K f x<=t+M/t*𝔼 x,f x))) ∧
  (((∀(π:Equiv.Perm α)(m:ℕ){f:α->ℝ}{M:ℝ}(_:∀x,|f x|<=M)(x:α),|shift π m f (π x)-shift π m f x|<=2*M/m) ∧
  (∀(π:Equiv.Perm α)(m:ℕ){k:ℕ}(_:0<k){f:α->ℝ}{M:ℝ}(_:0<=M)(_:∀x,|f x|<=M)(x:α),|shift π m (shift π k f) x-shift π m f x|<=2*M*k/m)) ∧
  ((∀[Fintype α][Nonempty α](π:Equiv.Perm α){m k n:ℕ}(_:0< m)(_:0<k)(_:0<n){f:α->ℝ}{M:ℝ}(_:0<=M)(_:∀x,|f x|<=M),(𝔼 x,(shift π m f x-shift π k f x)^2)+4*(𝔼 x,(shift π n f x)^2)<=2*(𝔼 x,(shift π m f x)^2)+2*(𝔼 x,(shift π k f x)^2)+(8*M^2*(m+k))/n) ∧
  ((∀[Fintype α](π:Equiv.Perm α)(m:ℕ)(f g:α->ℝ),(𝔼 x,shift π m f x*g x)=𝔼 x,f x*shift π⁻¹ m g x) ∧
  (∀[Fintype α](π:Equiv.Perm α){m:ℕ}(_:0< m)(g:α->ℝ),(𝔼 x,|shift π m g x-g x|)<=m*𝔼 x,|g (π x)-g x|)))))) := by
  intro shift maximal
  let PK(π:Equiv.Perm α)(K:ℕ)(f:α->ℝ)(x:α):ℝ:=(range (K+1)).sup' (nonempty_range_iff.2 (by omega))
    (fun m=>∑j∈range m,f ((π^j) x))
  have ff (π:Equiv.Perm α)(m:ℕ)(f:α->ℝ)(x:α):shift π m f x=(∑k∈range m,f ((π^k) x))/m:=by unfold shift;rw[ee,cr]
  have shift_zero (π:Equiv.Perm α)(f:α->ℝ)(x:α):shift π 0 f x=0:=by simp[ff]
  have Hb (π:Equiv.Perm α)(m:ℕ)(f:α→ℝ)(x:α):|shift π m f x|<=shift π m (fun y=>|f y|) x:=Ae _ _
  have shift_add (π:Equiv.Perm α)(m:ℕ)(f g:α→ℝ)(x:α):shift π m (fun y=>f y+g y) x=shift π m f x+shift π m g x:=Ed _ _ _
  have shS (π:Equiv.Perm α)(m:ℕ)(f g:α→ℝ)(x:α):shift π m (fun y=>f y-g y) x=shift π m f x-shift π m g x:=ed _ _ _
  have Hf (π:Equiv.Perm α)(m:ℕ){f g:α→ℝ}(h:∀x,f x<=g x)(x:α):shift π m f x<=shift π m g x:=EL fun _ _=>h _
  have Hn (π:Equiv.Perm α)(m:ℕ){f:α→ℝ}(h:∀x,0<=f x)(x:α):0<=shift π m f x:=EN fun _ _=>h _
  have shU (π:Equiv.Perm α)(m:ℕ){f:α→ℝ}{M:ℝ}(hM:0<=M)(h:∀x,f x<=M)(x:α):shift π m f x<=M:=by
   rcases Nat.eq_zero_or_pos m with rfl|hm
   ·simpa only[shift_zero] using hM
   ·exact expect_le (nonempty_range_iff.2 hm.ne') (fun k _=>h _)
  have HB (π:Equiv.Perm α)(m:ℕ){f:α→ℝ}{M:ℝ}(hM:0<=M)(h:∀x,|f x|<=M)(x:α):|shift π m f x|<=M:=(Hb _ _ _ _).t (shU π m hM h x)
  have PM [Fintype α](π:Equiv.Perm α)(f:α->ℝ):𝔼 x,f (π x)=𝔼 x,f x:=Fintype.expect_equiv π _ _ (fun _=>rfl)
  have HM [Fintype α](π:Equiv.Perm α){m:ℕ}(hm:0< m)(f:α->ℝ):𝔼 x,shift π m f x=𝔼 x,f x:=by
   unfold shift
   rw[expect_comm]
   simp[PM]
   exact expect_const (nonempty_range_iff.2 hm.ne') _
  have Av (π:Equiv.Perm α)(m:ℕ)(f:α→ℝ)(x:α):shift π m f x=𝔼 k∈range m,f ((π^k) x):=rfl
  have PKe (π:Equiv.Perm α)(K:ℕ)(f:α→ℝ)(x:α):PK π K f x=(range (K+1)).sup' (nonempty_range_iff.2 (by omega)) (fun m=>∑j∈range m,f ((π^j) x)):=rfl
  have MxE (π:Equiv.Perm α)(K:ℕ)(f:α→ℝ)(x:α):maximal π K f x=(range (K+1)).sup' (nonempty_range_iff.2 (by omega)) (fun m=>shift π m f x):=rfl
  clear_value maximal PK shift
  have shift_L1 [Fintype α](π:Equiv.Perm α){m:ℕ}(hm:0< m)(f:α->ℝ):𝔼 x,|shift π m f x|<=𝔼 x,|f x|:=by
   calc
    _≤𝔼 x,shift π m (fun z=>|f z|) x:=EL fun x _=>Hb π m f x
    _=_:=HM π hm (fun z=>|f z|)
  have Ek (π:Equiv.Perm α){m K:ℕ}(hm:m<=K)(f:α->ℝ)(x:α):∑j∈range m,f ((π^j) x)<=PK π K f x:=by rw[PKe];exact le_sup' (s:=range (K+1)) (fun l=>∑j∈range l,f ((π^j) x)) (mem_range.2 (by omega))
  have pkN (π:Equiv.Perm α)(K:ℕ)(f:α->ℝ)(x:α):0<=PK π K f x:=by simpa using Ek π (nZ K) f x
  have Pk {π:Equiv.Perm α}{K:ℕ}{f:α->ℝ}{x:α}(h:0<PK π K f x):PK π K f x<=f x+PK π K f (π x):=by
   rw[PKe] at h; rw[PKe]
   obtain⟨m,hm,he⟩:=exists_mem_eq_sup' (s:=range (K+1))
    (nonempty_range_iff.2 (by omega)) (fun m=>∑j∈range m,f ((π^j) x))
   rw[he] at h⊢
   rcases m with _|m
   ·simp at h
   ·rw[sum_range_succ']
    simp only[pw,Equiv.Perm.mul_apply,pow_zero,Equiv.Perm.one_apply,AC _ (f x)]
    have hk:=mem_range.1 hm
    exact add_le_add_right (Ek π (by omega:m<=K) f (π x)) _
  have Xm (π:Equiv.Perm α){m K:ℕ}(hm:m<=K)(f:α->ℝ)(x:α):shift π m f x<=maximal π K f x:=by rw[MxE];exact le_sup' (s:=range (K+1)) (fun l=>shift π l f x) (mem_range.2 (by omega))
  have mxm (π:Equiv.Perm α)(K:ℕ)(f:α->ℝ)(x:α):0<=maximal π K f x:=by simpa only[shift_zero] using Xm π (nZ K) f x
  have mW [Fintype α](π:Equiv.Perm α)(K:ℕ){f:α->ℝ}(hf:∀x,0<=f x){t:ℝ}(ht:0<t):(𝔼 x,if t< maximal π K f x then t else 0)<=𝔼 x,f x:=by
   let F:=PK π K (fun y=>f y-t)
   have h (x:α):(if t< maximal π K f x then t else 0)<=f x+F (π x)-F x:=by
    by_cases h:0<F x
    ·have hstep:=Pk h
     split<;>linarith
    ·rw[If (mt ((fun h=>by
     obtain⟨m,hm,he⟩:=exists_mem_eq_sup' (s:=range (K+1))
      (nonempty_range_iff.2 (by omega)) (fun m=>shift π m f x)
     rw[MxE] at h
     rw[he] at h
     have hpos:0< m:=Nat.pos_of_ne_zero (by rintro rfl;simp only[shift_zero] at h;linarith)
     apply oL _ (Ek π (nL (mem_range.1 hm)) _ x)
     rw[SD,sK,cr,nm]
     rw[ff,lt_div_iff₀ (by positivity:0<(m:ℝ))] at h
     linarith)) h)]
     exact sub_nonneg.2 ((Lg h).t (an (hf x) (pkN _ _ _ _)))
   have ht':=EL (s:=(univ:Finset α)) fun x _=>h x
   rwa[ed,Ed,PM,Ac] at ht'
  have maximal_L1 [Fintype α][Nonempty α](π:Equiv.Perm α)(K:ℕ){f:α->ℝ}{M t:ℝ}(hM:0<=M)(hf:∀x,0<=f x)(hb:∀x,f x<=M)(ht:0<t):𝔼 x,maximal π K f x<=t+M/t*𝔼 x,f x:=by
   have h (x:α):maximal π K f x<=t+M/t*(if t< maximal π K f x then t else 0):=by
    split
    ·rw[divC _ ht.ne']
     rw[MxE];exact((sup'_le _ _ (fun m _=>shU π m hM hb x))).t (LA ht.le)
    ·rw[mul_zero,add_zero]
     exact Lg ‹¬_›
   have ht':=EL (s:=univ) fun x _=>h x
   rw[Ed,eK,←Mx] at ht'
   exact ht'.t (by gcongr t+M/t*?_;exact mW π K hf ht)
  have shift_comm {π σ:Equiv.Perm α}(hc:Commute π σ)(m k:ℕ)(f:α->ℝ):shift π m (shift σ k f)=shift σ k (shift π m f):=by
   funext x
   simp only[Av]
   rw[expect_comm]
   exact Ec rfl fun j _=>Ec rfl fun i _=>cA f (cA (fun τ:Equiv.Perm α=>τ x) ((hc.pow_pow i j).eq.s))
  have HP (π:Equiv.Perm α)(m:ℕ){f:α->ℝ}{M:ℝ}(hb:∀x,|f x|<=M)(x:α):|shift π m f (π x)-shift π m f x|<=2*M/m:=by
   have he:(∑j∈range m,f ((π^j) (π x)))-(∑j∈range m,f ((π^j) x))=f ((π^m) x)-f x:=by
    have e:=(sum_range_succ' (fun j=>f ((π^j) x)) m).s.t
     (sum_range_succ (fun j=>f ((π^j) x)) m)
    simp[pw,Equiv.Perm.mul_apply,pow_zero,Equiv.Perm.one_apply] at e
    linarith
   rw[ff,ff,←Sd,he,Ad,Nat.abs_cast]
   apply DO _ (by positivity)
   exact(As _ _).t (by linarith[hb ((π^m) x),hb x])
  have Hw (π:Equiv.Perm α)(m j:ℕ){f:α->ℝ}{M:ℝ}(hb:∀x,|f x|<=M)(x:α):|shift π m f ((π^j) x)-shift π m f x|<=2*M*j/m:=by induction j with
   |zero=>simp
   |succ j ih=>
    rw[ps,Equiv.Perm.mul_apply]
    apply(Al _ (shift π m f ((π^j) x)) _).t
    apply(aA (HP π m hb _) ih).t
    push_cast
    exact lq (by ring)
  have HW (π:Equiv.Perm α)(m:ℕ){k:ℕ}(hk:0<k){f:α->ℝ}{M:ℝ}(hM:0<=M)(hb:∀x,|f x|<=M)(x:α):|shift π m (shift π k f) x-shift π m f x|<=2*M*k/m:=by
   rw[shift_comm (Commute.refl π)]
   conv_lhs=>
    rhs
    rw[←expect_const (nonempty_range_iff.2 hk.ne') (shift π m f x)]
   simp only[Av]
   rw[←ed]
   apply ln (Ae _ _)
   apply expect_le (nonempty_range_iff.2 hk.ne')
   intro j hj
   have he:=Hw π m j hb x;rw[Av,Av] at he;apply he.t
   gcongr
   exact Ll (mem_range.1 hj)
  have qL {x y d M:ℝ}(hb:|y|<=M)(he:|x-y|<=d):y^2<=x^2+2*M*d:=by
   have h:y*(y-x)<=M*d:=by
    apply(La _).t
    rw[Am,aB y]
    exact mM hb he (An _) ((An _).t hb)
   nlinarith[h,sP (x-y)]
  have sy [Fintype α][Nonempty α](π:Equiv.Perm α){m k n:ℕ}(hm:0< m)(hk:0<k)(hn:0<n){f:α->ℝ}{M:ℝ}(hM:0<=M)(hb:∀x,|f x|<=M):(𝔼 x,(shift π m f x-shift π k f x)^2)+4*(𝔼 x,(shift π n f x)^2)<=2*(𝔼 x,(shift π m f x)^2)+2*(𝔼 x,(shift π k f x)^2)+(8*M^2*(m+k))/n:=by
   let a:=shift π m f
   let b:=shift π k f
   let c:=shift π n f
   let u:=fun x=>a x+b x
   have e (x:α):4*(c x)^2<=(shift π n u x)^2+(8*M^2*(m+k))/n:=by
    have hc:|2*c x|<=2*M:=by
     rw[Am,ao (by norm_num:(0:ℝ)<=2)]
     exact mulL (HB π n hM hb _) (by norm_num)
    have h:|shift π n u x-2*c x|<=2*M*m/n+2*M*k/n:=by
     unfold u
     rw[shift_add,show shift π n a x+shift π n b x-2*c x=(shift π n a x-c x)+(shift π n b x-c x) by ring]
     exact(Aa _ _).t
      (aA (HW π n hm hM hb x) (HW π n hk hM hb x))
    have he:=qL hc h
    simp[dm] at he⊢
    linarith[he]
   have h:=EL (s:=(univ:Finset α)) fun x _=>e x
   rw[←Mx,Ed,eK] at h
   have huh:𝔼 x,(shift π n u x)^2<=𝔼 x,(u x)^2:=by
    rw[←HM π hn (fun x=>(u x)^2)]
    apply EL;intro x _;rw[Av,Av];exact Sx (nonempty_range_iff.2 hn.ne') _
   have hp:(𝔼 x,(a x-b x)^2)+(𝔼 x,(u x)^2)=2*(𝔼 x,(a x)^2)+2*(𝔼 x,(b x)^2):=by
    rw[←Ed,Mx,Mx,←Ed]
    apply Ec rfl
    intro x _
    unfold u
    ring
   change(𝔼 x,(a x-b x)^2)+4*(𝔼 x,(c x)^2)<=_
   dsimp only[a,b,c,u] at h huh hp⊢
   linarith[h,huh,hp]
  have sIR (π:Equiv.Perm α)(m:ℕ)(f:α->ℝ)(x:α):shift π⁻¹ m f x=shift π m f ((π⁻¹^(m-1)) x):=by
   rw[ff,ff,←sum_range_reflect (fun j=>f ((π⁻¹^j) x)) m]
   apply cA (·/(m:ℝ))
   apply um rfl
   intro i hi
   have h:m-1=i+(m-1-i):=by have:=mem_range.1 hi;omega
   calc f ((π⁻¹^(m-1-i)) x)
    _=f ((π^i) ((π⁻¹^(i+(m-1-i))) x)):=by
     rw[pow_add,Equiv.Perm.mul_apply,inv_pow π i,←Equiv.Perm.mul_apply,iC]
     rfl
    _=_:=by rw[←h]
  have HU [Fintype α](π:Equiv.Perm α)(m:ℕ)(f g:α->ℝ):(𝔼 x,shift π m f x*g x)=𝔼 x,f x*shift π⁻¹ m g x:=by
   simp only[Av,expect_mul,Mx]
   rw[expect_comm,expect_comm (f:=fun x j=>f x*g ((π⁻¹^j) x))]
   apply Ec rfl
   intro j _
   apply Fintype.expect_equiv (π^j)
   intro x
   rw[inv_pow,←Equiv.Perm.mul_apply,inv_mul_cancel]
   rfl
  have jP [Fintype α](π:Equiv.Perm α)(j:ℕ)(g:α->ℝ):(𝔼 x,|g ((π^j) x)-g x|)<=j*𝔼 x,|g (π x)-g x|:=by
   induction j with
   |zero=>simp
   |succ j ih=>
    simp only[ps,Equiv.Perm.mul_apply]
    have h:=EL (s:=univ)
     fun x _=>Al (g (π ((π^j) x))) (g ((π^j) x)) (g x)
    rw[Ed,PM (π^j) (fun x=>|g (π x)-g x|)] at h
    rw[Nat.cast_succ]
    linarith only[h,ih]
  have jI [Fintype α](π:Equiv.Perm α)(g:α->ℝ):(𝔼 x,|g (π⁻¹ x)-g x|)=𝔼 x,|g (π x)-g x|:=by
   apply Fintype.expect_equiv π⁻¹
   intro x
   rw[←Equiv.Perm.mul_apply,iC,Equiv.Perm.one_apply,aB]
  have SJ [Fintype α](π:Equiv.Perm α){m:ℕ}(hm:0< m)(g:α->ℝ):(𝔼 x,|shift π m g x-g x|)<=m*𝔼 x,|g (π x)-g x|:=by
   have h (x:α):=by
    calc|shift π m g x-g x|
     _=|𝔼 j∈range m,(g ((π^j) x)-g x)|:=by
      rw[ed,expect_const (nonempty_range_iff.2 hm.ne'),Av]
     _<=_:=Ae _ _
   apply(EL fun x _=>h x).t
   rw[expect_comm]
   apply expect_le (nonempty_range_iff.2 hm.ne')
   intro j hj
   apply(jP π j g).t
   exact mulR (by exact_mod_cast Ll (mem_range.1 hj))
    (EN fun _ _=>An _)
  have eS [Fintype α]{f:α->ℝ}(g h:α->ℝ){M:ℝ}(hb:∀x,|f x|<=M):|(𝔼 x,f x*g x)-𝔼 x,f x*h x|<=M*𝔼 x,|g x-h x|:=by
   rw[←ed,Mx]
   apply(Ae _ _).t
   apply EL
   intro x _
   rw[←Ms,Am]
   exact mulR (hb x) (An _)
  exact ⟨⟨⟨⟨@ff,@shift_zero⟩,⟨@Hb,@shS⟩⟩,⟨⟨@Hf,@Hn⟩,⟨@HB,@shift_L1⟩⟩⟩,⟨⟨⟨@Xm,@mxm⟩,⟨@mW,@maximal_L1⟩⟩,⟨⟨@HP,@HW⟩,⟨@sy,⟨@HU,@SJ⟩⟩⟩⟩⟩
end Planar.Average
section
open MvPolynomial Finset MeasureTheory Filter Topology
open scoped Classical
namespace Planar.Mt
lemma Gv(i)(p:(MvPolynomial (Fin 2) ℝ)):(pderiv i p).totalDegree<=p.totalDegree-1:=by
 unfold totalDegree
 apply Finset.sup_le
 intro s hs
 have he:(s+Finsupp.single i 1).degree<=p.totalDegree:=le_totalDegree (by
  rw[mem_support_iff,coeff_pderiv] at hs
  exact mem_support_iff.2 (left_ne_zero_of_mul hs))
 rw[map_add,Finsupp.degree_single] at he
 change s.degree<=p.totalDegree-1
 omega
lemma Cd{b f g:ℝ->ℝ}(hb:Continuous b)
  (hf:∀x,HA f (g x) x)
  (hz:∀x,b x=0->f x=0∧g x=0)(x:ℝ):HA ({x|0<b x}.indicator f) ({x|0<b x}.indicator g x) x:=by
 let S:={t|0<b t}
 rcases lt_trichotomy 0 (b x) with h|h|h
 ·rw[Set.indicator_of_mem (show x∈S from h)]
  apply(hf x).congr_of_eventuallyEq
  exact((isOpen_lt Cc hb).eventually_mem h).m fun _ ht=>Set.indicator_of_mem ht _
 ·have hn:x∉S:=h.not_lt
  let⟨he,hg⟩:=hz x h.s
  have hh:=hf x
  rw[Io hn,hasDerivAt_iff_isLittleO]
  rw[hg,hasDerivAt_iff_isLittleO] at hh
  rw[Io hn]
  simp only[he,smul_zero,SZ] at hh⊢
  exact(Asymptotics.isBigO_of_le _ (norm_indicator_le_norm_self f)).trans_isLittleO hh
 ·have hn:x∉S:=h.not_gt
  rw[Io hn]
  apply(hasDerivAt_const x 0).congr_of_eventuallyEq
  exact((isOpen_lt hb Cc).eventually_mem h).m fun t ht=>Io (show t∉S from(show b t<0 from ht).not_gt) _
end Planar.Mt
namespace Planar.Transverse
open FL.FR.Sw (SE)
variable{C:ℝ}
lemma AE{Lb}{I:Finset Lb}{R:ℕ}(hr:0<R)
  (hc:0<=C)(hI:(I.card:ℝ)<=C*R){g f f':Lb->ℝ}{e:ℝ}(he:0<=e)
  (hg:∀l∈I,|g l|<=C)(hf:∀l∈I,|f l-f' l|<=e):|(∑l∈I,g l*f l)/(R:ℝ)-(∑l∈I,g l*f' l)/(R:ℝ)|<=C^2*e:=by
 have hp:(0:ℝ)<R:=by positivity
 rw[←Sd,Ad,bO hp,di hp]
 refine(SE _ _ _ (C*e) ?_).t ?_
 ·intro l hl
  rw[←Ms,Am]
  exact mM (hg _ hl) (hf _ hl) (An _) hc
 exact(mulR hI (mn hc he)).tq (by ring)
end Planar.Transverse
namespace Planar.Fi
lemma Ci{ι}(T:(MvPolynomial (Fin 2) ℝ)→ₗ[ℝ] ℝ)(s:Finset ι)(c:ι->ℝ)
  (q:ι->(MvPolynomial (Fin 2) ℝ)):T (∑k∈s,c k•q k)=∑k∈s,c k*T (q k):=by simp
end Planar.Fi
end
section
open MeasureTheory Filter Topology Finset
open scoped Classical
namespace Planar.Section
lemma oM{E}[TopologicalSpace E]{S}
  (hs:IsCompact S)(f:E->ℝ)(hf:Continuous f)
  (hp:∀x∈S,0<f x):∃ε:ℝ,0<ε∧∀x∈S,ε<=f x:=by
 by_cases hn:S.Nonempty
 ·obtain⟨x,hx,hu⟩:=hs.exists_isMinOn hn hf.continuousOn
  exact⟨f x,hp x hx,fun _ hy=>hu hy⟩
 ·exact⟨1,oP,fun y hy=>(hn ⟨y,hy⟩).elim⟩
end Planar.Section
end
section
open MvPolynomial Finset MeasureTheory Filter Topology
open scoped Classical
namespace Planar.Mt
/- Polynomial test functions on a disk. Every test annihilates the
prescribed one-variable moments. Conversely, under degree reduction
and the Gram relations, a tuple of linear functionals on the weighted
polynomials which kills the tests must vanish. -/
set_option maxHeartbeats 6500000 in
lemma diskDuality (σ Lb:Type*) [Fintype σ] :
  let value(p:(MvPolynomial (Fin 2) ℝ))(z:(ℝ×ℝ)):ℝ:=eval ![z.1,z.2] p
  let shell(ρ:ℝ):(MvPolynomial (Fin 2) ℝ):=C (ρ^2)-X 0^2-X 1^2
  let disk(ρ:ℝ):={z:(ℝ×ℝ)|0<ρ^2-z.1^2-z.2^2}
  let weight(ρ:ℝ)(z:(ℝ×ℝ)):ℝ:=max 0 (ρ^2-z.1^2-z.2^2)
  let wT(ρ:ℝ)(p:(MvPolynomial (Fin 2) ℝ))(z:(ℝ×ℝ)):ℝ:=weight ρ z*value p z
  let dS(m:ℝ)(p:(MvPolynomial (Fin 2) ℝ)):(MvPolynomial (Fin 2) ℝ):=pderiv 0 p+C m*pderiv 1 p
  let test(ρ:ℝ)(d:ℕ)(m:ℝ)(p:(MvPolynomial (Fin 2) ℝ)):(ℝ×ℝ)->ℝ:=(disk ρ).indicator (value ((dS m)^[d+1] (shell ρ^(d+2)*p)))
  let proj(a:σ->ℝ)(G:σ->(MvPolynomial (Fin 2) ℝ)):(MvPolynomial (Fin 2) ℝ):=∑j,C (a j)*G j
  let Pos(M:σ->σ->ℝ):Prop:=∀x:σ->ℝ,x≠0->0<∑j,(∑k,M j k*x k)*x j
  let ah(ρ:ℝ)(d:ℕ)(m:Lb->ℝ)
    (v:Lb->σ->ℝ)(F:σ->((ℝ×ℝ)->ℝ)->ℝ):Prop:=∀i p,∑j,v i j*F j (test ρ d (m i) p)=0
  let OH(ρ:ℝ)(d:ℕ)(m:Lb->ℝ)
    (v:Lb->σ->ℝ)(M:σ->σ->ℝ)(F:σ->((ℝ×ℝ)->ℝ)->ℝ):Prop:=∀G:σ->(MvPolynomial (Fin 2) ℝ),(∀j,(G j).totalDegree<=d+1)->
    (∀i,(dS (m i))^[d+1] (proj (v i) G)=0)->
    ∑j,F j (wT ρ (proj (M j) G))=0
  (∀(ρ:ℝ)(d:ℕ)(p:(MvPolynomial (Fin 2) ℝ)),∃(N:ℕ)(q:ℕ->(MvPolynomial (Fin 2) ℝ)),∀m z,test ρ d m p z=∑j∈range N,m^j*wT ρ (q j) z) ∧
    (∀(ρ:ℝ)(d:ℕ)(m h:ℝ)(p:(MvPolynomial (Fin 2) ℝ))(q:(Polynomial ℝ)),q.natDegree<=d->
      (∫x:ℝ,test ρ d m p (x,m*x+h)*q.eval x)=0) ∧
    (∀(m:Lb->ℝ)(v:Lb->σ->ℝ)(ρ:ℝ)(d:ℕ)(M:σ->σ->ℝ),0<ρ->
     (∀D:ℕ,3<=D->∀G:σ->(MvPolynomial (Fin 2) ℝ),(∀j,(G j).totalDegree<=D)->
      (∀i,(dS (m i))^[d+1] (proj (v i) G)=0)->∀j,(G j).totalDegree<=d+1)->
     ∀F:σ->((ℝ×ℝ)->ℝ)->ℝ,(∀j,IsLinearMap ℝ (fun p:(MvPolynomial (Fin 2) ℝ)=>F j (wT ρ p)))->
     ah ρ d m v F->Pos M->OH ρ d m v M F->∀j p,F j (wT ρ p)=0) := by
  intro value shell disk weight wT dS test proj Pos ah OH
  have ew (ρ:ℝ)(p:(MvPolynomial (Fin 2) ℝ))(z:(ℝ×ℝ)):wT ρ p z=weight ρ z*value p z:=rfl
  have em (ρ:ℝ)(z:(ℝ×ℝ)):weight ρ z=max 0 (ρ^2-z.1^2-z.2^2):=rfl
  have es (m:ℝ)(p:(MvPolynomial (Fin 2) ℝ)):dS m p=pderiv 0 p+C m*pderiv 1 p:=rfl
  have Ve{p q}(h:∀z,value p z=value q z):p=q:=by
   apply MvPolynomial.funext
   intro u
   have he:![u 0,u 1]=u:=by funext i;fin_cases i<;>rfl
   have hh:=h (u 0,u 1)
   unfold value at hh
   exact he ▸ hh
  have vS(ρ)(z):value (shell ρ) z=ρ^2-z.1^2-z.2^2:=by simp[value,shell]
  have vld(p q)(z):value (p+q) z=value p z+value q z:=map_add _ _ _
  have Vm(p q)(z):value (p*q) z=value p z*value q z:=map_mul _ _ _
  have VZ(z):value 0 z=0:=map_zero _
  have vaP(p)(k)(z):value (p^k) z=(value p z)^k:=map_pow _ _ _
  have VC(c)(z):value (C c) z=c:=eval_C _
  have vaS(c)(p)(z):value (c•p) z=c*value p z:=by rw[←C_mul',Vm,VC]
  have vP(a:σ->ℝ)(G)(z:(ℝ×ℝ)):value (proj a G) z=∑j,a j*value (G j) z:=by simp[proj,value,map_sum,map_mul,eval_C]
  have wtA(ρ)(p q):wT ρ (p+q)=wT ρ p+wT ρ q:=by
   funext z
   rw[Pi.add_apply,ew,vld,MA]
  have wtS(ρ c:ℝ)(p):wT ρ (c•p)=c•wT ρ p:=by
   funext z
   rw[Pi.smul_apply,sE,ew,vaS,ew,ml]
  have wO{ρ}(p){z}(hz:z∉disk ρ):wT ρ p z=0:=by
   unfold wT weight
   rw[mQ (Lg hz),zero_mul]
  have Dj{G}{D}(hG:∀j,(G j).totalDegree<=D)(a:σ->ℝ):(proj a G).totalDegree<=D:=by
   apply(totalDegree_finsetSum _ _).t
   exact Finset.sup_le fun j _=>(totalDegree_mul _ _).t
    (by rw[totalDegree_C,za];exact hG j)
  have dDS(m)(p):(dS m p).totalDegree<=p.totalDegree-1:=by
   refine(totalDegree_add _ _).t (max_le (Gv _ _) ?_)
   rw[C_mul']
   exact(totalDegree_smul_le _ _).t (Gv _ _)
  have dgt(m)(p)(k):((dS m)^[k] p).totalDegree<=p.totalDegree-k:=by induction k with
   |zero=>simp
   |succ k ih=>
    rw[Iy]
    exact(dDS _ _).t (by omega)
  have dSA(m)(p q):dS m (p+q)=dS m p+dS m q:=by
   simp[dS,map_add]
   ring
  have dSM(m)(p q):dS m (p*q)=dS m p*q+p*dS m q:=by
   simp only[dS,pderiv_mul]
   ring
  have dSl_C(m c):dS m (C c)=0:=by simp only[dS,pderiv_C,mul_zero,add_zero]
  let line(m h:ℝ):(MvPolynomial (Fin 2) ℝ)→+*(Polynomial ℝ):=eval₂Hom Polynomial.C ![Polynomial.X,Polynomial.C m*Polynomial.X+Polynomial.C h]
  have iv(m h)(p)(x):(line m h p).eval x=value p (x,m*x+h):=by
   suffices hh:(Polynomial.evalRingHom x).comp (line m h)=eval ![x,m*x+h] from
    DFunLike.congr_fun hh p
   apply ringHom_ext
   ·intro r
    simp only[RingHom.comp_apply,line,eval₂Hom_C,Polynomial.coe_evalRingHom,Polynomial.eval_C,eval_C]
   ·intro i
    fin_cases i<;>simp[line]
  have lineDeriv(m h)(p):(line m h p).derivative=line m h (dS m p):=by induction p using MvPolynomial.induction_on with
   |C a=>rw[dSl_C,map_zero];unfold line;rw[eval₂Hom_C,Polynomial.derivative_C]
   |add p q hp hq=>rw[map_add,Polynomial.derivative_add,hp,hq,dSA,map_add (line m h) (dS m p) (dS m q)]
   |mul_X p i hp=>
    rw[map_mul,Polynomial.derivative_mul,hp,dSM,map_add (line m h) (dS m p*X i) (p*dS m (X i)),map_mul (line m h) (dS m p) (X i),map_mul (line m h) p (dS m (X i))]
    congr 2
    fin_cases i<;>simp[line,dS]
  have lnt(m h)(p)(k):Polynomial.derivative^[k] (line m h p)=line m h ((dS m)^[k] p):=by
   induction k with
   |zero=>rfl
   |succ k ih=>rw[Iy,ih,lineDeriv,Iy]
  let part(ρ:ℝ)(i:Fin 2)(n:ℕ)(p:(MvPolynomial (Fin 2) ℝ)):(MvPolynomial (Fin 2) ℝ):=C ((n+2:ℕ):ℝ)*(pderiv i (shell ρ)*p)+shell ρ*pderiv i p
  let step(ρ m:ℝ)(n:ℕ)(p:(MvPolynomial (Fin 2) ℝ)):(MvPolynomial (Fin 2) ℝ):=part ρ 0 n p+C m*part ρ 1 n p
  let shift (ρ m:ℝ)(n:ℕ):(MvPolynomial (Fin 2) ℝ)->(MvPolynomial (Fin 2) ℝ):=Nat.rec (motive:=fun _ => (MvPolynomial (Fin 2) ℝ)->(MvPolynomial (Fin 2) ℝ))
    (fun p=>p) (fun n u p=>u (step ρ m n p)) n
  have sh0 (ρ m:ℝ)(p:(MvPolynomial (Fin 2) ℝ)):shift ρ m 0 p=p:=rfl
  have sh1 (ρ m:ℝ)(n:ℕ)(p:(MvPolynomial (Fin 2) ℝ)):shift ρ m (n+1) p=shift ρ m n (step ρ m n p):=rfl
  have prtS(ρ:ℝ)(i)(n:ℕ)(p:(MvPolynomial (Fin 2) ℝ)):pderiv i (shell ρ^(n+2)*p)=shell ρ^(n+1)*part ρ i n p:=by
   rw[pderiv_mul,pderiv_pow];unfold part;rw[map_natCast,show n+2-1=n+1 by omega,pw (shell ρ) (n+1)]
   ring
  have stS(ρ m)(n)(p):dS m (shell ρ^(n+2)*p)=shell ρ^(n+1)*step ρ m n p:=by
   rw[es,prtS,prtS];unfold step
   ring
  have Hc(ρ m)(n)(p):(dS m)^[n] (shell ρ^(n+1)*p)=shell ρ*shift ρ m n p:=by
   induction n generalizing p with
   |zero=>simp[sh0]
   |succ n ih=>rw[iy,stS,ih,sh1]
  have ctS(ρ)(p):(disk ρ).indicator (value (shell ρ*p))=wT ρ p:=by
   funext z
   by_cases hz:z∈disk ρ
   ·rw[Set.indicator_of_mem hz,Vm,vS,ew,em,max_eq_right
     (Ll (hz))]
   ·rw[Io hz,wO _ hz]
  have TQ(ρ)(d)(m)(p):test ρ d m p=wT ρ (shift ρ m (d+1) p):=by unfold test;rw[Hc,ctS]
  have dgS(ρ):(shell ρ).totalDegree<=2:=by
   apply(totalDegree_sub _ _).t
   apply max_le
   ·exact(totalDegree_sub _ _).t (by rw[totalDegree_C,totalDegree_X_pow];decide)
   ·exact(totalDegree_X_pow _ _).le
  have deP(ρ)(i)(n)(p):(part ρ i n p).totalDegree<=p.totalDegree+1:=by
   apply(totalDegree_add _ _).t
   apply max_le
   ·rw[C_mul']
    refine(totalDegree_smul_le _ _).t ((totalDegree_mul _ _).t ?_)
    have hd:=Gv i (shell ρ)
    have hs:=dgS ρ
    omega
   ·by_cases hz:p.totalDegree=0
    ·have he:pderiv i p=0:=by
      rw[totalDegree_eq_zero_iff_eq_C.1 hz,pderiv_C]
     rw[he,mul_zero,totalDegree_zero]
     exact nZ _
    ·apply(totalDegree_mul _ _).t
     have hd:=Gv i p
     have hs:=dgS ρ
     omega
  have DH(ρ m)(n)(p):(shift ρ m n p).totalDegree<=p.totalDegree+n:=by induction n generalizing p with
   |zero=>simp[sh0]
   |succ n ih=>
    rw[sh1]
    exact(ih _).t (by have:=(show(step ρ m n p).totalDegree<=p.totalDegree+1 from by
     refine(totalDegree_add _ _).t (max_le (deP _ _ _ _) ?_)
     rw[C_mul']
     exact(totalDegree_smul_le _ _).t (deP _ _ _ _));omega)
  have Vl(p):Continuous (value p):=by
   apply p.continuous_eval.cp (?_)
   exact continuous_pi fun i=>by fin_cases i<;>simp<;>fun_prop
  have cW(ρ):Continuous (weight ρ):=by
   unfold weight
   fun_prop
  have CW(ρ)(p):Continuous (wT ρ p):=(cW ρ).mul (Vl p)
  have ope(ρ):IsOpen (disk ρ):=isOpen_lt Cc (show Continuous (fun z:(ℝ×ℝ)=>ρ^2-z.1^2-z.2^2) by fun_prop)
  have dk{ρ}{z}(hz:z∈disk ρ):|z.1|<=|ρ|∧|z.2|<=|ρ|:=by
   change 0<ρ^2-z.1^2-z.2^2 at hz
   rw[←sq_le_sq,←sq_le_sq]
   constructor<;>nlinarith
  have cO{ρ}{f:(ℝ×ℝ)->ℝ}(hf:∀z∉disk ρ,f z=0):HasCompactSupport f:=by
   refine HasCompactSupport.of_support_subset_isCompact
    (isCompact_Icc (a:=(-|ρ|,-|ρ|)) (b:=(|ρ|,|ρ|))) ?_
   intro z hz
   obtain⟨hu,hv⟩:=dk (by
    by_contra h
    exact hz (hf z h))
   obtain⟨ha,hb⟩:=abs_le.1 hu
   obtain⟨hc,hd⟩:=abs_le.1 hv
   exact⟨⟨ha,hc⟩,hb,hd⟩
  have weight_nonneg(ρ)(z):0<=weight ρ z:=Lx _ _
  have weight_pos{ρ}{z}(hz:z∈disk ρ):0<weight ρ z:=oL hz (LX _ _)
  have nI{ρ}(hρ:0<ρ){p}(hp:p≠0):∃z∈disk ρ,value p z≠0:=by
   by_contra! hz
   have hl m:line m 0 p=0:=by
    apply Polynomial.eq_zero_of_infinite_isRoot
    apply infinite_of_mem_nhds (0:ℝ)
    have hc:Continuous (fun t:ℝ=>(t,m*t+0)):=by fun_prop
    have hm:(fun t:ℝ=>(t,m*t+0)) 0∈disk ρ:=by
     simpa[disk] using So hρ
    refine mem_of_superset ((hc.isOpen_preimage _ (ope ρ)).mem_nhds hm) ?_
    intro x hx
    exact(iv _ _ _ _).t (hz _ hx)
   apply hp
   apply Ve
   rintro⟨x,y⟩
   rw[VZ]
   exact closure_minimal (by
    intro t ht
    have e:=iv (y/t) 0 p t
    rw[hl,Polynomial.eval_zero,add_zero,divC _ (ht)] at e
    exact e.s) (isClosed_eq ((Vl p).cp (continuous_id.prodMk Cc)) Cc) (dense_compl_singleton 0 x)
  have shLi(ρ m:ℝ)(n:ℕ)(p q:(MvPolynomial (Fin 2) ℝ))(c:ℝ):shift ρ m n (p+C c*q)=shift ρ m n p+C c*shift ρ m n q:=by
   induction n generalizing p q with
   |zero=>rfl
   |succ n ih=>
    have he:step ρ m n (p+C c*q)=step ρ m n p+C c*step ρ m n q:=by
     simp only[step,part,map_add,pderiv_C_mul]
     ring
    rw[sh1,he,ih,sh1,sh1]
  have Hy(ρ)(n)(p):∃T:Polynomial (MvPolynomial (Fin 2) ℝ),∀m:ℝ,shift ρ m n p=T.eval (C m):=by induction n generalizing p with
   |zero=>exact⟨Polynomial.C p,fun m=>by rw[sh0,Polynomial.eval_C]⟩
   |succ n ih=>
    let⟨A,hA⟩:=ih (part ρ 0 n p)
    let⟨B,hB⟩:=ih (part ρ 1 n p)
    refine⟨A+Polynomial.X*B,fun m=>?_⟩
    rw[sh1];unfold step;rw[shLi,hA,hB,Polynomial.eval_add,Polynomial.eval_mul,Polynomial.eval_X]
  have tAS(ρ)(d)(p):∃(N:ℕ)(q:ℕ->(MvPolynomial (Fin 2) ℝ)),∀m z,test ρ d m p z=∑j∈range N,m^j*wT ρ (q j) z:=by
   obtain⟨T,hT⟩:=Hy ρ (d+1) p
   refine⟨T.natDegree+1,T.coeff,fun m z=>?_⟩
   rw[TQ,hT,Polynomial.eval_eq_sum_range];unfold wT value;rw[map_sum,MS]
   refine um rfl fun j _=>?_
   rw[map_mul,map_pow,eval_C]
   ring
  let pair(ρ:ℝ)(p q:(MvPolynomial (Fin 2) ℝ)):ℝ:=∫z:(ℝ×ℝ),wT ρ p z*value q z
  have pI(ρ)(p q):iG (fun z=>wT ρ p z*value q z) volume:=((CW _ _).mul (Vl _)).icp
    (cO (ρ:=ρ) fun _ hz=>by rw[Pi.mul_apply,wO _ hz,zero_mul])
  have pair_comm(ρ)(p q):pair ρ p q=pair ρ q p:=by
   apply integral_congr_ae
   exact Filter.Eventually.of_forall fun z=>by simp[wT];ring
  have prdd(ρ)(p q u):pair ρ (p+q) u=pair ρ p u+pair ρ q u:=by
   simp[pair,wtA,Pi.add_apply,AM]
   exact integral_add (pI _ _ _) (pI _ _ _)
  have IU(ρ c)(p q):pair ρ (c•p) q=c*pair ρ p q:=by
   simp only[pair,wtS,Pi.smul_apply,sE,ma]
   exact integral_const_mul _ _
  have Pp{ρ}(hρ:0<ρ)(k){p}(hp:p≠0):0<pair ρ (shell ρ^k*p) p:=by
   obtain⟨x,hx,hp⟩:=nI hρ hp
   have he (z):wT ρ (shell ρ^k*p) z*value p z=weight ρ z*(value (shell ρ) z)^k*(value p z)^2:=by
    rw[ew,Vm,vaP]
    ring
   apply Ip
    ((CW _ _).mul (Vl _)) (pI _ _ _) _ (x:=x)
   ·rw[Pi.mul_apply,he]
    exact(Mp (Mp (weight_pos hx) (pow_pos (by rw[vS];exact hx) k))
     (po hp)).ne'
   ·intro z
    change 0<=wT ρ (shell ρ^k*p) z*value p z
    by_cases hz:z∈disk ρ
    ·rw[he]
     exact mn (mn (weight_nonneg _ _) (pow_nonneg
      ((show 0<value (shell ρ) z from by rw[vS];exact hz).le) k)) (sP _)
    ·rw[wO _ hz,zero_mul]
  let gram(ρ:ℝ)(D:ℕ):(restrictTotalDegree (Fin 2) ℝ D)→ₗ[ℝ]
    Module.Dual ℝ (restrictTotalDegree (Fin 2) ℝ D) := {
   toFun p:=
    {toFun:=fun q=>pair ρ q.1 p.1
     map_add':=fun _ _=>prdd _ _ _ _
     map_smul':=fun _ _=>IU _ _ _ _}
   map_add' p q:=by
    apply LinearMap.ext
    intro x
    change pair ρ x.1 (p.1+q.1)=pair ρ x.1 p.1+pair ρ x.1 q.1
    rw[pair_comm,prdd,pair_comm _ p.1,pair_comm _ q.1]
   map_smul' c p:=by
    apply LinearMap.ext
    intro x
    change pair ρ x.1 (c•p.1)=c*pair ρ x.1 p.1
    rw[pair_comm,IU,pair_comm] }
  have gj{ρ}(hρ:0<ρ)(D):Function.Surjective (gram ρ D):=by
   apply(LinearMap.injective_iff_surjective_of_finrank_eq_finrank Subspace.dual_finrank_eq.s).1
   rw[←LinearMap.ker_eq_bot,LinearMap.ker_eq_bot']
   intro p hp
   apply Subtype.ext
   change p.1=0
   by_contra hn
   have h:pair ρ p.1 p.1=0:=DFunLike.congr_fun hp p
   have hg:=Pp hρ 0 hn
   rw[pow_zero,om,h] at hg
   exact lt_irrefl _ hg
  have gR{ρ}(hρ:0<ρ)(D)(F:((ℝ×ℝ)->ℝ)->ℝ)(hl:IsLinearMap ℝ (fun p:(MvPolynomial (Fin 2) ℝ)=>F (wT ρ p))):∃G:(MvPolynomial (Fin 2) ℝ),G.totalDegree<=D∧∀p:(MvPolynomial (Fin 2) ℝ),p.totalDegree<=D->F (wT ρ p)=pair ρ p G:=by
   let⟨g,hg⟩:=gj hρ D ((hl.mk' _).domRestrict _)
   refine⟨g.1,(mem_restrictTotalDegree _ _ _).1 g.2,fun p hp=>?_⟩
   exact(DFunLike.congr_fun hg ⟨p,(mem_restrictTotalDegree _ _ _).2 hp⟩).s
  have pJ(ρ)(a:σ->ℝ)(G:σ->(MvPolynomial (Fin 2) ℝ))(p):pair ρ p (proj a G)=∑j,a j*pair ρ p (G j):=by
   simp[pair,vP,MS]
   have hi (j:σ):iG (fun z=>wT ρ p z*(a j*value (G j) z)) volume:=by
    simp_rw [ml (wT _ _ _) (a j)]
    exact(pI _ _ _).const_mul _
   rw[integral_finsetSum _ (fun j _=>hi j)]
   refine um rfl fun j _=>?_
   simp_rw [ml (wT _ _ _) (a j)]
   exact integral_const_mul _ _
  let eW(ρ m h:ℝ)(n:ℕ)(p:(MvPolynomial (Fin 2) ℝ))(x:ℝ):ℝ:=wT ρ (shell ρ^n*p) (x,m*x+h)
  have seC(ρ m h:ℝ)(n:ℕ)(p:(MvPolynomial (Fin 2) ℝ)):eW ρ m h n p={x|0<ρ^2-x^2-(m*x+h)^2}.indicator
      (fun x=>value (shell ρ^(n+1)*p) (x,m*x+h)):=by
   funext x
   unfold eW;rw[←ctS,←ma,←ps]
   exact(Set.indicator_comp_right (s:=disk ρ) (g:=value (shell ρ^(n+1)*p))
    (x:=x) (fun u=>(u,m*u+h))).s
  have seI(ρ m h:ℝ)(n:ℕ)(p:(MvPolynomial (Fin 2) ℝ))(q:(Polynomial ℝ)):iG (eW ρ m h n p*fun x=>q.eval x) volume:=by
   apply(((CW _ _).cp (show Continuous (fun x:ℝ=>(x,m*x+h)) by fun_prop)).mul q.continuous).icp
   apply HasCompactSupport.mul_right
   refine HasCompactSupport.of_support_subset_isCompact
    (isCompact_Icc (a:=-|ρ|) (b:=|ρ|)) ?_
   intro x hx
   exact abs_le.1 (dk (by
    by_contra hn
    exact hx (wO _ hn))).1
  have liP(ρ m h:ℝ)(n:ℕ)(p:(MvPolynomial (Fin 2) ℝ))(q:(Polynomial ℝ)):(∫x,eW ρ m h n (step ρ m n p) x*q.eval x)=-(∫x,eW ρ m h (n+1) p x*q.derivative.eval x):=by
   have h:=integral_mul_deriv_eq_deriv_mul_of_integrable
    (u:=eW ρ m h (n+1) p) (v:=fun x=>q.eval x)
    (u':=eW ρ m h n (step ρ m n p)) (v':=fun x=>q.derivative.eval x)
    (fun x _=>(by
     rw[seC,seC]
     apply Cd (by fun_prop)
     ·intro t
      have ht:=(line m h (shell ρ^(n+2)*p)).hasDerivAt t
      simp_rw [lineDeriv,stS,iv] at ht
      exact ht
     ·intro t ht
      have he:value (shell ρ) (t,m*t+h)=0:=(vS _ _).t ht
      simp only[Vm,vaP,he,zero_pow (Nat.succ_ne_zero _),zero_mul,and_self])) (fun x _=>q.hasDerivAt x)
    (seI _ _ _ _ _ _) (seI _ _ _ _ _ _)
    (seI _ _ _ _ _ _)
   rw[h,neg_neg]
  have liS(ρ m h:ℝ)(n:ℕ)(p:(MvPolynomial (Fin 2) ℝ))(q:(Polynomial ℝ)):(∫x,wT ρ (shift ρ m n p) (x,m*x+h)*q.eval x)=(-1)^n*∫x,wT ρ (shell ρ^n*p) (x,m*x+h)*(Polynomial.derivative^[n] q).eval x:=by
   induction n generalizing p with
   |zero=>simp[sh0]
   |succ n ih=>
    rw[sh1,ih,Iy,pw (-1:ℝ)]
    have he:=liP ρ m h n p (Polynomial.derivative^[n] q)
    unfold eW at he
    rw[he]
    ring
  have lTZ(ρ:ℝ)(d:ℕ)(m h:ℝ)(p)(q:(Polynomial ℝ))(hq:q.natDegree<=d):(∫x:ℝ,test ρ d m p (x,m*x+h)*q.eval x)=0:=by
   rw[TQ,liS ρ m h (d+1) p q,Polynomial.iterate_derivative_eq_zero (nS hq)]
   simp
  let SH(m:ℝ):(ℝ×ℝ)≃ₜ (ℝ×ℝ) := {
   toFun z:=(z.1,m*z.1+z.2)
   invFun z:=(z.1,z.2-m*z.1)
   left_inv z:=Prod.ext rfl (aS _ _)
   right_inv z:=Prod.ext rfl (add_sub_cancel _ _)
   continuous_toFun:=by fun_prop
   continuous_invFun:=by fun_prop }
  have inSh(m){f:(ℝ×ℝ)->ℝ}(hf:Continuous f)(hs:HasCompactSupport f):(∫z,f z)=∫h,∫x,f (x,m*x+h):=by
   calc
    _=∫x,∫y,f (x,y):=integral_prod f (hf.icp hs)
    _=∫x,∫h,f (x,m*x+h):=by
     apply integral_congr_ae
     exact Eventually.of_forall fun x=>(integral_add_left_eq_self (fun y=>f (x,y)) (m*x)).s
    _=_:=integral_integral_swap (f:=fun x h=>f (x,m*x+h)) ((hf.cp (SH m).continuous).icp (hs.comp_homeomorph _))
  have IH(ρ m)(p q):pair ρ p q=∫h,∫x,wT ρ p (x,m*x+h)*(line m h q).eval x:=by
   simp_rw [iv]
   exact inSh m ((CW _ _).mul (Vl _))
    ((cO fun _ hz=>wO p hz)).mul_right
  have paSh(ρ m)(n)(p q):pair ρ (shift ρ m n p) q=(-1)^n*pair ρ (shell ρ^n*p) ((dS m)^[n] q):=by
   rw[IH ρ m,IH ρ m,←integral_const_mul]
   apply integral_congr_ae
   refine Eventually.of_forall fun h=>?_
   dsimp only
   rw[liS,lnt]
  have enP{ρ:ℝ}{M:σ->σ->ℝ}(hρ:0<ρ)(hM:Pos M){G}(hG:G≠0):0<∑j,pair ρ (proj (M j) G) (G j):=by
   let V (z:(ℝ×ℝ))(j:σ):=value (G j) z
   let f (j:σ)(z:(ℝ×ℝ)):=wT ρ (proj (M j) G) z*V z j
   have hf (j:σ):iG (f j) volume:=pI _ _ _
   have he (z):∑j,f j z=weight ρ z*∑j,(∑k,M j k*V z k)*V z j:=by
    rw[MS]
    simp only[f,wT,vP,V,ma]
   have hn:0<=fun z=>∑j,f j z:=by
    intro z
    change 0<=∑j,f j z
    rw[he]
    apply mn (weight_nonneg _ _)
    by_cases hz:V z=0
    ·simp[hz]
    ·exact(hM _ hz).le
   obtain⟨j,hj⟩:=Function.ne_iff.1 hG
   obtain⟨z,hz,hv⟩:=nI hρ hj
   have hc:Continuous (fun z=>∑j,f j z):=continuous_finsetSum _ fun _ _=>(CW _ _).mul (Vl _)
   have hp:=Ip hc
    (integrable_finsetSum _ fun j _=>hf j) hn
    (show(∑j,f j z)≠0 from(he z).trans_ne (Mp (weight_pos hz) (hM _ (Function.ne_iff.2 ⟨j,hv⟩))).ne')
   rw[integral_finsetSum _ (fun j _=>hf j)] at hp
   exact hp
  have derivative_zero{ρ:ℝ}{n D}(hρ:0<ρ)(m)(hn:n<=D){q}(hq:q.totalDegree<=D)(hz:∀p:(MvPolynomial (Fin 2) ℝ),p.totalDegree+n<=D->pair ρ (shift ρ m n p) q=0):(dS m)^[n] q=0:=by
   by_contra he
   have hd:((dS m)^[n] q).totalDegree+n<=D:=by
    have:=dgt m q n
    omega
   have h:=hz _ hd
   rw[paSh] at h
   exact Mz (pZ _ (by norm_num)) (Pp hρ n he).ne' h
  refine ⟨tAS,lTZ,?_⟩
  intro m v ρ d M hρ degree F hl ha hM ho j p
  let D:=max 3 (max (d+1) p.totalDegree)
  choose G hG hF using fun k=>gR hρ D (F k) (hl k)
  have hdir (i):(dS (m i))^[d+1] (proj (v i) G)=0:=by
   apply derivative_zero hρ _ ((Lx _ _).t (LX _ _)) (Dj hG _)
   intro q hq
   rw[pJ]
   refine Eq.trans (um rfl fun k _=>?_) (ha i q)
   rw[TQ,hF k _ ((DH ρ (m i) (d+1) q).t hq)]
  have hg:G=0:=by
   by_contra hn
   exact(enP hρ hM hn).ne' (by
    refine Eq.trans (um rfl fun k _=>?_) (ho G (degree D (Lx _ _) G hG hdir) hdir)
    exact(hF k _ (Dj hG _)).s)
  rw[hF _ _ ((LX _ _).t (LX _ _)),hg,Pi.zero_apply]
  simp[pair,VZ]
end Planar.Mt
end
section
open MeasureTheory Filter Topology Finset
open scoped Classical
namespace Planar.Fi
/- Vanishing of weighted moments. The only assumption on the limiting
process is that it is a nontrivial filter. The quadratic pairing on
the coefficient algebra is positive on squares. -/
set_option maxHeartbeats 4800000 in
lemma finiteMoments {σ Lb:Type*} [Fintype σ] (U:Filter ℕ) [U.NeBot]
    (G:Subalgebra ℝ (Lb->ℝ))(Λ:(Lb->ℝ)->ℝ)(v:Lb->σ->ℝ)
    (w:ℕ->Finset Lb)(m:Lb->ℝ)(h:ℕ->Lb->ℝ)(Q:ℕ->Lb->(Polynomial ℝ))(ρ:ℝ)(d:ℕ)
    (B:(σ->ℝ)≃ₗ[ℝ](σ->ℝ)) :
  let value(p:(MvPolynomial (Fin 2) ℝ))(z:(ℝ×ℝ)):ℝ := MvPolynomial.eval ![z.1,z.2] p
  let weight(ρ:ℝ)(z:(ℝ×ℝ)):ℝ:=max 0 (ρ^2-z.1^2-z.2^2)
  let wT(ρ:ℝ)(p:(MvPolynomial (Fin 2) ℝ))(z:(ℝ×ℝ)):ℝ:=weight ρ z*value p z
  let dS(m:ℝ)(p:(MvPolynomial (Fin 2) ℝ)):(MvPolynomial (Fin 2) ℝ):=MvPolynomial.pderiv 0 p+MvPolynomial.C m*MvPolynomial.pderiv 1 p
  let proj(a:σ->ℝ)(G:σ->(MvPolynomial (Fin 2) ℝ)):(MvPolynomial (Fin 2) ℝ):=∑j,MvPolynomial.C (a j)*G j
  let Pos(M:σ->σ->ℝ):Prop:=∀x:σ->ℝ,x≠0->0<∑j,(∑k,M j k*x k)*x j
  let vQ(f:(ℝ×ℝ)->ℝ)(m h:ℝ)(q:(Polynomial ℝ)):ℝ:=∫x:ℝ,f (x,m*x+h)*q.eval x
  let col(v:Lb->σ->ℝ)(j:σ)(i:Lb):ℝ:=v i j
  let gram(Λ:(Lb->ℝ)->ℝ)(v:Lb->σ->ℝ)(j k:σ):ℝ:=Λ (col v j*col v k)
  let L(w:ℕ->Finset Lb)(m:Lb->ℝ)(h:ℕ->Lb->ℝ)
    (Q:ℕ->Lb->(Polynomial ℝ))(ρ:ℝ)(g:Lb->ℝ)(p:(MvPolynomial (Fin 2) ℝ))(n:ℕ):ℝ:=(∑i∈w n,g i*vQ (wT ρ p) (m i) (h n i) (Q n i))/(n:ℝ)
  (∀f∈G,∀g∈G,Λ (f+g)=Λ f+Λ g)->
    (∀c:ℝ,∀f∈G,Λ (c•f)=c*Λ f)->
    (∀f∈G,f≠0->0<Λ (f*f))->
    Pos (gram Λ v)->(∀b j,∑k,gram Λ v j k*B b k=b j)->
    0<ρ->
    (∀D:ℕ,3<=D->∀P:σ->(MvPolynomial (Fin 2) ℝ),(∀j,(P j).totalDegree<=D)->
      (∀i,(dS (m i))^[d+1] (proj (v i) P)=0)->∀j,(P j).totalDegree<=d+1)->
    m∈G->(∀j,col v j∈G)->
    (∀ᶠ n in U,∀i∈w n,(Q n i).natDegree<=d)->
    (∀ᶠ n in U,∀P:σ->(MvPolynomial (Fin 2) ℝ),(∀j,(P j).totalDegree<=d+1)->
      (∀i,(dS (m i))^[d+1] (proj (v i) P)=0)->
       ∑i∈w n,vQ (wT ρ (proj (v i) P)) (m i) (h n i) (Q n i)=0)->
    (∀g∈G,∀p:(MvPolynomial (Fin 2) ℝ),∃t,Filter.Tendsto (L w m h Q ρ g p) U (𝓝 t))->
    (∀g∈G,(∀j,Λ (g*col v j)=0)->∀p,Filter.Tendsto (L w m h Q ρ g p) U (𝓝 0))->
    ∀g∈G,∀p,Filter.Tendsto (L w m h Q ρ g p) U (𝓝 0) := by
  intro value weight wT dS proj Pos vQ col gram L hAdd hSmul hPos hp slv hρ degree hm hv hdeg ho hlim hzero
  let shell(ρ:ℝ):(MvPolynomial (Fin 2) ℝ):=MvPolynomial.C (ρ^2)-MvPolynomial.X 0^2-MvPolynomial.X 1^2
  let disk(ρ:ℝ):={z:(ℝ×ℝ)|0<ρ^2-z.1^2-z.2^2}
  let test(ρ:ℝ)(d:ℕ)(m:ℝ)(p:(MvPolynomial (Fin 2) ℝ)):(ℝ×ℝ)->ℝ:=(disk ρ).indicator (value ((dS m)^[d+1] (shell ρ^(d+2)*p)))
  let ah(ρ:ℝ)(d:ℕ)(m:Lb->ℝ)
    (v:Lb->σ->ℝ)(F:σ->((ℝ×ℝ)->ℝ)->ℝ):Prop:=∀i p,∑j,v i j*F j (test ρ d (m i) p)=0
  let OH(ρ:ℝ)(d:ℕ)(m:Lb->ℝ)
    (v:Lb->σ->ℝ)(M:σ->σ->ℝ)(F:σ->((ℝ×ℝ)->ℝ)->ℝ):Prop:=∀G:σ->(MvPolynomial (Fin 2) ℝ),(∀j,(G j).totalDegree<=d+1)->
    (∀i,(dS (m i))^[d+1] (proj (v i) G)=0)->
    ∑j,F j (wT ρ (proj (M j) G))=0
  let dot(v:Lb->σ->ℝ)(x:σ->ℝ):Lb->ℝ:=∑j,x j•col v j
  obtain ⟨tAS,lTZ,dual⟩:=Mt.diskDuality σ Lb
  have dA(v)(x:σ->ℝ)(i:Lb):dot v x i=∑j,v i j*x j:=by simp only[dot,sa,Pi.smul_apply,sE,col,mc]
  have DM(hv:∀j,col v j∈G)(x):dot v x∈G:=G.sum_mem fun j _=>G.smul_mem (hv j) _
  have hz0:Λ 0=0:=by simpa using hSmul 0 0 G.zero_mem
  have hSub{f g}(hf:f∈G)(hg:g∈G):Λ (f-g)=Λ f-Λ g:=by
   rw[se,hAdd _ hf _ (G.neg_mem hg)]
   have he:=hSmul (-1) _ hg
   rw[neg_one_smul,neg_one_mul] at he
   rw[he,se]
  have hSum{ι}(s:Finset ι)(f:ι->Lb->ℝ)(hf:∀j∈s,f j∈G):Λ (∑j∈s,f j)=∑j∈s,Λ (f j):=by induction s using iu with
   |empty=>simp[hz0]
   |@insert j s hj ih=>
    have hu:∀k∈s,f k∈G:=fun _ h=>hf _ (mem_insert_of_mem h)
    rw[sum_insert hj,sum_insert hj,hAdd _ (hf _ (Mi _ _)) _ (G.sum_mem hu),ih hu]
  have hExpand(hv:∀j,col v j∈G){g}(hg:g∈G)(x):Λ (g*dot v x)=∑j,Λ (g*col v j)*x j:=by
   simp only[dot,MS,mul_smul_comm]
   rw[hSum _ _ (fun j _=>G.smul_mem (G.mul_mem hg (hv j)) _)]
   exact um rfl fun j _=>(hSmul _ _ (G.mul_mem hg (hv j))).t (mc _ _)
  have prj{g:Lb->ℝ}(hg:g∈G):∃a:σ->ℝ,∀j,Λ ((g-dot v a)*col v j)=0:=by
   let b:=fun j=>Λ (g*col v j)
   refine⟨B b,fun j=>?_⟩
   rw[sm,hSub (G.mul_mem hg (hv j)) (G.mul_mem (DM hv _) (hv j)),mc (dot v _),hExpand hv (hv j),sub_eq_zero]
   exact(slv b j).s
  have jLin{g:Lb->ℝ}(hg:g∈G){a}(ha:∀j,Λ ((g-dot v a)*col v j)=0)(b):Λ (g*dot v (B b))=∑j,a j*b j:=by
   have he:=hExpand hv (G.sub_mem hg (DM hv a)) (B b)
   simp[ha,zero_mul,sum_const_zero] at he
   rw[sm,hSub (G.mul_mem hg (DM hv _)) (G.mul_mem (DM hv _) (DM hv _)),sub_eq_zero] at he
   rw[he,mc (dot v a),hExpand hv (DM hv _)]
   refine um rfl fun j _=>?_
   rw[mc (dot v _),hExpand hv (hv j),mc]
   exact cA (a j*·) (slv b j)
  have natSum(s:Finset ℕ)(f:ℕ->Lb->ℝ)(hf:∀j∈s,f j∈G):Λ (∑j∈s,f j)=∑j∈s,Λ (f j):=by induction s using iu with
   |empty=>simp[hz0]
   |@insert j s hj ih=>
    have hu:∀k∈s,f k∈G:=fun _ h=>hf _ (mem_insert_of_mem h)
    rw[sum_insert hj,sum_insert hj,hAdd _ (hf _ (Mi _ _)) _ (G.sum_mem hu),ih hu]
  have wtI(ρ m h:ℝ)(p)(q:(Polynomial ℝ)):iG (fun x:ℝ=>wT ρ p (x,m*x+h)*q.eval x):=by
   have hc:Continuous (wT ρ p):=by
    unfold wT weight value
    have he:Continuous (fun z:(ℝ×ℝ)=> (![z.1,z.2] : Fin 2->ℝ)) := by
     apply continuous_pi
     intro i
     fin_cases i <;> simp <;> fun_prop
    exact Continuous.mul (by fun_prop) (p.continuous_eval.cp he)
   apply ((hc.cp (by fun_prop)).mul q.continuous).icp
   apply HasCompactSupport.mul_right
   refine HasCompactSupport.of_support_subset_isCompact
    (isCompact_Icc (a:=-|ρ|) (b:=|ρ|)) ?_
   intro x hx
   apply abs_le.1
   by_contra! hlt
   have hx' : ρ^2<x^2 := sq_lt_sq.mpr hlt
   apply hx
   change wT ρ p (x,m*x+h)=0
   unfold wT weight
   dsimp only
   rw[mQ (by nlinarith[sP (m*x+h)]),zero_mul]
  have wtA (ρ)(p u):wT ρ (p+u)=wT ρ p+wT ρ u:=by
   funext z; simp[wT,value,map_add,MA]
  have wtS (ρ)(c:ℝ)(p):wT ρ (c•p)=c•wT ρ p:=by
   funext z; simp[wT,value,←MvPolynomial.C_mul',map_mul,MvPolynomial.eval_C,ml (weight _ _) c]
  let lnF(ρ m h:ℝ)(q:(Polynomial ℝ)):(MvPolynomial (Fin 2) ℝ)→ₗ[ℝ] ℝ := {
   toFun p:=vQ (wT ρ p) m h q
   map_add' p u:=by
    simp only[vQ,wtA,Pi.add_apply,AM]
    exact integral_add (wtI _ _ _ _ _) (wtI _ _ _ _ _)
   map_smul' c p:=by
    simp only[vQ,wtS,Pi.smul_apply,sE,RingHom.id_apply,ma]
    exact integral_const_mul _ _ }
  have LAdd(w:ℕ->Finset Lb)(m:Lb->ℝ)(h)(Q:ℕ->Lb->(Polynomial ℝ))(ρ:ℝ)(g:Lb->ℝ)(p u:(MvPolynomial (Fin 2) ℝ))(n:ℕ):L w m h Q ρ g (p+u) n=L w m h Q ρ g p n+L w m h Q ρ g u n:=by
   have he (a b:ℝ)(q:(Polynomial ℝ)):vQ (wT ρ (p+u)) a b q=vQ (wT ρ p) a b q+vQ (wT ρ u) a b q:=map_add (lnF ρ a b q) p u
   simp[L,he,MA,Sa,add_div]
  have LSm(w:ℕ->Finset Lb)(m:Lb->ℝ)(h:ℕ->Lb->ℝ)(Q:ℕ->Lb->(Polynomial ℝ))(ρ)(g:Lb->ℝ)(c)(p)(n):L w m h Q ρ g (c•p) n=c*L w m h Q ρ g p n:=by
   have he (a b:ℝ)(q:(Polynomial ℝ)):vQ (wT ρ (c•p)) a b q=c*vQ (wT ρ p) a b q:=Mm (lnF ρ a b q) c p
   simp[L,he,ml (g _) c,←MS,Md]
  have projection(hlim:∀g∈G,∀p:(MvPolynomial (Fin 2) ℝ),∃t,Filter.Tendsto (L w m h Q ρ g p) U (𝓝 t))(hzero:∀g∈G,(∀j,Λ (g*col v j)=0)->
     ∀p,Filter.Tendsto (L w m h Q ρ g p) U (𝓝 0)):∃F:σ->((ℝ×ℝ)->ℝ)->ℝ,(∀j,IsLinearMap ℝ (fun p:(MvPolynomial (Fin 2) ℝ)=>F j (wT ρ p)))∧∀g∈G,∀p,Filter.Tendsto (L w m h Q ρ g p) U
      (𝓝 (Λ (g*dot v (fun j=>F j (wT ρ p))))):=by
   let b (ψ:(ℝ×ℝ)->ℝ)(j:σ):=U.limUnder fun n=>(∑i∈w n,v i j*vQ ψ (m i) (h n i) (Q n i))/(n:ℝ)
   have hb (j:σ)(p:(MvPolynomial (Fin 2) ℝ)):Filter.Tendsto (L w m h Q ρ (col v j) p) U (𝓝 (b (wT ρ p) j)):=by
    obtain⟨t,ht⟩:=hlim _ (hv j) p
    have he:b (wT ρ p) j=t:=ht.limUnder_eq
    rwa[he]
   have hl:IsLinearMap ℝ (fun p:(MvPolynomial (Fin 2) ℝ)=>b (wT ρ p)):=by
    constructor
    ·intro p u
     funext j
     refine Tq (hb j (p+u)) ?_
     simpa only[Pi.add_apply,←LAdd] using(hb j p).add (hb j u)
    intro c p
    funext j
    refine Tq (hb j (c•p)) ?_
    simpa only[Pi.smul_apply,sE,←LSm] using(hb j p).cm c
   refine⟨fun j ψ=>B (b ψ) j,?_,?_⟩
   ·intro j
    constructor
    ·intro p u
     dsimp only
     rw[hl.map_add,map_add,Pi.add_apply]
    intro c p
    dsimp only
    rw[hl.map_smul,Mm,Pi.smul_apply]
   intro g hg p
   obtain⟨a,ha⟩:=prj hg
   have ht:=hzero _ (G.sub_mem hg (DM hv a)) ha p
   have hsum:=tf univ (fun j _=>(hb j p).cm (a j))
   have hu:=ht.add hsum
   rw[za,←jLin hg ha] at hu
   refine hu.congr' (.fa fun n=>?_)
   exact((show L w m h Q ρ g p n=L w m h Q ρ (g-dot v a) p n+∑j,a j*L w m h Q ρ (col v j) p n from by
    simp only[L,Pi.sub_apply,sm,SD,Sd]
    rw[sub_add_eq_add_sub,eq_sub_iff_add_eq]
    congr 1
    simp only[dot,sa,Pi.smul_apply,sE,Sm,←Md,←sum_div,MS,ma]
    rw[sum_comm])).s
  have teC(ρ)(d)(p):∃(N:ℕ)(q:ℕ->(MvPolynomial (Fin 2) ℝ)),∀t,test ρ d t p=wT ρ (∑k∈range N,t^k•q k):=by
   obtain⟨N,q,hq⟩:=tAS ρ d p
   refine⟨N,q,fun t=>?_⟩
   funext z
   apply Eq.trans (show test ρ d t p z=∑j∈range N,t^j*wT ρ (q j) z from hq t z)
   simp[wT,value,map_sum,←MvPolynomial.C_mul',map_mul,MvPolynomial.eval_C,MS]
   exact um rfl fun _ _=>ml _ _ _
  let response(v:Lb->σ->ℝ)(m:Lb->ℝ)(F:σ->((ℝ×ℝ)->ℝ)->ℝ)
    (ρ:ℝ)(N:ℕ)(q:ℕ->(MvPolynomial (Fin 2) ℝ)):Lb->ℝ:=∑k∈range N,m^k*dot v (fun j=>F j (wT ρ (q k)))
  have rspn{F:σ->((ℝ×ℝ)->ℝ)->ℝ}(hl:∀j,IsLinearMap ℝ (fun p:(MvPolynomial (Fin 2) ℝ)=>F j (wT ρ p))){p}{N}{q}(ht:∀t,test ρ d t p=wT ρ (∑k∈range N,t^k•q k))(v:Lb->σ->ℝ)(m:Lb->ℝ)(i:Lb):response v m F ρ N q i=∑j,v i j*F j (test ρ d (m i) p):=by
   simp[response,sa,Pi.mul_apply,Pi.pow_apply,dA,MS,ht]
   rw[sum_comm]
   refine um rfl fun j _=>?_
   have he:F j (wT ρ (∑k∈range N,m i^k•q k))=∑k∈range N,m i^k*F j (wT ρ (q k)):=Ci (IsLinearMap.mk' _ (hl j)) (range N) (fun k=>m i^k) q
   rw[he,MS]
   exact um rfl fun _ _=>ml _ _ _
  have annh{F:σ->((ℝ×ℝ)->ℝ)->ℝ}(hm:m∈G)(hv:∀j,col v j∈G)(hdeg:∀ᶠ n in U,∀i∈w n,(Q n i).natDegree<=d)(hl:∀j,IsLinearMap ℝ (fun p:(MvPolynomial (Fin 2) ℝ)=>F j (wT ρ p)))(hu:∀g∈G,∀p,Filter.Tendsto (L w m h Q ρ g p) U
     (𝓝 (Λ (g*dot v (fun j=>F j (wT ρ p)))))):ah ρ d m v F:=by
   intro i p
   obtain⟨N,q,ht⟩:=teC ρ d p
   rw[←rspn hl ht]
   let r:=response v m F ρ N q
   have hr:r∈G:=G.sum_mem fun k _=>G.mul_mem (G.pow_mem hm k) (DM hv _)
   have hz:Λ (r*r)=0:=by
    have hu':=tf (range N) fun k _=>hu _ (G.mul_mem hr (G.pow_mem hm k)) (q k)
    have hlim:Filter.Tendsto (fun n=>∑k∈range N,L w m h Q ρ (r*m^k) (q k) n) U
      (𝓝 0):=by
     refine tN.congr' ?_
     filter_upwards[hdeg] with n hn
     exact((show ∑k∈range N,L w m h Q ρ (r*m^k) (q k) n=0 from by
      simp only[L,←sum_div,Pi.mul_apply,Pi.pow_apply]
      rw[sum_comm]
      suffices hi:∀i∈w n,∑k∈range N,r i*m i^k*vQ (wT ρ (q k)) (m i) (h n i) (Q n i)=0 by rw[sum_eq_zero hi,zd]
      intro i hi
      simp only[ma,←MS]
      have hz:vQ (test ρ d (m i) p) (m i) (h n i) (Q n i)=0:=lTZ _ _ _ _ _ _ (hn i hi)
      rw[ht] at hz
      have he:=Ci (lnF ρ (m i) (h n i) (Q n i)) (range N) (fun k=>m i^k) q
      exact mul_eq_zero_of_right _ (he.s.t hz))).s
    have he:=Tq hu' hlim
    conv_lhs=>arg 1;rhs;unfold r response
    rw[MS,natSum (range N) (fun k=>r*(m^k*dot v (fun j=>F j (wT ρ (q k))))) (fun k _=>G.mul_mem hr (G.mul_mem (G.pow_mem hm k)
     (DM hv _)))]
    simpa only[ma] using he
   have hr':r=0:=by
    by_contra hn
    exact(hPos r hr hn).ne' hz
   exact cG hr' i
  have Pj(T:(MvPolynomial (Fin 2) ℝ)→ₗ[ℝ] ℝ)(a:σ->ℝ)(P):T (proj a P)=∑j,a j*T (P j):=by simp only[proj,MvPolynomial.C_mul',map_sum,Mm,sE]
  have fnr(n)(P)(ho:∑i∈w n,vQ (wT ρ (proj (v i) P)) (m i) (h n i) (Q n i)=0):∑j,L w m h Q ρ (col v j) (P j) n=0:=by
   simp only[L,←sum_div]
   rw[sum_comm]
   apply div_eq_zero_iff.2
   left
   refine Eq.trans (um rfl fun i _=>?_) ho
   exact(Pj (lnF ρ (m i) (h n i) (Q n i)) (v i) P).s
  have hv':∀j,col v j∈G:=hv

  obtain⟨F,hl,hu⟩:=projection hlim hzero
  have ha:=annh hm hv' hdeg hl hu
  have hb:OH ρ d m v (gram Λ v) F:=by
   intro P hP hd
   have ht:Filter.Tendsto (fun n=>∑j,L w m h Q ρ (col v j) (P j) n) U (𝓝 0):=by
    refine tN.congr' ?_
    filter_upwards[ho] with n hn
    exact(fnr n P (hn P hP hd)).s
   have he:=Tq (tf univ fun j _=>hu _ (hv' j) (P j)) ht
   have hx (j:σ):F j (wT ρ (proj (gram Λ v j) P))=∑k,gram Λ v j k*F j (wT ρ (P k)):=Pj (IsLinearMap.mk' _ (hl j)) (gram Λ v j) P
   simp_rw [hx]
   rw[sum_comm]
   refine Eq.trans (um rfl fun j _=>?_) he
   rw[hExpand hv' (hv' j)]
   refine um rfl fun k _=>?_
   unfold gram;rw[mc (col v k)]
  have hz:∀j p,F j (wT ρ p)=0:=dual m v ρ d (gram Λ v) hρ degree F hl ha hp hb
  intro g hg p
  have ht:=hu g hg p
  simpa only[dot,hz,zero_smul,sum_const_zero,mul_zero,hz0] using ht
end Planar.Fi
end
section
open MeasureTheory Filter Topology Finset
open scoped Classical
namespace Planar.Transverse
/- Moving transverse lines. Uniform weak convergence on bounded
families of test functions controls the intersection sum even when
the testing line and its polynomial depend on the index. -/
set_option maxHeartbeats 4800000 in
lemma transverseSum {ι Lb:Type*} (F:Filter ι)
    (I:ι->Finset Lb)(R:ι->ℕ)(g m:Lb->ℝ)(h:ι->Lb->ℝ)(Q:ι->Lb->(Polynomial ℝ))
    (Ω:Set (ℝ×ℝ))(A C a M:ℝ)(φ:(ℝ×ℝ)->ℝ) :
  let Of{E:Type}[Norm E](f:E->ℝ)(K:ℝ):Prop:=∀x,K<=‖x‖->f x=0
  let ag(f:(ℝ×ℝ)->ℝ)(m h:ℝ):ℝ:=∫x:ℝ,f (x,m*x+h)
  let HT(m h m' h':ℝ):(ℝ×ℝ):=let x:=(h'-h)/(m-m')
   (x,m*x+h)
  let vQ(f:(ℝ×ℝ)->ℝ)(m h:ℝ)(q:(Polynomial ℝ)):ℝ:=∫x:ℝ,f (x,m*x+h)*q.eval x
  let BD(C:ℝ)(q:(Polynomial ℝ)):Prop:=q.natDegree<=2∧∀j≤2,|q.coeff j|<=C
  let FI(Ω:Set (ℝ×ℝ))(M:ℝ):Prop:=∀z∈Ω,‖z‖<M
  let average(I:ι->Finset Lb)(R:ι->ℕ)(g m:Lb->ℝ)
    (h:ι->Lb->ℝ)(Q:ι->Lb->(Polynomial ℝ))(i:ι)(f:(ℝ×ℝ)->ℝ):ℝ:=(∑l∈I i,g l*vQ f (m l) (h i l) (Q i l))/(R i:ℝ)
  let Control(C:ℝ)(I:Finset Lb)(R:ℕ)(g m:Lb->ℝ)
    (Q:Lb->(Polynomial ℝ)):Prop:=0<R∧(I.card:ℝ)<=C*R∧∀l∈I,|m l|<=C∧|g l|<=C∧BD C (Q l)
  let CN(F:Filter ι)(M:ℝ)(T:ι->((ℝ×ℝ)->ℝ)->ℝ):Prop:=∃L:ℝ,0<=L∧∀ᶠ i in F,∀f u:(ℝ×ℝ)->ℝ,Continuous f->Continuous u->
    Of f M->Of u M->∀e:ℝ,0<=e->(∀z,|f z-u z|<=e)->
     |T i f-T i u|<=L*e
  let Wk(F:Filter ι)(Ω:Set (ℝ×ℝ))(A:ℝ)(T:ι->((ℝ×ℝ)->ℝ)->ℝ):Prop:=∀f:(ℝ×ℝ)->ℝ,Continuous f->(∀z∉Ω,f z=0)->
    Filter.Tendsto (fun i=>T i f) F (𝓝 (A*∫z,f z))
  let mY(φ:(ℝ×ℝ)->ℝ)(q:(Polynomial ℝ))(z:(ℝ×ℝ)):ℝ:=φ z*q.eval z.1
  let entry(φ:(ℝ×ℝ)->ℝ)(m h m' h':ℝ)(q q':(Polynomial ℝ)):ℝ:=mY (mY φ q) q' (HT m h m' h')/|m-m'|
  ∀(_:1<=C)(_:0<a)(_:0<=M)(_:FI Ω M)(_:∀ᶠ i in F,Control C (I i) (R i) g m (Q i))(_:Wk F Ω A (average I R g m h Q))(_:Continuous φ)(_:∀z∉Ω,φ z=0)(_:CN F M (average I R g m h Q)),∀ε:ℝ,0<ε->∀ᶠ i in F,∀m' h',|m'|<=C->|h'|<=C->
     (∀l∈I i,a<=|m l-m'|)->∀q',BD C q'->
     |(∑l∈I i,g l*entry φ (m l) (h i l) m' h' (Q i l) q')/(R i:ℝ)-A*ag (mY φ q') m' h'|<=ε := by
  intro Of ag HT vQ BD FI average Control CN Wk mY entry hc ha hm hM hi hw hφ hs hControl
  let Kr (δ:ℝ)(k:ℝ->ℝ):Prop:=Continuous k ∧ (∀t,0<=k t) ∧ (∀t,k t≠0->|t|<δ) ∧ (∫t,k t)=1
  let Coeffs(C:ℝ):=↥(cB (0:(Fin 3)->ℝ) C)
  let Param(C:ℝ):=↥(cB (0:ℝ) C)
  let Py{C:ℝ}(v:Coeffs C)(x:ℝ):ℝ:=∑j:(Fin 3),v.1 j*x^j.1
  let pack{C:ℝ}{q:(Polynomial ℝ)}(hq:BD C q):Coeffs C:=⟨fun j=>q.coeff j.1,by
    rw[Mb,dz]
    apply(pN ((An _).t (hq.2 0 (by decide)))).2
    intro j
    rw[na]
    exact hq.2 _ (nL j.2)⟩
  let parameter{C:ℝ}{x:ℝ}(h:|x|<=C):Param C:=⟨x,by rwa[Mb,dz,na]⟩
  let strip(k:ℝ->ℝ)(m h:ℝ)(z:(ℝ×ℝ)):ℝ:=k (z.2-(m*z.1+h))
  have packEval{C:ℝ}{q:(Polynomial ℝ)}(hq:BD C q)(x):Py (pack hq) x=q.eval x:=by
   rw[Polynomial.eval_eq_sum_range' (n:=3) (Nat.lt_succ_iff.2 hq.1)]
   exact Fin.sum_univ_eq_sum_range (fun j=>q.coeff j*x^j) 3
  have bdOne{C:ℝ}(hc:1<=C):BD C 1:=by
   refine⟨by simp,fun j _=>?_⟩
   rw[Polynomial.coeff_one]
   split<;>simp<;>linarith
  have nV(C):Continuous (fun w:Coeffs C×ℝ=>Py w.1 w.2):=by
   unfold Py
   exact continuous_finsetSum _ fun j _=>((nt j).cp (continuous_subtype_val.cp continuous_fst)).mul
     (continuous_snd.pow _)
  have off{M:ℝ}{Ω}{f}(h:FI Ω M)(hf:∀z∉Ω,f z=0):Of f M:=fun z hz=>hf z fun h'=>(h z h').neG hz
  have oG{M:ℝ}{f:(ℝ×ℝ)->ℝ}(h:Of f M)(x y)(hx:M<=|x|):f (x,y)=0:=by
   apply h
   rw[Prod.norm_def]
   exact le_max_of_le_left (na x ▸ hx)
  have uF{M:ℝ}{P}[MetricSpace P][CompactSpace P]{f:P->(ℝ×ℝ)->ℝ}(hf:Continuous (uC f))(hs:∀p,Of (f p) M):UniformContinuous (uC f):=by
   apply HasCompactSupport.uniformContinuous_of_continuous _ hf
   apply HasCompactSupport.of_support_subset_isCompact
    (isCompact_univ (X:=P)|>.prod (iB (0:(ℝ×ℝ)) M))
   intro w hw
   refine⟨Mu _,?_⟩
   rw[Mb,dz]
   exact Lg fun h=>hw (hs _ _ h.le)
  have cm{E:Type}[Nc E][ProperSpace E]
    {f:E->ℝ}{K:ℝ}(h:Of f K):HasCompactSupport f:=by
   apply HasCompactSupport.of_support_subset_isCompact (iB (0:E) K)
   intro x hx
   rw[Mb,dz]
   exact Lg fun h'=>hx (h x h'.le)
  have slice{f:(ℝ×ℝ)->ℝ}{K}(h:Of f K)(x y)(hy:K<=|y|):f (x,y)=0:=by
   apply h
   rw[Prod.norm_def]
   exact le_max_of_le_right (na y ▸ hy)
  have iE{M ε:ℝ}{E:Type}[Nc E][ProperSpace E][MeasureSpace E][IsFiniteMeasureOnCompacts (volume:Measure E)]{f g:E->ℝ}(hf:iG f)(hg:iG g)(hs:Of f M)(ht:Of g M)(he:∀x,|f x-g x|<=ε):|(∫x,f x)-∫x,g x|<=ε*volume.real (cB (0:E) M):=by
   rw[←integral_sub hf hg,←na]
   rw[←IZ (s:=cB (0:E) M)]
   ·apply norm_setIntegral_le_of_norm_le_const (iB _ _).measure_lt_top
    intro x _
    rw[na]
    exact he x
   intro x hx
   rw[Mb,dz,not_le] at hx
   rw[hs _ hx.le,ht _ hx.le,Sb]
  have uniform{ε:ℝ}{T}(hw:Wk F Ω A T)(ht:CN F M T)(hM:FI Ω M){P}[MetricSpace P][CompactSpace P](f:P->(ℝ×ℝ)->ℝ)(hf:Continuous (uC f))(hs:∀p z,z∉Ω->f p z=0)(hε:0<ε):
    ∀ᶠ i in F,∀p,|T i (f p)-A*(∫ z,f p z)|<=ε:=by
   have⟨L,hL,hl⟩:=ht
   let V:=volume.real (cB (0:(ℝ×ℝ)) M)
   have hv:0<=V:=by unfold V;positivity
   let e:=ε/(L+1+|A| *V)
   have he:0<e:=by unfold e;positivity
   have hc (p:P):Continuous (f p):=hf.cp (continuous_const.prodMk continuous_id)
   have ho (p:P):Of (f p) M:=off hM (hs p)
   have hi (p:P):iG (f p):=(hc p).icp (cm (ho p))
   have⟨η,hη,hη'⟩:=Metric.uniformContinuous_iff.1 (uF hf ho) e he
   have⟨S,_,hS,hp⟩:=isCompact_univ (X:=P) |>.finite_cover_balls hη
   have hw':∀ᶠ i in F,∀p∈S,|T i (f p)-A*(∫ z,f p z)|<=e:=by
    refine(eF hS).2 fun p _=>?_
    filter_upwards[Metric.tendsto_nhds.1 (hw (f p) (hc p) (hs p)) e he] with i hi'
    rw[de] at hi'
    exact hi'.le
   filter_upwards[hl,hw'] with i hu hu'
   intro p
   have⟨q,hq⟩:=Set.mem_iUnion.1 (hp (Mu p))
   have⟨hq',hd⟩:=Set.mem_iUnion.1 hq
   have hb (z:(ℝ×ℝ)):|f p z-f q z|<=e:=by
    rw[←de]
    exact(hη' (a:=(p,z)) (b:=(q,z)) (by
     rw[Prod.dist_eq,dist_self]
     exact max_lt hd hη)).le
   have he₂:=hu' q hq'
   have he₃:|A*(∫ z,f q z)-A*(∫ z,f p z)|<=|A| *(e*V):=by
    rw[aB,←Ms,Am]
    exact mulL (iE (hi p) (hi q) (ho p) (ho q) hb)
     (An _)
   apply(Al _ (T i (f q)) _).t
   apply(aA (hu _ _ (hc p) (hc q) (ho p) (ho q) _ he.le hb) ((Al _ _ _).t (aA he₂ he₃))).t
   have he':(L+1+|A| *V)*e=ε:=MD _ (by positivity)
   linarith only[he']
  have exK{δ:ℝ}(hδ:0<δ):∃k,Kr δ k:=by
   let b:ContDiffBump (0:ℝ):=⟨δ/2,δ,Hp hδ,Hs hδ⟩
   refine⟨b.normed volume,b.continuous_normed,b.nonneg_normed,?_,b.integral_normed⟩
   intro t ht
   change t∈Function.support (b.normed volume) at ht
   rw[b.support_normed_eq,Metric.mem_ball,dz,na] at ht
   exact ht
  have affine{δ M ε:ℝ}{k:ℝ->ℝ}(hk:Kr δ k){A}(hA:A≠0)(B c){g}(hg:Continuous g)(hs:Of g M)(he:∀t,|A*t+B|<δ->|g t-c|<=ε):|(∫t,g t*k (A*t+B))-(c/|A|)|<=ε/|A|:=by
   let u:=fun t=>k (A*t+B)
   have hu:(∫t,u t)=|A|⁻¹:=by
    have h:=Measure.integral_comp_mul_left (fun x=>k (x+B)) A
    rw[integral_add_right_eq_self,hk.2.2.2,sE,mo,abs_inv] at h
    exact h
   have hi:=iG.of_integral_ne_zero (hu.trans_ne (by positivity))
   have hj:iG (fun t=>g t*u t):=(hg.mul (hk.1.cp (by fun_prop))).icp (cm hs).mul_right
   have hm:|(∫t,g t*u t)-(∫t,c*u t)|<=∫t,ε*u t:=by
    rw[←integral_sub hj (hi.const_mul _),←na]
    apply(norm_integral_le_integral_norm _).t
    apply integral_mono (hj.sub (hi.const_mul _)).norm (hi.const_mul _)
    intro t
    change ‖g t*u t-c*u t‖<=ε*u t
    rw[na,←sm,Am,ao (show 0<=u t from hk.2.1 _)]
    by_cases h:u t=0
    ·simp[h]
    exact mulR (he _ (hk.2.2.1 _ h)) (hk.2.1 _)
   rw[integral_const_mul,integral_const_mul,hu,←dm,←dm] at hm
   exact hm
  have NH{δ:ℝ}{m h m' h' t η}(ha:0<a)(hm:|m|<=C)(ht:a<=|m-m'|)(hδ:δ<=a*(η/(C+1)))(hs:|(m-m')*t+(h-h')|<δ):dist (t,m*t+h) (HT m h m' h')<η:=by
   let x:=(h'-h)/(m-m')
   let hc:=(An _).t hm
   let he:(m-m')*(t-x)=(m-m')*t+(h-h'):=by
    unfold x
    rw[Ms,MD _ (abs_pos.1 (ha.te ht))]
    ring
   rw[←he,Am] at hs
   have h₂:=(lt_div_iff₀ (by positivity:0<C+1)).1 ((mul_lt_mul_iff_right₀ ha).1
     ((mulR ht (An _)).tl (hs.te hδ)))
   rw[Prod.dist_eq,max_lt_iff,de,de]
   change|t-x|<η∧|m*t+h-(m*x+h)|<η
   rw[add_sub_add_right_eq_sub,←Ms,Am]
   constructor
   ·exact(lR (An _) (by linarith:1<=C+1)).tl h₂
   rw[mc |m|]
   exact(mulL (hm.t (Lh zo))
    (An _)).tl h₂
  have cross{δ ε:ℝ}{k:ℝ->ℝ}{f:(ℝ×ℝ)->ℝ}(hk:Kr δ k){m h m' h' η}(ha:0<a)(hε:0<=ε)(hm:|m|<=C)(ht:a<=|m-m'|)(hδ:δ<=a*(η/(C+1)))(hf:Continuous f)(hs:Of f M)(he:∀z w,dist z w<η->|f z-f w|<=ε):|ag (fun z=>f z*strip k m' h' z) m h-(f (HT m h m' h')/|m-m'|)|<=ε/a:=by
   let g t:=f (t,m*t+h)
   have heq t:strip k m' h' (t,m*t+h)=k ((m-m')*t+(h-h')):=by
    unfold strip
    congr 1
    ring
   simp[ag,heq]
   exact(affine hk (abs_pos.1 (ha.te ht)) (h-h') (f (HT m h m' h')) (hf.cp (by fun_prop)) (fun t h=>oG hs _ _ (by rwa[←na]))
    (fun t h=>he _ _ (NH ha hm ht hδ h))).t (div_le_div_of_nonneg_left hε ha ht)
  have bk{δ ε:ℝ}{k:ℝ->ℝ}{f:(ℝ×ℝ)->ℝ}(hk:Kr δ k)(m h)(hf:Continuous f)(hs:Of f M)(he:∀z w,dist z w<δ->|f z-f w|<=ε):|(∫z,f z*strip k m h z)-ag f m h|<=ε*volume.real (cB (0:ℝ) M):=by
   let G (z:(ℝ×ℝ)):=f z*strip k m h z
   have hi:iG G (volume.prod volume):=(hf.mul ((hk.1.cp (by fun_prop)))).icp (cm hs).mul_right
   have ho:Of (fun x=>f (x,m*x+h)) M:=fun x hx=>oG hs _ _ (by rwa[←na])
   have hj:iG (fun x=>f (x,m*x+h)):=(hf.cp (by fun_prop)).icp (cm ho)
   have hu:Of (fun x=>∫y,G (x,y)) M:=by
    intro x hx
    have hu (y:ℝ):f (x,y)=0:=oG hs _ _ (by rwa[←na])
    simp[G,hu]
   rw[show(∫z,f z*strip k m h z)=∫x,∫y,G (x,y) from integral_prod G hi]
   apply iE hi.integral_prod_left hj hu ho
   intro x
   have hg:Continuous (fun t=>f (x,t)):=hf.cp (continuous_const.prodMk continuous_id)
   have ht:Of (fun t=>f (x,t)) M:=fun t ht=>slice hs x t (by rwa[←na])
   have hη:∀t,|1*t+-(m*x+h)|<δ->|f (x,t)-f (x,m*x+h)|<=ε:=by
    intro t ht
    rw[om,←se] at ht
    apply he
    rw[Prod.dist_eq,dist_self,de]
    exact max_lt ((An _).tl ht) ht
   have hb:=affine hk oz (-(m*x+h)) (f (x,m*x+h)) hg ht hη
   simpa only[G,strip,om,←se,abs_one,div_one] using hb
  have NM{φ:(ℝ×ℝ)->ℝ}(hc:Continuous φ)(q):Continuous (mY φ q):=hc.mul (q.continuous.cp continuous_fst)
  have FU{φ:(ℝ×ℝ)->ℝ}(hs:Of φ M)(q):Of (mY φ q) M:=by
   intro z hz
   unfold mY;rw[hs _ hz,zero_mul]
  have mulOne(φ):mY φ 1=φ:=by
   funext z
   simp[mY]
  have unM{ε:ℝ}(C)(hc:Continuous φ)(hs:Of φ M)(he:0<ε):∃η:ℝ,0<η∧∀q q':(Polynomial ℝ),BD C q->BD C q'->
     ∀z w,dist z w<η->
      |mY (mY φ q) q' z-mY (mY φ q) q' w|<=ε:=by
   let f (p:Coeffs C×Coeffs C)(z:(ℝ×ℝ)):=φ z*Py p.1 z.1*Py p.2 z.1
   have ho (p:Coeffs C×Coeffs C):Of (f p) M:=by
    intro z hz
    simp[f,hs z hz]
   obtain⟨η,hη,hη'⟩:=Metric.uniformContinuous_iff.1 (uF (((hc.cp continuous_snd).mul ((nV C).cp
     (continuous_fst.fst.prodMk continuous_snd.fst))).mul
     ((nV C).cp (continuous_fst.snd.prodMk continuous_snd.fst))) ho) ε he
   refine⟨η,hη,fun q q' hq hq' z w hzw=>?_⟩
   simpa[de,Function.uncurry_apply_pair,f,packEval hq,packEval hq',mY] using(hη' (a:=((pack hq,pack hq'),z)) (b:=((pack hq,pack hq'),w))
    (by rw[Prod.dist_eq,dist_self];exact max_lt hη hzw)).le
  have strips{ε:ℝ}{T}(hw:Wk F Ω A T)(ht:CN F M T)(hM:FI Ω M)(C)(hc:Continuous φ)(hs:∀z∉Ω,φ z=0){k}(hk:Continuous k)(hε:0<ε):∀ᶠ i in F,∀m' h':ℝ,|m'|<=C->|h'|<=C->∀q',BD C q'->
     |T i (fun z=>mY φ q' z*strip k m' h' z)-A*(∫z,mY φ q' z*strip k m' h' z)|<=ε:=by
   let f (p:Coeffs C×Param C×Param C)(z:(ℝ×ℝ)):=φ z*Py p.1 z.1*strip k p.2.1.1 p.2.2.1 z
   have ho (p:Coeffs C×Param C×Param C)(z:(ℝ×ℝ))(hz:z∉Ω):f p z=0:=by
    simp[f,hs z hz]
   filter_upwards[uniform hw ht hM f (by
    refine((hc.cp continuous_snd).mul ((nV C).cp
     (continuous_fst.fst.prodMk continuous_snd.fst))).mul (hk.cp ?_)
    exact continuous_snd.snd.sub
     (((continuous_subtype_val.cp continuous_fst.snd.fst).mul continuous_snd.fst).add
      (continuous_subtype_val.cp continuous_fst.snd.snd))) ho hε] with i hi
   intro m' h' hm hh q' hq
   simpa[f,packEval hq,parameter,mY] using hi (pack hq,parameter hm,parameter hh)
  have aV{ε:ℝ}{i}{δ η m' h'}{k}(hk:Kr δ k)(ha:0<a)(hc:0<=C)(hε:0<=ε)(hi:Control C (I i) (R i) g m (Q i))(hφ:Continuous φ)(ho:Of φ M)(ht:∀l∈I i,a<=|m l-m'|){q'}(hq':BD C q')(hδ:δ<=a*(η/(C+1)))(he:∀q q':(Polynomial ℝ),BD C q->BD C q'->
     ∀z w,dist z w<η->
      |mY (mY φ q) q' z-mY (mY φ q) q' w|<=ε):|average I R g m h Q i (fun z=>mY φ q' z*strip k m' h' z)-(∑l∈I i,g l*entry φ (m l) (h i l) m' h' (Q i l) q')/(R i:ℝ)|<=C^2*(ε/a):=by
   let⟨hr,hn,hu⟩:=hi
   unfold average
   apply AE hr hc hn (dN hε ha.le) (fun l hl=>(hu _ hl).2.1)
   intro l hl
   let⟨hm,_,hq⟩:=hu _ hl
   have hp:vQ (fun z=>mY φ q' z*strip k m' h' z) (m l) (h i l) (Q i l)=ag (fun z=>mY (mY φ (Q i l)) q' z*strip k m' h' z) (m l) (h i l):=by
    unfold vQ ag
    congr 1
    funext x
    dsimp [mY]
    ring
   rw[hp]
   exact(cross hk (h:=h i l) (h':=h') ha hε hm (ht _ hl) hδ
    (NM (NM hφ (Q i l)) q')
    (FU (FU ho (Q i l)) q') (he _ _ hq hq'))
  intro ε hε
  have hc':0<=C:=zo.t hc
  let V:=volume.real (cB (0:ℝ) M)
  have hv:0<=V:=by unfold V;positivity
  let e:=ε/(C^2/a+1+|A| *V)
  have he:0<e:=by unfold e;positivity
  have ho:=off hM hs
  have⟨η,hη,hη'⟩:=unM C hφ ho he
  let δ:=min η (a*(η/(C+1)))
  have⟨k,hk⟩:=exK (show 0<δ by unfold δ;positivity)
  have hu:=strips hw hControl hM C hφ hs hk.1 he
  filter_upwards[hi,hu] with i hi' hu'
  intro m' h' hm' hh' ht q' hq'
  have hu₁:=aV (h':=h') hk ha hc' he.le hi' hφ ho ht hq'
   (mr _ _) hη'
  rw[aB] at hu₁
  have hh (z w:(ℝ×ℝ))(hz:dist z w<δ):|mY φ q' z-mY φ q' w|<=e:=by
   simpa only[mulOne] using hη' _ _ (bdOne hc) hq' z w
    (hz.te (Ml _ _))
  have hu₄:=mulL (bk hk m' h' (NM hφ q') (FU ho q') hh) (An A)
  rw[←Am,Ms] at hu₄
  apply(Al _ _ _).t
  apply(aA hu₁ ((Al _ _ _).t (aA (hu' m' h' hm' hh' q' hq') hu₄))).t
  have he':(C^2/a+1+|A| *V)*e=ε:=MD _ (by positivity)
  change C^2*(e/a)+(e+|A| *(e*V))<=ε
  exact lq (Eq.trans (by ring) he')
end Planar.Transverse
end
section
open MeasureTheory Filter Topology Finset
open scoped Classical
namespace Planar.Section
/- A polynomial tuple outside a linear family has a normalized
orthogonal residual in every stable space containing the family. -/
set_option maxHeartbeats 3300000 in
lemma polynomialResidual {Lb:Type*} [Fintype Lb] (ρ:ℝ)
  (m h:Lb->ℝ) (d:ℕ) (V:Submodule ℝ (Lb->(Polynomial ℝ)))
  (W:(Lb->(Polynomial ℝ))->Prop) (z:Lb->(Polynomial ℝ)) :
  let weight(ρ:ℝ)(z:(ℝ×ℝ)):ℝ:=max 0 (ρ^2-z.1^2-z.2^2)
  let BD(C:ℝ)(q:(Polynomial ℝ)):Prop:=q.natDegree<=2∧∀j≤2,|q.coeff j|<=C
  let rad2(m h:ℝ):=h^2/(1+m^2)
  let lP(ρ m h:ℝ)(p q:(Polynomial ℝ)):=∫x:ℝ,weight ρ (x,m*x+h)*p.eval x*q.eval x
  d<=2->(∀i,rad2 (m i) (h i)<ρ^2)->
  (∀p∈V,∀i,(p i).natDegree<=d)->(∀p∈V,W p)->
  (∀p q,W p->W q->W (p-q))->(∀p,W p->∀s:ℝ,W (s•p))->
  W z->(∀i,(z i).natDegree<=d)->z∉V->
  ∃q:Lb->(Polynomial ℝ),W q∧(∀i,(q i).natDegree<=d)∧
    (∀p∈V,∑i,lP ρ (m i) (h i) (p i) (q i)=0)∧
    (∀i,BD 1 (q i))∧∃i,∃j:(Fin 3),|(q i).coeff j.1|=1 := by
  intro weight BD rad2 lP hd hh hdeg hV sub mul hz hzd hzV
  let fT(m h:ℝ):=-m*h/(1+m^2)
  let disk(ρ:ℝ):={z:(ℝ×ℝ)|0<ρ^2-z.1^2-z.2^2}
  have cW(ρ):Continuous (weight ρ):=by
   unfold weight
   fun_prop
  have ope(ρ):IsOpen (disk ρ):=isOpen_lt Cc (show Continuous (fun z:(ℝ×ℝ)=>ρ^2-z.1^2-z.2^2) by fun_prop)
  have dk{ρ}{z}(hz:z∈disk ρ):|z.1|<=|ρ|∧|z.2|<=|ρ|:=by
   change 0<ρ^2-z.1^2-z.2^2 at hz
   rw[←sq_le_sq,←sq_le_sq]
   constructor<;>nlinarith
  have weight_nonneg(ρ)(z):0<=weight ρ z:=Lx _ _
  have weight_pos{ρ}{z}(hz:z∈disk ρ):0<weight ρ z:=oL hz (LX _ _)
  have ftd(m h):(fT m h)^2+(m*fT m h+h)^2=rad2 m h:=by
   unfold fT rad2
   field_simp
   ring
  have lnf(ρ m h x)(hx:x∉cB (0:ℝ) (|ρ|+1)):weight ρ (x,m*x+h)=0:=by
   rw[Mb,dz,na,not_le] at hx
   unfold weight
   apply mQ
   dsimp only
   by_contra! hz
   have hh:=(dk (ρ:=ρ) (z:=(x,m*x+h)) hz).1
   dsimp only at hh
   linarith
  have prCn(ρ m h)(p q:(Polynomial ℝ)):Continuous (fun x:ℝ=>weight ρ (x,m*x+h)*p.eval x*q.eval x):=(((cW ρ).cp (by fun_prop)).mul
    p.continuous).mul q.continuous
  have prn(ρ m h)(p q:(Polynomial ℝ)):iG (fun x:ℝ=>weight ρ (x,m*x+h)*p.eval x*q.eval x) volume:=by
   apply(prCn ρ m h p q).icp
   apply HasCompactSupport.of_support_subset_isCompact
    (iB 0 (|ρ|+1))
   intro x hx
   by_contra he
   exact hx (by dsimp only;rw[lnf ρ m h x he,zero_mul,zero_mul])
  have lPN(ρ m h)(p):0<=lP ρ m h p p:=by
   apply integral_nonneg
   intro x
   dsimp only[Pi.zero_apply]
   rw[ma,←sq]
   exact mn (weight_nonneg _ _) (sP _)
  have lPP{m h ρ:ℝ}{p:(Polynomial ℝ)}(hh:rad2 m h<ρ^2)(hp:p≠0):0<lP ρ m h p p:=by
   obtain⟨x,hx,hr⟩:∃x,(x,m*x+h)∈disk ρ∧p.eval x≠0:=by
    let S:={x:ℝ| (x,m*x+h)∈disk ρ}
    have ho:IsOpen S:=(ope ρ).preimage (by fun_prop)
    have he:fT m h∈S:=by
     change 0<ρ^2-(fT m h)^2-(m*fT m h+h)^2
     linarith only[ftd m h,hh]
    by_contra! h'
    apply hp
    apply Polynomial.eq_zero_of_infinite_isRoot
    exact(infinite_of_mem_nhds _ (ho.mem_nhds he)).mono fun x hx=>h' x hx
   apply Ip (prCn _ _ _ _ _)
    (prn _ _ _ _ _) _ (x:=x)
   ·rw[ma,←sq]
    exact(Mp (weight_pos hx) (po hr)).ne'
   ·intro y
    dsimp only[Pi.zero_apply]
    rw[ma,←sq]
    exact mn (weight_nonneg _ _) (sP _)
  have lPC(ρ m h)(p q):lP ρ m h p q=lP ρ m h q p:=by
   apply integral_congr_ae
   exact Filter.Eventually.of_forall fun _=>ug _ _ _
  have lPA(ρ m h)(p q u):lP ρ m h (p+q) u=lP ρ m h p u+lP ρ m h q u:=by
   simp[lP,Polynomial.eval_add,MA,AM]
   exact integral_add (prn _ _ _ _ _) (prn _ _ _ _ _)
  have lPS(ρ m h z)(p q):lP ρ m h (z•p) q=z*lP ρ m h p q:=by
   simp only[lP,Polynomial.eval_smul,sE,ml (weight ρ _) z,ma]
   exact integral_const_mul _ _
  let pairing(ρ:ℝ)(m h:Lb->ℝ):(Lb->(Polynomial ℝ))→ₗ[ℝ] Module.Dual ℝ ((Lb->(Polynomial ℝ))) := {
   toFun p:=
    {toFun:=fun q=>∑i,lP ρ (m i) (h i) (q i) (p i)
     map_add':=by
      intro q u
      simp only[Pi.add_apply,lPA,Sa]
     map_smul':=by
      intro z q
      simp only[Pi.smul_apply,lPS,←MS,RingHom.id_apply,sE]}
   map_add':=by
    intro p q
    apply LinearMap.ext
    intro u
    change(∑i,lP ρ (m i) (h i) (u i) (p i+q i))=(∑i,lP ρ (m i) (h i) (u i) (p i))+∑i,lP ρ (m i) (h i) (u i) (q i)
    rw[←Sa]
    refine um rfl fun i _=>?_
    rw[lPC,lPA,lPC _ _ _ (p i),lPC _ _ _ (q i)]
   map_smul':=by
    intro z p
    apply LinearMap.ext
    intro u
    change(∑i,lP ρ (m i) (h i) (u i) (z•p i))=z*∑i,lP ρ (m i) (h i) (u i) (p i)
    rw[MS]
    refine um rfl fun i _=>?_
    rw[lPC,lPS,lPC] }
  have pP{ρ:ℝ}{m h:Lb->ℝ}(hh:∀i,rad2 (m i) (h i)<ρ^2){q}(hq:q≠0):0<pairing ρ m h q q:=by
   obtain⟨i,hi⟩:=Function.ne_iff.1 hq
   exact sum_pos' (fun j _=>lPN ρ (m j) (h j) (q j))
    ⟨i,mem_univ i,lPP (hh i) hi⟩
  let rstr(ρ:ℝ)(m h:Lb->ℝ)(V:Submodule ℝ ((Lb->(Polynomial ℝ)))):V→ₗ[ℝ] Module.Dual ℝ V := {
   toFun p:=(pairing ρ m h p.1).domRestrict V
   map_add':=by intro p q;ext;simp
   map_smul':=by intro z p;ext;simp }
  have projection{ρ:ℝ}{m h}(hh:∀i,rad2 (m i) (h i)<ρ^2)(V:Submodule ℝ ((Lb->(Polynomial ℝ))))[FD ℝ V](q:(Lb->(Polynomial ℝ))):∃p∈V,∀u∈V,pairing ρ m h (q-p) u=0:=by
   have hs:Sj (rstr ρ m h V):=by
    apply(LinearMap.injective_iff_surjective_of_finrank_eq_finrank Subspace.dual_finrank_eq.s).1
    rw[←LinearMap.ker_eq_bot,LinearMap.ker_eq_bot']
    intro p hp
    apply Subtype.ext
    change p.1=0
    by_contra hn
    exact(pP hh hn).ne' (DFunLike.congr_fun hp p)
   obtain⟨p,hp⟩:=hs ((pairing ρ m h q).domRestrict V)
   refine⟨p.1,p.2,fun u hu=>?_⟩
   rw[mb,LinearMap.sub_apply,sub_eq_zero]
   exact(DFunLike.congr_fun hp ⟨u,hu⟩).s
  let _ : FD ℝ V:=by
   let T:V→ₗ[ℝ](Lb->Fin (d+1)->ℝ):=
    {toFun:=fun p i j=>(p.1 i).coeff j
     map_add':=by intro p q;funext i j;simp
     map_smul':=by intro z p;funext i j;simp}
   apply FD.of_injective T
   intro p q he
   apply Subtype.ext
   funext i
   apply Polynomial.ext
   intro j
   by_cases hj:j<d+1
   ·exact cG (cG he i) ⟨j,hj⟩
   ·have hl:d<j:=by omega
    rw[Polynomial.coeff_eq_zero_of_natDegree_lt ((hdeg _ p.2 i).tl hl),Polynomial.coeff_eq_zero_of_natDegree_lt ((hdeg _ q.2 i).tl hl)]
  let Saturated(q:(Lb->(Polynomial ℝ))):Prop:=∃i,∃j:(Fin 3),|(q i).coeff j.1|=1
  have normalize{q:(Lb->(Polynomial ℝ))}(hd:∀i,(q i).natDegree<=2)(hq:q≠0):∃z:ℝ,(∀i,BD 1 ((z•q) i))∧Saturated (z•q):=by
   have⟨i,hi⟩:=Function.ne_iff.1 hq
   let f:Lb×(Fin 3)->ℝ:=fun w=>|(q w.1).coeff w.2.1|
   let j:(Fin 3):=⟨(q i).natDegree,Nat.lt_succ_iff.2 (hd i)⟩
   have hp:0<f (i,j):=abs_pos.2 (Polynomial.leadingCoeff_ne_zero.2 hi)
   have⟨w,_,hw⟩:=(univ:Finset (Lb×(Fin 3))).exists_max_image f
    ⟨(i,j),mem_univ _⟩
   have hs:0<f w:=hp.te (hw _ (mem_univ _))
   refine⟨(f w)⁻¹,?_,w.1,w.2,?_⟩
   ·intro l
    refine⟨(Polynomial.natDegree_smul_le _ _).t (hd l),fun k hk=>?_⟩
    rw[Pi.smul_apply,Polynomial.coeff_smul,sE,Am,bO (inv_pos.2 hs),inv_mul_le_iff₀ hs,mo]
    exact hw (l,⟨k,Nat.lt_succ_iff.2 hk⟩) (mem_univ _)
   ·rw[Pi.smul_apply,Polynomial.coeff_smul,sE,Am,bO (inv_pos.2 hs)]
    exact inv_mul_cancel₀ hs.ne'
  obtain⟨p,hp,ho⟩:=projection hh V z
  have hn:z-p≠0:=fun he=>hzV ((sub_eq_zero.mp he).symm ▸ hp)
  have hb:∀i,((z-p) i).natDegree<=d:=fun i=>(Polynomial.natDegree_sub_le _ _).t (max_le (hzd i) (hdeg p hp i))
  obtain⟨s,hs,hu⟩:=normalize (fun i=>(hb i).t hd) hn
  refine⟨s•(z-p),mul _ (sub _ _ hz (hV p hp)) s,fun i=>(Polynomial.natDegree_smul_le _ _).t (hb i),?_,hs,hu⟩
  intro u hU
  change pairing ρ m h (s•(z-p)) u=0
  rw[Mm,LinearMap.smul_apply,ho u hU,smul_zero]
end Planar.Section
end
section
open Finset Filter Topology
open scoped Classical
namespace Planar.Sw.Dimension
/- A positive definite limiting Gram form can be normalized by a
fixed linear change of coordinates. -/
set_option maxHeartbeats 1200000 in
lemma normalizeGram {d:ℕ} {Si:Type*}
    (S:ℕ->Finset Si)(w:Si->(Fin 4→Fin d→ℝ))(g:(Fin d→ℝ)->(Fin d→ℝ)->ℝ) :
  let dot(x y:(Fin d→ℝ)):ℝ:=∑j,x j*y j
  let Gt(x y:(Fin d→ℝ))(w:(Fin 4→Fin d→ℝ)):=∑r,dot (w r) x*dot (w r) y
  let mean(S:ℕ->Finset Si)(w:Si->(Fin 4→Fin d→ℝ))(x y:(Fin d→ℝ))(n:ℕ):ℝ:=(∑p∈S n,Gt x y (w p))/(n:ℝ)^2
  let Lmt(S:ℕ->Finset Si)(w:Si->(Fin 4→Fin d→ℝ))(g:(Fin d→ℝ)->(Fin d→ℝ)->ℝ):Prop:=∀x y,Filter.Tendsto (mean S w x y) aT (𝓝 (g x y))
  let transform(T:Fin d->(Fin d→ℝ))(x:(Fin d→ℝ)):(Fin d→ℝ):=fun j=>dot x (T j)
  let IP(S:ℕ->Finset Si)(w:Si->(Fin 4→Fin d→ℝ)):Prop:=∀i j,Filter.Tendsto (fun n=>(∑p∈S n,∑r,w p r i*w p r j)/(n:ℝ)^2) aT
    (𝓝 (if i=j then(1:ℝ) else 0))
  Lmt S w g -> (∀x,x≠0->0<g x x) -> ∃T:Fin d->(Fin d→ℝ),IP S (fun p=>transform T∘w p) := by
  intro dot Gt mean Lmt transform IP H hp
  have dtd(x y z:(Fin d→ℝ)):dot x (y+z)=dot x y+dot x z:=by simp[dot,Pi.add_apply,MA,Sa]
  have doS(x y:(Fin d→ℝ))(c):dot x (c•y)=c*dot x y:=by simp only[dot,Pi.smul_apply,sE,ml (x _) c,MS]
  have gTC(x y:(Fin d→ℝ))(w):Gt x y w=Gt y x w:=um rfl fun _ _=>mc _ _
  have gTA(x y z:(Fin d→ℝ))(w):Gt x (y+z) w=Gt x y w+Gt x z w:=by simp[Gt,dtd,MA,Sa]
  have gTS(x y:(Fin d→ℝ))(c:ℝ)(w):Gt x (c•y) w=c*Gt x y w:=by simp[Gt,doS,ml (dot _ x) c,MS]
  have symmForm(x y):g x y=g y x:=by
   refine Tq (H x y) ?_
   exact(H y x).congr' (.fa fun n=>by simp[mean,gTC y x])
  have addForm(x y z):g x (y+z)=g x y+g x z:=by
   refine Tq (H x (y+z)) ?_
   exact((H x y).add (H x z)).congr' (.fa fun n=>by
    simp[mean,gTA,Sa,add_div])
  have scaleForm(x y)(c):g x (c•y)=c*g x y:=by
   refine Tq (H x (c•y)) ?_
   exact((H x y).cm c).congr' (.fa fun n=>by
    simp[mean,gTS,←MS,Md])
  let form : LinearMap.BilinForm ℝ ((Fin d→ℝ)) := {
   toFun x:=
    {toFun:=g x
     map_add':=addForm x
     map_smul':=fun c y=>scaleForm x y c}
   map_add':=by
    intro x y
    apply LinearMap.ext
    intro z
    change g (x+y) z=g x z+g y z
    rw[symmForm,addForm,symmForm z x,symmForm z y]
   map_smul':=by
    intro c x
    apply LinearMap.ext
    intro z
    change g (c•x) z=c*g x z
    rw[symmForm,scaleForm,symmForm] }
  obtain⟨T,hT⟩:∃T:Fin d->(Fin d→ℝ),∀i j,g (T i) (T j)=if i=j then 1 else 0:=by
   let hs:LinearMap.IsSymm form:=⟨symmForm⟩
   have hd:Module.finrank ℝ ((Fin d→ℝ))=d:=by simp
   let⟨e,he⟩:=LinearMap.BilinForm.exists_orthogonal_basis hs
   let b:=finCongr hd.s
   let c (i:Fin d):=Real.sqrt (g (e (b i)) (e (b i)))
   refine⟨fun i=>(c i)⁻¹•e (b i),fun i j=>?_⟩
   rw[scaleForm,symmForm,scaleForm]
   split
   ·subst j
    have hu:=hp _ (e.ne_zero (b i))
    let ht:c i^2=g (e (b i)) (e (b i)):=SQ hu.le
    let hc:0<c i:=Real.sqrt_pos.2 hu
    rw[←ht]
    field_simp
   ·have hh:g (e (b j)) (e (b i))=0:=he (b.injective.ne (Ne.symm ‹_›))
    rw[hh,mul_zero,mul_zero]
  refine⟨T,fun i j=>?_⟩
  rw[←hT]
  exact H _ _
/- The normalized quadratic correlation has limiting mass equal to
the dimension. The trace has the same limit after removing negligible
sets of sites when all traces are bounded. -/
set_option maxHeartbeats 1400000 in
lemma traceLimits {d:ℕ} {Si:Type*}
    (S:ℕ->Finset Si)(w:Si->(Fin 4→Fin d→ℝ)) :
  let dot(x y:(Fin d→ℝ)):ℝ:=∑j,x j*y j
  let trace(w:(Fin 4→Fin d→ℝ)):ℝ:=∑r,dot (w r) (w r)
  let IP(S:ℕ->Finset Si)(w:Si->(Fin 4→Fin d→ℝ)):Prop:=∀i j,Filter.Tendsto (fun n=>(∑p∈S n,∑r,w p r i*w p r j)/(n:ℝ)^2) aT
    (𝓝 (if i=j then(1:ℝ) else 0))
  let cor(w z:(Fin 4→Fin d→ℝ)):=∑r,∑s,dot (w r) (z s)^2
  let qS(w:Si->(Fin 4→Fin d→ℝ))(V:Finset Si):=∑p∈V,∑q∈V,cor (w p) (w q)
  IP S w ->
      (∀{K:ℕ},0<K -> Filter.Tendsto (fun n=>qS w (S (K*n))/((n:ℝ)^2)^2) aT (𝓝 ((K:ℝ)^4*d))) ∧
      (∀[DecidableEq Si]{V:ℕ->Finset Si},(∀n,V n⊆S n)->
        Filter.Tendsto (fun n=>((S n \ V n).card:ℝ)/(n:ℝ)^2) aT (𝓝 0)->
        ∀{M:ℝ},(∀p,trace (w p)<=M)->Filter.Tendsto (fun n=>(∑p∈V n,trace (w p))/(n:ℝ)^2) aT (𝓝 (d:ℝ))) := by
  intro dot trace IP cor qS H
  let cov(w:(Fin 4→Fin d→ℝ))(i j:Fin d):ℝ:=∑r,w r i*w r j
  have dtS(x:(Fin d→ℝ)):0<=dot x x:=sum_nonneg fun _ _=>MN _
  have trN(w:(Fin 4→Fin d→ℝ)):0<=trace w:=sum_nonneg fun _ _=>dtS _
  have trE(w:(Fin 4→Fin d→ℝ)):trace w=∑j,∑r,w r j*w r j:=by unfold trace dot;rw[sum_comm]
  have tQ(x y:(Fin d→ℝ)):dot x y^2=∑i,∑j,(x i*x j)*(y i*y j):=by
   unfold dot
   rw[sq,Sm]
   refine um rfl fun i _=>?_
   rw[MS]
   exact um rfl fun j _=>by ring
  have coE(w z:(Fin 4→Fin d→ℝ)):cor w z=∑i,∑j,cov w i j*cov z i j:=by
   unfold cor
   simp_rw [tQ]
   rw[FL.FR.Sw.Dimension.exchange]
   refine um rfl fun i _=>um rfl fun j _=>?_
   simp[cov,Sm,MS]
   exact sum_comm
  have sSE(w:Si->(Fin 4→Fin d→ℝ))(V):qS w V=∑i,∑j,(∑p∈V,cov (w p) i j)^2:=by
   unfold qS
   simp_rw [coE]
   rw[FL.FR.Sw.Dimension.exchange]
   refine um rfl fun i _=>um rfl fun j _=>?_
   simp[sq,Sm,MS]
   exact sum_comm
  have trcL:Filter.Tendsto (fun n=>(∑p∈S n,trace (w p))/(n:ℝ)^2) aT (𝓝 (d:ℝ)):=by
   have hh:=tf univ fun i _=>H i i
   simp at hh
   refine hh.congr' (.fa fun n=>?_)
   simp_rw [trE]
   rw[sum_comm (s:=S n),sum_div]
  have ql:Filter.Tendsto (fun n=>qS w (S n)/((n:ℝ)^2)^2) aT (𝓝 (d:ℝ)):=by
   have hh:=tf univ fun i _=>tf univ fun j _=>(H i j).pow 2
   simp at hh
   exact hh.congr' (.fa fun n=>((show qS w (S n)/((n:ℝ)^2)^2=∑i,∑j,((∑p∈(S n),cov (w p) i j)/((n:ℝ)^2))^2 from by
    simp only[sSE,div_pow]
    simp only[sum_div])).s)
  have enl{K}(hK:0<K):Filter.Tendsto (fun n=>qS w (S (K*n))/((n:ℝ)^2)^2) aT (𝓝 ((K:ℝ)^4*d)):=by
   have ht:Filter.Tendsto (fun n:ℕ=>K*n) aT aT:=tendsto_atTop_mono (fun n=>np _ hK) tendsto_id
   refine((ql.cp ht).cm ((K:ℝ)^4)).congr' (.fa fun n=>?_)
   dsimp only[Cy]
   rw[CM]
   have hk:0<(K:ℝ):=by positivity
   field_simp
  refine ⟨@enl,?_⟩
  intro inst V hv hl M hm
  have hh:Filter.Tendsto (fun n=>(∑p∈S n \ V n,trace (w p))/n^2) aT (𝓝 0):=by
   have hu:=hl.mc M
   rw[zero_mul] at hu
   apply Sq (fun n=>dN
    (sum_nonneg fun _ _=>trN _) (sP _)) _ hu
   intro n
   rw[du]
   apply DO _ (sP _)
   simpa using
    Su (s:=S n \ V n) (fun p _=>hm p)
  have he:=trcL.sub hh
  rw[SZ] at he
  refine he.congr' (.fa fun n=>?_)
  rw[←Sd,sum_sdiff_eq_sub (hv n),sub_sub_cancel]
end Planar.Sw.Dimension
end
section
open MeasureTheory Filter Topology Finset
open scoped Classical
namespace Planar.Section
universe us ub
/- A normalized quadratic section must be active on many lines.
This yields a sum of squared norms bounded below by a uniform
positive constant times the scale of the window. -/
set_option maxHeartbeats 5500000 in
lemma sectionEnergy (L sep ρ t c:ℝ) (hL:0<L) (hs:0<sep)
    (ht:0<t) (hc:0<c) :
  let weight(ρ:ℝ)(z:(ℝ×ℝ)):ℝ:=max 0 (ρ^2-z.1^2-z.2^2)
  let vQ(f:(ℝ×ℝ)->ℝ)(m h:ℝ)(q:(Polynomial ℝ)):ℝ:=∫x:ℝ,f (x,m*x+h)*q.eval x
  let BD(C:ℝ)(q:(Polynomial ℝ)):Prop:=q.natDegree<=2∧∀j≤2,|q.coeff j|<=C
  let fT(m h:ℝ):=-m*h/(1+m^2)
  let rad2(m h:ℝ):=h^2/(1+m^2)
  let en(L t:ℝ):=16*(1+L^2)*t^2
  let DT(u w:Fin 4->ℝ)(r:Fin 4):ℝ:=(u 1-u r)*w 0+(u r-u 0)*w 1+(u 0-u 1)*w r
  let aR{Si:Type us}{Lb:Type ub}(a:Si->(Fin 4)->Lb)(i:Lb)(e:Si):Prop:=∃r,a e r=i
  ∃ε:ℝ,0<ε∧∀{Si:Type us}{Lb:Type ub}[Fintype Si][Fintype Lb](a:Si->(Fin 4)->Lb)(X:Si->(ℝ×ℝ))
    (m h:Lb->ℝ)(R:ℕ)(q:Lb->(Polynomial ℝ)),
    (∀e,(X e).1^2+(X e).2^2<=3)->
    (∀i,|m i|<=L)->
    (∀e r s,r≠s->sep<=|m (a e r)-m (a e s)|)->
    (∀i j,i≠j->(Finset.univ.filter fun e=>aR a i e∧aR a j e).card<=2)->
    (∀i x,|x-fT (m i) (h i)|<=3*t->
      c*R<=((Finset.univ.filter fun e=>aR a i e∧|(X e).1-x|<=t).card:ℝ))->
    ((Finset.univ.filter fun i=>ρ^2-en L t<=rad2 (m i) (h i)).card:ℝ)<=c*R/10->
    (∀e,DT (m∘a e) (fun r=>(q (a e r)).eval (X e).1)=0)->
    (∀i,BD 1 (q i))->(∃i,∃j:(Fin 3),|(q i).coeff j.1|=1)->
    ε*R<=∑i,vQ (weight ρ) (m i) (h i) ((q i)^2) := by
  intro weight vQ BD fT rad2 en DT aR
  let disk(ρ:ℝ):={z:(ℝ×ℝ)|0<ρ^2-z.1^2-z.2^2}
  have cW(ρ):Continuous (weight ρ):=by
   unfold weight
   fun_prop
  have ope(ρ):IsOpen (disk ρ):=isOpen_lt Cc (show Continuous (fun z:(ℝ×ℝ)=>ρ^2-z.1^2-z.2^2) by fun_prop)
  have dk{ρ}{z}(hz:z∈disk ρ):|z.1|<=|ρ|∧|z.2|<=|ρ|:=by
   change 0<ρ^2-z.1^2-z.2^2 at hz
   rw[←sq_le_sq,←sq_le_sq]
   constructor<;>nlinarith
  have weight_nonneg(ρ)(z):0<=weight ρ z:=Lx _ _
  have weight_pos{ρ}{z}(hz:z∈disk ρ):0<weight ρ z:=oL hz (LX _ _)
  have ftd(m h):(fT m h)^2+(m*fT m h+h)^2=rad2 m h:=by
   unfold fT rad2
   field_simp
   ring
  have lnf(ρ m h x)(hx:x∉cB (0:ℝ) (|ρ|+1)):weight ρ (x,m*x+h)=0:=by
   rw[Mb,dz,na,not_le] at hx
   unfold weight
   apply mQ
   dsimp only
   by_contra! hz
   have hh:=(dk (ρ:=ρ) (z:=(x,m*x+h)) hz).1
   dsimp only at hh
   linarith
  let lP(ρ m h:ℝ)(p q:(Polynomial ℝ)):=∫x:ℝ,weight ρ (x,m*x+h)*p.eval x*q.eval x
  have prCn(ρ m h)(p q:(Polynomial ℝ)):Continuous (fun x:ℝ=>weight ρ (x,m*x+h)*p.eval x*q.eval x):=(((cW ρ).cp (by fun_prop)).mul
    p.continuous).mul q.continuous
  have prn(ρ m h)(p q:(Polynomial ℝ)):iG (fun x:ℝ=>weight ρ (x,m*x+h)*p.eval x*q.eval x) volume:=by
   apply(prCn ρ m h p q).icp
   apply HasCompactSupport.of_support_subset_isCompact
    (iB 0 (|ρ|+1))
   intro x hx
   by_contra he
   exact hx (by dsimp only;rw[lnf ρ m h x he,zero_mul,zero_mul])
  have lPN(ρ m h)(p):0<=lP ρ m h p p:=by
   apply integral_nonneg
   intro x
   dsimp only[Pi.zero_apply]
   rw[ma,←sq]
   exact mn (weight_nonneg _ _) (sP _)
  have lPP{m h ρ:ℝ}{p:(Polynomial ℝ)}(hh:rad2 m h<ρ^2)(hp:p≠0):0<lP ρ m h p p:=by
   obtain⟨x,hx,hr⟩:∃x,(x,m*x+h)∈disk ρ∧p.eval x≠0:=by
    let S:={x:ℝ| (x,m*x+h)∈disk ρ}
    have ho:IsOpen S:=(ope ρ).preimage (by fun_prop)
    have he:fT m h∈S:=by
     change 0<ρ^2-(fT m h)^2-(m*fT m h+h)^2
     linarith only[ftd m h,hh]
    by_contra! h'
    apply hp
    apply Polynomial.eq_zero_of_infinite_isRoot
    exact(infinite_of_mem_nhds _ (ho.mem_nhds he)).mono fun x hx=>h' x hx
   apply Ip (prCn _ _ _ _ _)
    (prn _ _ _ _ _) _ (x:=x)
   ·rw[ma,←sq]
    exact(Mp (weight_pos hx) (po hr)).ne'
   ·intro y
    dsimp only[Pi.zero_apply]
    rw[ma,←sq]
    exact mn (weight_nonneg _ _) (sP _)
  have qv(ρ m h)(p):vQ (weight ρ) m h (p^2)=lP ρ m h p p:=by simp[vQ,lP,Polynomial.eval_mul,sq,ma]
  let Coeffs(C:ℝ):=↥(cB (0:(Fin 3)->ℝ) C)
  let Py{C:ℝ}(v:Coeffs C)(x:ℝ):ℝ:=∑j:(Fin 3),v.1 j*x^j.1
  let pack{C:ℝ}{q:(Polynomial ℝ)}(hq:BD C q):Coeffs C:=⟨fun j=>q.coeff j.1,by
    rw[Mb,dz]
    apply(pN ((An _).t (hq.2 0 (by decide)))).2
    intro j
    rw[na]
    exact hq.2 _ (nL j.2)⟩
  have packEval{C:ℝ}{q:(Polynomial ℝ)}(hq:BD C q)(x):Py (pack hq) x=q.eval x:=by
   rw[Polynomial.eval_eq_sum_range' (n:=3) (Nat.lt_succ_iff.2 hq.1)]
   exact Fin.sum_univ_eq_sum_range (fun j=>q.coeff j*x^j) 3
  have nV(C):Continuous (fun w:Coeffs C×ℝ=>Py w.1 w.2):=by
   unfold Py
   exact continuous_finsetSum _ fun j _=>((nt j).cp (continuous_subtype_val.cp continuous_fst)).mul
     (continuous_snd.pow _)
  let expand(c:Coeffs 1):(Polynomial ℝ):=∑j:(Fin 3),Polynomial.C (c.1 j)*Polynomial.X^j.1
  have expand_eval(c)(x):(expand c).eval x=Py c x:=by simp[expand,Py,Polynomial.eval_finsetSum]
  have xC(c)(j):(expand c).coeff j.1=c.1 j:=by
   unfold expand
   rw[Polynomial.finsetSum_coeff]
   simp[Fin.val_inj]
  let amp(s:(Coeffs 1×(Fin 3->ℝ))):=max |Py s.1 (s.2 0)| (max |Py s.1 (s.2 1)| |Py s.1 (s.2 2)|)
  have amC:Continuous amp:=by
   have hh (j:(Fin 3)):Continuous (fun w:(Coeffs 1×(Fin 3->ℝ))=>|Py w.1 (w.2 j)|):=((nV 1).cp
     (continuous_fst.prodMk ((nt j).cp continuous_snd))).abs
   exact(hh 0).max ((hh 1).max (hh 2))
  have amP(s)(hc:‖s.1.1‖=1)(h₁:s.2 0<s.2 1)(h₂:s.2 1<s.2 2):0<amp s:=by
   by_contra! hh
   simp only[amp,max_le_iff,abs_nonpos_iff] at hh
   have hinj:Function.Injective s.2:=by
    intro i j he
    fin_cases i<;>fin_cases j<;>norm_num at he⊢<;>linarith!
   have he:expand s.1=0:=by
    apply Polynomial.eq_zero_of_natDegree_lt_card_of_eval_eq_zero _ hinj
    ·intro i
     rw[expand_eval]
     fin_cases i
     ·exact hh.1
     ·exact hh.2.1
     ·exact hh.2.2
    ·rw[cf]
     exact Nat.lt_succ_iff.2 (by
      apply Polynomial.natDegree_sum_le_of_forall_le
      intro j _
      apply Polynomial.natDegree_mul_le.trans
      simpa
       using nL j.2)
   have hz:s.1.1=0:=by
    funext j
    rw[←xC,he,Polynomial.coeff_zero]
    rfl
   rw[hz,norm_zero] at hc
   exact zN hc
  have TS{t}(ht:0<t):∃b:ℝ,0<b∧∀p:(Polynomial ℝ),BD 1 p->∀j:(Fin 3),|p.coeff j.1|=1->
     ∀x y z:ℝ,|x|<=2->|y|<=2->|z|<=2->t<=y-x->t<=z-y->
      b<=|p.eval x|∨b<=|p.eval y|∨b<=|p.eval z|:=by
   let K:=((Set.univ:Set (Coeffs 1))×ˢ cB (0:(Fin 3)->ℝ) 2)∩{s:(Coeffs 1×(Fin 3->ℝ))|‖s.1.1‖=1∧t<=s.2 1-s.2 0∧t<=s.2 2-s.2 1}
   have hk:IsCompact K:=by
    apply(isCompact_univ.prod (iB _ _)).inter_right
    have hh (i j:(Fin 3)):IsClosed {s:(Coeffs 1×(Fin 3->ℝ))|t<=s.2 i-s.2 j}:=isClosed_le Cc (by fun_prop)
    have cs:Continuous (fun s:(Coeffs 1×(Fin 3->ℝ))=>‖s.1.1‖):=((continuous_subtype_val (p:=fun x:(Fin 3)->ℝ => x∈cB (0:(Fin 3)->ℝ) 1)).cp (continuous_fst (Y:=(Fin 3)->ℝ))).norm
    exact(isClosed_eq cs Cc).inter ((hh 1 0).inter (hh 2 1))
   obtain⟨b,hb,hu⟩:=oM hk amp amC (fun s hs=>amP s hs.2.1 (sub_pos.1 (ht.te hs.2.2.1))
     (sub_pos.1 (ht.te hs.2.2.2)))
   refine⟨b,hb,fun p hp j hj x y z hx hy hz h₁ h₂=>?_⟩
   have he:![x,y,z]∈cB (0:(Fin 3)->ℝ) 2:=by
    rw[Mb,dz,pN (by norm_num)]
    intro r
    rw[na]
    fin_cases r
    ·exact hx
    ·exact hy
    ·exact hz
   have hw:=hu ((pack hp),![x,y,z]) ⟨⟨Mu _,he⟩,(by
    apply lA
    ·simpa only[Mb,dz] using (pack hp).2
    ·have hh:=norm_le_pi_norm (pack hp).1 j
     rw[na] at hh
     exact hj.s.le.trans hh),h₁,h₂⟩
   change b<=max |Py (pack hp) x| (max |Py (pack hp) y| |Py (pack hp) z|) at hw
   rwa[le_max_iff,le_max_iff,packEval hp,packEval hp,packEval hp] at hw
  let Ig(ρ:ℝ)(s:(Coeffs 1×ℝ×ℝ×ℝ))(x:ℝ):=weight ρ (x,s.2.1*x+s.2.2.1)*(Py s.1 x)^2
  let EA(ρ:ℝ)(s:(Coeffs 1×ℝ×ℝ×ℝ)):=∫x in cB (0:ℝ) (|ρ|+1),Ig ρ s x
  have eAC(ρ):Continuous (EA ρ):=continuous_parametric_integral_of_continuous ((by
    exact ((cW ρ).cp
            (show Continuous (fun w:(Coeffs 1×ℝ×ℝ×ℝ)×ℝ=>(w.2,w.1.2.1*w.2+w.1.2.2.1)) from by fun_prop)).mul (((nV 1).cp (show Continuous (fun w:(Coeffs 1×ℝ×ℝ×ℝ)×ℝ=>(w.1.1,w.2))
                     from by fun_prop)).pow 2))) (iB _ _)
  have eAE(ρ)(s):EA ρ s=lP ρ s.2.1 s.2.2.1 (expand s.1) (expand s.1):=by
   have hh:EA ρ s=∫x:ℝ,Ig ρ s x:=by
    apply IZ
    intro x hx
    dsimp only[Ig]
    rw[lnf _ _ _ _ hx,zero_mul]
   rw[hh]
   simp[lP,Ig,expand_eval,sq,ma]
  have ky(ρ m h x){p:(Polynomial ℝ)}(hp:BD 1 p):EA ρ (pack hp,m,h,x)=vQ (weight ρ) m h (p^2):=by simp[eAE,qv,lP,expand_eval,packEval hp]
  have cle(L){t}(ht:0<t):0<en L t:=by
   unfold en
   positivity
  have od{m h L ρ}(hm:|m|<=L)(hh:rad2 m h<ρ^2):|h|<=1+ρ^2*(1+L^2):=by
   have h₀:=sq_le_sq' (abs_le.1 hm).1 (abs_le.1 hm).2
   have hx:=(DI (by positivity:0<1+m^2)).1 hh
   have hy:ρ^2*(1+m^2)<=ρ^2*(1+L^2):=by gcongr
   rw[abs_le]
   constructor<;>nlinarith
  have inEn(ρ L){t b}(ht:0<t)(hb:0<b):∃η:ℝ,0<η∧∀m h:ℝ,|m|<=L->rad2 m h<=ρ^2-en L t->
     ∀p:(Polynomial ℝ),BD 1 p->∀x:ℝ,|x|<=2->b<=|p.eval x|->
     η<=vQ (weight ρ) m h (p^2):=by
   let S:Set (Coeffs 1×ℝ×ℝ×ℝ):=Set.univ×ˢ cB (0:ℝ) L×ˢ
    cB (0:ℝ) (1+ρ^2*(1+L^2))×ˢ cB (0:ℝ) 2
   let K:=S∩{s:(Coeffs 1×ℝ×ℝ×ℝ)|rad2 s.2.1 s.2.2.1<=ρ^2-en L t∧b<=|Py s.1 s.2.2.2|}
   have hs:IsCompact S:=isCompact_univ.prod ((iB _ _).prod
    ((iB _ _).prod (iB _ _)))
   have hk:IsCompact K:=by
    have hr:Continuous (fun s:(Coeffs 1×ℝ×ℝ×ℝ)=>rad2 s.2.1 s.2.2.1):=by
     unfold rad2
     exact Continuous.div (by fun_prop) (by fun_prop) (fun _=>by positivity)
    exact hs.inter_right ((isClosed_le hr Cc).inter (isClosed_le Cc (((nV 1).cp (show Continuous (fun s:(Coeffs 1×ℝ×ℝ×ℝ)=>(s.1,s.2.2.2))
      from by fun_prop)).abs)))
   have he:∀s∈K,0<EA ρ s:=by
    intro s h
    rw[eAE]
    apply lPP (h.2.1.tl (sub_lt_self _ (cle L ht)))
    intro hz
    have hu:=h.2.2
    rw[←expand_eval,hz,Polynomial.eval_zero,Az] at hu
    exact hb.neG hu
   let⟨η,hη,hu⟩:=oM hk (EA ρ) (eAC ρ) he
   refine⟨η,hη,fun m h hm hh p hp x hx hv=>?_⟩
   rw[←ky ρ m h x hp]
   apply hu
   refine⟨⟨Mu _,?_,?_,?_⟩,hh,?_⟩
   ·simpa using hm
   ·simpa using(od hm (hh.tl (sub_lt_self _ (cle L ht))))
   ·simpa using hx
   ·exact(packEval hp x).s ▸ hv
  let transfer(L sep b:ℝ):=sep*b/(4*L)
  let Dtc(t b:ℝ):Prop:=∀p:(Polynomial ℝ),BD 1 p->∀j:(Fin 3),|p.coeff j.1|=1->
    ∀x y z:ℝ,|x|<=2->|y|<=2->|z|<=2->t<=y-x->t<=z-y->
     b<=|p.eval x|∨b<=|p.eval y|∨b<=|p.eval z|
  have TW{b:ℝ}(hb:0<b){u v w x y z}(hu:sep<=|u|)(hv:|v|<=2*L)(hw:|w|<=2*L)(hx:b<=|x|)(he:u*x+v*y+w*z=0):transfer L sep b<=|y|∨transfer L sep b<=|z|:=by
   by_contra! hh
   have hh'(l f:ℝ)(hl:|l|<=2*L)(hf:|f|<transfer L sep b):|l*f|<sep*b/2:=by
    rw[Am]
    apply Lo (mulR hl (An _))
    apply lt_of_lt_of_eq (mul_lt_mul_of_pos_left hf (show 0<2*L by positivity))
    unfold transfer
    field_simp
    norm_num
   have hx':sep*b<=|u*x|:=by rw[Am];exact mM hu hx hb.le (An _)
   rw[show u*x=-(v*y+w*z) by linarith[he],abs_neg] at hx'
   linarith[hx'.t (Aa _ _),hh' v y hv hh.1,hh' w z hw hh.2]
  have trM{b:ℝ}(hb:0<b){u w}(hu:∀j,|u j|<=L)(hg:∀i j,i≠j->sep<=|u i-u j|)(he:DT u w=0)(r)(hr:b<=|w r|):
    ∃j,r≠j∧transfer L sep b<=|w j|:=by
   have hd(i j:(Fin 4)):|u i-u j|<=2*L:=
    (As _ _).t (by linarith only[hu i,hu j])
   have h3:=congrFun he 3;have he:=congrFun he 2;unfold DT at h3 he;rw[Pi.zero_apply] at h3 he;fin_cases r
   ·rcases TW hb (hg 1 2 (by decide)) (hd 2 0) (hd 0 1) hr he with h | h
    ·exact⟨1,by decide,h⟩
    ·exact⟨2,by decide,h⟩
   ·rcases TW hb (hg 2 0 (by decide)) (hd 0 1) (hd 1 2)
     (x:=w 1) (y:=w 2) (z:=w 0) hr (by linarith only[he]) with h | h
    ·exact ⟨2,by decide,h⟩
    ·exact ⟨0,by decide,h⟩
   ·rcases TW hb (hg 0 1 (by decide)) (hd 1 2) (hd 2 0)
     (x:=w 2) (y:=w 0) (z:=w 1) hr (by linarith only [he]) with h | h
    ·exact ⟨0,by decide,h⟩
    ·exact ⟨1,by decide,h⟩
   ·rcases TW hb (hg 0 1 (by decide)) (hd 1 3) (hd 3 0)
     (x:=w 3) (y:=w 0) (z:=w 1) hr (by linarith only [h3]) with h | h
    ·exact ⟨0,by decide,h⟩
    ·exact ⟨1,by decide,h⟩
  let⟨b,hb,hd⟩:=TS ht
  let⟨η,hη,he⟩:=inEn ρ L ht (show 0<transfer L sep b by unfold transfer;positivity)
  refine⟨2*c*η/5,by positivity,?_⟩
  intro Si Lb _ _ a X m h R q hBd slopes hSD pairs rh few hq hB hU
  let Saturated(q:(Lb->(Polynomial ℝ))):Prop:=∃i,∃j:(Fin 3),|(q i).coeff j.1|=1
  let Act(q:(Lb->(Polynomial ℝ)))(b:ℝ)(i:Lb):Prop:=∃x:ℝ,|x|<=2∧b<=|(q i).eval x|
  let Valid (a:Si->(Fin 4)->Lb)(X:Si->(ℝ×ℝ))(m:Lb->ℝ)(q:Lb->(Polynomial ℝ)):Prop:=∀e,DT (m∘a e) (fun r=>(q (a e r)).eval (X e).1)=0
  let lG(a:Si->(Fin 4)->Lb)(X:Si->(ℝ×ℝ))
    (q:(Lb->(Polynomial ℝ)))(b:ℝ)(i:Lb):=Finset.univ.filter fun e=>aR a i e∧b<=|(q i).eval (X e).1|
  let aO(q:(Lb->(Polynomial ℝ)))(b:ℝ)(i:Lb):=Finset.univ.filter fun j=>i≠j∧Act q b j
  have xL(e):|(X e).1|<=2:=by
   apply lQ _ (by norm_num)
   rw[sQ]
   linarith[hBd e,sP (X e).2]
  have Ys(ht:0<t)(hd:Dtc t b)(hq:∀i,BD 1 (q i))(hu:Saturated q):∃i,c*R<=((lG a X q b i).card:ℝ):=by
   let⟨i,j,hj⟩:=hu
   let f:=fT (m i) (h i)
   refine⟨i,?_⟩
   by_contra! hh
   have low x (hx:|x-f|<=3*t):∃e,|(X e).1-x|<=t∧|(q i).eval (X e).1|<b:=by
    by_contra! hl
    apply(rh i x hx).not_gt
    apply Lo _ hh
    exact_mod_cast Cl (by
     intro e he
     let⟨h₁,h₂,h₃⟩:=mf.1 he
     exact mf.2 ⟨h₁,h₂,hl e h₃⟩)
   let⟨x,hx,hu⟩:=low (f-3*t) (by rw[abs_le];constructor<;>linarith)
   let⟨y,hy,hv⟩:=low f (by rw[Sb,Az];positivity)
   let⟨z,hz,hw⟩:=low (f+3*t) (by rw[abs_le];constructor<;>linarith)
   rw[abs_le] at hx hy hz
   exact(hd _ (hq i) j hj _ _ _ (xL x) (xL y) (xL z) (by linarith) (by linarith)).elim
    hu.neG (fun h=>h.elim hv.neG hw.neG)
  have sndc(hq:Valid a X m q){i}{e}(he:e∈lG a X q b i):∃j∈aO q (transfer L sep b) i,aR a i e∧aR a j e:=by
   obtain⟨_,⟨r,rfl⟩,hr⟩:=mf.1 he
   obtain⟨s,hrs,hv⟩:=trM hb
    (u:=m∘a e) (w:=fun r=>(q (a e r)).eval (X e).1)
    (fun j=>slopes (a e j)) (hSD e) (hq e) r hr
   exact⟨a e s,mf.2 ⟨mem_univ _,(by
    intro he
    have hh:=hSD e r s hrs
    rw[he,Sb,Az] at hh
    exact hs.neG hh),(X e).1,xL e,hv⟩,⟨r,rfl⟩,s,rfl⟩
  have mny(ht:0<t)(hd:Dtc t b)(hq:Valid a X m q)(hv:∀i,BD 1 (q i))(hu:Saturated q):∃S:Finset Lb,2*c*R/5<=(S.card:ℝ)∧∀i∈S,rad2 (m i) (h i)<=ρ^2-en L t∧Act q (transfer L sep b) i:=by
   obtain⟨i,hi⟩:=Ys ht hd hv hu
   let A:=aO q (transfer L sep b) i
   let E:=Finset.univ.filter fun j=>ρ^2-en L t<=rad2 (m j) (h j)
   have he:(E.card:ℝ)<=c*R/10:=few
   have ha:((lG a X q b i).card:ℝ)<=(A.card:ℝ)*2:=by
    exact_mod_cast(by
     let A:=aO q (transfer L sep b) i
     let T (j:Lb):=Finset.univ.filter fun e=>aR a i e∧aR a j e
     have he:lG a X q b i⊆A.biUnion T:=by
      intro e h
      obtain⟨j,hj,hu⟩:=sndc hq h
      exact mem_biUnion.2 ⟨j,hj,mf.2 ⟨mem_univ _,hu⟩⟩
     apply(Cl he).t
     apply card_biUnion_le.trans
     calc
      _<=∑ _j∈A,(2:ℕ):=Su fun j hj=>pairs i j (mf.1 hj).2.1
      _=_:=by rw[sK,sE])
   refine⟨A \ E,?_,?_⟩
   ·have hh:A.card<=(A \ E).card+E.card:=by
     exact(Cl (show A⊆(A \ E)∪E by
      intro j hj
      by_cases h:j∈E
      ·exact ur _ h
      ·exact MU _ (mem_sdiff.2 ⟨hj,h⟩))).t (card_union_le _ _)
    have hh':(A.card:ℝ)<=((A \ E).card:ℝ)+E.card:=by exact_mod_cast hh
    linarith only[hh',he,hi,ha]
   ·intro j hj
    obtain⟨hj,hn⟩:=mem_sdiff.1 hj
    exact⟨(LN (fun h=>hn (mf.2 ⟨mem_univ _,h⟩))).le,(mf.1 hj).2.2⟩
  let⟨S,hS,hlarge⟩:=mny ht hd hq hB hU
  calc
   2*c*η/5*R=2*c*R/5*η:=by ring
   _<=S.card*η:=mulR hS hη.le
   _=∑ _i∈S,η:=by rw[sK,nm]
   _<=∑i∈S,vQ (weight ρ) (m i) (h i) ((q i)^2):=by
    refine Su fun i hi=>?_
    let⟨hr,x,hx,hu⟩:=hlarge i hi
    exact he _ _ (slopes i) hr _ (hB i) x hx hu
   _<=_:=by
    refine SO (subset_univ S) fun i _ _=>?_
    rw[qv]
    exact lPN _ _ _ _
end Planar.Section
end
end
/- Four-point lines. Separate check of step 2. -/
noncomputable section
open scoped EuclideanGeometry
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
 if_pos → ip,
 if_neg → iG,
 tendsto_finsetSum → tF,
 min_le_left → mL,
 le_of_eq → lq,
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
 sq_abs → sa,
 le_of_tendsto_of_tendsto' → LO,
 le_of_lt → lF,
 le_of_tendsto_of_tendsto → lL,
 add_comm → Ad,
 zero_ne_one → zO,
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
 norm_nonneg → Nm,
 max_eq_left → mq,
 nonneg_of_mul_nonneg_right → nO,
 inv_ne_zero → iz,
 smul_smul → sS,
 mul_div_cancel_left₀ → Dc,
 sub_mul → sM,
 div_eq_iff → dQ
open Nat renaming mul_le_mul_right → NM,
 cast_mul → cM,
 mul_le_mul_left → ml,
 le_ceil → lC,
 lt_succ_of_le → nS,
 add_le_add_right → Na,
 le_mul_of_pos_left → np,
 cast_add → CA,
 add_le_add → aa,
 succ_pos → SU,
 cast_zero → cz,
 add_le_add_left → nA
open Real renaming dist_eq → Dq
open Metric renaming mem_closedBall → mB,
 closedBall → cB
open Finset renaming mul_sum → Mu,
 mem_insert_self → ei,
 expect_add_distrib → ED,
 abs_sum_le_sum_abs → AB,
 card_le_mul_card_image_of_maps_to → Rm,
 expect_sub_distrib → Ed,
 sum_apply → sY,
 card_product → Cr,
 induction_on → iO,
 sum_filter → sf,
 expect_congr → ec,
 sum_mul → SM,
 card_eq_sum_card_fiberwise → cq,
 card_range → Cd,
 mem_product → mm,
 single_le_sum → oS,
 expect_nonneg → En,
 abs_expect_le → AE,
 mul_expect → mx,
 filter_subset_filter → ff
open Function renaming comp_apply → ca,
 iterate_succ_apply' → ia
open Set renaming finite_Iic → fI
open Fintype renaming card_fin → cf,
 expect_const → eK,
 card_prod → rd,
 card_coe → cD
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
section
open Finset Filter
open scoped Classical Pointwise
namespace Planar
/- Few restricted sums in an abelian group if one summand has
a uniform bound on the number of hits in any arithmetic progression. -/
set_option maxHeartbeats 3200000 in
lemma restrictedSums (k:N){δ:R}(hδ:0<δ):
  ∀ᶠ n:ℕ in aT,∀{G:Type*}[AddCommGroup G][DecidableEq G](X Y Z:Finset G),
  #X<=n->#Y<=n->#Z<=n->
  (∀x d:G,d≠0->∀S:Finset N,(∀j∈S,x-j•d∈X)->#S<=k)->
  (#((X×ˢ Y).filter fun z=>z.1+z.2∈Z):R)<δ*(n:R)^2:=by
  let gw(δ:R):=max 1 (1/((δ/4)^2*((δ/4)^3/4)^2))
  obtain⟨l,hl⟩:=eG ((k:R)*(gw δ)^5);let b:=⌈(gw δ)^l⌉₊^l;obtain⟨cutoff,hN⟩:=eG ((b:R)/(δ/4))
  refine eventually_atTop.2 ⟨cutoff+1,?_⟩
  intro n hn G _ _ X Y Z hx hy hz ht
  let ik(X Y Z:Finset G):=(X×ˢ Y).filter fun z=>z.1+z.2∈Z
  let Nr(X Z:Finset G)(y:G):=X.filter fun x=>x+y∈Z
  let common(Y Z:Finset G)(x u:G):=Y.filter fun y=>x+y∈Z∧u+y∈Z
  let pO(Y Z:Finset G)(γ:R)(x u:G):Prop:=(#(common Y Z x u):R)<γ
  let bP(Y Z:Finset G)(γ:R)(B:Finset G):=(B×ˢ B).filter fun z=>pO Y Z γ z.1 z.2
  let pr(Y Z:Finset G)(γ:R)(B:Finset G)(x:G):=B.filter (pO Y Z γ x)
  let clean(Y Z:Finset G)(γ:R)(B:Finset G):=B.filter fun x=>(#(pr Y Z γ B x):R)<=#B/4
  let bG(Y Z:Finset G)(γ:R)(B:Finset G)(x u:G):=B \ (pr Y Z γ B x∪pr Y Z γ B u)
  let paths(Y Z:Finset G)(γ:R)(B:Finset G)(x u:G):=(bG Y Z γ B x u).sigma
    (fun z=>common Y Z x z×ˢ common Y Z u z)
  let delta(t:G×G×G×G):=t.1-t.2.1+t.2.2.1-t.2.2.2
  let pack(x u:G)(q:Σ _:G,G×G):G×G×G×G:=(x+q.2.1,q.1+q.2.1,q.1+q.2.2,u+q.2.2)
  let TH(A:Finset G)(k:N):=∀x d:G,d≠0->∀S:Finset N,(∀j∈S,x-j•d∈A)->#S<=k
  have nK(X Y Z:Finset G):∑y∈Y,(#(Nr X Z y):R)=#(ik X Y Z):=by
   exact_mod_cast(by unfold Nr ik;simp only[card_filter,sum_product];exact sum_comm)
  have poo{γ:R}(X Y Z:Finset G)(hγ:0<=γ):∑y∈Y,(#(bP Y Z γ (Nr X Z y)):R)<=γ*(#X:R)^2:=by
   let W (y:G):=(X×ˢ X).filter fun z=>y∈common Y Z z.1 z.2∧pO Y Z γ z.1 z.2
   have hw (y)(hy:y∈Y):bP Y Z γ (Nr X Z y)=W y:=by ext z;simp only[bP,Nr,W,mf,mm,common,hy];tauto
   have hs:∑y∈Y,#(W y)=∑z∈X×ˢ X,#(Y.filter fun y=>y∈common Y Z z.1 z.2∧pO Y Z γ z.1 z.2):=by
    unfold W
    simp only[card_filter];exact sum_comm
   have he:∑y∈Y,(#(bP Y Z γ (Nr X Z y)):R)=∑z∈X×ˢ X,(#(Y.filter fun y=>y∈common Y Z z.1 z.2∧pO Y Z γ z.1 z.2):R):=by
    simp_rw [←Nat.cast_sum];aesop
   rw[he];refine Ln (su (g:=fun _=>γ) ?_) ?_
   ·intro z _
    by_cases h:pO Y Z γ z.1 z.2
    ·exact Ln (Cl.2 (CL (by grind)))
      (lF h)
    ·simpa[h] using hγ
   ·rw[sK,nE,Cr,cM]
    grind
  have gd{X Y Z:Finset G}{n:N}{ε γ:R}{η}(hε:0<ε)(hη:0<η)(hγ:0<γ)(ht:γ<ε*η)(hn:0<n)(hx:#X<=n)(hy:#Y<=n)(hd:2*ε*(n:R)^2<=#(ik X Y Z)):∃B⊆X,ε*n<=#B∧(#(bP Y Z (γ*n) B):R)<=η*(n:R)^2:=by
   by_contra! h;have hn':0<(n:R):=by exact_mod_cast hn
   have hn2:(#X:R)^2<=(n:R)^2:=by gcongr
   have hb (y:G)(_:y∈Y):η*n*(#(Nr X Z y):R)<=η*ε*(n:R)^2+(#(bP Y Z (γ*n) (Nr X Z y)):R):=by
    have hs:Nr X Z y⊆X:=fb _ _;rcases lt_or_ge (#(Nr X Z y):R) (ε*n) with hl|hl
    ·have h':=mulL hl.le (show 0<=η*(n:R) by positivity)
     nlinarith
    ·have h':=mulL
      (show(#(Nr X Z y):R)<=n by exact_mod_cast(CL hs).t hx)
      (show 0<=η*(n:R) by positivity)
     linarith[h (Nr X Z y) hs hl,show 0<=η*ε*(n:R)^2 by positivity]
   have hs:=su hb;rw[←Mu,nK,Sa,sK,nE] at hs;have ha:=mulL hd (show 0<=η*(n:R) by positivity)
   have hc:=(poo X Y Z (show 0<=γ*n by positivity)).t
    (mulL hn2 (by positivity))
   have he:=mulR (show(#Y:R)<=n by exact_mod_cast hy)
    (show 0<=η*ε*(n:R)^2 by positivity)
   have hf:=mul_lt_mul_of_pos_right ht (show 0<(n:R)^3 by positivity);linarith
  have clC{Y Z B:Finset G}{γ:R}(hc:(#(bP Y Z γ B):R)<=(#B:R)^2/16):(#B:R)/2<=#(clean Y Z γ B):=by
   have he:∑x∈B,#(pr Y Z γ B x)=#(bP Y Z γ B):=by simp only[pr,bP,card_filter,sum_product]
   have hh (x:G)(hx:x∈B):(#B:R)/4<=#(pr Y Z γ B x)+(if x∈clean Y Z γ B then(#B:R)/4 else 0):=by
    split_ifs with h
    ·linarith
    ·simp[clean,hx] at h
     linarith
   have hs:=su hh;have ht:B.filter (·∈clean Y Z γ B)=clean Y Z γ B:=by ext;simp[clean]
   rw[sK,nE,Sa,←Nat.cast_sum,he,←sf,ht,sK,nE] at hs;nlinarith
  have Bc{Y Z B:Finset G}{γ:R}{x u}(hx:x∈clean Y Z γ B)(hu:u∈clean Y Z γ B):(#B:R)/2<=#(bG Y Z γ B x u):=by
   let S:=pr Y Z γ B x
   let T:=pr Y Z γ B u
   have ht:(#B:R)<=#(bG Y Z γ B x u)+((#(pr Y Z γ B x):R)+#(pr Y Z γ B u)):=by exact_mod_cast(by
      calc
       _<=#((B \ (S∪T))∪(S∪T)):=CL (by simp)
       _<=_:=(card_union_le _ _).t (nA (card_union_le _ _) _))
   linarith[(mf.1 hx).2,(mf.1 hu).2]
  have pplr{X Y Z:Finset G}{n:N}{δ:R}(hδ:0<δ)(hn:0<n)(hx:#X<=n)(hy:#Y<=n)(hd:δ*(n:R)^2<=#(ik X Y Z)):∃B⊆X,(δ/4)*n<=#(clean Y Z (((δ/4)^3/4)*n) B)∧(δ/4)*n<=(#B:R)/2:=by
   let r:=δ/4;have hr:0<r:=by grind
   let⟨B,hB,hb,hc⟩:=gd (ε:=2*r) (η:=r^2/4) (γ:=r^3/4)
    (by positivity) (by positivity) (by positivity) (by nlinarith[show 0<r^3 by positivity])
    hn hx hy (by grind:2*(2*r)*(n:R)^2<=(ik X Y Z).card)
   have hl:r*n<=(#B:R)/2:=by linarith
   exact⟨B,hB,hl.t (clC (hc.t (by have:=Pw (by positivity) hb 2;linarith))),hl⟩
  have df{Y Z A B:Finset G}{γ:R}(hγ:0<=γ)(he:A=clean Y Z γ B):(#(A-A):R)*((#B:R)/2*γ^2)<=(#Z:R)^4:=by
   let T:=Z×ˢ Z×ˢ Z×ˢ Z
   have hs:∑d∈A-A,#(T.filter fun t=>delta t=d)<=#T:=by rw[sum_card_fiberwise_eq_card_filter];grind
   rw[←nE,←sK];refine Ln (su (g:=fun d=>(#(T.filter fun t=>delta t=d):R)) ?_) ?_
   ·intro d hd
    obtain⟨x,hx,u,hu,rfl⟩:=mem_sub.1 hd;rw[he] at hx hu
    exact(show (#B:R)/2*γ^2<=#(paths Y Z γ B x u) from by
     unfold paths;rw[card_sigma,Nat.cast_sum]
     refine Ln (mulR (Bc hx hu) (sN γ)) ?_;rw[←nE,←sK];refine su fun z hz=>?_;let⟨hb,hp⟩:=mem_sdiff.1 hz
     rw[Cr,cM,sq]
     exact MM (lN (fun h=>hp (mem_union.2 (Or.inl (mf.2 ⟨hb,h⟩))))) (lN (fun h=>hp (mem_union.2 (Or.inr (mf.2 ⟨hb,h⟩))))) hγ (by positivity)).t (Cl.2 (by
     refine cI (pack x u) ?_ (show Ij (pack x u) from by
      rintro⟨z,y,v⟩⟨z',y',v'⟩ h
      simp[pack,Prod.mk.injEq,add_right_inj] at h;grind).injOn
     rintro⟨z,y,v⟩ h;let⟨_,hp⟩:=mem_sigma.1 h;let⟨hy,hv⟩:=mem_product.1 hp;let⟨ha,hb⟩:=(mf.1 hy).2
     let⟨hc,hd⟩:=(mf.1 hv).2
     exact mf.2 ⟨mem_product.2 ⟨ha,mem_product.2 ⟨hb,mem_product.2 ⟨hd,hc⟩⟩⟩,by simp only[delta,pack];abel⟩))
   ·rw[←Nat.cast_sum]
    refine Ln (Cl.2 hs) ?_;unfold T;simp only[Cr,cM];grind
  have diG{Y Z A B:Finset G}{n:N}(r s)(hr:0<r)(hs:0<s)(hn:0<n)(hz:#Z<=n)(ha:r*n<=(#A:R))(hb:r*n<=(#B:R)/2)(he:A=clean Y Z (s*n) B):(#(A-A):R)<=(1/(r^2*s^2))*(#A:R):=by
   have hn':=by exact hn
   have hj:(#Z:R)^4<=(n:R)^4:=by gcongr
   have hu:(#(A-A):R)*(r*n*(s*n)^2)<=(n:R)^4:=Ln (by gcongr) ((df (by positivity) he).t hj)
   apply lr _ (show 0<r*n*(s*n)^2 by positivity);refine hu.t ?_
   calc
    _=(1/(r^2*s^2)*(r*n))*(r*n*(s*n)^2):=by field_simp
    _<=_:=by gcongr
  have Fv{A:Finset G}{K:R}(ha:A.Nonempty)(hK:1<=K)(h:(#(A-A):R)<=K*#A)(l)(j:Fin l):∃F:Finset G,#F<=⌈K^l⌉₊∧∀x:A,∃t:F,j.1•x.1-t.1∈A-A:=by
   have hn:(0:R)<#A:=by positivity
   have hp:=NNRat.cast_mono (K:=R) (pluennecke_ruzsa_inequality_nsmul_sub ha A (j.1+1));push_cast at hp
   obtain⟨F,_,hf,hs⟩:=ruzsa_covering_add ha (by
    rw[←succ_nsmul]
    exact hp.t (mulR
     ((Pw (by positivity) ((Di hn).2 h) _).t (pow_le_pow_right₀ hK j.2))
      hn.le))
   refine⟨F,Cl.1 (hf.t (lC _)),?_⟩;intro x;let⟨t,ht,u,hu,hu'⟩:=mem_add.1 (hs (nsmul_mem_nsmul x.2))
   exact⟨⟨t,ht⟩,by simp[←hu',af];exact hu⟩
  have pD{A:Finset G}{x y t}(hx:x-t∈A-A)(hy:y-t∈A-A):x-y∈(2:N)•A-(2:N)•A:=by
   let⟨a,ha,b,hb,hx⟩:=mem_sub.1 hx
   let⟨c,hc,d,hd,hy⟩:=mem_sub.1 hy;rw[two_nsmul]
   refine mem_sub.2 ⟨_,mem_add.2 ⟨_,ha,_,hd,rfl⟩,_,mem_add.2 ⟨_,hc,_,hb,rfl⟩,?_⟩;grind
  have adP{A:Finset G}{k:N}(ha:TH A k){d}(hd:d≠0){l}(hp:∀j<l,j•d∈(2:N)•A-(2:N)•A):#A*l<=k*#((3:N)•A-(2:N)•A):=by
   have ht (t:G×N)(ht:t∈A×ˢ range l):t.1+t.2•d∈(3:N)•A-(2:N)•A:=by
    obtain⟨ha,hj⟩:=mem_product.1 ht
    obtain⟨u,hu,v,hv,he⟩:=mem_sub.1 (hp _ (mem_range.1 hj));rw[show(3:N)•A=(2:N)•A+A from succ_nsmul A 2]
    exact mem_sub.2 ⟨_,mem_add.2 ⟨_,hu,_,ha,rfl⟩,_,hv,by rw[←he];abel⟩
   have hh:=Rm ht k (fun x _=>(by
    let T:=(A×ˢ range l).filter (fun t=>t.1+t.2•d=x)
    have he:Set.InjOn Prod.snd (T:Set (G×N)):=by rintro⟨a,j⟩ h ⟨b,i⟩ h' (hij:j=i);grind
    change #T<=k;rw[←card_image_of_injOn he];refine ha x d hd _ ?_;intro j hj;obtain⟨⟨a,i⟩,ht,rfl⟩:=mG.1 hj
    have hx:a+i•d=x:=(mf.1 ht).2;rw[←hx,au];grind))
   simp_all
  have bD{A:Finset G}{k:N}{K:R}(ha:A.Nonempty)(hK:1<=K)(h:(#(A-A):R)<=K*#A)(ht:TH A k){l:N}(hl:(k:R)*K^5<l):#A<=⌈K^l⌉₊^l:=by
   by_contra! hsize
   obtain⟨d,hd,hp⟩:∃d:G,d≠0∧∀j<l,j•d∈(2:N)•A-(2:N)•A:=by
    choose F hf ht using Fv ha hK h l
    choose f hmem using ht
    have hc:Fintype.card ((j:Fin l)->↥(F j))<Fintype.card A:=by
     rw[Fintype.card_pi,cD];simp_rw [cD]
     refine LL ?_ hsize;have:=prod_le_prod' (s:=(univ:Finset (Fin l))) (fun j _=>hf j);simpa using this
    obtain⟨x,y,hne,he⟩:=Fintype.exists_ne_map_eq_of_card_lt
     (fun x:A=>fun j=>f j x) hc
    refine⟨x.1-y.1,SZ.2 (by grind),?_⟩;intro i hi;let j:Fin l:=⟨i,hi⟩;have hxy:f j x=f j y:=CF he j
    have hy:=hmem j y;rw[←hxy] at hy;rw[Ss];exact pD (hmem j x) hy
   have hn:(0:R)<#A:=by positivity
   have hh:(#A:R)*l<=(k:R)*#((3:N)•A-(2:N)•A):=by exact_mod_cast adP ht hd hp
   have hg:=NNRat.cast_mono (K:=R)
    (pluennecke_ruzsa_inequality_nsmul_sub_nsmul_sub ha A 3 2)
   push_cast at hg
   have hu:=hg.t (mulR
     (Pw (by positivity) ((Di hn).2 h) 5) hn.le)
   nlinarith
  change ∀x d:G,d≠0->∀S:Finset N,(∀j∈S,x-j•d∈X)->#S<=k at ht
  change (#(ik X Y Z):R)<δ*(n:R)^2
  by_contra! h;have hn':0<n:=by omega
  obtain⟨A,hA,hlo,hhi⟩:∃A⊆X,(δ/4)*n<=(#A:R)∧(#(A-A):R)<=gw δ*#A:=by
   obtain⟨B,hB,ha,hb⟩:=pplr hδ hn' hx hy h
   refine⟨_,(fb _ _).t hB,ha,?_⟩
   exact(diG (δ/4) ((δ/4)^3/4) (by positivity) (by positivity) hn' hz ha hb rfl).t
    (mulR (lX _ _) (by positivity))
  have hn'':=by exact_mod_cast hn'
  have ha:=card_pos.1 (Nat.cast_pos.1 ((show 0<δ/4*n by positivity).te hlo))
  have hs:=bD ha (Lx _ _) hhi (fun x d hd S hs=>ht x d hd S (by grind)) hl;have hn0:(cutoff:R)<=n:=by exact_mod_cast(by omega)
  have hc:=(DI (by positivity)).1 (hN.te hn0);linarith[show(#A:R)<=b by exact_mod_cast hs]
end Planar
end
section
open Finset Filter Topology FL.FR.Average FL.FR.Ay
open scoped Classical BigOperators
namespace Planar
universe u
/- Mean projection for a sequence of finite measure-preserving
permutations. Control the maximal deviation on every finite interval.
The functions and underlying finite probability spaces can vary. -/
set_option maxHeartbeats 2100000 in
lemma finiteProjection (Ω:N->Type u) [∀n,Fintype (Ω n)] [∀n,Nonempty (Ω n)] :
  let shift{α:Type u}(π:Equiv.Perm α)(m:N)(f:α->R)(x:α):R:=𝔼 k∈range m,f ((π^k) x)
  let BD(f:(∀n,Ω n→R))(M:R):Prop:=∀n x,|f n x|<=M
  let diff(f g:(∀n,Ω n→R))(n:N):R:=𝔼 x,|f n x-g n x|
  let NR(f g:(∀n,Ω n→R)):Prop:=Filter.Tendsto (diff f g) (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ) (𝓝 0)
  let Ah(F:N->(∀n,Ω n→R))(g:(∀n,Ω n→R)):Prop:=∀ε:R,0<ε->∀ᶠ j in aT,∀ᶠ n in (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ),diff (F j) g n<=ε
  let act(π:(∀n,Equiv.Perm (Ω n)))(f:(∀n,Ω n→R)):(∀n,Ω n→R):=fun n x=>f n (π n x)
  let Sh(π:(∀n,Equiv.Perm (Ω n)))(f:(∀n,Ω n→R))(m:N):(∀n,Ω n→R):=fun n=>shift (π n) m (f n)
  let Inv(π:(∀n,Equiv.Perm (Ω n)))(f:(∀n,Ω n→R)):Prop:=NR (act π f) f
  let PJ(π:(∀n,Equiv.Perm (Ω n)))(f g:(∀n,Ω n→R)):Prop:=Ah (Sh π f) g
  let Cn(F:N->(∀n,Ω n→R))(g:(∀n,Ω n→R)):Prop:=∀ε:R,0<ε->∃m:N,∀k:N,∀ᶠ n in (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ),∃E:Ω n->R,(∀x,0<=E x)∧(𝔼 x,E x)<=ε∧∀j:N,m<=j->j<=k->∀x,|F j n x-g n x|<=E x
  let mass(f:(∀n,Ω n→R))(n:N):R:=𝔼 x,|f n x|
  let inv(π:(∀n,Equiv.Perm (Ω n))):(∀n,Equiv.Perm (Ω n)):=fun n=>(π n)⁻¹
  let gate(p:Prop):R:=if p then 1 else 0
  let Fq{α:Type u}[Fintype α](p:α->Prop):R:=𝔼 x,gate (p x)
  let Profile(F:N->(∀n,Ω n→R))(g:(∀n,Ω n→R)):Prop:=∀ε:R,0<ε->∀δ:R,0<δ->∃m:N,∀k:N,∀ᶠ n in (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ),Fq (fun x=>∃j:N,m<=j∧j<=k∧ε< |F j n x-g n x|)<=δ
  (∀{f:(∀n,Ω n→R)}{M:R},BD f M->∀π:(∀n,Equiv.Perm (Ω n)),∃ν:N->N,Filter.Tendsto ν (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ) aT∧PJ π f (fun n=>Sh π f (ν n) n)) ∧
    (∀{π:(∀n,Equiv.Perm (Ω n))}{f g:(∀n,Ω n→R)}{M:R},PJ π f g->BD f M->Inv π g) ∧
    (∀{π:(∀n,Equiv.Perm (Ω n))}{f g:(∀n,Ω n→R)}{M:R}{z:(∀n,Ω n→R)}{K:R},PJ π f g->BD f M->BD z K->Inv π z->
      Filter.Tendsto (fun n=>(𝔼 x,z n x*g n x)-𝔼 x,z n x*f n x) (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ) (𝓝 0)) ∧
    (∀{π:(∀n,Equiv.Perm (Ω n))}{f g:(∀n,Ω n→R)}{M:R},PJ π f g->BD f M->BD g M->Cn (Sh π f) g) ∧
    (∀{f:(∀n,Ω n→R)}{M:R}(π:(∀n,Equiv.Perm (Ω n))),(∀n,mass f n<=M)->∃w:(∀n,Ω n→R),(Inv π w∧Profile (Sh π f) w∧Profile (fun j=>act (inv π) (Sh (inv π) f j)) w)∧∀n,mass w n<=M) ∧
  (let ER(F:N->N->(∀n,Ω n→R))(g:(∀n,Ω n→R)):Prop:=∀ε:R,0<ε->∃m:N,∀k:N,∀ᶠ n in (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ),∃E:Ω n->R,(∀x,0<=E x)∧(𝔼 x,E x)<=ε∧∀i≥m,i<=k->∀j≥m,j<=k->∀x,|F i j n x-g n x|<=E x
  let pair(π σ:(∀n,Equiv.Perm (Ω n)))(f g:(∀n,Ω n→R))(M:R):Prop:=BD f M∧BD g M∧∃h:(∀n,Ω n→R),BD h M∧PJ π f h∧PJ σ h g
  let orient (π:(∀n,Equiv.Perm (Ω n)))(b:Bool):(∀n,Equiv.Perm (Ω n)):=if b then π else inv π
  (∀{π:(∀n,Equiv.Perm (Ω n))}{f g:(∀n,Ω n→R)}{M:R},PJ π f g->BD f M->BD g M->
   Profile (Sh π f) g∧Profile (fun j=>act (inv π) (Sh (inv π) f j)) g)∧
  (∀(π σ:(∀n,Equiv.Perm (Ω n))){f:(∀n,Ω n→R)}{M:R},BD f M->∃g,pair π σ f g M)∧
  ∀{π σ:(∀n,Equiv.Perm (Ω n))}{f g:(∀n,Ω n→R)}{M:R},(∀n,Commute (π n) (σ n))->pair π σ f g M->
   Inv π g∧Inv σ g∧Ah (fun j=>Sh σ (Sh π f j) j) g∧
   (∀{ε:R},0<ε->∀ᶠ n in (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ),mass g n<=mass f n+ε)∧
   (∀u v,ER (fun i j=>Sh (orient σ v) (Sh (orient π u) f i) j) g)) := by
  intro shift BD diff NR Ah act Sh Inv PJ Cn mass inv gate Fq Profile
  let power(π:(∀n,Equiv.Perm (Ω n)))(k:N):(∀n,Equiv.Perm (Ω n)):=fun n=>π n^k
  let maximal{α:Type u}(π:Equiv.Perm α)(K:N)(f:α->R)(x:α):R:=(range (K+1)).sup' (nonempty_range_iff.2 (by omega)) (fun m=>shift π m f x)
  have mxm{α:Type u}:∀[Fintype α](π:Equiv.Perm α)(K:ℕ){f:α->ℝ}(_:∀x,0<=f x){t:ℝ}(_:0<t),(𝔼 x,if t< maximal π K f x then t else 0)<=𝔼 x,f x:=(Planar.Average.timeAverages α).2.1.2.1
  have shift_L1{α:Type u}:∀[Fintype α](π:Equiv.Perm α){m:ℕ}(_:0< m)(f:α->ℝ),𝔼 x,|shift π m f x|<=𝔼 x,|f x|:=(Planar.Average.timeAverages α).1.2.2.2
  have iE{α:Type u}:∀(π:Equiv.Perm α)(m:ℕ)(f:α->ℝ)(x:α),shift π m f x=(∑k∈range m,f ((π^k) x))/m:=(Planar.Average.timeAverages α).1.1.1.1
  have shift_zero{α:Type u}:∀(π:Equiv.Perm α)(f:α->ℝ)(x:α),shift π 0 f x=0:=(Planar.Average.timeAverages α).1.1.1.2
  have Hb{α:Type u}:∀(π:Equiv.Perm α)(m:ℕ)(f:α→ℝ)(x:α),|shift π m f x|<=shift π m (fun y=>|f y|) x:=(Planar.Average.timeAverages α).1.1.2.1
  have sU{α:Type u}:∀(π:Equiv.Perm α)(m:ℕ)(f g:α→ℝ)(x:α),shift π m (fun y=>f y-g y) x=shift π m f x-shift π m g x:=(Planar.Average.timeAverages α).1.1.2.2
  have Hf{α:Type u}:∀(π:Equiv.Perm α)(m:ℕ){f:α→ℝ}{M:ℝ}(_:0<=M)(_:∀x,|f x|<=M)(x:α),|shift π m f x|<=M:=(Planar.Average.timeAverages α).1.2.2.1
  have HP{α:Type u}:∀(π:Equiv.Perm α)(m:ℕ){f:α->ℝ}{M:ℝ}(_:∀x,|f x|<=M)(x:α),|shift π m f (π x)-shift π m f x|<=2*M/m:=(Planar.Average.timeAverages α).2.2.1.1
  have shE{α:Type u}:∀[Fintype α][Nonempty α](π:Equiv.Perm α){m k n:ℕ}(_:0< m)(_:0<k)(_:0<n){f:α->ℝ}{M:ℝ}(_:0<=M)(_:∀x,|f x|<=M),(𝔼 x,(shift π m f x-shift π k f x)^2)+4*(𝔼 x,(shift π n f x)^2)<=2*(𝔼 x,(shift π m f x)^2)+2*(𝔼 x,(shift π k f x)^2)+(8*M^2*(m+k))/n:=(Planar.Average.timeAverages α).2.2.2.1
  have sH{α:Type u}:∀[Fintype α](π:Equiv.Perm α)(m:ℕ)(f g:α->ℝ),(𝔼 x,shift π m f x*g x)=𝔼 x,f x*shift π⁻¹ m g x:=(Planar.Average.timeAverages α).2.2.2.2.1
  have sJ{α:Type u}:∀[Fintype α](π:Equiv.Perm α){m:ℕ}(_:0< m)(g:α->ℝ),(𝔼 x,|shift π m g x-g x|)<=m*𝔼 x,|g (π x)-g x|:=(Planar.Average.timeAverages α).2.2.2.2.2
  have Hc{α:Type u}:∀(π:Equiv.Perm α)(m:ℕ){k:ℕ}(_:0<k){f:α->ℝ}{M:ℝ}(_:0<=M)(_:∀x,|f x|<=M)(x:α),|shift π m (shift π k f) x-shift π m f x|<=2*M*k/m:=(Planar.Average.timeAverages α).2.2.1.2
  have lx{α:Type u}:∀(π:Equiv.Perm α){m K:ℕ}(_:m<=K)(f:α->ℝ)(x:α),shift π m f x<=maximal π K f x:=(Planar.Average.timeAverages α).2.1.1.1
  have maN{α:Type u}:∀(π:Equiv.Perm α)(K:ℕ)(f:α->ℝ)(x:α),0<=maximal π K f x:=(Planar.Average.timeAverages α).2.1.1.2
  have maximal_L1{α:Type u}:∀[Fintype α][Nonempty α](π:Equiv.Perm α)(K:ℕ){f:α->ℝ}{M t:ℝ}(_:0<=M)(_:∀x,0<=f x)(_:∀x,f x<=M)(_:0<t),𝔼 x,maximal π K f x<=t+M/t*𝔼 x,f x:=(Planar.Average.timeAverages α).2.1.2.2
  let limit (f:N->R):R:=(↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ).limUnder f
  have Im{f:N->R}{M:R}(h:∀n,0<=f n)(hb:∀n,f n<=M):Filter.Tendsto f (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ) (𝓝 (limit f)):=by
   obtain ⟨x,_,hx⟩:=(isCompact_Icc (a:=0) (b:=M)).ultrafilter_le_nhds' ((Ultrafilter.of aT).map f)
     (show ∀ᶠ n in (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ),f n∈Set.Icc 0 M from .fa fun n=>⟨h n,hb n⟩)
   rw[Ultrafilter.coe_map] at hx
   have ht:Filter.Tendsto f (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ) (𝓝 x):=hx
   unfold limit
   rwa[ht.limUnder_eq]
  let oH(F:N->(∀n,Ω n→R)):Prop:=∀ε:R,0<ε->∃K:N,∀j≥K,∀k≥K,∀ᶠ n in (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ),diff (F j) (F k) n<=ε
  let energy(π:(∀n,Equiv.Perm (Ω n)))(f:(∀n,Ω n→R))(m n:N):R:=𝔼 x,(Sh π f m n x)^2
  let aY(π:(∀n,Equiv.Perm (Ω n)))(f:(∀n,Ω n→R))(m:N):R:=limit (energy π f m)
  have DN(f g:(∀n,Ω n→R))(n):0<=diff f g n:=En fun _ _=>An _
  have dC(f g:(∀n,Ω n→R))(n):diff f g n=diff g f n:=ec rfl fun _ _=>aC _ _
  have dT(f g h:(∀n,Ω n→R))(n):diff f h n<=diff f g n+diff g h n:=by unfold diff;rw[←ED];exact EE (by grind)
  have sym{f g:(∀n,Ω n→R)}(h:NR f g):NR g f:=by unfold NR;rwa[show diff g f=diff f g by funext n;exact dC ..]
  have tri{f g h:(∀n,Ω n→R)}(hfg:NR f g)(hgh:NR g h):NR f h:=by
   have hh:=Filter.Tendsto.add hfg hgh
   rw[add_zero] at hh;exact Sq (DN f h) (dT f g h) hh
  have event{f g:(∀n,Ω n→R)}(h:NR f g){ε}(hε:0<ε):∀ᶠ n in (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ),diff f g n<=ε:=(TO.1 h).2 ε hε|>.m fun _ hn=>hn.le
  have ofSmall{f g:(∀n,Ω n→R)}(h:∀ε:R,0<ε->∀ᶠ n in (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ),diff f g n<=ε):NR f g:=by
     apply TO.2
     refine⟨fun a ha=>.fa fun n=>ha.te ((DN _ _) n),?_⟩;intro ε hε;exact(h (ε/2) (by linarith)).m (by grind)
  have unique{F}{g h:(∀n,Ω n→R)}(hg:Ah F g)(hh:Ah F h):NR g h:=by
   apply ofSmall;intro ε hε;have he:0<ε/2:=by linarith
   let⟨j,hj,hj'⟩:=((hg _ he).and (hh _ he)).exists
   filter_upwards[hj,hj'] with n hn hn';rw[dC] at hn;linarith only[dT g (F j) h n,hn,hn']
  have diagonal{F:N->(∀n,Ω n→R)}(h:oH F):∃ν:N->N,Filter.Tendsto ν (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ) aT∧Ah F (fun n=>F (ν n) n):=by
   choose K hK using fun i:N=>h (1/(i+1)) (by positivity)
   let p:=fun l n=>∀i≤l,∀j≤l,∀k≤l,K i<=j->K i<=k->diff (F j) (F k) n<=1/(i+1)
   have hp (l:N):∀ᶠ n in (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ),p l n:=by
    refine(ef (fI l)).2 fun i _=>(ef (fI l)).2 fun j _=>(ef (fI l)).2 fun k _=>?_;by_cases hj:K i<=j
    ·by_cases hk:K i<=k
     ·exact (hK i j hj k hk).m fun _ q _ _=>q
     ·exact .fa fun _ _ h=>False.elim (hk h)
    ·exact .fa fun _ h=>False.elim (hj h)
   let⟨ν,hν,hv⟩:=sw p hp;refine⟨ν,hν,?_⟩;intro ε hε;let⟨i,hi⟩:=exists_nat_one_div_lt hε
   filter_upwards[EG (K i)] with j hj
   filter_upwards[hv,hν.ev (EG i),hν.ev (EG j)]
    with n hn hin hjn
   exact(hn (ν n) LR i hin j hjn (ν n) LR hj (hj.t hjn)).t hi.le
  have averageBound{f}{M}(hf:BD f M)(hM:0<=M)(π:(∀n,Equiv.Perm (Ω n)))(m:N):BD (Sh π f m) M:=fun n=>Hf (π n) m hM (hf n)
  have energy_nonneg(π:(∀n,Equiv.Perm (Ω n)))(f)(m n:N):0<=energy π f m n:=En fun _ _=>sN _
  have nonnegative{f:(∀n,Ω n→R)}{M:R}(hf:BD f M):0<=M:=(An _).t (hf 0 (Classical.arbitrary (Ω 0)))
  have DA(π:(∀n,Equiv.Perm (Ω n)))(f g)(n:N):diff (act π f) (act π g) n=diff f g n:=PM (π n) (fun x=>|f n x-g n x|)
  have transport{f g:(∀n,Ω n→R)}(h:NR f g)(π):NR (act π f) (act π g):=by unfold NR;rwa[show diff (act π f) (act π g)=diff f g by funext n;exact DA ..]
  have multiple{f g:(∀n,Ω n→R)}{r}(h:NR f g):Filter.Tendsto (fun n=>r*diff f g n) (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ) (𝓝 0):=by simpa using Filter.Tendsto.const_mul r h
  have invAv{π:(∀n,Equiv.Perm (Ω n))}{f:(∀n,Ω n→R)}(h:Inv π f){m}(hm:0< m):NR (Sh π f m) f:=Sq (DN _ _) (fun n=>sJ (π n) hm (f n)) (multiple h)
  have enLim{f:(∀n,Ω n→R)}{M:R}(hf:BD f M)(π)(m):Filter.Tendsto (energy π f m) (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ) (𝓝 (aY π f m)):=by
   apply Im (M:=M^2) (energy_nonneg _ _ _);intro n
   exact expect_le univ_nonempty fun x _=>sq_le_sq' (abs_le.1 (averageBound hf (nonnegative hf) π m n x)).1
    (abs_le.1 (averageBound hf (nonnegative hf) π m n x)).2
  have infLim{f:(∀n,Ω n→R)}{M:R}(hf:BD f M)(π):∃β:R,(∀m:N,0< m->β<=aY π f m)∧Filter.Tendsto (aY π f) aT (𝓝 β):=by
   let S:=(aY π f) '' Set.Ioi 0
   have hS:S.Nonempty:=⟨_,1,by simp,rfl⟩
   have hb:BddBelow S:=by refine⟨0,?_⟩;rintro _ ⟨m,_,rfl⟩;exact gf (enLim hf π m) (.fa (energy_nonneg π f m))
   have hl (m:N)(hm:0< m):sInf S<=aY π f m:=csInf_le hb ⟨m,hm,rfl⟩;refine⟨sInf S,hl,TO.2 ⟨?_,?_⟩⟩
   ·intro a ha
    filter_upwards[eg 0] with m hm;grind
   ·intro a ha
    let⟨_,⟨m,hm,rfl⟩,hma⟩:=exists_lt_of_csInf_lt hS ha
    have ht:Filter.Tendsto (fun k:N=>4*M^2*m/k) aT (𝓝 0):=NL.const_div_atTop _
    filter_upwards[(TO.1 ht).2 _ (sub_pos.2 hma),eg 0]
     with k hk hk'
    apply((show aY π f k<=aY π f m+4*M^2*m/k from by
     apply LO (enLim hf π k)
      ((enLim hf π m).add_const _)
     intro n;have h:=shE (π n) hm hm hk' (nonnegative hf) (hf n);simp at h;simp only[energy,Sh,DQ] at h⊢
     grind)).tl
    grind
  have project{f:(∀n,Ω n→R)}{M:R}(hf:BD f M)(π):∃ν:N->N,Filter.Tendsto ν (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ) aT∧PJ π f (fun n=>Sh π f (ν n) n):=diagonal (show oH (Sh π f) from by
   let⟨β,hl,he⟩:=infLim hf π;intro ε hε;have he':β<β+ε^2/8:=lt_add_of_pos_right _ (by positivity)
   let⟨K,hK⟩:=eventually_atTop.1
    (((TO.1 he).2 _ he').and (eg 0))
   refine⟨K,?_⟩;intro j hj k hk;let⟨hj',hj0⟩:=hK j hj;let⟨hk',hk0⟩:=hK k hk
   have ht:Filter.Tendsto (fun r:N=>8*M^2*(j+k)/r) aT (𝓝 0):=NL.const_div_atTop _
   let⟨r,hr,hr0⟩:=(((TO.1 ht).2 (ε^2/4) (by positivity)).and
    (eg 0)).exists
   have hr':β-ε^2/16<aY π f r:=by grind
   filter_upwards[(TO.1 (enLim hf π j)).2 _ hj',(TO.1 (enLim hf π k)).2 _ hk',(TO.1 (enLim hf π r)).1 _ hr'] with n h1 h2 h3
   have h4:=shE (π n) hj0 hk0 hr0 (nonnegative hf) (hf n)
   have h5:=sx univ_nonempty
    (fun x=>|shift (π n) j (f n) x-shift (π n) k (f n) x|)
   simp[sa] at h5;apply LQ _ hε.le;simp only[energy,diff,Sh] at h1 h2 h3⊢;grind)
  have invariant{π:(∀n,Equiv.Perm (Ω n))}{f g:(∀n,Ω n→R)}{M:R}(hp:PJ π f g)(hf:BD f M):Inv π g:=by
   let⟨ν,hν,hv⟩:=project hf π
   let a:=fun n=>Sh π f (ν n) n
   have ha:Inv π a:=by
    have ht:Filter.Tendsto (fun n=>2*M/(ν n)) (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ) (𝓝 (0:R)):=(NL.cp hν).const_div_atTop _
    apply Sq (DN _ _) _ ht;intro n;exact expect_le univ_nonempty fun x _=>HP (π n) (ν n) (hf n) x
   exact tri (tri (transport (sym (unique hv hp)) π) ha) (unique hv hp)
  have orthogonal{π:(∀n,Equiv.Perm (Ω n))}{f g:(∀n,Ω n→R)}{M:R}{z}{K}(hp:PJ π f g)(hf:BD f M)(hz:BD z K)(hi:Inv π z):Filter.Tendsto (fun n=>(𝔼 x,z n x*g n x)-𝔼 x,z n x*f n x) (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ) (𝓝 0):=by
   apply Metric.tendsto_nhds.2;intro ε hε;let⟨t,ht,hK⟩:=small_mul (Hp hε) K
   let⟨m,hm,hm'⟩:=((hp t ht).and (eg 0)).exists
   have htend:Filter.Tendsto (fun n=>M*(m*diff (act π z) z n)) (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ) (𝓝 (0:R)):=by
    simpa using
     (multiple (r:=(m:R)) hi).cm M
   filter_upwards[hm,(TO.1 htend).2 _ (Hp hε)] with n hn hn';rw[Dq,bZ,aC]
   apply LL (aL _ (𝔼 x,z n x*Sh π f m n x) _)
   have he:=(ePS (Sh π f m n) (g n) (hz n)).t
    (mulL hn (nonnegative hz))
   have he':|(𝔼 x,shift (π n) m (f n) x*(z n) x)-𝔼 x,(f n) x*(z n) x|<=M*(m*𝔼 x,|(z n) ((π n) x)-(z n) x|):=by
    rw[sH,←ji (π n) (z n)];exact(ePS _ _ (hf n)).t (mulL (sJ (π n)⁻¹ hm' (z n)) (nonnegative hf))
   rw[aC] at he';simp only[Mc _ (z n _)] at he'
   change|(𝔼 x,z n x*f n x)-𝔼 x,z n x*Sh π f m n x|<=M*(m*diff (act π z) z n) at he';grind
  have majorant{g:(∀n,Ω n→R)}{F:N->(∀n,Ω n→R)}(h:∀j:N,0<j->NR (F j) g){ε}(hε:0<ε)(k):∀ᶠ n in (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ),∃E:Ω n->R,(∀x,0<=E x)∧(𝔼 x,E x)<=ε∧∀j:N,0<j->j<=k->∀x,|F j n x-g n x|<=E x:=by
   induction k generalizing ε with
   |zero=>
    filter_upwards with n;refine⟨fun _=>0,fun _=>LR,?_,?_⟩
    ·simpa using hε.le
    ·omega
   |succ k ih=>
    filter_upwards[ih (Hp hε),event (h (k+1) (by omega)) (Hp hε)]
     with n hn hn'
    let⟨E,hE,hmean,hbound⟩:=hn;refine⟨fun x=>E x+|F (k+1) n x-g n x|,(by grind),?_,?_⟩
    ·rw[ED]
     exact(Aa hmean hn').t (by linarith)
    ·grind
  have control{π:(∀n,Equiv.Perm (Ω n))}{f g:(∀n,Ω n→R)}{M:R}(hp:PJ π f g)(hf:BD f M)(hg:BD g M):Cn (Sh π f) g:=by
   intro ε hε;have he:0<ε/4:=by linarith
   have hM:=(nonnegative hf);let⟨t,ht,ht'⟩:=small_mul he (2*M/(ε/4));let⟨s,hs,hs0⟩:=((hp t ht).and (eg 0)).exists
   have htend:Filter.Tendsto (fun j:N=>2*M*s/j) aT (𝓝 0):=NL.const_div_atTop _
   let⟨m,hm⟩:=eventually_atTop.1
    (((TO.1 htend).2 _ he).and (eg 0))
   refine⟨m,?_⟩;intro k
   filter_upwards[hs,majorant (F:=Sh π g) (fun _ hj=>invAv (invariant hp hf) hj) he k] with n hn hn'
   let⟨E,hE,hmean,hbound⟩:=hn';let d:=fun x=>|Sh π f s n x-g n x|;have hd (x):0<=d x:=An _
   have hb (x):d x<=2*M:=by exact(AS _ _).t ((Aa (averageBound hf hM π s n x) (hg n x)).t (by linarith))
   refine⟨fun x=>ε/4+maximal (π n) k d x+E x,?_,?_,?_⟩
   ·intro x
    exact an (an he.le (maN ..)) (hE x)
   ·rw[ED,ED,eK]
    have h':=(maximal_L1 (π n) k (by positivity) hd hb he).t
     (Aa LR (mulL hn (by positivity)))
    grind
   ·intro j hj hj' x
    let⟨hjs,hj0⟩:=hm j hj
    have h1:|Sh π f j n x-shift (π n) j (Sh π f s n) x|<=ε/4:=by rw[aC];exact(Hc _ j hs0 hM (hf n) _).t hjs.le
    have h2:|shift (π n) j (Sh π f s n) x-Sh π g j n x|<=maximal (π n) k d x:=by
     change|shift (π n) j _ _-shift (π n) j _ _|<=_;rw[←sU];exact(Hb (π n) j (fun y=>Sh π f s n y-g n y) x).t (lx (π n) hj' d x)
    grind
  have aN(f:(∀n,Ω n→R))(n):0<=mass f n:=En fun _ _=>An _
  have back{π:(∀n,Equiv.Perm (Ω n))}{f:(∀n,Ω n→R)}(h:Inv π f):Inv (inv π) f:=by
   have he:diff (act (inv π) f) f=diff (act π f) f:=by funext n;exact ji (π n) (f n)
   unfold Inv NR;rwa[he]
  have powers{π:(∀n,Equiv.Perm (Ω n))}{f:(∀n,Ω n→R)}(h:Inv π f)(j):Inv (power π j) f:=Sq (DN _ _) (fun n=>juP (π n) j (f n)) (multiple h)
  have invLimit{π:(∀n,Equiv.Perm (Ω n))}{g:(∀n,Ω n→R)}{F}(h:Ah F g)(hi:∀j,Inv π (F j)):Inv π g:=by
   apply ofSmall;intro ε hε;have he:0<ε/3:=by exact div_pos hε (by norm_num)
   let⟨j,hj⟩:=(h _ he).exists
   filter_upwards[hj,event (hi j) he] with n hn hn';have ha:=dT (act π g) (act π (F j)) g n
   rw[DA,dC g] at ha;linarith only[ha,hn,hn',dT (act π (F j)) (F j) g n]
  have DH(π:(∀n,Equiv.Perm (Ω n)))(f g){m:N}(hm:0< m)(n:N):diff (Sh π f m) (Sh π g m) n<=diff f g n:=by simpa[diff,Sh,sU] using shift_L1 (π n) hm (fun x=>f n x-g n x)
  have reverseProj{π:(∀n,Equiv.Perm (Ω n))}{f g:(∀n,Ω n→R)}(hp:PJ π f g)(hi:Inv π g):PJ (inv π) f g:=by
   intro ε hε;have he:0<ε/2:=Hp hε
   filter_upwards[hp _ he] with j hj;let ρ:=power (inv π) (j-1)
   have heq:Sh (inv π) f j=act ρ (Sh π f j):=by
    funext n x
    exact(show shift (π n)⁻¹ j (f n) x=shift (π n) j (f n) (((π n)⁻¹^(j-1)) x) from by
     rw[iE,iE,←sum_range_reflect (fun j=>(f n) (((π n)⁻¹^j) x)) j];apply cA (·/(j:R));apply Sc rfl;intro i hi
     have h:j-1=i+(j-1-i):=by have hh:=mem_range.1 hi;omega
     calc (f n) (((π n)⁻¹^(j-1-i)) x)
      _=(f n) (((π n)^i) (((π n)⁻¹^(i+(j-1-i))) x)):=by
       rw[pow_add,Equiv.Perm.mul_apply,inv_pow (π n) i,←Equiv.Perm.mul_apply,ic];rfl
      _=_:=by rw[←h])
   filter_upwards[hj,event (powers (back hi) (j-1)) he] with n hn hn';rw[heq]
   apply(dT _ (act ρ g) _ _).t;rw[DA ρ (Sh π f j) g n];exact (Aa hn hn').t (by rw[add_halves])
  have gA(p):0<=gate p:=by unfold gate;split<;>simp
  have gl(p):gate p<=1:=by unfold gate;split<;>simp
  have gO{p}(hp:p):gate p=1:=ip hp
  have Go{p}(hp:¬p):gate p=0:=iG hp
  have GM{p q}(h:p->q):gate p<=gate q:=by
   by_cases hp:p
   ·rw[gO hp,gO (h hp)]
   ·rw[Go hp]
    exact gA _
  have fq{α:Type u}[Fintype α]{p q:α->Prop}(h:∀x,p x->q x):Fq p<=Fq q:=EE fun x _=>GM (h x)
  have fO{α:Type u}[Fintype α](p q:α->Prop):Fq (fun x=>p x∨q x)<=Fq p+Fq q:=by
   unfold Fq;rw[←ED];apply EE;intro x _
   by_cases h:p x∨q x
   ·rw[gO h]
    rcases h with hp|hq
    ·rw[gO hp]
     exact AR (gA _)
    ·rw[gO hq]
     exact aD (gA _)
   ·rw[Go h]
    exact an (gA _) (gA _)
  have frU{α:Type u}[Fintype α](S:Finset N)(p:N->α->Prop):Fq (fun x=>∃j∈S,p j x)<=∑j∈S,Fq (p j):=by induction S using iO with
   |empty=>simp[Fq,gate,Finset.expect]
   |insert j S hj ih=>
    rw[sum_insert hj];apply Ln _ (Aa LR ih);apply Ln _ (fO _ _);simp
  have fm{α:Type u}[Fintype α]{p:α->Prop}{f:α->R}{t}(ht:0<t)(hf:∀x,0<=f x)(h:∀x,p x->t<=f x):Fq p<=(𝔼 x,f x)/t:=by
   unfold Fq;rw[Li ht,expect_mul];apply EE;intro x _;by_cases hp:p x
   ·rw[gO hp,om]
    exact h x hp
   ·rw[Go hp,zero_mul]
    exact hf x
  have frM{α:Type u}[Fintype α](π)(K){f:α->R}{t}(ht:0<t)(hf:∀x,0<=f x):Fq (fun x=>t< maximal π K f x)<=(𝔼 x,f x)/t:=by
   unfold Fq;rw[Li ht,expect_mul];simpa[gate,ite_mul,om,zero_mul] using mxm π K hf ht
  have frI{α:Type u}[Fintype α](π:Equiv.Perm α)(K:N)(p):Fq (fun x=>∃j∈range K,p ((π^j) x))<=K*Fq p:=by
   apply(frU (range K) (fun j x=>p ((π^j) x))).t
   have he (j:N):Fq (fun x=>p ((π^j) x))=Fq p:=PM (π^j) (fun x=>gate (p x));simp only[he,sK,nE,card_range,le_refl]
  have Ff{α:Type u}[Fintype α]{p a b c d:α->Prop}(h:∀x,p x->a x∨b x∨c x∨d x):Fq p<=Fq a+(Fq b+(Fq c+Fq d)):=by
   apply(fq h).t;apply(fO a _).t;apply Aa LR;apply(fO b _).t;exact Aa LR (fO _ _)
  have DL(f g:(∀n,Ω n→R))(n:N){ε}(hε:0<ε):Fq (fun x=>ε< |f n x-g n x|)<=diff f g n/ε:=fm hε (fun _=>An _) (fun _ hx=>hx.le)
  have Fp{α:Type u}[Fintype α](π:Equiv.Perm α)(p):Fq (fun x=>p (π x))=Fq p:=PM π (fun x=>gate (p x))
  have profile{g:(∀n,Ω n→R)}{F}(h:Cn F g):Profile F g:=by
   intro ε hε δ hδ;let⟨m,hm⟩:=h (δ*ε) (by positivity);refine⟨m,?_⟩
   intro k;filter_upwards[hm k] with n hn;let⟨E,hE,hmean,hbound⟩:=hn;apply Ln _ ((Di hε).2 hmean)
   apply fm hε hE
   rintro x ⟨j,hj,hk,hx⟩
   exact hx.le.t (hbound j hj hk x)
  let Cu(f:(∀n,Ω n→R))(j:N):(∀n,Ω n→R):=fun n x=>if|f n x|<=j then f n x else 0
  have uB(f:(∀n,Ω n→R))(j):BD (Cu f j) j:=by intro n x;unfold Cu;split;assumption;rw[aZ];exact CN _
  have mCL(f:(∀n,Ω n→R))(j n):mass (Cu f j) n<=mass f n:=by apply EE;intro x _;unfold Cu;split;exact LR;rw[aZ];exact An _
  have DU(f:(∀n,Ω n→R)){j k}(hj:j<=k)(n:N):diff (Cu f j) (Cu f k) n=mass (Cu f k) n-mass (Cu f j) n:=by
   unfold mass
   rw[←Ed];apply ec rfl;intro x _;have h:(j:R)<=k:=by exact_mod_cast hj
   by_cases hx:|f n x|<=j
   ·simp[Cu,ip hx,ip (hx.t h),bf,aZ]
   ·simp[Cu,iG hx,zero_sub,abs_neg,aZ,bZ]
  have ctC{f:(∀n,Ω n→R)}{M:R}(hf:∀n,mass f n<=M):oH (Cu f):=by
   let c:=fun j=>limit (mass (Cu f j))
   have hc (j):Filter.Tendsto (mass (Cu f j)) (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ) (𝓝 (c j)):=Im (aN _) fun n=>(mCL f j n).t (hf n)
   have hc' (j):c j<=M:=Lt (hc j)
    (.fa fun n=>(mCL f j n).t (hf n))
   have hcM:BddAbove (Set.range c):=⟨M,by rintro _ ⟨j,rfl⟩;exact hc' _⟩;intro ε hε
   let⟨_,⟨K,rfl⟩,hK⟩:=exists_lt_of_lt_csSup (Set.range_nonempty c)
    (sub_lt_self _ (Hp hε):sSup (Set.range c)-ε/2<_)
   have hnear (j:N)(hj:K<=j):∀ᶠ n in (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ),diff (Cu f K) (Cu f j) n<=ε/2:=by
    have hcj:=le_csSup hcM (Set.mem_range_self j (f:=c));have hj':c j-c K<ε/2:=by linarith only[hcj,hK]
    filter_upwards[(TO.1 ((hc j).sub (hc K))).2 _ hj'] with n hn;rw[DU f hj];exact hn.le
   refine⟨K,?_⟩;intro j hj k hk;filter_upwards[hnear j hj,hnear k hk] with n hn hn';rw[dC] at hn
   linarith only[hn,hn',dT (Cu f j) (Cu f K) (Cu f k) n]
  have projCauchy{π:(∀n,Equiv.Perm (Ω n))}{F G}(h:oH F)(hp:∀j,PJ π (F j) (G j)):oH G:=by
   intro ε hε;let⟨K,hK⟩:=h _ (Hp hε);refine⟨K,?_⟩;intro j hj k hk
   filter_upwards[hK j hj k hk,(show ∀ᶠ n in (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ),diff (G j) (G k) n<=diff (F j) (F k) n+(ε / 2) from by
    let⟨m,hm,hm',hm0⟩:=(((hp j) _ (Hp (half_pos hε))).and
     (((hp k) _ (Hp (half_pos hε))).and (eg 0))).exists
    filter_upwards[hm,hm'] with n hn hn';rw[dC] at hn
    linarith only[hn,hn',DH π (F j) (F k) hm0 n,dT (G j) (Sh π (F j) m) (G k) n,dT (Sh π (F j) m) (Sh π (F k) m) (G k) n])] with n hn hn'
   linarith only[hn,hn']
  have maS(π:(∀n,Equiv.Perm (Ω n)))(f)(m n:N):mass (Sh π f m) n<=mass f n:=by
   rcases Nat.eq_zero_or_pos m with rfl|hm
   ·simp only[mass,Sh,shift_zero,aZ]
    exact EE fun _ _=>An _
   ·exact shift_L1 (π n) hm (f n)
  have pullback{π:(∀n,Equiv.Perm (Ω n))}{g:(∀n,Ω n→R)}{F}(h:Profile F g)(hi:Inv π g):Profile (fun j=>act π (F j)) g:=by
   intro ε hε δ hδ
   let⟨m,hm⟩:=h _ (Hp hε) _ (Hp hδ);refine⟨m,?_⟩;intro k
   filter_upwards[hm k,event hi (show 0<δ/2*(ε/2) by positivity)] with n hn hn'
   let a:=fun x=>∃j,m<=j∧j<=k∧ε/2< |F j n x-g n x|;let b:=fun x=>ε/2< |act π g n x-g n x|
   have h1:Fq (fun x=>a (π n x))<=δ/2:=by rw[Fp (π n) a];exact hn
   have h2:=(DL (act π g) g n (Hp hε)).t
    ((Di (Hp hε)).2 hn')
   apply Ln _ (show Fq (fun x=>a (π n x)∨b x)<=δ from
    (fO _ _).t ((Aa h1 h2).t (by rw[add_halves])))
   apply fq;rintro x ⟨j,hj,hj',hx⟩;by_cases hb:b x
   ·exact .inr hb
   ·refine .inl ⟨j,hj,hj',?_⟩
    have hh:=aL (act π (F j) n x) (act π g n x) (g n x);unfold b at hb;unfold act at hx hh hb;linarith only[hx,hh,le_of_not_gt hb]
  have truncate{π:(∀n,Equiv.Perm (Ω n))}{f g:(∀n,Ω n→R)}{M:R}{G}(hf:∀n,mass f n<=M)(hp:∀j,Profile (Sh π (Cu f j)) (G j))(hg:Ah G g):Profile (Sh π f) g:=by
   intro ε hε δ hδ;let e:=ε/4;let d:=δ/4;have he:0<e:=div_pos hε (by norm_num)
   have hd:0<d:=div_pos hδ (by norm_num)
   have hde:0<d*e:=by positivity
   obtain⟨K,hK⟩:=ctC hf _ hde;obtain⟨H,hH,hHK⟩:=((hg _ hde).and (EG K)).exists
   obtain⟨m,hm⟩:=hp H e he d hd;refine⟨m,?_⟩;intro k
   have htend:Filter.Tendsto (fun J:N=>M/J) aT (𝓝 0):=NL.const_div_atTop _;have htend':=htend.cm (k:R)
   rw[mul_zero] at htend'
   obtain⟨J,hJ,hJK,hJ0⟩:=(((TO.1 htend').2 _ hd).and
    ((EG K).and (eg 0))).exists
   have hJ':(0:R)<J:=by exact_mod_cast hJ0
   filter_upwards[hm k,hH,hK H hHK J hJK] with n hn hn' hn''
   let a:=fun x=>∃j,m<=j∧j<=k∧e< |Sh π (Cu f H) j n x-G H n x|;let b:=fun x=>e< |G H n x-g n x|
   let D:=fun x=>|Cu f H n x-Cu f J n x|;let c:=fun x=>e< maximal (π n) k D x;let w:=fun x=>(J:R)< |f n x|
   let z:=fun x=>∃j∈range k,w (((π n)^j) x);have ha:Fq a<=d:=hn
   have hb:Fq b<=d:=(DL (G H) g n he).t ((Di he).2 hn')
   have hc:Fq c<=d:=(frM (π n) k (f:=D) he (fun x=>An (Cu f H n x-Cu f J n x))).t ((Di he).2 hn'')
   have hw:Fq w<=M/J:=(fm (f:=fun x=>|f n x|) (p:=w) hJ' (fun x=>An (f n x))
    (fun _ hx=>hx.le)).t (dd (hf n) hJ'.le)
   have hz:Fq z<=d:=(frI (π n) k w).t
    ((mulL hw (CN _)).t hJ.le)
   apply Ln _ (show Fq a+(Fq b+(Fq c+Fq z))<=δ from
    (Aa ha (Aa hb (Aa hc hz))).t (by unfold d;linarith only))
   apply Ff;rintro x ⟨j,hj,hj',hx⟩;by_cases h:z x
   ·exact .inr (.inr (.inr h))
   have heq:Sh π f j n x=Sh π (Cu f J) j n x:=by
    apply ec rfl;intro i hi
    have hw':¬w (((π n)^i) x):=fun h'=>h ⟨i,mem_range.2 ((mem_range.1 hi).te hj'),h'⟩;exact(ip (lN hw')).s
   by_cases h':c x
   ·exact .inr (.inr (.inl h'))
   by_cases h'':b x
   ·exact .inr (.inl h'')
   refine .inl ⟨j,hj,hj',?_⟩
   have h1:|Sh π (Cu f H) j n x-Sh π (Cu f J) j n x|<=e:=by
    unfold Sh;rw[←sU]
    exact(Hb (π n) j (fun y=>Cu f H n y-Cu f J n y) x).t ((lx (π n) hj' D x).t (lN h'))
   rw[heq] at hx
   have h2:=aL (Sh π (Cu f J) j n x) (Sh π (Cu f H) j n x) (g n x)
   rw[aC (Sh π (Cu f J) j n x) (Sh π (Cu f H) j n x)] at h2
   have h3:=aL (Sh π (Cu f H) j n x) (G H n x) (g n x)
   unfold b at h''
   unfold e at *
   linarith only[h1,h2,h3,hx,le_of_not_gt h'',hε]
  have speeds{f:(∀n,Ω n→R)}{M:R}(π)(hf:∀n,mass f n<=M):∃w:(∀n,Ω n→R),(Inv π w∧Profile (Sh π f) w∧Profile (fun j=>act (inv π) (Sh (inv π) f j)) w)∧∀n,mass w n<=M:=by
   choose ν _ hν using fun j=>project (uB f j) π;let G:=fun j n=>Sh π (Cu f j) (ν j n) n
   have hp (j):PJ π (Cu f j) (G j):=hν j
   have hb (j):BD (G j) j:=fun n=>averageBound (uB f j) (by positivity) π (ν j n) n
   have hi (j):Inv π (G j):=invariant (π:=π) (g:=G j) (f:=Cu f j) (hp j) (uB f j);let⟨μ,_,hμ⟩:=diagonal (F:=G) (projCauchy (π:=π) (F:=Cu f) (G:=G) (ctC hf) hp)
   have hw:=invLimit (π:=π) (F:=G) (g:=fun n=>G (μ n) n) hμ hi
   refine⟨(fun n=>G (μ n) n),⟨hw,truncate (π:=π) (f:=f) (g:=fun n=>G (μ n) n) (G:=G) hf ?_ hμ,pullback (π:=inv π) (g:=fun n=>G (μ n) n) (F:=Sh (inv π) f) (truncate (π:=inv π) (f:=f) (g:=fun n=>G (μ n) n) (G:=G) hf ?_ hμ)
    (back (π:=π) (f:=fun n=>G (μ n) n) hw)⟩,?_⟩
   ·intro j
    exact profile (F:=Sh π (Cu f j)) (g:=G j) (control (π:=π) (f:=Cu f j) (g:=G j) (hp j) (uB f j) (hb j))
   ·intro j
    exact profile (F:=Sh (inv π) (Cu f j)) (g:=G j) (control (π:=inv π) (f:=Cu f j) (g:=G j) (reverseProj (π:=π) (f:=Cu f j) (g:=G j) (hp j) (hi j)) (uB f j) (hb j))
   ·intro n
    exact(maS π (Cu f (μ n)) (ν (μ n) n) n).t
     ((mCL f (μ n) n).t (hf n))
  refine ⟨@project,@invariant,@orthogonal,@control,@speeds,?_⟩
  intro ER pair orient
  have same(f:(∀n,Ω n→R)):NR f f:=by
   have e:diff f f=fun _=>0:=by funext n;simp[diff]
   unfold NR;rw[e];exact Tc
  have boundedProjection{f:(∀n,Ω n→R)}{M:R}(hf:BD f M)(π):∃g:(∀n,Ω n→R),BD g M∧PJ π f g:=by
   let⟨ν,_,hp⟩:=project hf π
   exact⟨(fun n=>Sh π f (ν n) n),fun n=>averageBound hf (nonnegative hf) π (ν n) n,hp⟩
  have invOther{π σ:(∀n,Equiv.Perm (Ω n))}{f g:(∀n,Ω n→R)}(hp:PJ π f g)(hi:Inv σ f)(hc:∀n,Commute (π n) (σ n)):Inv σ g:=by
   apply invLimit (π:=σ) (g:=g) (F:=Sh π f) hp;intro j;rcases Nat.eq_zero_or_pos j with rfl|hj
   ·have h:act σ (Sh π f 0)=Sh π f 0:=by rfl
    unfold Inv;rw[h];exact same _
   have h:act σ (Sh π f j)=Sh π (act σ f) j:=by
    funext n x;unfold act Sh shift;apply ec rfl;intro k _
    exact cA (f n) (cA (fun τ:Equiv.Perm (Ω n)=>τ x) ((hc n).pow_left k).eq)
   unfold Inv;rw[h];exact Sq (DN _ _) (DH π _ _ hj) hi
  have square{π σ:(∀n,Equiv.Perm (Ω n))}{f g:(∀n,Ω n→R)}{z}(hp:PJ π f g)(hq:PJ σ g z):Ah (fun j=>Sh σ (Sh π f j) j) z:=by
   intro ε hε
   filter_upwards[hp _ (Hp hε),hq _ (Hp hε),eg 0] with j hj hj' hj0;filter_upwards[hj,hj'] with n hn hn'
   apply(dT _ (Sh σ g j) _ n).t;exact(Aa ((DH σ (Sh π f j) g hj0 n).t hn) hn').t (by rw[add_halves])
  have massBound{π:(∀n,Equiv.Perm (Ω n))}{f g:(∀n,Ω n→R)}(h:PJ π f g){ε}(hε:0<ε):∀ᶠ n in (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ),mass g n<=mass f n+ε:=by
   let⟨j,hj⟩:=(h _ hε).exists
   filter_upwards[hj] with n hn
   have he:=(abs_le.1 (((show|mass (Sh π f j) n-mass g n|<=diff (Sh π f j) g n from by
    unfold mass;rw[←Ed]
    exact(AE _ _).t (EE (fun x _=>abs_abs_sub_abs_le _ _)))).t hn)).1
   linarith only[he,maS π f j n]
  have shift_le{α:Type u}(π:Equiv.Perm α)(m:N){f g}(h:∀x,f x<=g x)(x):shift π m f x<=shift π m g x:=EE fun _ _=>h _
  have rect{g h:(∀n,Ω n→R)}{M:R}{F}{σ}(hF:Cn F g)(hb:∀j,BD (F j) M)(hg:BD g M)(hh:Cn (Sh σ g) h):ER (fun i j=>Sh σ (F i) j) h:=by
   intro ε hε;have he:0<ε/3:=by positivity
   have hM:=nonnegative hg;let⟨t,ht,ht'⟩:=small_mul he (2*M/(ε/3))
   let⟨m,hm⟩:=hF t ht;let⟨l,hl⟩:=hh _ he;refine⟨max m l,?_⟩;intro k;filter_upwards[hm k,hl k] with n hn hn'
   let⟨E,hE,hmean,hbound⟩:=hn;let⟨D,hD,hmean',hbound'⟩:=hn';let d:=fun x=>min (E x) (2*M)
   have hd (x):0<=d x:=le_min (hE x) (by positivity);refine⟨fun x=>maximal (σ n) k d x+D x,?_,?_,?_⟩
   ·exact fun x=>an (maN _ _ _ _) (hD x)
   ·rw[ED]
    linarith only[((maximal_L1 (σ n) k (M:=2*M) (by positivity) hd
     (fun _=>mH _ _) he).t
     (Aa LR (mulL ((EE (fun _ _=>mL _ _)).t hmean) (by positivity)))),hmean',ht']
   ·intro i hi hi' j hj hj' x
    apply(aL _ (Sh σ g j n x) _).t;apply Aa _ (hbound' j (le_trans (lX _ _) hj) hj' x);unfold Sh;rw[←sU];apply(Hb (σ n) j (fun y=>F i n y-g n y) x).t
    apply Ln _ (lx (σ n) hj' d x);refine shift_le (σ n) j (f:=fun y=>|F i n y-g n y|) (g:=d) ?_ x;intro y
    exact le_min (hbound i ((Lx _ _).t hi) hi' y) ((AS _ _).t
     ((Aa (hb i n y) (hg n y)).t (by linarith only)))
  refine ⟨?_,?_,?_⟩
  ·intro π f g M hp hf hg
   have hi:=invariant hp hf
   exact ⟨profile (F:=Sh π f) (g:=g) (control hp hf hg),pullback (F:=Sh (inv π) f) (π:=inv π) (g:=g) (profile (F:=Sh (inv π) f) (g:=g) (control (reverseProj hp hi) hf hg)) (back hi)⟩
  ·intro π σ f M hf
   let⟨h,hh,hp⟩:=boundedProjection hf π
   let⟨g,hg,hq⟩:=boundedProjection hh σ
   exact ⟨g,hf,hg,h,hh,hp,hq⟩
  intro π σ f g M hc H
  obtain ⟨hf,hg,h,hh,hp,hq⟩:=H
  have hi:=invariant hp hf
  have hj:=invariant hq hh
  refine ⟨invOther hq hi (fun n=>(hc n).symm),hj,square hp hq,?_,?_⟩
  ·intro ε hε
   filter_upwards[massBound hp (Hp hε),massBound hq (Hp hε)] with n hn hn'
   linarith only[hn,hn']
  intro u v
  have h1:PJ (orient π u) f h:=by cases u;exact reverseProj hp hi;exact hp
  have h2:PJ (orient σ v) h g:=by cases v;exact reverseProj hq hj;exact hq
  exact rect (σ:=orient σ v) (F:=Sh (orient π u) f) (g:=h) (h:=g) (control h1 hf hh) (averageBound hf (nonnegative hf) (orient π u)) hh (control h2 hh hg)
end Planar
end
section
open Finset Filter Topology
open scoped Classical
namespace Planar
/- The rank map of a transverse family of graphs is expansive,
separates its marked points, and has bounded variation on each graph. -/
set_option maxHeartbeats 1550000 in
lemma graphRanks {X:Type*} (L a:R) (labels sites:Finset X)
 (mark:Fin 4->X->X) (loc:X->R×R) (graph SP:X->R->R)
 (one_le:1<=L)(pos:0<a)(small:a<=1)
 (inj:Set.InjOn loc ↑sites)
 (Hz:∀z∈sites,|(loc z).1|<=1)
 (height_bound:∀i∈labels,∀x:R,|x|<=1->|graph i x|<=L)
 (sB:∀i∈labels,∀x:R,|x|<=1->|SP i x|<=L)
 (slope_lip:∀i∈labels,∀x y:R,|x|<=1->|y|<=1->|SP i y-SP i x|<=L*|y-x|)
 (taylor:∀i∈labels,∀x y:R,|x|<=1->|y|<=1->|graph i y-graph i x-SP i x*(y-x)|<=L*(y-x)^2)
 (tH:∀z∈sites,∀r,mark r z∈labels∧graph (mark r z) (loc z).1=(loc z).2)
 (Tv:∀z∈sites,∀w∈sites,∀r s,r≠s->a<=|SP (mark r z) (loc z).1-SP (mark s w) (loc w).1|)
 (pair:∀i∈labels,∀j∈labels,i≠j->∀T:Finset R,(∀x∈T,|x|<=1∧graph i x=graph j x)->#T<=2) :
  let step(x:R):R:=if x<0 then 0 else if x=0 then 1/2 else 1
  let cH(u v p q:R×R):R:=(v.1-u.1)*(q.1-p.1)+(v.2-u.2)*(q.2-p.2)
  let Ga(p q:R×R):R:=|q.1-p.1|+|q.2-p.2|
  let DF(L:R):R:=5*(L+1)^2
  let sep(L a:R):R:=a/(4*(L+2))
  let n:R:=#labels
  let residual(i:X)(p:R×R):=p.2-graph i p.1
  let alpha(i:X)(p:R×R):=step (residual i p)
  let rank(p:R×R):R×R:=(DF L*n*p.1-∑i∈labels,alpha i p*SP i p.1,n*p.2+∑i∈labels,alpha i p)
  let vi(i:X)(p:R×R):R:=(rank p).1+SP i p.1*(rank p).2
  let site(i:X)(x:R):R×R:=(x,graph i x)
  let tc(i:X)(x:R):=rank (site i x)
  ((((∀(p q:R×R)(_:|p.1|<=1)(_:|q.1|<=1),n*((q.1-p.1)^2+(q.2-p.2)^2)<=cH (rank p) (rank q) p q) ∧
  (∀(p q:R×R)(_:|p.1|<=1)(_:|q.1|<=1),n*Ga p q<=2*Ga (rank p) (rank q))) ∧
  ((∀{z:X}(_:z∈sites)(q:R×R)(_:|q.1|<=1),sep L a*Ga (loc z) q+(DF L-3*L)*n*(q.1-(loc z).1)^2<=cH (rank (loc z)) (rank q) (loc z) q) ∧
  (∀{z w}(_:z∈sites)(_:w∈sites)(_:z≠w),sep L a<=Ga (rank (loc z)) (rank (loc w))))) ∧
  (((∀{p}(_:|p.2|<=L),|(rank p).2|<=(L+1)*n) ∧
  (∀{p}(_:|p.1|<=1),|(rank p).1|<=(DF L+L)*n)) ∧
  ((∀(i:X)(_:i∈labels){z w}(_:z∈sites)(_:w∈sites)(_:graph i (loc z).1=(loc z).2)(_:graph i (loc w).1=(loc w).2)(_:(loc z).1<(loc w).1),sep L a<=vi i (loc w)-vi i (loc z)) ∧
  ((∀(i:X)(_:i∈labels)(p q)(_:|p.1|<=1)(_:|q.1|<=1)(_:|q.2|<=L),|vi i q-vi i p|<=(L+2*L*(L+1))*Ga (rank p) (rank q)) ∧
  ((∃bg:X->R->R,(∀{i}(_:i∈labels){x y}(_:|x|<=1)(_:|y|<=1)(_:x<=y),Ga (tc i x) (tc i y)<=bg i y-bg i x) ∧
   (∀(i)(x)(_:|x|<=1),|bg i x|<=(DF L+8*L+4)*n))))))) := by
  intro step cH Ga DF sep n residual alpha rank vi site tc
  have step_zero:step 0=1/2:=by simp[step]
  have te(x):0<=step x∧step x<=1:=by unfold step;split_ifs<;>norm_num
  have EN:Monotone step:=by
   intro x y h;rcases lt_trichotomy x 0 with hx|hx|hx
   ·unfold step;rw[ip hx]
    exact(te y).1
   ·subst x
    rcases h.eq_or_lt with he|hy
    ·rw[he]
    ·rw[step_zero];unfold step;rw[iG hy.not_gt,iG hy.ne']
     norm_num
   ·have hy:=hx.te h
    unfold step;rw[iG hx.not_gt,iG hx.ne',iG hy.not_gt,iG hy.ne']
  have sAZ(y):(step y-step 0)*(y-0)=|y|/2:=by
   rcases lt_trichotomy y 0 with h|h|h
   ·rw[abs_of_neg h,step_zero];unfold step;rw[ip h]
    ring
   ·subst y
    simp
   ·rw[ao h,step_zero];unfold step;rw[iG h.not_gt,iG h.ne']
    ring
  have gN(p q):0<=Ga p q:=by unfold Ga;positivity
  have gpP{p q}(h:p≠q):0<Ga p q:=by unfold Ga;grind
  have cLG(u v p q):cH u v p q<=Ga u v*Ga p q:=by
   unfold cH Ga;have one:=LA ((v.1-u.1)*(q.1-p.1))
   have two:=LA ((v.2-u.2)*(q.2-p.2));rw[Am] at one two
   linarith only[one,two,mN (An (v.1-u.1)) (An (q.2-p.2)),mN (An (v.2-u.2)) (An (q.1-p.1))]
  have sC{a b}(h:step a≠step b):(a<=0∧0<=b)∨(b<=0∧0<=a):=by
   rcases lt_trichotomy a 0 with ha|ha|ha
   ·rcases le_or_gt 0 b with hb|hb
    ·grind
    ·exact(h (by unfold step;rw[ip ha,ip hb])).elim
   ·grind
   ·rcases le_or_gt b 0 with hb|hb
    ·grind
    ·exact(h (by unfold step;rw[iG ha.not_gt,iG ha.ne',iG hb.not_gt,iG hb.ne'])).elim
  have NN:0<=n:=CN _
  have LP:0<L:=lO zo one_le
  have pP:0<sep L a:=by have:=pos;have:=LP;unfold sep;positivity
  let gI(i:X)(p q:R×R):R:=(alpha i q-alpha i p)*(residual i q-residual i p)
  let term(i:X)(p q:R×R):R:=(alpha i q-alpha i p)*(q.2-p.2)-(alpha i q*SP i q.1-alpha i p*SP i p.1)*(q.1-p.1)
  have gnN(i)(p q):0<=gI i p q:=by
   rcases la (residual i p) (residual i q) with h|h
   ·exact mN (sub_nonneg.2 (EN h)) (sub_nonneg.2 h)
   ·exact mul_nonneg_of_nonpos_of_nonpos (sub_nonpos.2 (EN h)) (sub_nonpos.2 h)
  have gH{i}{p}(hp:graph i p.1=p.2)(q):gI i p q=|residual i q|/2:=by
   have he:residual i p=0:=sub_eq_zero.2 hp.s;unfold gI alpha;rw[he,sAZ]
  have chR(p q):cH (rank p) (rank q) p q=DF L*n*(q.1-p.1)^2+n*(q.2-p.2)^2+∑i∈labels,term i p q:=by
   simp[cH,rank,term,Sd,←SM];ring
  have chL(p q:R×R)(hp:|p.1|<=1)(hq:|q.1|<=1):(DF L-2*L)*n*(q.1-p.1)^2+n*(q.2-p.2)^2+∑i∈labels,gI i p q<=cH (rank p) (rank q) p q:=by
   rw[chR]
   have hs:=su (s:=labels) (fun i hi=>(show gI i p q-2*L*(q.1-p.1)^2<=term i p q from by
    have ha:|alpha i q-alpha i p|<=1:=by
     unfold alpha;let⟨hb,hc⟩:=te (residual i q)
     let⟨hd,he⟩:=te (residual i p);exact abs_le.2 (by constructor<;>linarith only[hb,hc,hd,he])
    have hb:|alpha i q|<=1:=by unfold alpha;rcases te (residual i q) with⟨hb,hc⟩;rwa[Ao hb]
    have h1:|(alpha i q-alpha i p)*(graph i q.1-graph i p.1-SP i p.1*(q.1-p.1))|<=L*(q.1-p.1)^2:=by
     rw[Am];exact(mO (An _) ha).t (taylor i hi _ _ hp hq)
    have h2:|alpha i q*((SP i q.1-SP i p.1)*(q.1-p.1))|<=L*(q.1-p.1)^2:=by
     rw[Am];apply(mO (An _) hb).t
     rw[Am,←sa (q.1-p.1),sq,←mA];exact mulR (slope_lip i hi _ _ hp hq) (An _)
    unfold term gI residual;linarith only[(abs_le.mp h1).1,(abs_le.mp h1).2,(abs_le.mp h2).1,(abs_le.mp h2).2]))
   rw[Sd,sK,nE] at hs;unfold n;linarith only[hs]
  have Tg(p q:R×R)(hp:|p.1|<=1)(hq:|q.1|<=1):n*((q.1-p.1)^2+(q.2-p.2)^2)<=cH (rank p) (rank q) p q:=by
   apply Ln _ (chL p q hp hq)
   have hl:=one_le;have h:0<=DF L-2*L-1:=by unfold DF;nlinarith only[one_le,sN L]
   have hg:=sum_nonneg (s:=labels) fun i _=>gnN i p q;linarith only[mN (mN h NN) (sN (q.1-p.1)),hg]
  have inL(p q:R×R)(hp:|p.1|<=1)(hq:|q.1|<=1):n*Ga p q<=2*Ga (rank p) (rank q):=by
   by_cases he:p=q
   ·subst q
    simp[Ga]
   apply lr _ (gpP he)
   have hd:Ga p q*Ga p q<=2*((q.1-p.1)^2+(q.2-p.2)^2):=by
    unfold Ga
    nlinarith only[sa (q.1-p.1),sa (q.2-p.2),sN (|q.1-p.1|-|q.2-p.2|)]
   linarith only[((Tg p q hp hq).t (cLG ..)),mulL hd NN]
  have NO{z}(hz:z∈sites):1<=n:=by
   unfold n
   exact_mod_cast(card_pos.2 (show labels.Nonempty from⟨_,(tH z hz 0).1⟩))
  have aCS(i)(hi:i∈labels)(p q)(hp:|p.1|<=1)(hq:|q.1|<=1)(h:graph i p.1=p.2):|q.2-p.2-SP i p.1*(q.1-p.1)|<=2*gI i p q+L*(q.1-p.1)^2:=by
   rw[gH h,dc _ (by norm_num:(2:R)≠0)]
   have he:q.2-p.2-SP i p.1*(q.1-p.1)=residual i q+(graph i q.1-graph i p.1-SP i p.1*(q.1-p.1)):=by
    unfold residual;rw[h];ring
   rw[he];exact(aA _ _).t (add_le_add_right (taylor i hi _ _ hp hq) _)
  have gnP{z}(hz:z∈sites)(r)(q)(hq:|q.1|<=1):|q.2-(loc z).2-SP (mark r z) (loc z).1*(q.1-(loc z).1)|<=2*(∑i∈labels,gI i (loc z) q)+L*(q.1-(loc z).1)^2:=by
   let⟨hi,h⟩:=tH z hz r;apply(aCS _ hi _ _ (Hz z hz) hq h).t;gcongr
   exact oS (f:=fun i=>gI i (loc z) q)
    (fun i _=>gnN i _ _) hi
  have ss{s t x y b}(hst:a<=|s-t|)(hs:|s|<=L)(hb:|y-s*x|<=b)(hc:|y-t*x|<=b):sep L a*(|x|+|y|)<=b/2:=by
   have hl:=LP;have ha:=pos
   have hd:a*|x|<=2*b:=by
    calc
     _<=|s-t| *|x|:=mulR hst (An _)
     _=|(y-t*x)-(y-s*x)|:=by rw[←Am];congr 1;ring
     _<=|y-t*x|+|y-s*x|:=AS _ _
     _<=_:=by linarith only[hb,hc]
   have hy:|y|<=b+L*|x|:=by
    calc
     _=|(y-s*x)+s*x|:=by rw[ub]
     _<=|y-s*x|+|s*x|:=aA _ _
     _<=_:=by rw[Am];exact Aa hb (mulR hs (An _))
   have hby:=mulL hy ha.le;have hdx:=mulL hd hl.le;have hba:=mO ((An _).t hb) small;unfold sep
   rw[dm,Di (by positivity)];linarith only[hby,hdx,hba,hd,(An _).t hb]
  have kS{z:X}(hz:z∈sites)(q:R×R)(hq:|q.1|<=1):sep L a*Ga (loc z) q+(DF L-3*L)*n*(q.1-(loc z).1)^2<=cH (rank (loc z)) (rank q) (loc z) q:=by
   apply Ln _ (chL (loc z) q (Hz z hz) hq)
   linarith only[(show sep L a*Ga (loc z) q<=(∑i∈labels,gI i (loc z) q)+L*(q.1-(loc z).1)^2 from by
    have hl:=LP
    have hs:=ss
     (Tv z hz z hz 0 1 (by decide))
     (sB _ (tH z hz 0).1 _ (Hz z hz))
     (gnP hz 0 q hq) (gnP hz 1 q hq)
    unfold Ga
    linarith only[hs,mN hl.le (sN (q.1-(loc z).1))]),mN (mN LP.le (sub_nonneg.2 (NO hz)))
     (sN (q.1-(loc z).1)),mN NN (sN (q.2-(loc z).2))]
  have separated{z w}(hz:z∈sites)(hw:w∈sites)(hne:z≠w):sep L a<=Ga (rank (loc z)) (rank (loc w)):=by
   have h:0<=DF L-3*L:=by unfold DF;nlinarith only[one_le,sN L]
   apply lr _ (gpP (show loc z≠loc w from fun he=>hne (inj hz hw he)))
   exact(AR
    (mN (mN h NN) (by positivity))).t
     ((kS hz _ (Hz w hw)).t (cLG ..))
  have alp(i)(p):|alpha i p|<=1:=by let⟨h,h'⟩:=te (residual i p);unfold alpha;rwa[Ao h]
  have Ry{p}(hp:|p.2|<=L):|(rank p).2|<=(L+1)*n:=by
   change|n*p.2+∑i∈labels,alpha i p|<=_
   calc
    _<=|n*p.2|+|∑i∈labels,alpha i p|:=aA _ _
    _<=n*L+∑ _i∈labels,(1:R):=by
     rw[Am,Ao NN]
     exact Aa (mulL hp NN)
      ((AB _ _).t (su fun i _=>alp i p))
    _=_:=by simp[n,sK,nE];ring
  have rXB{p}(hp:|p.1|<=1):|(rank p).1|<=(DF L+L)*n:=by
   have hd:0<=DF L:=by unfold DF;positivity
   change|DF L*n*p.1-∑i∈labels,alpha i p*SP i p.1|<=_
   calc
    _<=|DF L*n*p.1|+|∑i∈labels,alpha i p*SP i p.1|:=AS _ _
    _<=DF L*n+∑ _i∈labels,L:=by
     rw[Am,Ao (mN hd NN)]
     refine Aa (Mo (mN hd NN) hp)
      ((AB _ _).t (su ?_))
     intro i hi;rw[Am]
     exact(mO (An _) (alp i p)).t
      (sB i hi _ hp)
    _=_:=by simp[n,sK,nE];ring
  have vrr(i:X)(hi:i∈labels)(p q)(hp:|p.1|<=1)(hq:|q.1|<=1)(h:graph i p.1=p.2)(h':graph i q.1=q.2):
    |cH (rank p) (rank q) p q-(vi i q-vi i p)*(q.1-p.1)|<=
     3*L*(L+1)*n*(q.1-p.1)^2:=by
   have hl:=LP;have ht:=taylor i hi _ _ hp hq;rw[h,h'] at ht
   have h2:=Ry (p:=q) (h' ▸ height_bound i hi _ hq)
   have h3:|(rank q).2-(rank p).2|<=2*((L+1)*n):=
    (AS _ _).t (by linarith only[(Ry (p:=p) (h ▸ height_bound i hi _ hp)),h2])
   have he:cH (rank p) (rank q) p q-
     (vi i q-vi i p)*(q.1-p.1)=
     ((rank q).2-(rank p).2)*(q.2-p.2-SP i p.1*(q.1-p.1))-
     (rank q).2*((SP i q.1-SP i p.1)*(q.1-p.1)):=by
    unfold cH vi;ring
   have he':|(SP i q.1-SP i p.1)*(q.1-p.1)|<=L*(q.1-p.1)^2:=by
    rw[Am,←sa (q.1-p.1),sq,←mA]
    exact mulR (slope_lip i hi _ _ hp hq) (An _)
   rw[he];apply(AS _ _).t;rw[Am,Am (rank q).2]
   apply(Aa (MM h3 ht (An _) ((An _).t h3))
     (MM h2 he' (An _) ((An _).t h2))).t
   exact le_of_eq (by ring)
  have vSt(i:X)(hi:i∈labels){z w}(hz:z∈sites)(hw:w∈sites)(h:graph i (loc z).1=(loc z).2)(h':graph i (loc w).1=(loc w).2)(hx:(loc z).1<(loc w).1):sep L a<=vi i (loc w)-vi i (loc z):=by
   have hd:0<=DF L-3*L-3*L*(L+1):=by unfold DF;nlinarith only[one_le,sN L]
   have hgap:(loc w).1-(loc z).1<=Ga (loc z) (loc w):=(LA _).t (AR (An _));apply lr _ (sub_pos.2 hx)
   linarith only[kS hz _ (Hz w hw),(abs_le.1 (vrr i hi _ _ (Hz z hz) (Hz w hw) h h')).2,mulL hgap pP.le,mN (mN hd NN) (sN ((loc w).1-(loc z).1))]
  have vLp(i:X)(hi:i∈labels)(p q)(hp:|p.1|<=1)(hq:|q.1|<=1)(hy:|q.2|<=L):|vi i q-vi i p|<=(L+2*L*(L+1))*Ga (rank p) (rank q):=by
   have hl:=LP;have hn:=NN
   have he:vi i q-vi i p=((rank q).1-(rank p).1+SP i p.1*((rank q).2-(rank p).2))+(SP i q.1-SP i p.1)*(rank q).2:=by
    unfold vi;ring
   have hi0:=(mulL (AR (An (q.2-p.2))) hn).t
     (inL p q hp hq)
   rw[he];apply(aA _ _).t;apply(add_le_add_left (aA _ _) _).t;rw[Am,Am]
   have h1:=mulR (sB i hi _ hp)
    (An ((rank q).2-(rank p).2))
   have h2:=MM (slope_lip i hi _ _ hp hq) (Ry hy)
    (An _) (by positivity)
   have h3:=mulL hi0 (show 0<=L*(L+1) by positivity);have h4:=mulR one_le (An ((rank q).1-(rank p).1))
   unfold Ga at h3⊢;linarith only[h1,h2,h3,h4]
  have grL(i)(hi:i∈labels){x y}(hx:|x|<=1)(hy:|y|<=1):|graph i y-graph i x|<=3*L*|y-x|:=by
   have he:(y-x)^2<=2*|y-x|:=by rw[←sa,sq];exact mulR ((AS _ _).t (by linarith only[hx,hy])) (An _)
   have hs:|SP i x*(y-x)|<=L*|y-x|:=by rw[Am];exact mulR (sB i hi x hx) (An _)
   have hh:=aL (graph i y-graph i x) (SP i x*(y-x)) 0;rw[bZ,bZ] at hh
   linarith only[(taylor i hi _ _ hx hy),hh,hs,mulL he LP.le]
  have grC(i)(hi:i∈labels):ContinuousOn (graph i) (Set.Icc (-1) 1):=by
   have hl:=LP
   suffices LipschitzOnWith ⟨3*L,by positivity⟩ (graph i) (Set.Icc (-1) 1) from
    this.continuousOn
   apply LipschitzOnWith.of_dist_le_mul;intro x hx y hy;rw[Dq,Dq];exact grL i hi (abs_le.2 hy) (abs_le.2 hx)
  let Og(i j:X):Set R:={x:R| |x|<=1∧graph i x=graph j x}
  have Cf{i j}(hi:i∈labels)(hj:j∈labels)(hne:i≠j):(Og i j).Finite:=by
   by_contra hf;let⟨T,ht,he⟩:=(Set.not_finite.1 hf).exists_subset_card_eq 3
   have hb:=pair i hi j hj hne T (fun _ hx=>ht hx);omega
  let ro(i j:X):Finset R:=if h:i∈labels∧j∈labels∧i≠j then
    (Cf h.1 h.2.1 h.2.2).toFinset else ∅
  let tL(i j:X)(x:R):R:=∑r∈ro i j,2*step (x-r)
  let rg(i:X)(x:R):R:=∑j∈labels,tL i j x
  let bg(i:X)(x:R):R:=(DF L+4*L)*n*x+(L+1)*rg i x
  have tll(i j)(x):0<=tL i j x∧tL i j x<=4:=by
   constructor
   ·exact sum_nonneg fun r _=>mN (by norm_num) (te _).1
   ·calc
     _<=∑ _r∈ro i j,(2:R):=su fun r _=>Mo (by norm_num) (te _).2
     _=(#(ro i j):R)*2:=by simp
     _<=_:=by
      have h:(#(ro i j):R)<=2:=by exact_mod_cast(by
       unfold ro;split
       next h=>
        apply pair i h.1 j h.2.1 h.2.2;intro x hx;rw[Set.Finite.mem_toFinset] at hx;exact hx
       next=>simp)
      linarith only[h]
  have AV{i j:X}(hi:i∈labels)(hj:j∈labels){x y:R}(hx:|x|<=1)(hy:|y|<=1)(hxy:x<=y):|alpha j (site i y)-alpha j (site i x)|<=tL i j y-tL i j x:=by
   have hstep (r:R):0<=2*step (y-r)-2*step (x-r):=by have:=EN (show x-r<=y-r by linarith only[hxy]);linarith only[this]
   unfold tL;rw[←Sd];by_cases he:alpha j (site i x)=alpha j (site i y)
   ·rw[he,bf,aZ]
    exact sum_nonneg (fun r _=>hstep r)
   obtain⟨r,hr,h1,h2⟩:∃r∈ro i j,x<=r∧r<=y:=by
    have hne:i≠j:=by rintro rfl;simp[alpha,residual,site] at he
    have hs:=Set.Icc_subset_Icc (abs_le.1 hx).1 (abs_le.1 hy).2
    have ht:=((grC i hi).sub (grC j hj)).mono hs
    have h0:0∈(graph i-graph j) '' Set.Icc x y:=by
     rcases sC he with h|h
     ·exact intermediate_value_Icc hxy ht h
     ·exact intermediate_value_Icc' hxy ht h
    obtain⟨r,hr,h1⟩:=h0;refine⟨r,?_,hr⟩;unfold ro;rw[Dp ⟨hi,hj,hne⟩,Set.Finite.mem_toFinset]
    exact⟨abs_le.2 (hs hr),sub_eq_zero.1 h1⟩
   apply Ln _ (oS (f:=fun t=>2*step (y-t)-2*step (x-t))
    (fun t _=>hstep t) hr)
   have hlt:x<y:=lt_of_le_of_ne hxy (fun e=>he (by rw[e]))
   have h:1<=2*(step (y-r)-step (x-r)):=by
    rcases h1.eq_or_lt with he|h
    ·subst r
     rw[bf,step_zero];unfold step;rw[iG (sub_pos.2 hlt).not_gt,iG (sub_pos.2 hlt).ne'];norm_num
    ·have hb:=EN (sub_nonneg.2 h2)
     rw[step_zero] at hb;rw[show step (x-r)=0 by unfold step;rw[ip (sub_neg.2 h)]];linarith only[hb]
   rw[Ml] at h;apply Ln _ h;unfold alpha;obtain⟨h3,h4⟩:=te (residual j (site i x))
   obtain⟨h5,h6⟩:=te (residual j (site i y));exact abs_le.2 (by constructor<;>linarith only[h3,h4,h5,h6])
  have aSV{i j:X}(hi:i∈labels)(hj:j∈labels){x y:R}(hx:|x|<=1)(hy:|y|<=1)(hxy:x<=y):|alpha j (site i y)*SP j y-alpha j (site i x)*SP j x|<=L*(tL i j y-tL i j x)+L*(y-x):=by
   have he:alpha j (site i y)*SP j y-alpha j (site i x)*SP j x=SP j y*(alpha j (site i y)-alpha j (site i x))+alpha j (site i x)*(SP j y-SP j x):=by ring
   rw[he];apply(aA _ _).t;rw[Am,Am];apply Aa
   ·exact MM (sB _ hj _ hy) (AV hi hj hx hy hxy)
     (An _) LP.le
   ·have hs:=slope_lip j hj _ _ hx hy
    rw[Ao (sub_nonneg.2 hxy)] at hs;exact(mO (An _) (alp _ _)).t hs
  have cha(i)(x):0<=rg i x∧rg i x<=4*n:=by
   refine⟨sum_nonneg (fun j _=>(tll i j x).1),?_⟩
   apply(su (s:=labels) (fun j _=>(tll i j x).2)).t;simp[n,Mc]
  have aK{i}(hi:i∈labels){x y}(hx:|x|<=1)(hy:|y|<=1)(hxy:x<=y):Ga (tc i x) (tc i y)<=bg i y-bg i x:=by
   unfold Ga bg
   linarith only[(show|(tc i y).1-(tc i x).1|<=DF L*n*(y-x)+(L*(rg i y-rg i x)+n*(L*(y-x))) from by
    have hd:0<=DF L:=by unfold DF;positivity
    change|(DF L*n*y-∑j∈labels,alpha j (site i y)*SP j y)-(DF L*n*x-∑j∈labels,alpha j (site i x)*SP j x)|<=_
    rw[sub_sub_sub_comm,←Ml,←Sd];apply(AS _ _).t;rw[Ao (mN (mN hd NN) (sub_nonneg.2 hxy))];apply add_le_add_right
    apply(AB _ _).t;apply(su (s:=labels) (fun _ hj=>aSV hi hj hx hy hxy)).t;rw[Sa,←Mu,Sd,sK,nE]),(show |(tc i y).2-(tc i x).2|<=n*(3*L*(y-x))+(rg i y-rg i x) from by
     have hg:=grL i hi hx hy;rw[Ao (sub_nonneg.2 hxy)] at hg
     change|(n*graph i y+∑j∈labels,alpha j (site i y))-(n*graph i x+∑j∈labels,alpha j (site i x))|<=_
     rw[add_sub_add_comm,←Ml,←Sd];unfold rg;rw[←Sd];apply(aA _ _).t;rw[Am,Ao NN]
     exact Aa (mulL hg NN)
      ((AB _ _).t (su fun _ hj=>AV hi hj hx hy hxy)))]
  have bud(i)(x)(hx:|x|<=1):|bg i x|<=(DF L+8*L+4)*n:=by
   have hl:=LP
   have h0:0<=DF L:=by unfold DF;positivity
   have hn:=NN;unfold bg;apply(aA _ _).t
   have h4:=mN (an h0 (mN (by norm_num:0<=(4:R)) hl.le)) hn
   rw[Am,Ao h4,Ao (mN (an hl.le (by norm_num)) (cha i x).1)];have he:=Mo h4 hx
   linarith only[he,mulL (cha i x).2
    (show 0<=L+1 by positivity)]
  exact ⟨⟨⟨@Tg,@inL⟩,⟨@kS,@separated⟩⟩,⟨⟨@Ry,@rXB⟩,⟨@vSt,⟨@vLp,⟨bg,@aK,bud⟩⟩⟩⟩⟩
end Planar
end
section
open Finset Filter EuclideanGeometry FL.Hm
open scoped Classical Pointwise
namespace Planar
universe u
/- Bound marked triples of homogeneous representatives from a
fixed list of coefficients, or from the four-cycle condition. -/
set_option maxHeartbeats 1500000 in
lemma coefficientLists :
  let pt(x:(R×ℝ²)):ℝ²:=x.1⁻¹•x.2
  let Represents(P:Finset ℝ²)(X:Finset (R×ℝ²)):Prop:=(∀x∈X,x.1≠0)∧(∀x∈X,pt x∈P)∧Set.InjOn pt ↑X
  let cap(P:Finset ℝ²)(k:N):Prop:=∀L:AffineSubspace R ℝ²,IsLine L->#(P.filter (·∈L))<=k
  let compatible{ι:Type u}(x y z:ι->(R×ℝ²))(e:ι)(q:R×R):=q.1≠0∧x e+q.1•y e=q.2•z e
  let SC{ι:Type u}(E:Finset ι)(a b c:ι->(R×ℝ²))(p q:ι->R)
    (F:Finset R):Prop:=∀e∈E,∀h∈E,∀f∈E,∀g∈E,a f=a g->b f=b e->b g=b h->
    (a e=a h->(p f/p e)/(p g/p h)∈F)∧(c e=c h->(p f/p e*q e)/(p g/p h*q h)∈F)
  (∀(k:N){δ:R},0<δ->∀F:Finset (R×R), ∀ᶠ n:N in aT,∀{ι:Type u}(E:Finset ι)(P:Finset ℝ²)
     (x y z:ι->(R×ℝ²)),#(E.image x)<=n->#(E.image y)<=n->#(E.image z)<=n->Represents P (E.image x)->cap P k->Set.InjOn (fun e=>(x e,y e)) ↑E->(∀e∈E,∃q∈F,compatible x y z e q)->(#E:R)<δ*(n:R)^2) ∧
  (∀(k:N){δ:R},0<δ->∀F:Finset R, ∀ᶠ n:N in aT,∀{ι:Type u}(E:Finset ι)(P:Finset ℝ²)
     (a b c:ι->(R×ℝ²))(p q:ι->R),#(E.image a)<=n->#(E.image b)<=n->
     #(E.image c)<=n->Represents P (E.image a)->Represents P (E.image b)->
     cap P k->Set.InjOn (fun e=>(a e,b e)) ↑E->
     (∀e∈E,p e≠0)->(∀e∈E,q e≠0)->
     (∀e∈E,a e+p e•b e=q e•c e)->SC E a b c p q F->
     (#E:R)<δ*(n:R)^2) := by
  intro pt Represents cap compatible SC
  let TH(A:Finset (R×ℝ²))(k:N):=∀x d:(R×ℝ²),d≠0->∀S:Finset N,(∀j∈S,x-j•d∈A)->#S<=k
  let ik(X Y Z:Finset (R×ℝ²)):=(X×ˢ Y).filter fun z=>z.1+z.2∈Z
  let pointsOn (P:Finset ℝ²)(L:AffineSubspace R ℝ²):N:=#(P.filter (·∈L))
  have ptM{a b c:(R×ℝ²)}{s t:R}(ha:a.1≠0)(hb:b.1≠0)(hc:c.1≠0)(he:c=s•a+t•b):pt c∈line[R,pt a,pt b]:=by
   have he1:c.1=s*a.1+t*b.1:=by rw[he];rfl
   have he2:c.2=s•a.2+t•b.2:=by rw[he];rfl
   refine mem_affineSpan_pair_iff_exists_lineMap_eq.2 ⟨t*b.1/c.1,?_⟩
   have h1:(1-t*b.1/c.1)*a.1⁻¹=c.1⁻¹*s:=by field_simp;linarith only[he1]
   have h2:(t*b.1/c.1)*b.1⁻¹=c.1⁻¹*t:=by field_simp
   rw[AffineMap.lineMap_apply_module];unfold pt;rw[he2,smul_add];simp[sS,h1,h2]
  have thin{P:Finset ℝ²}{X:Finset (R×ℝ²)}{k:N}(h:Represents P X)(hk:cap P k):TH X (k+1):=by
   intro x d hd S hs
   rcases le_or_gt #S 1 with hm|hm
   ·omega
   let⟨i,hi,j,hj,hij⟩:=one_lt_card.1 hm;let f (l:N):(R×ℝ²):=x-l•d;let g (l:N):=pt (f l)
   have hinj:Set.InjOn g ↑S:=by
    intro i hi j hj he;have hu:=sub_right_inj.1 (h.2.2 (hs i hi) (hs j hj) he)
    simp[←Nat.cast_smul_eq_nsmul R,smul_left_inj hd] at hu;exact_mod_cast hu
   let L:=line[R,g i,g j]
   have hl:IsLine L:=by
    rw[IsLine,direction_affineSpan,vectorSpan_pair]
    exact finrank_span_singleton (vsub_ne_zero.2 (fun he => hij (hinj hi hj he)))
   have hm:#S<=pointsOn P L:=by
    unfold pointsOn;refine cI g ?_ hinj;intro l hl
    obtain⟨s,t,he⟩:∃s t:R,x-l•d=s•(x-i•d)+t•(x-j•d):=by
     let t:=((l:R)-i)/((j:R)-i)
     have he:t*((j:R)-i)=(l:R)-i:=divC _ (SZ.2 (by exact_mod_cast hij.symm));refine⟨1-t,t,?_⟩
     have ht:(l:R)=(1-t)*i+t*j:=by linarith
     simp[←Nat.cast_smul_eq_nsmul R];rw[ht];module
    exact mf.2 ⟨h.2.1 _ (hs _ hl),ptM (h.1 _ (hs _ hi))
     (h.1 _ (hs _ hj)) (h.1 _ (hs _ hl)) he⟩
   exact hm.t ((hk L hl).t (Nat.le_succ k))
  have cnS{ι:Type u}{x y z:ι->(R×ℝ²)}{E:Finset ι}{D}{q}(hd:D⊆E)(hi:Set.InjOn (fun e=>(x e,y e)) ↑E)(he:∀e∈D,compatible x y z e q):#D<=(ik (E.image x) ((E.image y).image (q.1•·))
     ((E.image z).image (q.2•·))).card:=by
   refine cI (fun e=>(x e,q.1•y e)) ?_ ?_
   ·intro e hu
    have hh:=hd hu;exact mf.2 ⟨mem_product.2 ⟨mi x hh,mi _ (mi y hh)⟩,(he e hu).2.s ▸ mi _ (mi z hh)⟩
   ·intro e hu e' hu' heq
    have hh:=cA Prod.snd heq;have hx:=cA Prod.fst heq
    exact hi (hd hu) (hd hu') (Prod.ext hx
     (smul_right_injective (R×ℝ²) (he _ hu).1 hh))
  have fnC{δ:R}(k)(hδ:0<δ)(F:Finset (R×R)):∀ᶠ n:N in aT,∀{ι:Type u}(E:Finset ι)(P:Finset ℝ²)
     (x y z:ι->(R×ℝ²)),#(E.image x)<=n->#(E.image y)<=n->#(E.image z)<=n->Represents P (E.image x)->cap P k->Set.InjOn (fun e=>(x e,y e)) ↑E->(∀e∈E,∃q∈F,compatible x y z e q)->(#E:R)<δ*(n:R)^2:=by
   let η:=δ/(#F+1:R);have hη:0<η:=by unfold η;positivity
   filter_upwards[restrictedSums (k+1) hη,eg 0] with n hn hn';intro ι E P x y z hx hy hz hp hk hi hh
   let D (q:R×R):=E.filter (fun e=>compatible x y z e q)
   have hD (q:R×R)(_:q∈F):(#(D q):R)<=η*(n:R)^2:=by
    have h':=cnS (D:=D q) (q:=q) (z:=z) (fb _ _) hi
     (fun e he=>(mf.1 he).2)
    exact(Cl.2 h').t ((hn (E.image x) _ _ hx
     (card_image_le.trans hy) (card_image_le.trans hz) (thin hp hk)).le)
   have he:E⊆F.biUnion D:=by intro e he;obtain⟨q,hq,hu⟩:=hh _ he;exact mem_biUnion.2 ⟨q,hq,mf.2 ⟨he,hu⟩⟩
   have hc:(#E:R)<=∑q∈F,(#(D q):R):=by rw[←Nat.cast_sum];exact Cl.2 ((CL he).t card_biUnion_le)
   have hb:=hc.t (su hD);rw[sK,nE] at hb;have hh':η*(#F+1:R)=δ:=divC _ (by positivity)
   have hl:=cA (fun r:R=>r*(n:R)^2) hh';have hn0:0<(n:R):=by exact_mod_cast hn'
   linarith only[hb,hl,show 0<η*(n:R)^2 by positivity]
  let deg{ι:Type u}(E:Finset ι)(a:ι->(R×ℝ²))(i:(R×ℝ²)):=#(E.filter fun e=>a e=i)
  have dU{ι:Type u}(E)(a:ι->(R×ℝ²)):∑i∈E.image a,(deg E a i:R)=#E:=by
   rw[←Nat.cast_sum]
   exact cA Nat.cast (cq
    (f:=a) (s:=E) (t:=E.image a) (fun _ h=>mi _ h)).s
  have hig{ι:Type u}{E:Finset ι}{a:ι->(R×ℝ²)}{n:N}{δ:R}(hδ:0<δ)(hn:0<n)(ha:#(E.image a)<=n)(he:δ*(n:R)^2<=#E):∃i∈E.image a,δ*n<=(deg E a i:R):=by
   have hn':0<(n:R):=by exact_mod_cast hn
   have h:=card_pos.1
    (Nat.cast_pos.1 ((show 0<δ*(n:R)^2 by positivity).te he))
   refine exists_le_of_sum_le (h.image a) ?_;rw[dU,sK,nE];have hb:(#(E.image a):R)<=n:=by exact_mod_cast ha
   nlinarith
  have lwD{ι:Type u}{E:Finset ι}{b:ι->(R×ℝ²)}{n:N}{δ:R}(hδ:0<δ)(hb:#(E.image b)<=n):(#(E.filter fun e=>(deg E b (b e):R)<δ*n):R)<=δ*(n:R)^2:=by
   let D:=E.filter fun e=>(deg E b (b e):R)<δ*n
   have h (i)(hi:i∈D.image b):(deg D b i:R)<=δ*n:=by
    obtain⟨e,he,rfl⟩:=mG.1 hi
    exact(Cl.2 (CL (by grind))).t (mf.1 he).2.le
   change(#D:R)<=_;rw[←dU D b];have hh:=sum_le_card_nsmul _ _ _ h;rw[nE] at hh
   exact hh.t ((mulR (Cl.2 ((CL (by grind)).t hb)) (by positivity)).t (by linarith))
  have cmS{ι:Type u}{E:Finset ι}{a b:ι->(R×ℝ²)}{n:N}{δ:R}(hδ:0<δ)(hn:0<n)(ha:#(E.image a)<=n)(hb:#(E.image b)<=n)(hi:Set.InjOn (fun e=>(a e,b e)) ↑E)(he:δ*(n:R)^2<=#E):∃i:(R×ℝ²),∃D⊆E,(δ/2)^2*(n:R)^2<=#D∧∀e∈D,∃f∈E,a f=i∧b f=b e:=by
    let T:=E.filter fun e=>¬(deg E b (b e):R)<δ/2*n;have ht:T⊆E:=fb _ _
    have hs:δ/2*(n:R)^2<=#T:=by
      have h:=lwD (show 0<δ/2 by positivity) hb
      have heq:(#(E.filter fun e=>(deg E b (b e):R)<δ/2*n):R)+#T=#E:=
        by exact_mod_cast card_filter_add_card_filter_not (s:=E)
            (fun e=>(deg E b (b e):R)<δ/2*n)
      linarith
    obtain⟨i,_,hu⟩:=hig (by positivity) hn
      ((CL (image_subset_image ht)).t ha) hs
    let U:=T.filter fun e=>a e=i
    have hh:Set.InjOn b ↑U:=by
      intro e h f h' hq;obtain⟨h1,h2⟩:=mf.1 h;obtain⟨h3,h4⟩:=mf.1 h'
      exact hi (ht h1) (ht h3) (Prod.ext (h2.t h4.s) hq)
    let D:=E.filter fun e=>b e∈U.image b;refine⟨i,D,fb _ _,?_,?_⟩
    · have hh' (j)(hj:j∈U.image b):δ/2*n<=(deg E b j:R):=by
        obtain⟨e,he,rfl⟩:=mG.1 hj
        exact le_of_not_gt (mf.1 (mf.1 he).1).2
      have hv:=su hh'
      have hw:∑j∈U.image b,(deg E b j:R)=#D:=by
        rw[←Nat.cast_sum]
        exact cA Nat.cast (sum_card_fiberwise_eq_card_filter E (U.image b) b)
      rw[hw,sK,nE,card_image_of_injOn hh] at hv
      exact(lq (by ring:(δ/2)^2*(n:R)^2=δ/2*n*(δ/2*n))).t
        ((mulR hu (by positivity)).t hv)
    · intro e he
      obtain⟨u,hu,h⟩:=mG.1 (mf.1 he).2
      exact ⟨u,ht (mf.1 hu).1,(mf.1 hu).2,h⟩
  let rescale{ι:Type u}(s:ι->R)(a:ι->(R×ℝ²))(e:ι):=s e•a e
  let Stable{ι:Type u}(E:Finset ι)(a:ι->(R×ℝ²))(s:ι->R):Prop:=∀e∈E,∀h∈E,a e=a h->s e=s h
  have pn{x}{r:R}(hr:r≠0):pt (r•x)=pt x:=by simp[pt,sS,mul_inv_rev,hr]
  have tC{ι:Type u}{E D:Finset ι}{a:ι->(R×ℝ²)}{s:ι->R}(h:Stable D a s)(hd:D⊆E):#(D.image (rescale s a))<=#(E.image a):=by
   have hh:∀x∈D.image a,∃t:R,∀e∈D,a e=x->s e=t:=by
    intro x hx
    obtain⟨j,hj,rfl⟩:=mG.1 hx
    exact ⟨s j, fun e he ha=>h e he j hj ha⟩
   choose! t ht using hh
   have hu:D.image (rescale s a)⊆(E.image a).image (fun x=>t x•x):=by
    intro x hx;obtain⟨e,he,rfl⟩:=mG.1 hx
    exact mG.2 ⟨_,mi a (hd he),by dsimp [rescale];rw[ht _ (mi _ he) e he rfl]⟩
   exact(CL hu).t card_image_le
  have rescaling{ι:Type u}{E D:Finset ι}{a:ι->(R×ℝ²)}{s:ι->R}{P:Finset ℝ²}(ha:Represents P (E.image a))(hd:D⊆E)(hs:∀e∈D,s e≠0)(hh:Stable D a s):Represents P (D.image (rescale s a)):=by
   refine ⟨?_,?_,?_⟩
   ·intro x hx
    obtain⟨e,he,rfl⟩:=mG.1 hx;exact mz (hs _ he) (ha.1 _ (mi a (hd he)))
   ·intro x hx
    obtain⟨e,he,rfl⟩:=mG.1 hx;unfold rescale;rw[pn (hs _ he)];exact ha.2.1 _ (mi a (hd he))
   ·intro x hx y hy he
    obtain⟨e,hu,rfl⟩:=mG.1 hx;obtain⟨f,hv,rfl⟩:=mG.1 hy;unfold rescale at he;rw[pn (hs _ hu),pn (hs _ hv)] at he
    have hg:=ha.2.2 (mi a (hd hu)) (mi a (hd hv)) he;unfold rescale;rw[hh e hu f hv hg,hg]
  have gauge{ι:Type u}{F:Finset R}(a:ι->(R×ℝ²))(D)(u:ι->R)(hn:∀e∈D,u e≠0)(hu:∀e∈D,∀h∈D,a e=a h->u e/u h∈F):∃s:ι->R,Stable D a s∧(∀e∈D,s e≠0)∧∀e∈D,u e/s e∈F:=by
   rcases isEmpty_or_nonempty ι with h|h
   ·exact⟨u,fun i=>isEmptyElim i,hn,fun i=>isEmptyElim i⟩
   have hh:∀x∈D.image a,∃e∈D,a e=x:=fun _ h=>mG.1 h
   choose! f hf using hh;refine⟨fun e=>u (f (a e)),fun i _ j _ he=>by dsimp;rw[he],?_,?_⟩
   ·intro e he;exact hn _ (hf _ (mi _ he)).1
   ·intro e he;exact hu _ he _ (hf _ (mi _ he)).1 (hf _ (mi _ he)).2.s
  let normalized(F:Finset R):Finset (R×R):=(F×ˢ F).image (fun z=>(z.1⁻¹,z.1⁻¹*z.2))
  have sho{δ:R}(k)(hδ:0<δ)(F):
    ∀ᶠ n:N in aT,∀{ι:Type u}(E:Finset ι)(P:Finset ℝ²)
     (a b c:ι->(R×ℝ²))(p q:ι->R),#(E.image a)<=n->#(E.image b)<=n->
     #(E.image c)<=n->Represents P (E.image a)->Represents P (E.image b)->
     cap P k->Set.InjOn (fun e=>(a e,b e)) ↑E->
     (∀e∈E,p e≠0)->(∀e∈E,q e≠0)->
     (∀e∈E,a e+p e•b e=q e•c e)->SC E a b c p q F->
     (#E:R)<δ*(n:R)^2:=by
   filter_upwards [fnC k (show 0<(δ/2)^2 by positivity) (normalized F),
    eg 0] with n hn hn'
   intro ι E P a b c p q ha hb hc hA hB hk hi hp hq he hF;by_contra! h
   obtain ⟨i,D,hd,hm,hD⟩:=cmS hδ hn' ha hb hi h
   obtain ⟨r,s,t,hr,hs,ht,hr',hs',hh⟩:∃r s t:ι->R,Stable D a r∧Stable D b s∧Stable D c t∧(∀e∈D,r e≠0)∧(∀e∈D,s e≠0)∧∀e∈D,∃w∈normalized F,compatible (rescale r a) (rescale s b) (rescale t c) e w:=by
    rcases isEmpty_or_nonempty ι with h | h
    ·exact ⟨p,p,p,fun x=>isEmptyElim x,fun x=>isEmptyElim x,fun x=>isEmptyElim x,
      fun x=>isEmptyElim x,fun x=>isEmptyElim x,fun x=>isEmptyElim x⟩
    choose! f hf using hD;let s (e:ι):=p (f e)
    have hs:Stable D b s:=by
     intro e hu v hv he;obtain ⟨h1,h2,h3⟩:=hf _ hu;obtain ⟨h4,h5,h6⟩:=hf _ hv
     exact cA p (hi h1 h4 (Prod.ext (h2.t h5.s) (h3.t (he.t h6.s))))
    have hs' (e)(hu:e∈D):s e≠0:=hp _ (hf e hu).1
    have h0 (e)(hu:e∈D)(v)(hv:v∈D):=
     hF e (hd hu) v (hd hv) (f e) (hf e hu).1 (f v) (hf v hv).1
      ((hf _ hu).2.1.t (hf _ hv).2.1.s) (hf _ hu).2.2 (hf _ hv).2.2
    obtain ⟨r,hr,hr',hr''⟩:=gauge a D (fun e=>s e/p e) (F:=F)
     (fun e hu=>div_ne_zero (hs' e hu) (hp e (hd hu))) (fun e hu v hv=>(h0 e hu v hv).1)
    obtain ⟨t,ht,ht',ht''⟩:=gauge c D (fun e=>s e/p e*q e) (F:=F)
     (fun e hu=>mz (div_ne_zero (hs' e hu) (hp e (hd hu))) (hq e (hd hu)))
     (fun e hu v hv=>(h0 e hu v hv).2)
    refine ⟨r,s,t,hr,hs,ht,hr',hs',?_⟩;intro e hu
    refine ⟨_,mG.2 ⟨(s e/p e/r e,s e/p e*q e/t e),
     mem_product.2 ⟨hr'' _ hu,ht'' _ hu⟩,rfl⟩,?_,?_⟩
    ·exact iz (div_ne_zero (div_ne_zero (hs' e hu) (hp e (hd hu))) (hr' e hu))
    ·exact gE (hp e (hd hu)) (hs' e hu) (hr' _ hu) (ht' _ hu) (he _ (hd hu))
   exact hm.not_gt (hn D P _ _ _ ((tC hr hd).t ha) ((tC hs hd).t hb)
    ((tC ht hd).t hc) (rescaling hA hd hr' hr) hk
    (by
     intro e he f hf h;have hu:pt (r e•a e)=pt (r f•a f):=cA pt (cA Prod.fst h)
     have hv:pt (s e•b e)=pt (s f•b f):=cA pt (cA Prod.snd h);rw[pn (hr' _ he),pn (hr' _ hf)] at hu
     rw[pn (hs' _ he),pn (hs' _ hf)] at hv
     exact hi (hd he) (hd hf) (Prod.ext
      (hA.2.2 (mi a (hd he)) (mi a (hd hf)) hu)
      (hB.2.2 (mi b (hd he)) (mi b (hd hf)) hv))) hh)
  exact ⟨fun k _ h F=>fnC k h F,fun k _ h F=>sho k h F⟩
end Planar
end
section
open MvPolynomial Finset FL.FR.Mm
open scoped Classical
namespace Planar
/- Expand homogeneous components of a binary polynomial by slope.
High directional vanishing gives a double zero in the slope variable. -/
set_option maxHeartbeats 2600000 in
lemma binaryComponents :
  let value(p:(MvPolynomial (Fin 2) ℝ))(z:(ℝ×ℝ)):R:=eval ![z.1,z.2] p
  let dS(m:R)(p:(MvPolynomial (Fin 2) ℝ)):(MvPolynomial (Fin 2) ℝ):=pderiv 0 p+C m*pderiv 1 p
  let line(m h:R):(MvPolynomial (Fin 2) ℝ)→+*(Polynomial ℝ):=eval₂Hom Polynomial.C ![Polynomial.X,Polynomial.C m*Polynomial.X+Polynomial.C h]
  let ax(i:Fin 2):(Polynomial ℝ):=![1,Polynomial.X] i
  let Rl:(MvPolynomial (Fin 2) ℝ)→+*Polynomial ((Polynomial ℝ)):=eval₂Hom (Polynomial.C.comp Polynomial.C) (fun i=>Polynomial.C (ax i)*Polynomial.X)
  let component(p:(MvPolynomial (Fin 2) ℝ))(r:N):=(Rl p).coeff r
  let pC(r:N)(p:(Polynomial ℝ))(x y:R):R:=∑j∈range (r+1),p.coeff j*x^(r-j)*y^j
  ((((∀(m)(p q),dS m (p+q)=dS m p+dS m q) ∧
  (∀(m h)(p)(x),(line m h p).eval x=value p (x,m*x+h))) ∧
  ((∀{m}{p}{d}(_:(dS m)^[d+1] p=0)(t),(line m t p).natDegree<=d) ∧
  (∀(p),(Rl p).natDegree<=p.totalDegree))) ∧
  (((∀(p)(r),(component p r).natDegree<=r) ∧
  (∀{p}{D}(_:(Rl p).natDegree<=D)(x y),value p (x,y)=∑r∈range (D+1),pC r (component p r) x y)) ∧
  ((∀{p}{D}(_:∀r>D,component p r=0),p.totalDegree<=D) ∧
  ((∀{d:N}{p}{m}(_:(dS m)^[d+1] p=0){r}(_:d<r),(component p r).eval m=0) ∧
  (∀{d:N}{p}{m}(_:(dS m)^[d+1] p=0){r}(_:d+1<r),(component p r).derivative.eval m=0))))) := by
  intro value dS line ax Rl component pC
  have ve {p q}(h:∀z,value p z=value q z):p=q:=by
   apply MvPolynomial.funext;intro u
   have he:![u 0,u 1]=u:=by funext i;fin_cases i<;>rfl
   have hh:=h (u 0,u 1);unfold value at hh;exact he ▸ hh
  have dSA (m)(p q):dS m (p+q)=dS m p+dS m q:=by simp[dS,map_add];ring
  have dSM (m)(p q):dS m (p*q)=dS m p*q+p*dS m q:=by simp only[dS,pderiv_mul];ring
  have DC (m c):dS m (C c)=0:=by simp only[dS,pderiv_C,mul_zero,add_zero]
  have dSV (m)(p:(MvPolynomial (Fin 2) ℝ)):dS m (pderiv 1 p)=pderiv 1 (dS m p):=by
   have h:pderiv 0 (pderiv 1 p)=pderiv 1 (pderiv 0 p):=by
    ext s
    simp only[coeff_pderiv,Finsupp.add_apply,Finsupp.single_eq_of_ne
     (by decide:(0:Fin 2)≠1),Finsupp.single_eq_of_ne (by decide:(1:Fin 2)≠0),add_zero]
    rw[add_right_comm s];ring
   simp only[dS,map_add,pderiv_C_mul,h]
  have itr (m)(p:(MvPolynomial (Fin 2) ℝ))(k:N):(dS m)^[k] (pderiv 1 p)=pderiv 1 ((dS m)^[k] p):=by induction k with
   |zero=>rfl
   |succ k ih=>rw[ia,ih,dSV,ia]
  have nV (m h)(p)(x):(line m h p).eval x=value p (x,m*x+h):=by
   suffices hh:(Polynomial.evalRingHom x).comp (line m h)=eval ![x,m*x+h] from
    DFunLike.congr_fun hh p
   apply ringHom_ext
   ·intro r
    simp only[RingHom.comp_apply,line,eval₂Hom_C,Polynomial.coe_evalRingHom,Polynomial.eval_C,eval_C]
   ·intro i
    fin_cases i<;>simp[line]
  have lineDeriv (m h)(p):(line m h p).derivative=line m h (dS m p):=by induction p using MvPolynomial.induction_on with
   |C a=>rw[DC,map_zero];unfold line;rw[eval₂Hom_C,Polynomial.derivative_C]
   |add p q hp hq=>rw[map_add,Polynomial.derivative_add,hp,hq,dSA];conv_rhs=>rw[map_add]
   |mul_X p i hp=>
    rw[map_mul,Polynomial.derivative_mul,hp,dSM]
    conv_rhs=>rw[map_add,map_mul,map_mul]
    congr 2;fin_cases i<;>simp[line,dS]
  have lnt (m h)(p)(k):Polynomial.derivative^[k] (line m h p)=line m h ((dS m)^[k] p):=by induction k with
   |zero=>rfl
   |succ k ih=>rw[ia,ih,lineDeriv,ia]
  have Ld {m}{p}{d}(h:(dS m)^[d+1] p=0)(t):(line m t p).natDegree<=d:=ud (by rw[lnt,h,map_zero])
  have raD (p):(Rl p).natDegree<=p.totalDegree:=by
   let R (p:(MvPolynomial (Fin 2) ℝ)):=(Rl p).natDegree<=p.totalDegree
   have hc (c:ℝ):R (C c):=by
    simp only[R,Rl,eval₂Hom_C,RingHom.comp_apply,Polynomial.natDegree_C,totalDegree_C,le_refl]
   have hx (q:(MvPolynomial (Fin 2) ℝ))(i:Fin 2)(h:R q):R (q*X i):=by
    unfold R;by_cases hz:q=0
    ·simp[hz]
    rw[totalDegree_mul_of_isDomain hz (X_ne_zero _),totalDegree_X,map_mul]
    refine Polynomial.natDegree_mul_le.trans (aa h ?_);unfold Rl;rw[eval₂Hom_X']
    exact(Polynomial.natDegree_C_mul_le _ _).t (by simp)
   conv_lhs=>rw[p.as_sum,map_sum]
   apply Polynomial.natDegree_sum_le_of_forall_le;intro s hs
   exact(show(Rl (monomial s (coeff s p))).natDegree<=_ from(induction_on_monomial (motive:=R) hc hx s (coeff s p))).t
    ((totalDegree_monomial_le _ _).t (le_totalDegree hs))
  have cC (c:R)(r:N):component (C c) r=if r=0 then Polynomial.C c else 0:=by unfold component Rl;rw[eval₂Hom_C,RingHom.comp_apply,Polynomial.coeff_C]
  have Oa (p q:(MvPolynomial (Fin 2) ℝ))(r:N):component (p+q) r=component p r+component q r:=by simp[component,map_add,Polynomial.coeff_add]
  have MZ (p:(MvPolynomial (Fin 2) ℝ))(i:Fin 2):component (p*X i) 0=0:=by unfold component;rw[map_mul];unfold Rl;rw[eval₂Hom_X',←mA,Polynomial.coeff_mul_X_zero]
  have ou (p:(MvPolynomial (Fin 2) ℝ))(i:Fin 2)(r:N):component (p*X i) (r+1)=component p r*ax i:=by
   unfold component;rw[map_mul];unfold Rl;rw[eval₂Hom_X',←mA,Polynomial.coeff_mul_X,Polynomial.coeff_mul_C]
  have OG (p)(r):(component p r).natDegree<=r:=by
   induction p using MvPolynomial.induction_on generalizing r with
   |C a=>rw[cC];split<;>simp
   |add p q hp hq=>
    rw[Oa];exact Polynomial.natDegree_add_le_of_degree_le (hp r) (hq r)
   |mul_X p i hp=>cases r with
    |zero=>rw[MZ,Polynomial.natDegree_zero]
    |succ r=>
     rw[ou]
     exact Polynomial.natDegree_mul_le.trans (aa (hp r)
      (by fin_cases i<;>simp[ax]))
  have NC (p)(r)(m):(line m 0 p).coeff r=(component p r).eval m:=by
   have he:line m 0=(Polynomial.mapRingHom (Polynomial.evalRingHom m)).comp Rl:=by
    apply ringHom_ext
    ·intro a
     simp[line,Rl,RingHom.comp_apply,eval₂Hom_C,Polynomial.coe_mapRingHom,Polynomial.map_C,Polynomial.coe_evalRingHom,Polynomial.eval_C]
    ·intro i
     fin_cases i<;>simp[line,Rl,ax]
   rw[he];simp[component]
  have Ov (p)(r):(component p (r+1)).derivative=component (pderiv 1 p) r:=by induction p using MvPolynomial.induction_on generalizing r with
   |C a=>
    rw[cC,pderiv_C,iG (by simp),map_zero];rfl
   |add p q hp hq=>rw[Oa,Polynomial.derivative_add,hp,hq,map_add,Oa]
   |mul_X p i hp=>
    have hz:=Polynomial.derivative_eq_zero.2 (Nat.eq_zero_of_le_zero (OG p 0));rw[ou,pderiv_mul]
    rcases(show i=0∨i=1 by omega) with rfl|rfl
    ·rw[pderiv_X_of_ne (by decide:(0:Fin 2)≠1),mul_zero,add_zero]
     cases r with
     |zero=>rw[MZ,show ax 0=1 from rfl,mo,hz]
     |succ r=>rw[ou,show ax 0=1 from rfl,mo,mo,hp]
    ·rw[pderiv_X_self,mo,Oa,show ax 1=Polynomial.X from rfl,Polynomial.derivative_mul,Polynomial.derivative_X,mo]
     cases r with
     |zero=>rw[MZ,hz,zero_mul]
     |succ r=>rw[ou,hp,show ax 1=Polynomial.X from rfl]
  have lDR (p)(m):(line m 0 p).natDegree<=(Rl p).natDegree:=by
   rw[Polynomial.natDegree_le_iff_coeff_eq_zero]
   intro k hk;rw[NC];unfold component;rw[Polynomial.coeff_eq_zero_of_natDegree_lt hk,Polynomial.eval_zero]
  have pOR (p:(MvPolynomial (Fin 2) ℝ))(r:N)(x m:R):pC r (component p r) x (m*x)=(component p r).eval m*x^r:=by
   unfold pC;rw[Polynomial.eval_eq_sum_range' (nS (OG p r)),SM];refine Sc rfl fun j hj=>?_;rw[mw]
   calc
    _=(component p r).coeff j*m^j*(x^(r-j)*x^j):=by ring
    _=_:=by rw[←pow_add,Nat.sub_add_cancel (by grind)]
  have vlx {p}{D}(h:(Rl p).natDegree<=D)(x y):value p (x,y)=∑r∈range (D+1),pC r (component p r) x y:=by
   have he (u:R)(hu:u≠0):value p (u,y)=∑r∈range (D+1),pC r (component p r) u y:=by
    let m:=y/u
    have hym:m*u=y:=divC _ hu;have hh:=Polynomial.eval_eq_sum_range' (nS ((lDR p m).t h)) u
    rw[nV,add_zero,hym] at hh;refine hh.t (Sc rfl fun r _=>?_);rw[NC,←pOR,hym]
   exact closure_minimal (s:=({0}:Set R)ᶜ) (fun u hu=>he u hu)
    (isClosed_eq (by apply p.continuous_eval.cp (show Continuous (fun t=>(![t,y]:Fin 2->R)) from ?_);fun_prop) (by
     unfold pC;fun_prop)) (by simp)
  have Dg {p}{D}(h:∀r>D,component p r=0):p.totalDegree<=D:=by
   let term (r j:N):(MvPolynomial (Fin 2) ℝ):=C ((component p r).coeff j)*X 0^(r-j)*X 1^j
   have he:p=∑r∈range (D+1),∑j∈range (r+1),term r j:=by
    apply ve;rintro⟨x,y⟩
    rw[vlx (Polynomial.natDegree_le_iff_coeff_eq_zero.2 h)];simp[value,term,pC]
   rw[he];refine(totalDegree_finsetSum _ _).t (Finset.sup_le fun r hr=>?_)
   refine(totalDegree_finsetSum _ _).t (Finset.sup_le fun j hj=>?_);unfold term
   refine(totalDegree_mul _ _).t ?_;rw[C_mul',totalDegree_X_pow]
   exact(Na ((totalDegree_smul_le _ _).t (totalDegree_X_pow _ _).le) j).t
    (by grind)
  have Ev {d:N}{p}{m}(hd:(dS m)^[d+1] p=0){r}(hr:d<r):(component p r).eval m=0:=by
   rw[←NC];exact Polynomial.coeff_eq_zero_of_natDegree_lt ((Ld hd 0).tl hr)
  have drv {d:N}{p}{m}(hd:(dS m)^[d+1] p=0){r}(hr:d+1<r):(component p r).derivative.eval m=0:=by
   cases r with
   |zero=>omega
   |succ r=>
    rw[Ov];exact Ev (d:=d) (by rw[itr,hd,map_zero]) (by omega)
  exact ⟨⟨⟨@dSA,@nV⟩,⟨@Ld,@raD⟩⟩,⟨⟨@OG,@vlx⟩,⟨@Dg,⟨@Ev,@drv⟩⟩⟩⟩
end Planar
end
section
open Finset Filter Topology FL.FR.Average FL.FR.Ay
open scoped Classical BigOperators
namespace Planar
universe u
/- Remove flags where the projected frequency is too small.
Dropping all four flags at the corresponding site accounts for
the factor in the loss of mass. -/
set_option maxHeartbeats 1410000 in
lemma regularFlags (Ξ:N->Type u) [∀n,Fintype (Ξ n)] [∀n,Nonempty (Ξ n)] :
  let Ω:=fun n=>Ξ n×Fin 4
  let shift{α:Type u}(π:Equiv.Perm α)(m:N)(f:α->R)(x:α):R:=𝔼 k∈range m,f ((π^k) x)
  let BD(f:(∀n,Ω n→R))(M:R):Prop:=∀n x,|f n x|<=M
  let diff(f g:(∀n,Ω n→R))(n:N):R:=𝔼 x,|f n x-g n x|
  let NR(f g:(∀n,Ω n→R)):Prop:=Filter.Tendsto (diff f g) (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ) (𝓝 0)
  let Ah(F:N->(∀n,Ω n→R))(g:(∀n,Ω n→R)):Prop:=∀ε:R,0<ε->∀ᶠ j in aT,∀ᶠ n in (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ),diff (F j) g n<=ε
  let act(π:(∀n,Equiv.Perm (Ω n)))(f:(∀n,Ω n→R)):(∀n,Ω n→R):=fun n x=>f n (π n x)
  let Sh(π:(∀n,Equiv.Perm (Ω n)))(f:(∀n,Ω n→R))(m:N):(∀n,Ω n→R):=fun n=>shift (π n) m (f n)
  let Inv(π:(∀n,Equiv.Perm (Ω n)))(f:(∀n,Ω n→R)):Prop:=NR (act π f) f
  let PJ(π:(∀n,Equiv.Perm (Ω n)))(f g:(∀n,Ω n→R)):Prop:=Ah (Sh π f) g
  let mean(f:(∀n,Ω n→R))(n:N):R:=𝔼 x,f n x
  let gate(p:Prop):R:=if p then 1 else 0
  let gh(A:(∀n,Ω n->Prop)):(∀n,Ω n→R):=fun n x=>gate (A n x)
  let Stable(π:(∀n,Equiv.Perm (Ω n)))(A:(∀n,Ω n->Prop)):Prop:=Inv π (gh A)
  let complete{α:Type u}(A:α×(Fin 4)->Prop)(x:α×(Fin 4)):Prop:=∀i,A (x.1,i)
  let el(A:(∀n,Ω n->Prop)):(∀n,Ω n->Prop):=fun n=>complete (A n)
  ∀{π:(∀n,Equiv.Perm (Ω n))}{W:(∀n,Ω n→R)}{K b:R},Inv π W->(∀n x,1<=W n x)->
  (∀n,mean W n<=K)->0<b->12*b*K<=1/2->
   ∃(A:(∀n,Ω n->Prop))(p:(∀n,Ω n→R)),Stable π A∧BD p 1∧(∀n x,0<=p n x)∧
    PJ π (gh (el A)) p∧1/2<=(↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ).limUnder (mean (gh (el A)))∧
    ∀n x,A n x->b*W n x<=p n x := by
  intro Ω shift BD diff NR Ah act Sh Inv PJ mean gate gh Stable complete el
  let maximal{α:Type u}(π:Equiv.Perm α)(K:N)(f:α->R)(x:α):R:=(range (K+1)).sup' (nonempty_range_iff.2 (by omega)) (fun m=>shift π m f x)
  have HN{α:Type u}:∀(π:Equiv.Perm α)(m:ℕ){f:α→ℝ}(_:∀x,0<=f x)(x:α),0<=shift π m f x:=(Planar.Average.timeAverages α).1.2.1.2
  have shift_L1{α:Type u}:∀[Fintype α](π:Equiv.Perm α){m:ℕ}(_:0< m)(f:α->ℝ),𝔼 x,|shift π m f x|<=𝔼 x,|f x|:=(Planar.Average.timeAverages α).1.2.2.2
  have Hf{α:Type u}:∀(π:Equiv.Perm α)(m:ℕ){f:α→ℝ}{M:ℝ}(_:0<=M)(_:∀x,|f x|<=M)(x:α),|shift π m f x|<=M:=(Planar.Average.timeAverages α).1.2.2.1
  have sU{α:Type u}:∀(π:Equiv.Perm α)(m:ℕ)(f g:α→ℝ)(x:α),shift π m (fun y=>f y-g y) x=shift π m f x-shift π m g x:=(Planar.Average.timeAverages α).1.1.2.2
  let limit(f:N->R):R:=(↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ).limUnder f
  have lI{f:N->R}{M:R}(h:∀ᶠ n in (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ),|f n|<=M):Filter.Tendsto f (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ) (𝓝 (limit f)):=by
   obtain ⟨x,_,hx⟩:=(isCompact_Icc (a:=-M) (b:=M)).ultrafilter_le_nhds' ((Ultrafilter.of aT).map f)
     (show ∀ᶠ n in (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ),f n∈Set.Icc (-M) M from h.m fun _ hx=>abs_le.1 hx)
   rw[Ultrafilter.coe_map] at hx
   have ht:Filter.Tendsto f (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ) (𝓝 x):=hx
   unfold limit
   rwa[ht.limUnder_eq]
  have DN(f g:(∀n,Ω n→R))(n):0<=diff f g n:=En fun _ _=>An _
  have dC(f g:(∀n,Ω n→R))(n):diff f g n=diff g f n:=ec rfl fun _ _=>aC _ _
  have dT(f g h:(∀n,Ω n→R))(n):diff f h n<=diff f g n+diff g h n:=by unfold diff;rw[←ED];exact EE (by grind)
  have lm{f:(∀n,Ω n→R)}{M}(hf:BD f M):Filter.Tendsto (mean f) (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ) (𝓝 (limit (mean f))):=lI (.fa fun n=>(AE _ _).t ((expect_le univ_nonempty fun x _=>hf n x)))
  have avg{f}{M}(hf:BD f M)(hM:0<=M)(π:(∀n,Equiv.Perm (Ω n)))(m:N):BD (Sh π f m) M:=fun n=>Hf (π n) m hM (hf n)
  have ofSmall{f g:(∀n,Ω n→R)}(h:∀ε:R,0<ε->∀ᶠ n in (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ),diff f g n<=ε):NR f g:=by
     apply TO.2
     refine⟨fun a ha=>.fa fun n=>ha.te ((DN _ _) n),?_⟩;intro ε hε;exact(h (ε/2) (by linarith)).m (by grind)
  have sym{f g:(∀n,Ω n→R)}(h:NR f g):NR g f:=by unfold NR;rwa[show diff g f=diff f g by funext n;exact dC ..]
  have event{f g:(∀n,Ω n→R)}(h:NR f g){ε}(hε:0<ε):∀ᶠ n in (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ),diff f g n<=ε:=(TO.1 h).2 ε hε|>.m fun _ hn=>hn.le
  have same(f:(∀n,Ω n→R)):NR f f:=by
   have e:diff f f=fun _=>0:=by funext n;simp[diff]
   unfold NR;rw[e];exact Tc
  have multiple{f g:(∀n,Ω n→R)}{r}(h:NR f g):Filter.Tendsto (fun n=>r*diff f g n) (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ) (𝓝 0):=by simpa using Filter.Tendsto.const_mul r h
  have equalMean{u v:(∀n,Ω n→R)}{M N:ℝ}(h:NR u v)(hu:BD u M)(hv:BD v N):limit (mean u)=limit (mean v):=by
   have ht:=Sq (fun n=>An (mean u n-mean v n)) ((fun n=>by unfold mean;rw[←Ed];exact AE _ _)) h
   have he:=lU ((lm hu).sub (lm hv)).abs ht;exact sub_eq_zero.1 (abs_eq_zero.1 he)
  have DH(π:(∀n,Equiv.Perm (Ω n)))(f g){m:N}(hm:0< m)(n:N):diff (Sh π f m) (Sh π g m) n<=diff f g n:=by simpa[diff,Sh,sU] using shift_L1 (π n) hm (fun x=>f n x-g n x)
  have moveLeft{π:(∀n,Equiv.Perm (Ω n))}{f g h:(∀n,Ω n→R)}(hp:PJ π f g)(h':NR f h):PJ π h g:=by
   intro ε hε;have he:0<ε/2:=by linarith
   filter_upwards[hp _ he,eg 0] with j hj hj0;filter_upwards[hj,event (sym h') he] with n hn hn'
   linarith only[hn,hn',DH π h f hj0 n,dT (Sh π h j) (Sh π f j) g n]
  let Fq{α:Type u}[Fintype α](p:α->Prop):R:=𝔼 x,gate (p x)
  have gA(p):0<=gate p:=by unfold gate;split<;>simp
  have gl(p):gate p<=1:=by unfold gate;split<;>simp
  have gO{p}(hp:p):gate p=1:=ip hp
  have Go{p}(hp:¬p):gate p=0:=iG hp
  have GM{p q}(h:p->q):gate p<=gate q:=by
   by_cases hp:p
   ·rw[gO hp,gO (h hp)]
   ·rw[Go hp]
    exact gA _
  have fQ{α:Type u}[Fintype α][Nonempty α](p:α->Prop):Fq p<=1:=expect_le univ_nonempty fun _ _=>gl _
  have fN{α:Type u}[Fintype α](p:α->Prop):0<=Fq p:=En fun _ _=>gA _
  let eval(J:(∀n,(Ω n->Prop)->R))(A:(∀n,Ω n->Prop)):N->R:=fun n=>J n (A n)
  let upper(J:(∀n,(Ω n->Prop)->R))(K:R):Prop:=∀n A,|J n A|<=K
  let meet(A B:(∀n,Ω n->Prop)):(∀n,Ω n->Prop):=fun n x=>A n x∧B n x
  let oM(A:(∀n,Ω n->Prop)):(∀n,Ω n->Prop):=fun n x=>¬A n x
  let Opt(π:(∀n,Equiv.Perm (Ω n)))(J:(∀n,(Ω n->Prop)->R))(A:(∀n,Ω n->Prop)):Prop:=Stable π A∧∀B,Stable π B->limit (eval J B)<=limit (eval J A)
  have lh(A:(∀n,Ω n->Prop)):BD (gh A) 1:=fun _ _=>(Ao (gA _)).le.trans (gl _)
  have upperLim{J}{K}(h:upper J K)(A:(∀n,Ω n->Prop)):Filter.Tendsto (eval J A) (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ) (𝓝 (limit (eval J A))):=lI (.fa fun n=>h n (A n))
  have allStable(π:(∀n,Equiv.Perm (Ω n))):Stable π (fun _ _=>True):=same (gh (fun _ _=>True))
  have opE(π){J}{K}(h:upper J K):∃A:(∀n,Ω n->Prop),Opt π J A:=by
   let S:=(fun A=>limit (eval J A)) '' {A|Stable π A}
   have hs:S.Nonempty:=⟨limit (eval J (fun _ _=>True)),(fun _ _=>True),allStable π,rfl⟩
   have hb:BddAbove S:=by
    refine⟨K,?_⟩;rintro _ ⟨A,_,rfl⟩
    exact Lt (upperLim h A) (.fa fun n=>(LA (eval J A n)).t (h n (A n)))
   let β:=sSup S;let t:=fun j:N=>(1:R)/(j+1);have ht (j):0<t j:=by positivity
   have hx (j:N):∃A,Stable π A∧β-t j<limit (eval J A):=by
    have⟨_,⟨A,hA,rfl⟩,hA'⟩:=exists_lt_of_lt_csSup hs (sub_lt_self β (ht j));exact ⟨A,hA,hA'⟩
   choose A hA hA' using hx;let p:=fun j n=>diff (act π (gh (A j))) (gh (A j)) n<=t j∧β-t j<eval J (A j) n
   have hp (j):∀ᶠ n in (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ),p j n:=(event (hA j) (ht j)).and ((TO.1 (upperLim h (A j))).1 _ (hA' j))
   have⟨ν,hν,hv⟩:=sw p hp;let B:=fun n=>A (ν n) n
   have htend:Filter.Tendsto (fun n=>t (ν n)) (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ) (𝓝 0):=tendsto_one_div_add_atTop_nhds_zero_nat.cp hν;refine⟨B,⟨?_,?_⟩⟩
   ·apply Sz (.fa (DN _ _)) _ htend
    exact hv.m fun n hn=>(hn (ν n) LR).1
   ·intro C hC
    apply(show limit (eval J C)<=β from le_csSup hb ⟨C,hC,rfl⟩).t;have hl:=htend.const_sub β;rw[bZ] at hl
    exact lL hl (upperLim h B)
     (hv.m fun n hn=>(hn (ν n) LR).2.le)
  have gDL(p q):|gate p-gate q|<=1:=by apply abs_le.2;constructor<;>linarith only[gA p,gA q,gl p,gl q]
  have gtJ(x y r d)(hd:0<d):|gate (y<r+d/2)-gate (x<r+d/2)|<=gate (r<=x∧x<r+d)+(2/d)*|y-x|:=by
   by_cases h:r<=x∧x<r+d
   ·rw[gO h]
    exact(gDL _ _).t (AR (by positivity))
   rw[Go h,za];by_cases he:y<r+d/2↔x<r+d/2
   ·rw[he,bf,aZ];exact by positivity
   apply(gDL _ _).t;rw[dm,Li hd];rcases le_total x y with hxy|hyx
   ·rw[Ao (sub_nonneg.2 hxy)];grind
   ·rw[abs_of_nonpos (sub_nonpos.2 hyx)];grind
  have fnT{α:Type u}[Fintype α][Nonempty α](π:Equiv.Perm α)(f:α->R){m:N}(hm:0< m){b:R}(hb:0<b):∃r:R,0<r∧r<b∧(𝔼 x,|gate (f (π x)<r)-gate (f x<r)|)<=1/(m:R)+(2/(b/m))*𝔼 x,|f (π x)-f x|:=by
   let d:=b/m;have hd:0<d:=by positivity
   have⟨i,hi,h⟩:=(show ∃i∈range m,Fq (fun x=>i*d<=f x∧f x<(i+1)*d)<=1/(m:R) from by
    let p:=fun(i:N)(x:α)=>i*d<=f x∧f x<(i+1)*d
    have he (x:α):∑i∈range m,gate (p i x)<=1:=by
     by_cases h:∃i∈range m,p i x
     ·obtain⟨i,hi,hix⟩:=h
      rw[sum_eq_single_of_mem i hi _]
      ·exact gl _
      ·intro j _ hji
       apply Go;intro hjx;rcases lt_or_gt_of_ne hji with hj|hj
       ·have hh:=mulR
         (by exact_mod_cast hj:(j:R)+1<=i) hd.le
        order
       ·have hh:=mulR
         (by exact_mod_cast hj:(i:R)+1<=j) hd.le
        order
     ·rw[sum_eq_zero (fun i hi=>Go (fun hp=>h ⟨i,hi,hp⟩))]
      exact zl
    have hb:∑i∈range m,Fq (p i)<=1:=by
     unfold Fq;rw[←expect_sum_comm]
     exact expect_le univ_nonempty fun x _=>he x
    apply exists_le_of_sum_le (nonempty_range_iff.2 hm.ne');apply hb.t;rw[sK,Cd,nE,mul_one_div,div_self (by positivity:(m:R)≠0)])
   refine⟨i*d+d/2,by positivity,?_,?_⟩
   ·have hi':=mulR
     (by exact_mod_cast mem_range.1 hi:(i:R)+1<=m) hd.le
    have he:(m:R)*d=b:=by unfold d;field_simp
    linarith only[hi',he,hd]
   ·apply Ln _ (Aa h (le_refl _))
    unfold Fq;rw[mx,←ED];apply EE;intro x _;rw[AM,om];exact gtJ _ _ _ d hd
  have threshold{π:(∀n,Equiv.Perm (Ω n))}{f}(h:Inv π f){b}(hb:0<b):∃r:N->R,(∀n,0<r n∧r n<b)∧Stable π (fun n x=>f n x<r n):=by
   let c:=fun j:N=>2/(b/((j:R)+1));let t:=fun j:N=>1/((j:R)+1);have ht (j):0<t j:=by positivity
   have hc (j):Filter.Tendsto (fun n=>c j*diff (act π f) f n) (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ) (𝓝 0):=multiple h
   let⟨ν,hν,hv⟩:=sw (fun j n=>c j*diff (act π f) f n<t j)
    (fun j=>(TO.1 (hc j)).2 _ (ht j))
   choose r hr hr' hd using fun n=>fnT (π n) (f n) (SU (ν n)) hb;refine⟨r,(fun n=>⟨hr n,hr' n⟩),?_⟩
   have htend:Filter.Tendsto (fun n=>t (ν n)) (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ) (𝓝 0):=tendsto_one_div_add_atTop_nhds_zero_nat.cp hν
   have h2:=htend.add htend;rw[za] at h2;apply Sz (.fa (DN _ _)) _ h2;filter_upwards[hv] with n hn
   have he:=hd n;rw[Nat.cast_succ] at he;exact he.t (Aa LR (hn (ν n) LR).le)
  have gaN(p):gate (¬p)=1-gate p:=by
   by_cases h:p
   ·rw[gO h,Go (not_not.2 h),bf]
   ·rw[Go h,gO h,bZ]
  have gAG(p q p' q'):|gate (p∧q)-gate (p'∧q')|<=|gate p-gate p'|+|gate q-gate q'|:=by
   have h1 (u v w:Prop):|gate (u∧w)-gate (v∧w)|<=|gate u-gate v|:=by
    by_cases hw:w
    ·simp[hw]
    ·simp[hw]
   apply(aL _ (gate (p'∧q)) _).t;apply Aa (h1 p p' q)
   rw[show p'∧q↔q∧p' from and_comm,show p'∧q'↔q'∧p' from and_comm];exact h1 ..
  have compStable{π:(∀n,Equiv.Perm (Ω n))}{A}(h:Stable π A):Stable π (oM A):=by
   have he:diff (act π (gh (oM A))) (gh (oM A))=diff (act π (gh A)) (gh A):=by
    funext n;apply ec rfl;intro x _
    simp[act,gh,oM,gaN,sub_sub_sub_cancel_left,aC]
   unfold Stable Inv NR;rwa[he]
  have interStable{π:(∀n,Equiv.Perm (Ω n))}{A B}(ha:Stable π A)(hb:Stable π B):Stable π (meet A B):=by
   have hh:=Filter.Tendsto.add ha hb;rw[add_zero] at hh;apply Sq (DN _ _) _ hh;intro n;unfold diff;rw[←ED]
   exact EE fun _ _=>gAG ..
  have lipschitz{π:(∀n,Equiv.Perm (Ω n))}{f:(∀n,Ω n→R)}(h:Inv π f){c}(φ:R->R)(hφ:∀x y,|φ x-φ y|<=c*|x-y|):Inv π (fun n x=>φ (f n x)):=by
   apply Sq (DN _ _) _ (multiple (r:=c) h);intro n;unfold diff;rw[mx];exact EE fun _ _=>hφ _ _
  have scale{π:(∀n,Equiv.Perm (Ω n))}{f:(∀n,Ω n→R)}(h:Inv π f)(r:R):Inv π (fun n x=>r*f n x):=
   lipschitz h (c:=|r|) (fun x=>r*x) fun x y=>by rw[←Ml,Am]
  have subInv{π:(∀n,Equiv.Perm (Ω n))}{f g:(∀n,Ω n→R)}(h:Inv π f)(h':Inv π g):Inv π (fun n x=>f n x-g n x):=by
   have hh:=Filter.Tendsto.add h h'
   rw[add_zero] at hh
   apply Sq (DN _ _) _ hh
   intro n;unfold diff;rw[←ED];apply EE;intro x _;unfold act
   rw[sub_sub_sub_comm];exact abs_sub _ _
  let LC{α:Type u}[Fintype α](W:α×(Fin 4)->R)(A:α×(Fin 4)->Prop):R:=𝔼 x,gate (A x)*W x
  let Rn{α:Type u}(A R:α×(Fin 4)->Prop)(x:α×(Fin 4)):Prop:=A x∧¬R x
  let rv{α:Type u}(A R:α×(Fin 4)->Prop)(x:α×(Fin 4)):Prop:=A x∧R x
  have loB{α:Type u}[Fintype α](A R:α×(Fin 4)->Prop):Fq (complete A)-Fq (complete (Rn A R))<=4*𝔼 x,gate (rv A R x)*gate (complete A x):=by
   let f:=fun x=>gate (rv A R x)*gate (complete A x);unfold Fq;rw[←rU f,←Ed];apply EE;intro x _
   have hf (i:(Fin 4))(_:i∈univ):0<=f (x.1,i):=mN (gA _) (gA _);by_cases ha:complete A x
   ·rw[gO ha]
    by_cases hr:complete (Rn A R) x
    ·rw[gO hr,bf]
     exact sum_nonneg hf
    rw[Go hr,bZ];unfold complete Rn at hr;push Not at hr;let⟨i,hi⟩:=hr
    have hh:rv A R (x.1,i):=⟨ha i,hi (ha i)⟩
    have he:f (x.1,i)=1:=by unfold f;rw[gO hh,gO (show complete A (x.1,i) from ha),om]
    exact he.ge.t (oS hf (mem_univ i))
   ·rw[Go ha]
    exact(sub_nonpos.2 (gA _)).t (sum_nonneg hf)
  have lCL{α:Type u}[Fintype α]{W:α×(Fin 4)->R}(hW:∀x,1<=W x)(A):LC W A<=𝔼 x,W x:=EE fun x _=>mO (zl.t (hW x)) (gl _)
  have lCN{α:Type u}[Fintype α]{W:α×(Fin 4)->R}(hW:∀x,1<=W x)(A):0<=LC W A:=En fun x _=>mN (gA _) (zl.t (hW x))
  let oj(W:(∀n,Ω n→R))(b:R):(∀n,(Ω n->Prop)->R):=fun n A=>Fq (complete A)-12*b*LC (W n) A
  have obU{W:(∀n,Ω n→R)}{b K:R}(hW:∀n x,1<=W n x)(hK:∀n,mean W n<=K)(hb:0<b)(hbK:12*b*K<=1/2):upper (oj W b) 1:=by
   intro n A;have hc:=mN (by positivity) (lCN (hW n) A)
   have hc':=(mulL ((lCL (hW n) A).t (hK n))
     (by positivity)).t hbK
   unfold oj;exact abs_le.2 ⟨by linarith only[hc',fN (complete A)],by linarith only[hc,fQ (complete A)]⟩
  have DE{α}[Fintype α](A R:α×(Fin 4)->Prop)(W p:α×(Fin 4)->ℝ)(b:ℝ)(hp:∀x,R x->p x<=2*b*W x):let a:=Fq (complete A);let c:=Fq (complete (Rn A R))
    let JA:=a-12*b*LC W A;let JC:=c-12*b*LC W (Rn A R)
    a-c<=2*(JC-JA)-12*((𝔼 x,gate (rv A R x)*p x)-𝔼 x,gate (rv A R x)*gate (complete A x)):=by
   have hh:(𝔼 x,gate (rv A R x)*p x)<=2*b*LC W (rv A R):=by
    unfold LC;rw[mx];apply EE;intro x _;by_cases h:rv A R x
    ·rw[gO h,om,om]
     exact hp x h.2
    ·rw[Go h,zero_mul,zero_mul,mul_zero]
   dsimp only
   rw[(show LC W A=LC W (Rn A R)+LC W (rv A R) from by
    unfold LC;rw[←ED];apply ec rfl;intro x _
    by_cases hp:R x<;>simp only[Rn,rv,hp,not_true,not_false_eq_true,and_false,and_true,Go (not_false),zero_mul,za,add_zero])]
   linarith only[loB A R,hh]
  have dlt(A R:(∀n,Ω n->Prop))(n):diff (gh (el A)) (gh (el (meet A (oM R)))) n=Fq (complete (A n))-Fq (complete (Rn (A n) (R n))):=by
   unfold Fq;rw[←Ed];exact ec rfl fun x _=>Ao (sub_nonneg.2 (GM ((fun h i=>(h i).1))))
  intro π W K b hi hW hK hb hbK
  obtain ⟨project,invariant,ortho,_⟩:=finiteProjection Ω
  have hu:=obU hW hK hb hbK;let⟨A,hA⟩:=opE π hu;let f:=gh (el A);have hf:BD f 1:=lh (el A)
  let⟨ν,_,hp⟩:=project (f:=f) hf π;let p:=fun n=>Sh π f (ν n) n
  have hp0 (n x):0<=p n x:=HN (π n) (ν n) (fun _=>gA _) x;have hp1:=fun n=>avg hf zl π (ν n) n
  have hv:=subInv (f:=p) (g:=fun n x=>b*W n x) (invariant (π:=π) (f:=f) (g:=p) hp hf) (scale hi b);let⟨r,hr,hR⟩:=threshold (π:=π) (f:=fun n x=>p n x-b*W n x) hv hb;let R:=fun n x=>p n x-b*W n x<r n
  have hRp (n x)(h:R n x):p n x<=2*b*W n x:=by
   change p n x-b*W n x<r n at h
   linarith only[h,(hr n).2,lR hb.le (hW n x)]
  have he:NR f (gh (el (meet A (oM R)))):=by
    let C:=meet A (oM R);let D:=meet A R;let J:=oj W b
    have ht:=ortho (f:=f) (g:=p) (z:=gh D) hp hf (lh D) (interStable hA.1 hR);have he:=((upperLim hu C).sub (upperLim hu A)).cm 2|>.sub (ht.cm 12)
    have hsup:=hA.2 C (interStable hA.1 (compStable hR));apply ofSmall;intro ε hε
    have he':2*(limit (eval J C)-limit (eval J A))-12*0<ε:=by linarith only[hsup,hε]
    filter_upwards[(TO.1 he).2 _ he'] with n hn;unfold f;rw[dlt A R n];exact(DE (A n) (R n) (W n) (p n) b (hRp n)).t hn.le
  refine⟨meet A (oM R),p,interStable hA.1 (compStable hR),hp1,hp0,moveLeft (f:=f) (g:=p) (h:=gh (el (meet A (oM R)))) hp he,?_,?_⟩
  ·change 1/2<=limit (mean (gh (el (meet A (oM R)))));rw[←equalMean (u:=f) (v:=gh (el (meet A (oM R)))) he hf (lh _)]
   have hu:=obU hW hK hb hbK;let B:(∀n,Ω n->Prop):=fun _ _=>True
   have hB (n):1/2<=eval (oj W b) B n:=by
    have hu':=(mulL ((lCL (hW n) (B n)).t (hK n))
     (by positivity)).t hbK
    have he:Fq (complete (B n))=1:=by
     have hh (x):gate (complete (B n) x)=1:=gO (fun _=>trivial)
     simp only[Fq,hh,eK]
    unfold eval oj;rw[he];linarith only[hu']
   apply(gf (upperLim hu B) (.fa hB)).t;apply(hA.2 B (allStable π)).t
   exact LO (upperLim hu A) (lm (lh _))
    (fun n=>sub_le_self _ (mN (by positivity) (lCN (hW n) _)))
  ·intro n x hx
   have hh:=lN hx.2;linarith only[hh,(hr n).1]
end Planar
end
section
open MvPolynomial Finset Filter Topology FL FL.FR.Ay FL.FR.Sw
open scoped Classical Pointwise
namespace Planar
universe u
/- Polynomial restrictions and stability on samples dense in each
vertical fibre. The quadratic test uses three independent copies
of the space of degree-four functions. -/
set_option maxHeartbeats 1300000 in
lemma evaluations(T:Type u)(σ:Type*) :
  let EO{T:Type u}(x:T->σ->R)(D:N):Submodule R (T->R):=(restrictTotalDegree σ R D).map (LinearMap.pi fun t=>(aeval (x t)).toLinearMap)
  let joinPoint(x y:σ->R)(u:R):σ->R:=x+u•(y-x)
  let two(x y:T->σ->R)(d:N):=EO x d*EO y d
  let SO(x:T->σ->R)(I:Finset T)(h:T->R):Prop:=∀f g k:T->R,f∈EO x 4->g∈EO x 4->k∈EO x 4->
    (∀i∈I,f i+h i*g i+(h i)^2*k i=0)->f=0∧g=0∧k=0
  (∀(x:T->σ->R)(V:N->Submodule R (T->R))(D:N),
   1∈V 0->Monotone V->(∀n<D,∀i,∀f∈V n,f*(fun t=>x t i)∈V (n+1))->EO x D<=V D) ∧
  (∀(x y:T->σ->R)(p:(MvPolynomial σ R))(b:N),p.totalDegree<=b->
   ∃a:N->T->R,(∀i,a i∈two x y b)∧∀t u,eval (joinPoint (x t) (y t) u) p=∑i∈range (b+1),a i t*u^i) ∧
  (∀[Fintype σ](x:T->σ->ℝ)(I:N->Finset T)(h:N->T->ℝ),
   (∀i,∀t:ℝ,|t|<1->∀ε:ℝ,0<ε->∀ᶠ n in (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ),∃l∈I n,dist (x l) (x i)<ε∧|h n l-t|<ε)->
    ∀ᶠ n in (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ),SO x (I n) (h n)) := by
  intro EO joinPoint two SO
  have mE{T:Type u}{x}{D:N}{f:T->R}:f∈EO x D↔∃p:(MvPolynomial σ R),p.totalDegree<=D∧(fun t=>eval (x t) p)=f:=by simp[EO,Submodule.mem_map,mem_restrictTotalDegree,funext_iff,LinearMap.pi_apply,AlgHom.toLinearMap_apply,aeval_eq_eval]
  have eM(x:T->σ->R){D E}(h:D<=E):EO x D<=EO x E:=by
   intro f hf;obtain⟨p,hp,rfl⟩:=mE.1 hf
   exact mE.2 ⟨p,hp.t h,rfl⟩
  have eo(x:T->σ->R)(D):(1:T->R)∈EO x D:=mE.2 ⟨1,by simp,funext fun _=>map_one _⟩
  have EC(x:T->σ->R)(i):(fun t=>x t i)∈EO x 1:=mE.2 ⟨X i,(by simp),(by simp)⟩
  have eO(x:T->σ->R)(D E):EO x D*EO x E<=EO x (D+E):=by
   apply Submodule.mul_le.2;intro f hf g hg
   obtain⟨p,hp,rfl⟩:=mE.1 hf;obtain⟨q,hq,rfl⟩:=mE.1 hg
   exact mE.2 ⟨p*q,(totalDegree_mul p q).t (aa hp hq),funext (by simp)⟩
  have eOL{T:Type u}(x:T->σ->R)(V)(D:N)(h1:1∈V 0)(hmono:Monotone V)(hmul:∀n<D,∀i,∀f∈V n,f*(fun t=>x t i)∈V (n+1)):EO x D<=V D:=by
   let P (p:(MvPolynomial σ R)):=p.totalDegree<=D->(fun t=>eval (x t) p)∈V p.totalDegree
   have hm (p:(MvPolynomial σ R))(i:σ)(hp:P p):P (p*X i):=by
    intro hd;by_cases hz:p=0
    ·simp[hz];exact (V 0).zero_mem
    have he:=totalDegree_mul_of_isDomain hz (X_ne_zero i);rw[totalDegree_X] at he;rw[he] at hd⊢
    simp[map_mul,eval_X];exact hmul _ hd i _ (hp (Nat.le_of_succ_le hd))
   intro f hf;obtain⟨p,hp,rfl⟩:=mE.1 hf
   have he:(fun t=>eval (x t) p)=∑a∈p.support,fun t=>eval (x t) (monomial a (coeff a p)):=by
    funext t
    conv_lhs=>rw[p.as_sum]
    rw[map_sum,sY]
   rw[he];refine(V D).sum_mem fun a ha=>?_
   have hd:=(totalDegree_monomial_le a (coeff a p)).t ((le_totalDegree ha).t hp)
   exact hmono hd (MvPolynomial.induction_on_monomial (motive:=P) (by
    intro c _;simp[totalDegree_C,eval_C]
    have he:(fun _:T=>c)=c•(1:T->R):=by ext;simp
    rw[he];exact(V 0).smul_mem c h1) hm a (coeff a p) hd)
  have twM(x y:T->σ->R):Monotone (two x y):=fun _ _ h=>sMM (eM x h) (eM y h)
  have two_mul(x y:T->σ->R)(d e):two x y d*two x y e<=two x y (d+e):=by
   unfold two;rw[mul_mul_mul_comm]
   exact sMM (eO ..) (eO ..)
  have tX(x y:T->σ->R)(i):(fun t=>x t i)∈two x y 1:=by simpa[two,mo] using Submodule.mul_mem_mul (EC x i) (eo y 1)
  let eX(x y:T->σ->R)(d:N):Submodule R (T×R->R)  :={
   carrier:={f|∃a:N->T->R,(∀i,a i∈two x y d)∧∀t u,f (t,u)=∑i∈range (d+1),a i t*u^i}
   zero_mem':=⟨fun _=>0,fun _=>Submodule.zero_mem _,by simp⟩
   add_mem':=by
    rintro f g ⟨a,ha,ha'⟩⟨b,hb,hb'⟩
    exact⟨fun i=>a i+b i,fun i=>Submodule.add_mem _ (ha i) (hb i),by simp[ha',hb',AM,Sa]⟩
   smul_mem':=by
    rintro r f ⟨a,ha,ha'⟩
    exact⟨fun i=>r•a i,fun i=>Submodule.smul_mem _ r (ha i),by simp[ha',Mu,mA]⟩}
  have exO(x y:T->σ->R):1∈eX x y 0:=⟨fun _=>1,fun _=>(by
   simpa only[two,om] using Submodule.mul_mem_mul (eo x 0) (eo y 0)),by simp⟩
  have EM(x y:T->σ->R):Monotone (eX x y):=by
   apply monotone_nat_of_le_succ;rintro d f ⟨a,ha,he⟩
   let b (i:N):=if i<d+1 then a i else 0;refine⟨b,fun i=>?_,fun t u=>?_⟩
   ·unfold b
    split
    ·exact twM x y (Nat.le_succ d) (ha _)
    ·simp
   rw[sum_range_succ,he];have hb:b (d+1)=0:=iG (by omega);rw[hb,Pi.zero_apply,zero_mul,add_zero];apply Sc rfl
   intro i hi;rw[show b i=a i from ip (mem_range.1 hi)]
  have exF(x y:T->σ->R)(p:(MvPolynomial σ R))(b)(hp:p.totalDegree<=b):∃a:N->T->R,(∀i,a i∈two x y b)∧∀t u,eval (joinPoint (x t) (y t) u) p=∑i∈range (b+1),a i t*u^i:=by
   let g (w:T×R):=joinPoint (x w.1) (y w.1) w.2
   exact eOL g (eX x y) b (exO x y) (EM x y)
    (fun n _=>(fun j f hf=>by
     let⟨a,ha,he⟩:=hf;let b (i:N):=if i<n+1 then a i*(fun t=>x t j) else 0
     let c (i:N):=if i=0 then 0 else a (i-1)*(fun t=>y t j-x t j)
     refine⟨fun i=>b i+c i,fun i=>(two x y _).add_mem ?_ ?_,fun t u=>?_⟩
     ·unfold b
      split
      ·exact two_mul x y n 1 (Submodule.mul_mem_mul (ha _) (tX x y j))
      ·simp
     ·unfold c
      split
      ·simp
      ·exact two_mul x y n 1 (Submodule.mul_mem_mul (ha _) (by
       apply(two x y 1).sub_mem _ (tX x y j)
       simpa[two,om] using Submodule.mul_mem_mul (eo x 1) (EC y j)))
     change f (t,u)*(x t j+u*(y t j-x t j))=_;rw[he,MD,SM,SM];simp only[Pi.add_apply,AM,Sa];congr 1
     ·rw[sum_range_succ (f:=fun i=>b i t*u^i)]
      simp only[b,lt_self_iff_false,if_false,Pi.zero_apply,zero_mul,add_zero];apply Sc rfl;intro i hi
      rw[ip (mem_range.1 hi),Pi.mul_apply];ring
     ·rw[sum_range_succ' (f:=fun i=>c i t*u^i)]
      simp only[c,add_eq_zero,Oz,and_false,if_false,add_tsub_cancel_right,if_true,Pi.zero_apply,zero_mul,add_zero,Pi.mul_apply,pw]
      apply Sc rfl;intro i hi;ring)) (mE.2 ⟨p,hp,rfl⟩)
  have stab:∀[Fintype σ](x:T->σ->ℝ)(I:N->Finset T)(h:N->T->ℝ)(hd:∀i,∀t:ℝ,|t|<1->∀ε:ℝ,0<ε->∀ᶠ n in (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ),∃l∈I n,dist (x l) (x i)<ε∧|h n l-t|<ε),∀ᶠ n in (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ),SO x (I n) (h n):=by
   intro inst x I h hd
   let T0:Set ((σ->ℝ)×ℝ):={y|∃i,y.1=x i∧|y.2|<1};let W (n:N):Set ((σ->ℝ)×ℝ):={y|∃i∈I n,y=(x i,h n i)}
   have hm:∀y∈T0,∀ε:ℝ,0<ε->∀ᶠ n in (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ),∃z∈W n,dist z y<ε:=by
    rintro⟨y,t⟩⟨i,rfl,ht⟩ ε he
    filter_upwards[hd i t ht ε he] with n hn;obtain⟨l,hl,hx,ht'⟩:=hn
    exact⟨(x l,h n l),⟨l,hl,rfl⟩,by rw[Prod.dist_eq,Dq];exact max_lt hx ht'⟩
   obtain⟨b,E,f,hf,hs,he⟩:∃(n:N)(E:(Fin n->ℝ)≃ₗ[ℝ] ↥(EO x 4))(f:(Fin n->ℝ)->(σ->ℝ)->ℝ),Continuous (fun z:(Fin n->ℝ)×(σ->ℝ)=>f z.1 z.2)∧(∀(c:ℝ) a y,f (c•a) y=c*f a y)∧∀a i,f a (x i)=(E a).1 i:=by
    let V:=EO x 4
    let _:Module.Finite ℝ V:=by unfold V EO;exact Module.Finite.map _ _
    let n:=Module.finrank ℝ V;let B:=Module.finBasis ℝ V
    have hh (i:Fin n):∃p:(MvPolynomial σ R),(fun t=>MvPolynomial.eval (x t) p)=(B i).1:=by
     obtain⟨p,_,h⟩:=mE.1 (B i).2
     exact⟨p,h⟩
    choose p hp using hh;let f:=fun(a:Fin n->ℝ)(y:σ->ℝ)=>∑i,a i*MvPolynomial.eval y (p i)
    refine⟨n,B.equivFun.symm,f,?_,?_,?_⟩
    ·exact continuous_finsetSum _ (fun i _=>((nY i).cp continuous_fst).mul
       ((MvPolynomial.continuous_eval (p i)).cp continuous_snd))
    ·intro c a y
     simp only[f,Pi.smul_apply,sQ,mA,Mu]
    intro a t;rw[B.equivFun_symm_apply,Submodule.coe_sum,sY];refine Sc rfl fun i _=>?_
    rw[Submodule.coe_smul_of_tower,Pi.smul_apply,sQ];rw[←hp i]
   let F (a:Fin 3->Fin b->ℝ)(y:(σ->ℝ)×ℝ):=f (a 0) y.1+y.2*f (a 1) y.1+y.2^2*f (a 2) y.1
   have hc:Continuous (fun z:(Fin 3->Fin b->ℝ)×((σ->ℝ)×ℝ)=>F z.1 z.2):=by fun_prop
   have hl (c:ℝ)(a:Fin 3->Fin b->ℝ)(y:(σ->ℝ)×ℝ):F (c•a) y=c*F a y:=by simp only[F,Pi.smul_apply,hs];ring
   have ht (a:Fin 3->Fin b->ℝ)(ha:∀y∈T0,F a y=0):a=0:=by
    have hu (i:T):(E (a 0)).1 i=0∧(E (a 1)).1 i=0∧(E (a 2)).1 i=0:=by
     apply qdC;intro t ht
     simpa only[F,he] using ha (x i,t) ⟨i,rfl,ht⟩
    funext j;apply E.injective;rw[Pi.zero_apply,map_zero];apply Subtype.ext;funext i;fin_cases j
    ·exact(hu i).1
    ·exact(hu i).2.1
    ·exact(hu i).2.2
   filter_upwards[(show ∀ᶠ n in (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ),∀a,(∀x∈W n,F a x=0)->a=0 from by
    let E:=Fin 3 → Fin b → ℝ;by_contra hn
    have hh:∀ᶠ n in (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ),∃a:E,(∀x∈W n,F a x=0)∧‖a‖=1:=by
     filter_upwards[Ultrafilter.eventually_not.2 hn] with n he;push Not at he;have⟨a,ha,ha'⟩:=he
     exact⟨‖a‖⁻¹•a,fun x hx=>by rw[hl,ha x hx,mul_zero],by rw[nr,na,ao (by positivity:0<‖a‖⁻¹),inv_mul_cancel₀ (norm_ne_zero_iff.2 ha')]⟩
    let R (n:N)(a:E):=(∀x∈W n,F a x=0)∧‖a‖=1;let a:=fun n=>if h:∃a,R n a then h.choose else 0
    have ha:∀ᶠ n in (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ),R n (a n):=by filter_upwards[hh] with n hn;unfold a;rw[dif_pos hn];exact hn.choose_spec
    have⟨b,hb,hb'⟩:=(isCompact_sphere (0:E) 1).ultrafilter_le_nhds
     ((Ultrafilter.of (aT:Filter N)).map a)
     (le_principal_iff.2 (ha.m fun _ h=>mem_sphere_zero_iff_norm.2 h.2))
    have hb0:Filter.Tendsto a (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ) (𝓝 b):=hb'
    have he:b=0:=by
     apply ht;intro x hx;by_contra hn
     have hu:{z:E×((σ → ℝ) × ℝ)|F z.1 z.2≠0}∈𝓝 (b,x):=(isOpen_ne_fun hc Cc).mem_nhds hn
     have⟨A,hA,B,hB,h⟩:=mem_nhds_prod_iff.1 hu;have⟨ε,hε,hε'⟩:=Metric.mem_nhds_iff.1 hB
     have⟨n,h1,h2,y,hy,hy'⟩:=(ha.and ((hb0.ev hA).and (hm x hx ε hε))).exists
     exact h (show(a n,y)∈A×ˢ B from⟨h2,hε' (Metric.mem_ball.2 hy')⟩) (h1.1 y hy)
    exact zO ((by rw[he,norm_zero]:(0:ℝ)=‖b‖).t
     (mem_sphere_zero_iff_norm.1 hb)))] with n hn
   intro u v w hu hv hw hz;let a:=![E.symm ⟨u,hu⟩,E.symm ⟨v,hv⟩,E.symm ⟨w,hw⟩];have ha0:a 0=E.symm ⟨u,hu⟩:=rfl
   have ha1:a 1=E.symm ⟨v,hv⟩:=rfl;have ha2:a 2=E.symm ⟨w,hw⟩:=rfl
   have ha:a=0:=by apply hn;rintro _ ⟨i,hi,rfl⟩;simp only[F,he,ha0,ha1,ha2,E.apply_symm_apply];exact hz i hi
   have hh (j:Fin 3):(E (a j)).1=0:=by rw[ha,Pi.zero_apply,map_zero];rfl
   simpa only[ha0,ha1,ha2,E.apply_symm_apply] using And.intro (hh 0) (And.intro (hh 1) (hh 2))
  exact ⟨@eOL T,exF,@stab⟩
end Planar
end
section
open Finset Filter Topology FL.FR
open scoped Classical
namespace Planar
/- Double counting in square windows and a covering estimate for
families of curves with bounded variation in the rank coordinates. -/
set_option maxHeartbeats 1300000 in
lemma squareCounts :
  let box(p:(ℤ×ℤ))(k:N):Finset (ℤ×ℤ):=Icc (p.1-k) (p.1+k)×ˢ Icc (p.2-k) (p.2+k)
  let La(h:R)(p:(ℤ×ℤ)):R×R:=(h*p.1,h*p.2)
  let Ga(p q:R×R):R:=|q.1-p.1|+|q.2-p.2|
  let Cp(K:N):=(2*K+1:R)^2
  let IB(X:Finset (ℤ×ℤ))(q:(ℤ×ℤ))(m:ℕ):=X.filter fun z=>z∈box q (2*m)
  (∀{C b:R}{m n:N}{X Y':Finset (ℤ×ℤ)},0< b->0< m->C*(n:R)^2<=#X->
   (∀q∈X,b*(m:R)^2<=#(IB Y' q m))->(C*b/Cp 2)*(n:R)^2<=#Y') ∧
  (∀{b:R}{J m n:N}{X:Finset (ℤ×ℤ)},4<=J->0< m->2*m<=n->X⊆box 0 (3*n)->0< b->
   ∀{ok:(ℤ×ℤ)->Prop},(#((box 0 (J*n)).filter fun q=>¬ok q):R)<=b*(n:R)^2->
   (∀q∈box 0 (J*n),ok q->(#(IB X q m):R)<=b*(m:R)^2)->(#X:R)<=(Cp J+Cp 2)*b*(n:R)^2) ∧
  (∀{h r:R}{S:Finset (ℤ×ℤ)},0< h->(∀p∈S,∀q∈S,Ga (La h p) (La h q)<=r)->#S<=(2*⌈r/h⌉₊+1)^2) ∧
  (∀(n:N)(M h r:R)(tc:R->R×R)(bg:R->R),
   0< n->0< h->(∀x:R,|x|<=1->|bg x|<=M*n)->
   (∀x y:R,|x|<=1->|y|<=1->x<=y->Ga (tc x) (tc y)<=bg y-bg x)->
   ∀T:Finset (ℤ×ℤ),#(T.filter (fun q=>∃x:R,|x|<=1∧Ga (La h q) (tc x)<=r))<=
    (2*⌈M⌉₊+1)*(2*⌈(2*r+1)/h⌉₊+1)^2*n) := by
  intro box La Ga Cp IB
  have mem_box{p q}{k}:q∈box p k↔(p.1-↑k<=q.1∧q.1<=p.1+↑k)∧(p.2-↑k<=q.2∧q.2<=p.2+↑k):=by simp[box,mm,mem_Icc]
  have mX{p q}{k}:p∈box q k↔q∈box p k:=by rw[mem_box,mem_box];omega
  have ma{p q r}{j k}(h:p∈box q j)(h':q∈box r k):p∈box r (j+k):=by rw[mem_box] at h h'⊢;omega
  have bm{p}{j k}(h:j<=k):box p j⊆box p k:=by intro q hq;rw[mem_box] at hq⊢;omega
  have card_box(p)(k):#(box p k)=(2*k+1)^2:=by unfold box;rw[Cr,Int.card_Icc,Int.card_Icc,sq];congr 1<;>omega
  let gate(p:Prop):R:=if p then 1 else 0
  have gs(A:(ℤ×ℤ)->Prop)(X:Finset (ℤ×ℤ)):∑x∈X,gate (A x)=(#(X.filter A):R):=by unfold gate;simp
  have aP(K):0<Cp K:=by unfold Cp;positivity
  have bX(K){R}(hR:0<R)(q):(#(box q (K*R)):ℝ)<=Cp K*(R:ℝ)^2:=by
   unfold Cp;rw[card_box,←mw];push_cast
   apply Pw (by positivity);linarith only[show(1:ℝ)<=R by exact_mod_cast hR]
  have iw(X Y:Finset (ℤ×ℤ))(m):∑q∈X,(#(IB Y q m):ℝ)=∑z∈Y,(#(IB X z m):ℝ):=by
   have he (S:Finset (ℤ×ℤ))(q:(ℤ×ℤ)):(#(IB S q m):ℝ)=∑z∈S,gate (z∈box q (2*m)):=by
    rw[gs]
    have he:IB S q m=@Finset.filter (ℤ×ℤ) (fun z=>z∈box q (2*m))
      (fun _=>Classical.propDecidable _) S:=by ext;simp[IB]
    rw[he]
   simp[he];rw[sum_comm];apply Sc rfl;intro z _;exact Sc rfl fun q _=>cA gate (propext mX)
  have IL{m:N}(X)(q)(hm:0< m):(#(IB X q m):ℝ)<=Cp 2*(m:ℝ)^2:=Ln (Cl.2 (CL (fun _ hz=>(mf.1 hz).2)))
    (bX 2 hm q)
  have lower{C b:R}{m n:N}{X Y':Finset (ℤ×ℤ)}(hb:0<b)(hm:0< m)(hx:C*(n:ℝ)^2<=#X)(hy:∀q∈X,b*(m:ℝ)^2<=#(IB Y' q m)):(C*b/Cp 2)*(n:ℝ)^2<=#Y':=by
   have hh:=su hy;rw[sK,nE,iw] at hh
   have hc:=(mulR hx (by positivity:0<=b*(m:ℝ)^2)).t
    (hh.t (su (fun z _=>IL X z hm)))
   rw[sK,nE] at hc;rw[dm,Di (aP _)];apply lr _ (by positivity:0<(m:ℝ)^2);linarith only[hc]
  have upper{b:R}{J m n:N}{X:Finset (ℤ×ℤ)}(hj:4<=J)(hm:0< m)(hm':2*m<=n)(hx:X⊆box 0 (3*n))(hb:0<b){ok:(ℤ×ℤ)->Prop}(ho:(#((box 0 (J*n)).filter fun q=>¬ok q):ℝ)<=b*(n:ℝ)^2)(hy:∀q∈box 0 (J*n),ok q->(#(IB X q m):ℝ)<=b*(m:ℝ)^2):(#X:ℝ)<=(Cp J+Cp 2)*b*(n:ℝ)^2:=by
   have hn:0<n:=by omega
   have hh:=su (s:=X) fun z hz=>(show (m:ℝ)^2<=(#(IB (box 0 (J*n)) z m):ℝ) from by
    apply Ln _ (Cl.2 (CL (by
     intro q hq;refine mf.2 ⟨?_,hq⟩
     exact bm ((show 2*m+3*n<=4*n by omega).t
      (NM _ hj)) (ma hq (hx hz)))))
    rw[card_box];push_cast;gcongr;linarith only[show 0<=(m:R) from CN _])
   rw[sK,nE,iw] at hh
   have hs (q)(hq:q∈box 0 (J*n)):(#(IB X q m):ℝ)<=b*(m:ℝ)^2+(if ¬ok q then Cp 2*(m:ℝ)^2 else 0):=by
    by_cases h:ok q
    ·simpa[h] using hy q hq h
    rw[ip h];exact(IL X q hm).t (aD (by positivity))
   have hu:=hh.t (su hs);rw[Sa,←sf,sK,sK,nE,nE] at hu;apply lr _ (by positivity:0<(m:ℝ)^2)
   linarith only[hu,(mulR (bX J hn 0) (by positivity:0<=b*(m:ℝ)^2)),(mulR ho (mN (aP 2).le (sN (m:ℝ))))]
  have GC(p q):Ga p q=Ga q p:=by unfold Ga;rw[aC q.1,aC q.2]
  have ga(p q r):Ga p r<=Ga p q+Ga q r:=by unfold Ga;linarith only[aL r.1 q.1 p.1,aL r.2 q.2 p.2]
  have gF(p q):|q.1-p.1|<=Ga p q:=AR (An _)
  have gS(p q):|q.2-p.2|<=Ga p q:=aD (An _)
  have BO{h}(hh:0<h){p q}{r}
    (hn:Ga (La h p) (La h q)<=r):q∈box p ⌈r/h⌉₊:=by
   have aux (i j:ℤ)(he:|h*j-h*i|<=r):i-(⌈r/h⌉₊:ℤ)<=j∧j<=i+(⌈r/h⌉₊:ℤ):=by
    rw[←Ml,Am,ao hh] at he
    let⟨h₁,h₂⟩:=abs_le.1 (((le_div_iff₀' hh).2 he).t (lC _))
    exact⟨by exact_mod_cast(show(i:R)-↑⌈r/h⌉₊<=↑j by linarith),by exact_mod_cast(show(j:R)<=↑i+↑⌈r/h⌉₊ by linarith)⟩
   exact mem_box.2 ⟨aux _ _ ((gF _ _).t hn),aux _ _ ((gS _ _).t hn)⟩
  have cOD{h}(hh:0<h){S:Finset (ℤ×ℤ)}{r:R}(hn:∀p∈S,∀q∈S,Ga (La h p) (La h q)<=r):#S<=(2*⌈r/h⌉₊+1)^2:=by
   rcases S.eq_empty_or_nonempty with he| ⟨p,hp⟩
   ·simp[he]
   ·rw[←card_box p]
    exact CL (fun q hq=>BO hh (hn p hp q hq))
  refine ⟨@lower,@upper,(fun hh hn=>cOD hh hn),?_⟩
  intro n M h r tc bg hn hh bud variation T
  let bn:Finset ℤ:=Icc (-((⌈M⌉₊*n:N):ℤ)) (⌈M⌉₊*n:N)
  have buM {x:R}(hx:|x|<=1):⌊bg x⌋∈bn:=by
   have hb:|bg x|<=((⌈M⌉₊*n:N):R):=by rw[cM];exact (bud x hx).t (mulR (lC _) (CN _))
   let⟨hl,hu⟩:=abs_le.1 hb;unfold bn;rw[mem_Icc,Int.le_floor];refine⟨by push_cast at*;exact hl,?_⟩
   exact_mod_cast ((Int.floor_le _).t hu)
  have caB:#bn<=(2*⌈M⌉₊+1)*n:=by unfold bn;rw[Int.card_Icc,AM,om,mA];omega
  let near(b:ℤ)(q:(ℤ×ℤ)):Prop:=∃x:R,|x|<=1∧Ga (La h q) (tc x)<=r∧⌊bg x⌋=b
  have smB{x y:R}(hx:|x|<=1)(hy:|y|<=1)(he:⌊bg x⌋=⌊bg y⌋):Ga (tc x) (tc y)<=1:=by
   rcases la x y with hxy|hyx
   ·exact(variation _ _ hx hy hxy).t ((LA _).t (fc he).le)
   ·rw[GC]
    exact(variation _ _ hy hx hyx).t ((LA _).t (fc he.s).le)
  have hs:T.filter (fun q=>∃x:R,|x|<=1∧Ga (La h q) (tc x)<=r)⊆bn.biUnion fun b=>T.filter (near b):=by
   intro q hq
   let⟨hq,x,hx,hg⟩:=mf.1 hq;exact mem_biUnion.2 ⟨_,buM hx,mf.2 ⟨hq,x,hx,hg,rfl⟩⟩
  apply(CL hs).t;apply card_biUnion_le.trans
  calc
   _<=∑ _b∈bn,(2*⌈(2*r+1)/h⌉₊+1)^2:=by
    apply su;intro b _;apply cOD hh;intro p hp q hq
    exact(by
     let⟨x,hx,h1,he⟩:=(mf.1 hp).2;let⟨y,hy,h2,he'⟩:=(mf.1 hq).2;rw[GC] at h2
     have hb:=smB hx hy (he.t he'.s)
     linarith only[h1,h2,hb,ga (La h p) (tc x) (tc y),ga (La h p) (tc y) (La h q)])
   _<=_:=by rw[sK,sQ];have ht:=NM ((2*⌈(2*r+1)/h⌉₊+1)^2) caB;exact ht.trans_eq (by ring)
end Planar
end
section
open Finset Filter Topology MeasureTheory FL.FR FL.FR.Ay FL.FR.Sw
open scoped Classical BigOperators
namespace Planar
/- Riemann sums and the limiting integral for an array with a
common rectangular mean on a moving sequence of boxes. -/
set_option maxHeartbeats 1350000 in
lemma latticeAverages :
  let box(p:(ℤ×ℤ))(k:N):Finset (ℤ×ℤ):=Icc (p.1-k) (p.1+k)×ˢ Icc (p.2-k) (p.2+k)
  let iR(p:(ℤ×ℤ)):R×R:=((p.1:R),(p.2:R))
  let sn(b:Bool)(i:N):ℤ:=if b then i else-(i:ℤ)
  let Rg(f:ℤ×ℤ->R)(u v:Bool)(i j:N):R:=𝔼 b∈range j,𝔼 a∈range i,f (sn u a,sn v b)
  let RM(f:ℤ×ℤ->R)(c:R):Prop:=∀u v:Bool,∀ε:R,0<ε->∃m:N,∀i≥m,∀j≥m,|Rg f u v i j-c|<ε
  let rf(f:ℤ×ℤ->R)(k:N)(p:ℤ×ℤ):R:=Rg (fun q=>f (q+p)) true true k k
  let Hm(f:ℤ×ℤ->R)(c:R):Prop:=RM f c∧∀ε:R,0<ε->∃k:N,0<k∧∃d:R,|d|<ε∧RM (fun p=>|rf f k p-c|) d
  let dY(j:N):R:=(1/(2:R))^j
  let TH(g:N->(ℤ×ℤ)->R):Prop:=(∀ᶠ j in aT,∀p,0<=g j p)∧∀ᶠ j in aT,∃d:R,|d|<=dY j∧RM (g j) d
  let aM(q:(ℤ×ℤ))(R K:N)(u:(ℤ×ℤ)->ℝ):ℝ:=(∑p∈box q (K*R),u p)/(R:ℝ)^2
  let segment(n:N):=Icc (-(n:ℤ)) n
  let Of{E:Type}[Norm E](f:E->R)(K:R):Prop:=∀x,K<=‖x‖->f x=0
  let Px(q:(ℤ×ℤ))(R:N)(p:(ℤ×ℤ)):(ℝ×ℝ):=(R:ℝ)⁻¹•iR (p-q)
  let Rt(q:(ℤ×ℤ))(R K:N)(u:(ℤ×ℤ)->ℝ)(ψ:(ℝ×ℝ)->ℝ):=aM q R K fun p=>u p*ψ (Px q R p)
  (∀(K R:N)(_:0<R)(f:ℝ->ℝ)(_:Continuous f)(_:∀x,(K:ℝ)<=|x|->f x=0){ε:ℝ}(_:0<=ε)(_:∀x y,|x-y|<=(R:ℝ)⁻¹->|f x-f y|<=ε),|(∑j∈segment (K*R),f (j/(R:ℝ)))/R-∫x,f x|<=(2*K+1:ℝ)*ε) ∧
  (∀(K:N){φ:(ℝ×ℝ)->ℝ}(_:Continuous φ)(_:Of φ K),Filter.Tendsto (fun R:N=>(∑i∈box 0 (K*R),φ ((R:ℝ)⁻¹•iR i))/(R:ℝ)^2)
     aT (𝓝 (∫x,φ x))) ∧
  (∀{p q}{k:N},‖iR (p-q)‖<=k↔p∈box q k) ∧
  (∀{p q}{K R:N}(_:0<R),‖Px q R p‖<=K↔p∈box q (K*R)) ∧
  (∀{ι:Type*}{F:Filter ι}{q:ι->(ℤ×ℤ)}{R:ι->N},Filter.Tendsto R F aT->
   (∀g,TH g->∀b:N->N,∃j:N->N,Filter.Tendsto j aT aT∧Filter.Tendsto (fun n=>(b (j n):ℝ)/n) aT (𝓝 0)∧∀K,Filter.Tendsto (fun i=>aM (q i) (R i) K (g (j (R i)))) F (𝓝 0))->
   ∀{u:(ℤ×ℤ)->ℝ}{c M:ℝ},(∀p,|u p|<=M)->Hm u c->
   ∀{K:N}{ψ:(ℝ×ℝ)->ℝ},Continuous ψ->Of ψ K->Filter.Tendsto (fun i=>Rt (q i) (R i) K u ψ) F (𝓝 (c*(∫x,ψ x)))) := by
  intro box iR sn Rg RM rf Hm dY TH aM segment Of Px Rt
  let Cp(K:N):=(2*K+1:R)^2
  have positive(K):0<Cp K:=by unfold Cp;positivity
  have mem_box{p q}{k}:q∈box p k↔(p.1-↑k<=q.1∧q.1<=p.1+↑k)∧(p.2-↑k<=q.2∧q.2<=p.2+↑k):=by simp[box,mm,mem_Icc]
  have ma{p q r}{j k}(h:p∈box q j)(h':q∈box r k):p∈box r (j+k):=by rw[mem_box] at h h'⊢;omega
  have bm{p}{j k}(h:j<=k):box p j⊆box p k:=by intro q hq;rw[mem_box] at hq⊢;omega
  have mX{p q}{k}:p∈box q k↔q∈box p k:=by rw[mem_box,mem_box];omega
  have card_box(p)(k):#(box p k)=(2*k+1)^2:=by unfold box;rw[Cr,Int.card_Icc,Int.card_Icc,sq];congr 1<;>omega
  have bX(K){R}(hR:0<R)(q):(#(box q (K*R)):ℝ)<=Cp K*(R:ℝ)^2:=by
   unfold Cp;rw[card_box,←mw];push_cast
   apply Pw (by positivity);linarith only[show(1:ℝ)<=R by exact_mod_cast hR]
  have iS(p q):iR (p-q)=iR p-iR q:=by simp[iR]
  have dP(j):0<dY j:=by unfold dY;positivity
  have gM(n):#(segment n)=2*n+1:=by unfold segment;rw[Int.card_Icc];omega
  have seg(n)(f:ℤ->R):∑i∈segment n,f i=∑j∈range (2*n+1),f (j-(n:ℤ)):=by
   symm
   refine sum_bij (fun j _=>(j:ℤ)-n) ?_ ?_ ?_ (fun _ _=>rfl)
   ·intro j hj
    unfold segment;rw[mem_Icc];grind
   ·simp
   ·intro i hi
    unfold segment at hi;rw[mem_Icc] at hi;exact⟨(i+n).toNat,(by grind),by omega⟩
  have qr(K R:N)(hR:0<R)(f:ℝ->ℝ)(hf:Continuous f)(hs:∀x,(K:ℝ)<=|x|->f x=0){ε:ℝ}(hε:0<=ε)(he:∀x y,|x-y|<=(R:ℝ)⁻¹->|f x-f y|<=ε):|(∑j∈segment (K*R),f (j/(R:ℝ)))/R-∫x,f x|<=(2*K+1:ℝ)*ε:=by
   let a:=fun j:N=>((j:ℝ)-↑(K*R:N))/R;let n:=2*(K*R)+1;have ha:a 0<=-(K:ℝ):=by simp[a,neg_div,hR.ne']
   have hb:(K:ℝ)<=a n:=by unfold a n;rw[Li (by positivity:0<(R:ℝ))];push_cast;linarith only[show 1<=(R:ℝ) by exact_mod_cast hR]
   have hi:=intervalIntegral.sum_integral_adjacent_intervals (f:=f) (μ:=volume)
    (a:=a) (n:=n) (fun k _=>hf.intervalIntegrable _ _)
   rw[ie (CN K) ha hb hs] at hi;rw[seg,←hi,sum_div];simp only[Int.cast_sub,Int.cast_natCast]
   change|(∑j∈range n,f (a j)/R)-_|<=_;rw[←Sd];apply(AB _ _).t;apply Ln (b:=∑ _j∈range n,ε*(R:ℝ)⁻¹)
   ·refine su fun j _=>?_
    have hj:a (j+1)-a j=(R:ℝ)⁻¹:=by unfold a;push_cast;ring
    have hab:=sub_nonneg.1 (hj.s ▸ inv_nonneg.2 (CN _))
    have hc:f (a j)/R=∫ _x in a j..a (j+1),f (a j):=by rw[intervalIntegral.integral_const,hj,sQ,DQ,Mc]
    rw[hc,←intervalIntegral.integral_sub (by simp) (hf.intervalIntegrable _ _),←na]
    have hb':|a (j+1)-a j|=(R:ℝ)⁻¹:=by rw[hj,Ao (by positivity)]
    conv_rhs=>rw[←hb']
    apply intervalIntegral.norm_integral_le_of_norm_le_const;intro x hx;rw[Set.uIoc_of_le hab] at hx;rw[na]
    apply he;rw[abs_of_nonpos (sub_nonpos.2 hx.1.le),←hj];linarith only[hx.2]
   ·rw[sK,Cd,nE,Mc ε,←mA]
    apply mulR _ hε;rw[←DQ,Di (by positivity:0<(R:ℝ))];unfold n;push_cast
    linarith only[show(1:ℝ)<=R by exact_mod_cast hR]
  have compact{E}[NA E][ProperSpace E]{f:E->R}{K:R}(h:Of f K):HasCompactSupport f:=by
   apply HasCompactSupport.of_support_subset_isCompact (iC (0:E) K);intro x hx;rw[mB,dz]
   exact lN fun h'=>hx (h x h'.le)
  have bounded{E}[NA E][ProperSpace E]{f:E->R}{K:R}(h:Of f K)(hf:Continuous f):∃B:R,0<B∧∀x,|f x|<=B:=by
   let⟨B,hB⟩:=(iC (0:E) K).exists_bound_of_continuousOn hf.continuousOn;refine⟨max 1 B,(by simp),fun x=>?_⟩
   rcases la ‖x‖ K with hx|hx
   ·rw[←na];exact (hB x (by rwa[mB,dz])).t (lX _ _)
   rw[h x hx,aZ];simp
  have slice{f:(ℝ×ℝ)->R}{K}(h:Of f K)(x y)(hy:K<=|y|):f (x,y)=0:=by apply h;simp_all
  have qB(K R:N)(hR:0<R)(f:(ℝ×ℝ)->ℝ)(hf:Continuous f)(hs:Of f K){ε:ℝ}(hε:0<=ε)(he:∀x y,dist x y<=(R:ℝ)⁻¹->|f x-f y|<=ε):|(∑i∈box 0 (K*R),f ((R:ℝ)⁻¹•iR i))/(R:ℝ)^2-∫x,f x|<=(2*K+1:ℝ)^2*ε+(2*K+1:ℝ)*(ε*(2*K)):=by
   let g (x:ℝ):=∫y,f (x,y);have hc (x:ℝ):Continuous (fun y=>f (x,y)):=hf.cp (continuous_const.prodMk continuous_id)
   have hm {x z b:ℝ}(hb:∀y,|f (x,y)-f (z,y)|<=b):|g x-g z|<=b*(2*K):=ID (CN K) (hc x) (hc z) (slice hs x) (slice hs z) hb
   have hg:Continuous g:=by
    refine continuous_iff_continuousAt.2 fun x=>Metric.continuousAt_iff.2 fun η hη=>?_
    let b:=η/(2*K+1);have hb:0<b:=by unfold b;positivity
    obtain⟨δ,hδ,hd⟩:=Metric.uniformContinuous_iff.1
     ((compact hs).uniformContinuous_of_continuous hf) b hb
    refine⟨δ,hδ,fun z hz=>?_⟩;rw[Dq];apply LL (hm (b:=b) ?_)
    ·have h:b*(2*K+1)=η:=divC _ (by positivity)
     linarith only[h,hb]
    intro y;rw[←Dq];exact(hd (by simpa only[Prod.dist_eq,dist_self,max_lt_iff] using And.intro hz hδ)).le
   have hg' (x:ℝ)(hx:(K:ℝ)<=|x|):g x=0:=by
    have hh (y:ℝ):f (x,y)=0:=hs _ (by rw[Prod.norm_def];exact le_max_of_le_left (na x ▸ hx))
    simp[g,hh]
   have hg'' (x z:ℝ)(hx:|x-z|<=(R:ℝ)⁻¹):|g x-g z|<=ε*(2*K):=by
    apply hm;intro y
    exact he _ _ (by rw[Prod.dist_eq,max_le_iff,dist_self,Dq];exact⟨hx,by positivity⟩)
   have ht:=qr K R hR g hg hg' (by positivity) hg'';have hu:(∫x,f x)=∫x,g x:=integral_prod f (hf.icp (compact hs))
   rw[hu];apply Ln (aL _ _ _);refine Aa ?_ ht;let S:=segment (K*R)
   have hbox:box 0 (K*R)=S×ˢ S:=by simp[S,box,segment]
   rw[hbox,sum_product,sq (R:ℝ),←div_div,←SD,av,ao (by positivity:0<(R:ℝ))];rw[sum_div]
   refine(dd (SE S _ _ ((2*K+1:ℝ)*ε) ?_) (CN _)).t ?_
   ·intro j _
    have hj:=qr K R hR _ (hc (j/(R:ℝ))) (slice hs _) hε
     (fun x y h=>he _ _ (by rw[Prod.dist_eq,max_le_iff,dist_self,Dq];exact⟨by positivity,h⟩))
    simpa only[g,iR,Prod.smul_mk,sQ,div_eq_inv_mul,S] using hj
   ·rw[Di (by positivity:0<(R:ℝ))]
    have h:(#S:ℝ)<=(2*K+1:ℝ)*R:=by unfold S;rw[gM];push_cast;linarith only[show(1:ℝ)<=R by exact_mod_cast hR]
    exact(mulR h (by positivity:0<=(2*K+1:ℝ)*ε)).tq (by ring)
  have qL(K:N){φ:(ℝ×ℝ)->ℝ}(hf:Continuous φ)(hs:Of φ K):Filter.Tendsto (fun R:N=>(∑i∈box 0 (K*R),φ ((R:ℝ)⁻¹•iR i))/(R:ℝ)^2)
     aT (𝓝 (∫x,φ x)):=by
   refine Ci Tc ((2*K+1:ℝ)^2+(2*K+1:ℝ)*(2*K)) fun ε hε=>?_
   filter_upwards[eg 0,(show ∀ᶠ n:N in aT,∀x y,dist x y<=(n:ℝ)⁻¹->|φ x-φ y|<=ε from by
    let⟨η,hη,hη'⟩:=Metric.uniformContinuous_iff.1
     ((compact hs).uniformContinuous_of_continuous hf) ε hε
    filter_upwards[iN.ev (gx hη)] with n hn;intro x y hxy;rw[←Dq];exact (hη' (hxy.tl hn)).le)] with n hn he
   exact(qB K n hn φ hf hs hε.le he).tq (by ring)
  have il{p q}{k:N}:‖iR (p-q)‖<=k↔p∈box q k:=by
   simp only[mem_box,iR,Prod.fst_sub,Prod.snd_sub,Prod.norm_def,max_le_iff,na,abs_le,Int.cast_sub];constructor
   ·intro h
    suffices((q.1:R)-k<=p.1∧(p.1:R)<=q.1+(k:R))∧((q.2:R)-k<=p.2∧(p.2:R)<=q.2+(k:R)) by exact_mod_cast this
    grind
   ·intro h
    have hh:((q.1:R)-k<=p.1∧(p.1:R)<=q.1+(k:R))∧((q.2:R)-k<=p.2∧(p.2:R)<=q.2+(k:R)):=by exact_mod_cast h
    grind
  have PX{p q}{K R:N}(hR:0<R):‖Px q R p‖<=K↔p∈box q (K*R):=by unfold Px;rw[nr,na,Ao (by positivity:0<=(R:ℝ)⁻¹),←div_eq_inv_mul,Di (by positivity:0<(R:ℝ)),←cM,il]
  have HM(t q)(n)(f:(ℤ×ℤ)->R):∑p∈box q n,f (t+p)=∑p∈box (t+q) n,f p:=by
   refine sum_bij' (fun p _=>t+p) (fun p _=>p-t) ?_ ?_ ?_ ?_ (fun _ _=>rfl)
   ·intro p hp
    simp[mem_box,Prod.fst_add,Prod.snd_add] at hp⊢;omega
   ·intro p hp
    simp[mem_box,Prod.fst_add,Prod.snd_add,Prod.fst_sub,Prod.snd_sub] at hp⊢;omega
   ·simp
   ·simp
  have raSh(q t)(R K)(u)(ψ):Rt q R K (fun p=>u (t+p)) ψ=Rt (t+q) R K u ψ:=by
   unfold Rt aM;rw[←HM]
   simp[Px,add_sub_add_left_eq_sub]
  have Rx{q:(ℤ×ℤ)}{R K:N}(hR:0<R)(u){ψ:(ℝ×ℝ)->ℝ}(hψ:Of ψ K)(S)(hs:box q (K*R)⊆S):Rt q R K u ψ=(∑p∈S,u p*ψ (Px q R p))/(R:ℝ)^2:=by
   unfold Rt aM;rw[sum_subset hs];intro p _ hp;rw[hψ _ (le_of_not_ge (mt (PX hR).1 hp)),mul_zero]
  have rstr{q t:(ℤ×ℤ)}{R k K:N}(hR:0<R)(hk:k<=R)(ht:t∈box 0 k){u}{M:ℝ}(hu:∀p,|u p|<=M){ψ:(ℝ×ℝ)->ℝ}(hψ:Of ψ K){ε:ℝ}(he:0<=ε)(hs:∀x y,dist x y<=(k:ℝ)/R->|ψ x-ψ y|<=ε):|Rt q R K (fun p=>u (t+p)) ψ-Rt q R K u ψ|<=Cp (K+1)*M*ε:=by
   let S:=box q ((K+1)*R);have htq:t+q∈box q k:=il.1 (by simpa using il.2 ht)
   have h1:box (t+q) (K*R)⊆S:=fun _ h=>bm (by grind:K*R+k<=(K+1)*R) (ma h htq)
   have h2:box q (K*R)⊆S:=bm (by grind)
   rw[raSh,Rx hR _ hψ S h1,Rx hR _ hψ S h2,←SD,av,Ao (sN (R:ℝ)),Di (by positivity:0<(R:ℝ)^2)]
   apply(SE S _ _ (M*ε) ?_).t
   ·have hm:=(An _).t (hu 0)
    exact(mulR (bX (K+1) hR q)
     (mN hm he)).tq (by ring)
   intro p _;rw[←Ml,Am]
   exact MM (hu p) (hs _ _ ((by
    rw[de];unfold Px;rw[←Ss,←iS,show(p-(t+q))-(p-q)=-(t-0) by abel,show iR (-(t-0))=-iR (t-0) by ext<;>simp[iR],nr,norm_neg,na,Ao (by positivity:0<=(R:ℝ)⁻¹),←div_eq_inv_mul]
    exact dd (il.2 ht) (CN _)))) (An _) ((An _).t (hu p))
  have raA(q)(R K k)(u:(ℤ×ℤ)->ℝ)(ψ:(ℝ×ℝ)->ℝ):Rt q R K (rf u k) ψ=𝔼 b∈range k,𝔼 a∈range k,Rt q R K (fun p=>u (((a:ℤ),(b:ℤ))+p)) ψ:=by simp only[Rt,aM,rf,Rg,sn,if_true,expect_mul,←expect_sum_comm,expect_div]
  have Rh{q:(ℤ×ℤ)}{R k K:N}(hR:0<R)(hk:k<=R)(hk':0<k){u}{M:ℝ}(hu:∀p,|u p|<=M){ψ:(ℝ×ℝ)->ℝ}(hψ:Of ψ K){ε:ℝ}(he:0<=ε)(hs:∀x y,dist x y<=(k:ℝ)/R->|ψ x-ψ y|<=ε):|Rt q R K u ψ-Rt q R K (rf u k) ψ|<=Cp (K+1)*M*ε:=by
   rw[raA];have hne:(range k).Nonempty:=nonempty_range_iff.2 hk'.ne';refine avB hne fun b hb=>avB hne fun a ha=>?_;rw[aC]
   apply rstr hR hk _ hu hψ he hs;rw[mem_range] at ha hb;simp[mem_box,Prod.fst_zero,Prod.snd_zero];omega
  have raE(q)(R K)(u)(c){ψ}{B}(h:∀x,|ψ x|<=B):|Rt q R K u ψ-Rt q R K (fun _=>c) ψ|<=B*aM q R K (fun p=>|u p-c|):=by
   unfold Rt aM;rw[←SD,av,Ao (sN (R:ℝ)),←Md];apply dd _ (sN _);rw[←Sd,Mu];apply(AB _ _).t
   refine su fun p _=>?_;rw[←sM,Am,Mc];exact mulR (h _) (An _)
  have rast(q)(R K)(c)(ψ):Rt q R K (fun _=>c) ψ=c*((∑p∈box 0 (K*R),ψ ((R:ℝ)⁻¹•iR p))/(R:ℝ)^2):=by
   unfold Rt aM;rw[←Mu,Md];have he:=HM q 0 (K*R) (fun p=>ψ (Px q R p));rw[add_zero] at he;rw[←he];simp[Px,af]
  refine ⟨qr,qL,@il,@PX,?_⟩
  intro ι F q R grow thin u c M hu hc K ψ hf hs
  let⟨B,hB,hψ⟩:=bounded hs hf;choose b hb d hd hmean using fun j=>hc.2 _ (dP j)
  let⟨ν,hν,hb',hsmall⟩:=thin (fun j p=>|rf u (b j) p-c|) (⟨.fa (fun _ _=>An _),.fa (fun j=>⟨d j,(hd j).le,hmean j⟩)⟩) b
  let k:=fun i=>b (ν (R i))
  have hc':Filter.Tendsto (fun i=>Rt (q i) (R i) K (fun _=>c) ψ)
    F (𝓝 (c*(∫x,ψ x))):=by
   simp only[rast];exact((qL K hf hs).cp grow).cm c
  have hlim:Filter.Tendsto (fun i=>Rt (q i) (R i) K (rf u (k i)) ψ)
    F (𝓝 (c*(∫x,ψ x))):=by
   refine Ci hc' B fun ε he=>?_;filter_upwards[(hsmall K).ev (gx he)] with i hi
   exact(raE _ _ _ _ _ hψ).t (mulL (lF hi) hB.le)
  refine Ci hlim (Cp (K+1)*M) fun ε he=>?_
  let⟨δ,hδ,hd'⟩:=Metric.uniformContinuous_iff.1
   ((compact hs).uniformContinuous_of_continuous hf) ε he
  filter_upwards[(grow.ev (eg 0)),(hb'.cp grow).ev (gx (lt_min zo hδ))] with i hr hi
  let⟨h1,h2⟩:=lt_min_iff.1 (show(k i:ℝ)/R i< min 1 δ from hi)
  apply Rh hr (by exact_mod_cast((div_lt_one (by positivity:0<(R i:ℝ))).1 h1).le) (hb _) hu hs he.le
  intro x y hxy;rw[←Dq];exact (hd' (hxy.tl h2)).le
end Planar
end
section
open Finset Filter Topology MeasureTheory FL.FR FL.FR.Ay FL.FR.Sw
open scoped Classical BigOperators
namespace Planar
/- Convert rectangular means to square means, choose a slow
exhaustion and control the total mass in translated boxes. -/
set_option maxHeartbeats 1350000 in
lemma squareMeans :
  let box(p:(ℤ×ℤ))(k:N):Finset (ℤ×ℤ):=Icc (p.1-k) (p.1+k)×ˢ Icc (p.2-k) (p.2+k)
  let sn(b:Bool)(i:N):ℤ:=if b then i else-(i:ℤ)
  let Rg(f:ℤ×ℤ->R)(u v:Bool)(i j:N):R:=𝔼 b∈range j,𝔼 a∈range i,f (sn u a,sn v b)
  let RM(f:ℤ×ℤ->R)(c:R):Prop:=∀u v:Bool,∀ε:R,0<ε->∃m:N,∀i≥m,∀j≥m,|Rg f u v i j-c|<ε
  let dY(j:N):R:=(1/(2:R))^j
  let TH(g:N->(ℤ×ℤ)->R):Prop:=(∀ᶠ j in aT,∀p,0<=g j p)∧∀ᶠ j in aT,∃d:R,|d|<=dY j∧RM (g j) d
  let aM(q:(ℤ×ℤ))(R K:N)(u:(ℤ×ℤ)->ℝ):ℝ:=(∑p∈box q (K*R),u p)/(R:ℝ)^2
  let Au(J:N)(f:N->N->(ℤ×ℤ)->ℝ):Prop:=∀ε:ℝ,0<ε->∀ᶠ T:N in aT,∀ᶠ R in (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ),∑q∈box 0 (J*R),|f T R q|<=ε*(R:ℝ)^2
  (∀{f:(ℤ×ℤ)->ℝ}(_:∀p,0<=f p){c ε:ℝ}(_:RM f c)(_:|c|<=ε)(_:0<ε)(K:N),∀ᶠ R:N in aT,∑p∈box 0 (K*R),f p<=(8*(K+1:ℝ)^2)*ε*(R:ℝ)^2) ∧
  (∀{J K}{f}(_:Au (J+1) f),Au J (fun T R q=>(∑p∈box q (K*T),|f T R p|)/(T:ℝ)^2)) ∧
  (∀(J){g}(_:TH g)(j)(_:Filter.Tendsto j aT aT),Au J (fun T _ p=>g (j T) p)) ∧
  (∀{u:(ℤ×ℤ)->R}{M c}(_:∀p,|u p|<=M)(_:RM u c),Filter.Tendsto (fun n:N=>(∑p∈box 0 n,u p)/(n:R)^2) aT (𝓝 (4*c))) ∧
   (∀g,TH g->∀b:N->N,∃j:N->N,Filter.Tendsto j aT aT∧Filter.Tendsto (fun n=>(b (j n):ℝ)/n) aT (𝓝 0)∧∀K,Filter.Tendsto (fun i=>aM 0 i K (g (j i))) aT (𝓝 0)) := by
  intro box sn Rg RM dY TH aM Au
  let Cp(K:N):=(2*K+1:R)^2
  have positive(K):0<Cp K:=by unfold Cp;positivity
  have mem_box{p q}{k}:q∈box p k↔(p.1-↑k<=q.1∧q.1<=p.1+↑k)∧(p.2-↑k<=q.2∧q.2<=p.2+↑k):=by simp[box,mm,mem_Icc]
  have ma{p q r}{j k}(h:p∈box q j)(h':q∈box r k):p∈box r (j+k):=by rw[mem_box] at h h'⊢;omega
  have bm{p}{j k}(h:j<=k):box p j⊆box p k:=by intro q hq;rw[mem_box] at hq⊢;omega
  have mX{p q}{k}:p∈box q k↔q∈box p k:=by rw[mem_box,mem_box];omega
  have card_box(p)(k):#(box p k)=(2*k+1)^2:=by unfold box;rw[Cr,Int.card_Icc,Int.card_Icc,sq];congr 1<;>omega
  have bX(K){R}(hR:0<R)(q):(#(box q (K*R)):ℝ)<=Cp K*(R:ℝ)^2:=by
   unfold Cp;rw[card_box,←mw];push_cast
   apply Pw (by positivity);linarith only[show(1:ℝ)<=R by exact_mod_cast hR]
  have dP(j):0<dY j:=by unfold dY;positivity
  have dZ:Filter.Tendsto dY aT (𝓝 0):=tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) (by norm_num)
  let initial(n:N):Finset ℤ:=(range n).image (fun i:N=>(i:ℤ))
  let corner(i j:N):Finset (ℤ×ℤ):=initial i×ˢ initial j
  have MI{x}{n}:x∈initial n↔0<=x∧x<n:=by
   unfold initial;rw[mG];constructor
   ·rintro⟨i,hi,rfl⟩;rw[mem_range] at hi;omega
   ·intro hx
    exact⟨x.toNat,(by rw[mem_range];omega),by omega⟩
  have me{p}{i j}:p∈corner i j↔(0<=p.1∧p.1< i)∧(0<=p.2∧p.2<j):=by simp[corner,mm,MI]
  have ini(f:ℤ->R)(i):∑x∈initial i,f x=∑j∈range i,f j:=by simp[initial,sum_image]
  have NU(f:(ℤ×ℤ)->R)(i j):∑x∈corner i j,f x=∑b∈range j,∑a∈range i,f (a,b):=by simp[corner,sum_product_right,ini]
  have gu(n)(u v)(f:(ℤ×ℤ)->R):∑p∈corner n n,f (sn u p.1.toNat,sn v p.2.toNat)=Rg f u v n n*n*n:=by
   rw[NU]
   by_cases hn:n=0
   ·simp[hn]
   simp[Rg,Int.toNat_natCast,ee,Cd,←sum_div];field_simp
  let qd(n:N)(z:Bool×Bool):=(corner n n).image (fun p=>(sn z.1 p.1.toNat,sn z.2 p.2.toNat))
  have gV(n):box 0 n⊆univ.biUnion (qd (n+1)):=by
   intro p hp
   have aux (i:ℤ)(hi:0-(n:ℤ)<=i∧i<=0+(n:ℤ)):∃s:Bool,0<=(i.natAbs:ℤ)∧(i.natAbs:ℤ)<↑(n+1:N)∧sn s i.natAbs=i:=by
    by_cases h:0<=i
    ·exact⟨true,by omega,by omega,by simp only[sn,if_true];omega⟩
    exact⟨false,by omega,by omega,by simp only[sn,Bool.false_eq_true,if_false];omega⟩
   rw[mem_box] at hp;let⟨u,hx,hx',hi⟩:=aux p.1 hp.1;let⟨v,hy,hy',hj⟩:=aux p.2 hp.2
   exact mem_biUnion.2 ⟨(u,v),mem_univ _,mG.2
    ⟨((p.1.natAbs:ℤ),(p.2.natAbs:ℤ)),me.2 ⟨⟨hx,hx'⟩,⟨hy,hy'⟩⟩,by simp only[Int.toNat_natCast,hi,hj]⟩⟩
  have QS(n:N)(z)(f:(ℤ×ℤ)->R):∑p∈qd n z,f p=Rg f z.1 z.2 n n*n*n:=by
   unfold qd;rw[sum_image]
   ·exact gu _ _ _ _
   intro p hp q hq he;simp only[mem_coe,me] at hp hq;obtain⟨h1,h2⟩:=Prod.mk.inj he
   apply Prod.ext
   ·cases h:z.1<;>simp[h,sn] at h1<;>omega
   ·cases h:z.2<;>simp[h,sn] at h2<;>omega
  have eU{f:(ℤ×ℤ)->ℝ}(hf:∀p,0<=f p){c ε:ℝ}(hm:RM f c)(hc:|c|<=ε)(he:0<ε)(K:N):∀ᶠ R:N in aT,∑p∈box 0 (K*R),f p<=(8*(K+1:ℝ)^2)*ε*(R:ℝ)^2:=by
   have h (z:Bool×Bool):∀ᶠ R:N in aT,∑p∈qd ((K+1)*R) z,f p<=2*ε*((K+1:ℝ)*R)^2:=by
    obtain⟨m,hm'⟩:=hm z.1 z.2 ε he;filter_upwards[EG m] with R hr;have hr':m<=(K+1)*R:=hr.t (np _ (Nat.succ_pos _))
    have ht:=(abs_lt.1 (hm' _ hr' _ hr')).2;rw[QS,cM,CA,Nat.cast_one,mA,←sq];exact mulR (by linarith only[ht,(abs_le.1 hc).2]) (sN _)
   filter_upwards[Ea.2 h,eg 0] with R hR hr;have hb:(K*R+1)<=(K+1)*R:=by rw[AM,om];omega
   have hs:box 0 (K*R)⊆univ.biUnion (qd ((K+1)*R)):=by
    intro p hp;obtain⟨z,hz,hp⟩:=mem_biUnion.1 (gV _ hp)
    obtain⟨q,hq,rfl⟩:=mG.1 hp;rw[me] at hq;exact mem_biUnion.2 ⟨z,hz,mG.2 ⟨q,me.2 (by omega),rfl⟩⟩
   apply(uM _ _ _ _ hf hs).t;apply(su (fun z _=>hR z)).t;simp only[sK,card_univ,rd,Fintype.card_bool,nE];exact lq (by push_cast;ring)
  have smW(J R K T)(hT:0<T)(hR:K*T<=R)(f:(ℤ×ℤ)->ℝ)(hf:∀i,0<=f i):∑q∈box 0 (J*R),(∑p∈box q (K*T),f p)/(T:ℝ)^2<=Cp K*∑p∈box 0 ((J+1)*R),f p:=by
   have he (q:(ℤ×ℤ))(hq:q∈(box 0 (J*R))):∑p∈box q (K*T),f p=∑p∈(box 0 ((J+1)*R)),if p∈box q (K*T) then f p else 0:=by
    rw[←sf];refine Sc ?_ fun _ _=>rfl;ext p;rw[mf];refine⟨fun hp=>⟨?_,hp⟩,fun h=>h.2⟩
    exact bm (by rw[AM,om];omega:K*T+J*R<=(J+1)*R) (ma hp hq)
   rw[←sum_div,Di (by positivity:0<(T:ℝ)^2),Sc rfl he,sum_comm];rw[Mu,SM];apply su;intro p _
   rw[←sf,sK,nE,uL (Cp K)];apply mulR _ (hf p);apply Ln _ (bX K hT p);exact Cl.2 (CL fun _ h=>mX.1 (mf.1 h).2)
  have lZ{J K}{f}(h:Au (J+1) f):Au J (fun T R q=>(∑p∈box q (K*T),|f T R p|)/(T:ℝ)^2):=by
   intro ε hε;have hc:=positive K;filter_upwards[h _ (Dv hε hc),eg 0] with T ht hT
   filter_upwards[ht,(EG (K*T)).fm UL] with R hr hR
   apply Ln _ ((mulL hr hc.le).tq (by rw[←mA,dc _ hc.ne']))
   have he (q:(ℤ×ℤ)):0<=(∑p∈box q (K*T),|f T R p|)/(T:ℝ)^2:=by positivity
   simp[Ao (he _)]
   exact smW J R K T hT hR _ (fun _=>An _)
  have countQ(n:N)(z:Bool×Bool):#(qd n z)=n^2:=by
   have hh:=(QS n z (fun _=>1)).t (gu n z.1 z.2 (fun _=>1)).s
   rw[NU] at hh
   have he:(#(qd n z):R)=(n:R)^2:=by simpa[sq] using hh
   exact_mod_cast he
  have bx{u:(ℤ×ℤ)->R}{M c}(hb:∀p,|u p|<=M)(h:RM u c):Filter.Tendsto (fun n:N=>(∑p∈box 0 n,u p)/(n:R)^2) aT (𝓝 (4*c)):=by
   have hh (z:Bool×Bool):Filter.Tendsto (fun n:N=>(∑p∈qd (n+1) z,u p)/
     (n:R)^2) aT (𝓝 c):=by
    have hu:Filter.Tendsto (fun n:N=>Rg u z.1 z.2 (n+1) (n+1)) aT (𝓝 c):=by
     refine Metric.tendsto_nhds.2 fun ε he=>?_
     let⟨m,hm⟩:=h z.1 z.2 ε he;filter_upwards[EG m] with n hn;rw[Dq];exact hm _ (by omega) _ (by omega)
    have hv:=hu.mul ((iN.const_add 1).pow 2);rw[add_zero,one_pow,mo] at hv;refine hv.congr' ?_
    filter_upwards[eg 0] with n hn;rw[QS];push_cast;field_simp
   have ht:=tF univ (fun z _=>hh z);simp only[sK,card_univ,rd,Fintype.card_bool,nE,←sum_div] at ht
   norm_num only[cM,Nat.cast_ofNat,show(2:R)*2=4 by norm_num] at ht
   have hz:=((iN.cm 4).add ((iN.pow 2).cm 3)).cm M;norm_num at hz;refine Ci ht 1 fun ε hε=>?_
   filter_upwards[hz.ev (gx hε),eg 0] with n he hn;rw[←SD,av,Ao (sN (n:R)),om]
   apply Ln (dd ((show|(∑p∈box 0 n,u p)-∑z,∑p∈qd (n+1) z,u p|<=M*(4*n+3) from by
    have h1:=uM (box 0 n) univ (qd (n+1)) (fun p=>M+u p) (fun p=>by linarith only[(abs_le.1 (hb p)).1]) (gV n)
    have h2:=uM (box 0 n) univ (qd (n+1)) (fun p=>M-u p) (fun p=>sub_nonneg.2 (abs_le.1 (hb p)).2)
     (gV n)
    simp only[Sa,Sd,sK,nE,card_box,countQ,card_univ,rd,Fintype.card_bool] at h1 h2
    push_cast at h1 h2;exact abs_le.2 ⟨by linarith only[h1,h2],by linarith only[h1,h2]⟩)) (sN _))
   apply Ln _ (lF he);exact lq (by field_simp)
  have slw(b:N->N)(j)(hj:Filter.Tendsto j aT aT)(h:∀ᶠ n:N in aT,(b (j n):ℝ)/n<=dY (j n)):Filter.Tendsto (fun n=>(b (j n):ℝ)/n) aT (𝓝 0):=Sz (.fa fun _=>by positivity) h (dZ.cp hj)
  have fxP(b:N->N)(j):∀ᶠ n:N in aT,(b j:ℝ)/n<=dY j:=by
   have hh:=iN.cm (b j:ℝ);rw[mul_zero] at hh
   filter_upwards[hh.ev (gx (dP j))] with n hn;rw[DQ];exact lF hn
  have lcFl(J){g}(h:TH g)(j)(hj:Filter.Tendsto j aT aT):Au J (fun T _ p=>g (j T) p):=by
   intro ε hε;have ht:=(dZ.cp hj).cm (8*(J+1:ℝ)^2);rw[mul_zero] at ht
   filter_upwards[hj.ev h.1,hj.ev h.2,ht.ev (gx hε)]
    with T hn hT he
   let⟨d,hd,hm⟩:=hT;filter_upwards[(eU hn hm hd (dP (j T)) J).fm UL] with R hr;simp[Ao (hn _)]
   exact hr.t (mulR (lF he) (sN _))
  refine ⟨@eU,@lZ,@lcFl,@bx,?_⟩
  intro g h b
  let good (j n:N):=(b j:ℝ)/n<=dY j∧∀K≤j,|aM 0 n K (g j)|<=(8*(K+1:ℝ)^2)*dY j
  have hh:∀ᶠ j in aT,∀ᶠ n in aT,good j n:=by
   filter_upwards[h.1,h.2] with j hj hh;have⟨d,hd,hm⟩:=hh
   refine(fxP b j).and ((ef (fI j)).2 ?_);intro K _;filter_upwards[eg 0,eU hj hm hd (dP j) K] with n hn hN
   have ha:0<=aM 0 n K (g j):=dn (sum_nonneg fun p _=>hj p) (sN _);rw[Ao ha]
   exact(Di (by positivity:0<(n:ℝ)^2)).2 hN
  have⟨ν,hν,hg⟩:=ltr hh;refine⟨ν,hν,slw b ν hν (hg.m fun _ h=>h.1),fun K=>?_⟩
  refine toZero (8*(K+1:ℝ)^2) fun ε hε=>?_
  filter_upwards[hg,hν.ev (EG K),hν.ev (dZ.ev (gx hε))] with n hn hk he;exact(hn.2 _ hk).t (mulL (lF he) (by positivity))
end Planar
end
section
open Finset Filter Topology FL.FR.Sw.Dimension
open scoped Classical
namespace Planar
/- The trace estimate for the five transverse pairs of a marked
quadruple. Each of the two incidence fibres has size at least c*n. -/
set_option maxHeartbeats 1300000 in
lemma transverseTrace {St LB:Type*} [DecidableEq LB] {d:N} :
  let DT(m u:(Fin 4)->R)(r:(Fin 4)):R:=(m 1-m r)*u 0+(m r-m 0)*u 1+(m 0-m 1)*u r
  let dot(x y:(Fin d->R)):R:=∑j,x j*y j
  let trace(w:((Fin 4)->(Fin d->R))):R:=∑r,dot (w r) (w r)
  let OE(w z:((Fin 4)->(Fin d->R))):=∑r,∑s,dot (w r) (z s)^2
  let qS(w:St->((Fin 4)->(Fin d->R)))(V:Finset St):=∑p∈V,∑q∈V,OE (w p) (w q)
  let gn(V T:Finset St)(a:St->(Fin 4)->LB)(u:R):Prop:=∀p∈V,∀r,u<=(#(T.filter fun x=>a x r=a p r):R)
  let Ir(V:Finset St)(a:St->(Fin 4)->LB):Prop:=∀r s,r≠s->∀i j,#(V.filter fun p=>a p r=i∧a p s=j)<=2
  let field(a:St->(Fin 4)->LB)(v:LB->(Fin d->R))(p:St):((Fin 4)->(Fin d->R)):=v∘a p
  let Control(a L:R)(w:((Fin 4)->(Fin d->R))):Prop:=∃m:(Fin 4)->R,(∀r,|m r|<=L)∧
    (∀r s,r≠s->a<=|m r-m s|)∧∀j,DT m (fun r=>w r j)=0
  ∀{a L:ℝ}{V T:Finset St}{ra:St->(Fin 4)->LB}{v:LB->(Fin d->R)},0<a->
  (∀p∈V,Control a L (field ra v p))->∀{c n:ℝ},0<c->0< n->(#V:R)<=9*n^2->
  gn V T ra (c*n)->Ir V ra->
  (c^2*a^2)*((∑p∈V,trace (field ra v p))/n^2)^2<=(12960*L^2)*(qS (field ra v) T/(n^2)^2) := by
  intro DT dot trace OE qS gn Ir field Control a L
  let cross(w:((Fin 4)->(Fin d->R))):=dot (w 0) (w 1)^2+dot (w 1) (w 2)^2+dot (w 2) (w 0)^2+dot (w 0) (w 3)^2+dot (w 1) (w 3)^2
  have dt(x y:(Fin d->R)):dot x y=dot y x:=Sc rfl fun _ _=>Mc _ _
  have dF(x:(Fin d->R)):0<=dot x x:=sum_nonneg fun _ _=>mn _
  have trace_nonneg(w:((Fin 4)->(Fin d->R))):0<=trace w:=sum_nonneg fun _ _=>dF _
  have PQ{V T:Finset St}{a:St->(Fin 4)->LB}{u:ℝ}(v:LB->(Fin d->R))(hu:0<=u)(h:gn V T a u)(hp:Ir V a){r s}(hr:r≠s):u^2*(∑p∈V,dot (field a v p r) (field a v p s)^2)<=2*qS (field a v) T:=by
   have hh:=Eg V T (fun p=>a p r) (fun p=>a p s)
    (fun i j=>dot (v i) (v j)^2) (fun _ _=>sN _) hu
    (fun p h1=>h p h1 r) (fun p h1=>h p h1 s) (hp r s hr)
   apply hh.t;apply mulL _ (by norm_num)
   exact su fun x _=>su fun y _=>(by
    apply Ln (b:=∑t,dot ((field a v x) r) ((field a v y) t)^2)
    ·exact oS (f:=fun t=>dot ((field a v x) r) ((field a v y) t)^2) (fun _ _=>sN _) (mem_univ s)
    ·exact oS (f:=fun i=>∑t,dot ((field a v x) i) ((field a v y) t)^2)
      (fun _ _=>(by positivity)) (mem_univ r))
  have Os{V T:Finset St}{a:St->(Fin 4)->LB}{u:ℝ}(v:LB->(Fin d->R))(hu:0<=u)(h:gn V T a u)(hp:Ir V a):u^2*(∑p∈V,cross (field a v p))<=10*qS (field a v) T:=by
   have h1:=PQ v hu h hp (by decide:(0:(Fin 4))≠1);have h2:=PQ v hu h hp (by decide:(1:(Fin 4))≠2)
   have h3:=PQ v hu h hp (by decide:(2:(Fin 4))≠0);have h4:=PQ v hu h hp (by decide:(0:(Fin 4))≠3)
   have h5:=PQ v hu h hp (by decide:(1:(Fin 4))≠3);simp only[cross,Sa,MD];linarith only[h1,h2,h3,h4,h5]
  have dR{w:((Fin 4)->(Fin d->R))}{m:(Fin 4)->R}(h:∀j,DT m (fun r=>w r j)=0)(r)(x):(m 1-m r)*dot (w 0) x+(m r-m 0)*dot (w 1) x+(m 0-m 1)*dot (w r) x=0:=by
   simp[dot,Mu,←Sa];apply sum_eq_zero;intro j _;have hh:=CF (h j) r;unfold DT at hh;rw[Pi.zero_apply] at hh
   linear_combination x j*hh
  have tQ{w:((Fin 4)->(Fin d->R))}(h:Control a L w)(ha:0<a):
    a^2*trace w^2<=144*L^2*cross w:=by
   rw [←mw]
   apply (Pw (mN ha.le (trace_nonneg w)) (show a*trace w<=2*L*(2*(|dot (w 0) (w 1)|+|dot (w 1) (w 2)|+|dot (w 2) (w 0)|)+|dot (w 0) (w 3)|+|dot (w 1) (w 3)|) from by
    obtain ⟨m,hm,hs,hd⟩:=h
    have hb (i j:(Fin 4)):|m i-m j|<=2*L:=
     ((AS _ _).t (by linarith only[hm i,hm j]))
    have h0:=sW (hs 1 2 (by decide)) (hb 2 0) (hb 0 1)
     (dF (w 0)) (dR hd 2 (w 0))
    have h1:=sW (hs 2 0 (by decide)) (hb 0 1) (hb 1 2)
     (x:=dot (w 1) (w 1)) (y:=dot (w 2) (w 1)) (z:=dot (w 0) (w 1))
     (dF _) (by linarith only [dR hd 2 (w 1)])
    have h2:=sW (hs 0 1 (by decide)) (hb 1 2) (hb 2 0)
     (x:=dot (w 2) (w 2)) (y:=dot (w 0) (w 2)) (z:=dot (w 1) (w 2))
     (dF _) (by linarith only [dR hd 2 (w 2)])
    rw [dt (w 1) (w 0)] at h0;rw [dt (w 2) (w 1)] at h1;rw [dt (w 0) (w 2)] at h2
    have h3:=sW (hs 0 1 (by decide)) (hb 1 3) (hb 3 0)
     (x:=dot (w 3) (w 3)) (y:=dot (w 0) (w 3)) (z:=dot (w 1) (w 3))
     (dF _) (by linarith only [dR hd 3 (w 3)])
    unfold trace;rw[Fin.sum_univ_four];linarith only[h0,h1,h2,h3]) 2).t
   rw [mw];apply (mulL (fvS _ _ _ _ _) (sN _)).tq;unfold cross;ring
  intro V T ra v ha hc c n hu hn hv h hp
  have hh:(c * n)^2*(a^2*(∑p∈V,trace (field ra v p))^2)<=(#V:R)*(1440*L^2*qS (field ra v) T):=by
   apply(mulL ((show a^2*(∑p∈V,trace (field ra v p))^2<=(#V:R)*(144*L^2*∑p∈V,cross (field ra v p)) from by
    apply(mulL sq_sum_le_card_mul_sum_sq (sN a)).t;rw[Mf];apply mulL _ (CN _);rw[Mu,Mu]
    exact su fun p hp=>tQ (hc p hp) ha)) (sN (c * n))).t
   rw[Mf,Mf ((c * n)^2) (144*L^2)];apply mulL _ (CN _)
   apply(mulL (Os v (LT.lt.le (MP hu hn)) h hp) (by positivity:0<=144*L^2)).tq;ring
  have ht:0<=qS (field ra v) T:=by unfold qS OE;positivity
  have he:=hh.t (mulR hv
   (by positivity:0<=1440*L^2*qS (field ra v) T))
  field_simp;apply LM _ (sq_pos_of_pos hn);linarith only[he]
end Planar
end
section
open Finset Filter Topology MeasureTheory FL.FR FL.FR.Ay FL.FR.Sw
open scoped Classical BigOperators
namespace Planar
/- Positive mean forces a hit in each sufficiently large nearby box.
The second assertion treats moving centres by a covering argument. -/
set_option maxHeartbeats 1350000 in
lemma frequentSites :
  let box(p:(ℤ×ℤ))(k:N):Finset (ℤ×ℤ):=Icc (p.1-k) (p.1+k)×ˢ Icc (p.2-k) (p.2+k)
  let sn(b:Bool)(i:N):ℤ:=if b then i else-(i:ℤ)
  let Rg(f:ℤ×ℤ->R)(u v:Bool)(i j:N):R:=𝔼 b∈range j,𝔼 a∈range i,f (sn u a,sn v b)
  let RM(f:ℤ×ℤ->R)(c:R):Prop:=∀u v:Bool,∀ε:R,0<ε->∃m:N,∀i≥m,∀j≥m,|Rg f u v i j-c|<ε
  let rf(f:ℤ×ℤ->R)(k:N)(p:ℤ×ℤ):R:=Rg (fun q=>f (q+p)) true true k k
  let Hm(f:ℤ×ℤ->R)(c:R):Prop:=RM f c∧∀ε:R,0<ε->∃k:N,0<k∧∃d:R,|d|<ε∧RM (fun p=>|rf f k p-c|) d
  let gate(p:Prop):R:=if p then 1 else 0
  let Wd(A:(ℤ×ℤ)->Prop)(q:(ℤ×ℤ))(T C:N):Prop:=∀k:N,T<=k->∀z∈box q (C*k),∃p∈box z (2*k),A p
  (∀{A:(ℤ×ℤ)->Prop}{c:R},RM (fun p=>gate (A p)) c->0<c->∀C,∀ᶠ T in aT,Wd A (0,0) T C) ∧
   (∀{A:(ℤ×ℤ)->Prop}{c:R},Hm (fun p=>gate (A p)) c->0<c->∀C K:N,∀ε:R,0<ε->
    ∀ᶠ T:N in aT,∀ᶠ n in (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ),(#((box 0 (K*n)).filter (fun q=>¬Wd A q T C)):R)<ε*(n:R)^2) := by
  intro box sn Rg RM rf Hm gate Wd
  have mem_box{p q}{k}:q∈box p k↔(p.1-↑k<=q.1∧q.1<=p.1+↑k)∧(p.2-↑k<=q.2∧q.2<=p.2+↑k):=by simp[box,mm,mem_Icc]
  have ma{p q r}{j k}(h:p∈box q j)(h':q∈box r k):p∈box r (j+k):=by rw[mem_box] at h h'⊢;omega
  have bm{p}{j k}(h:j<=k):box p j⊆box p k:=by intro q hq;rw[mem_box] at hq⊢;omega
  have mX{p q}{k}:p∈box q k↔q∈box p k:=by rw[mem_box,mem_box];omega
  have card_box(p)(k):#(box p k)=(2*k+1)^2:=by unfold box;rw[Cr,Int.card_Icc,Int.card_Icc,sq];congr 1<;>omega
  have cx(p)(k):p∈box p k:=by simp[mem_box]
  have Go{p}(hp:¬p):gate p=0:=iG hp
  let pS(f:(ℤ×ℤ)->R)(u v:Bool)(i j:N):R:=∑b∈range j,∑a∈range i,f (sn u a,sn v b)
  have px(f)(u v){i j}(hi:0< i)(hj:0<j):pS f u v i j=Rg f u v i j*i*j:=by
   simp[pS,Rg,ee,Cd,←sum_div]
   field_simp
  have product{f:(ℤ×ℤ)->R}{c}(h:RM f c)(hc:0<c)(C):∀ᶠ k:N in aT,∀u v:Bool,∀i≥k,i<=(C+2)*k->∀j≥k,j<=(C+2)*k->|pS f u v i j-c*i*j|<=c/8*(k:R)^2:=by
   let d:=c/(8*((C:R)+2)^2);have hd:0<d:=by positivity
   apply Ea.2;intro u;apply Ea.2;intro v
   let⟨m,hm⟩:=h u v d hd;filter_upwards[EG m,eg 0] with k hk hk';intro i hi hi' j hj hj'
   rw[px _ _ _ (hk'.te hi) (hk'.te hj),←sM,←sM,Am,Am,Nat.abs_cast,Nat.abs_cast]
   apply Ln _ (show d*(((C:R)+2)*k)*(((C:R)+2)*k)=c/8*(k:R)^2
    from by unfold d;field_simp).le
   exact MM (MM (hm i (hk.t hi) j (hk.t hj)).le (by exact_mod_cast hi') (CN _) hd.le) (by exact_mod_cast hj')
    (CN _) (by positivity)
  have sgS(x){k a}(ha:a∈range k):x-↑(2*k)<=sn (decide (0<=x)) (x.natAbs+k+a)∧sn (decide (0<=x)) (x.natAbs+k+a)<=x+↑(2*k):=by
   rw[mem_range] at ha;by_cases h:0<=x<;>simp only[sn,decide_eq_true_eq,h,if_true,if_false]<;>omega
  have squares{A:(ℤ×ℤ)->Prop}{c}(h:RM (fun p=>gate (A p)) c)(hc:0<c)(C):∀ᶠ T in aT,Wd A (0,0) T C:=by
   obtain⟨N,hN⟩:=eventually_atTop.1 (product (f:=fun p=>gate (A p)) h hc C);filter_upwards[EG N,eg 0] with T ht ht';intro k hk z hz
   let u:=decide (0<=z.1);let v:=decide (0<=z.2);let i:=z.1.natAbs+k;let j:=z.2.natAbs+k;by_contra! h'
   have he:∀a∈range k,∀b∈range k,gate (A (sn u (i+a),sn v (j+b)))=0:=by
    intro a ha b hb;apply Go;apply h'
    exact mem_box.2 ⟨sgS _ ha,sgS _ hb⟩
   have hh:pS (fun p=>gate (A p)) u v (i+k) (j+k)+pS (fun p=>gate (A p)) u v i j=pS (fun p=>gate (A p)) u v (i+k) j+pS (fun p=>gate (A p)) u v i (j+k):=by
    unfold pS;rw[sum_range_add _ j k,sum_range_add _ j k]
    have he:(∑b∈range k,∑a∈range (i+k),(fun p=>gate (A p)) (sn u a,sn v (j+b)))=∑b∈range k,∑a∈range i,(fun p=>gate (A p)) (sn u a,sn v (j+b)):=by
     apply Sc rfl;intro b hb;rw[sum_range_add,sum_eq_zero (fun a ha=>he a ha b hb),add_zero]
    rw[he];ring
   rw[mem_box] at hz;have hi:k<=i:=Nat.le_add_left _ _;have hj:k<=j:=Nat.le_add_left _ _
   have hi':i+k<=(C+2)*k:=by unfold i;rw[AM];omega
   have hj':j+k<=(C+2)*k:=by unfold j;rw[AM];omega
   have hb:=hN k (ht.t hk) u v;have h1:=(abs_le.1 (hb i hi (by omega) j hj (by omega))).1
   have h2:=(abs_le.1 (hb (i+k) (by omega) hi' (j+k) (by omega) hj')).1
   have h3:=(abs_le.1 (hb i hi (by omega) (j+k) (by omega) hj')).2
   have h4:=(abs_le.1 (hb (i+k) (by omega) hi' j hj (by omega))).2
   have hp:0<c*(k:R)^2:=by have:=ht'.te hk;positivity
   simp only[CA] at h2 h3 h4
   linarith only[h1,h2,h3,h4,hh,hp]
  have dil(E T:Finset (ℤ×ℤ))(C)(h:∀p∈T,∃z:(ℤ×ℤ),∃k:N,p∈box z (C*k)∧box z k⊆E):#T<=(C+2)^2*#E:=by
   induction E using Finset.strongInductionOn generalizing T with
   |_ E ih=>
    rcases T.eq_empty_or_nonempty with ht|ht
    ·simp[ht]
    choose! z k hmem hsub using h;have⟨p,hp,hmax⟩:=T.exists_max_image k ht;let V:=box (z p) (k p)
    let W:=box (z p) ((C+2)*k p);have hV:=hsub p hp
    have hlt:E \ V⊂E:=by refine⟨sdiff_subset,?_⟩;intro hh;have hv:z p∈V:=cx _ _;exact (mem_sdiff.1 (hh (hV hv))).2 hv
    have hs (q)(hq:q∈T \ W):∃w:(ℤ×ℤ),∃l:N,q∈box w (C*l)∧box w l⊆E \ V:=by
     have⟨hq,hq'⟩:=mem_sdiff.1 hq
     refine⟨z q,k q,hmem q hq,?_⟩;intro x hx;refine mem_sdiff.2 ⟨hsub q hq hx,?_⟩;intro hv
     have hn:=ma (hmem q hq) (ma (mX.1 hx) hv);apply hq';apply bm _ hn;rw[AM];have h1:=hmax q hq
     have h2:=ml C h1;omega
    have hw:#W<=(C+2)^2*#V:=by
     rw[show W=box (z p) ((C+2)*k p) from rfl,show V=box (z p) (k p) from rfl,card_box,card_box,←mw];apply Nat.pow_le_pow_left;rw[MD (C+2),mo,←mA,Mc 2 (C+2),mA];omega
    apply(card_le_card_sdiff_add_card (t:=W)).t;apply(Aa (ih _ hlt _ hs) hw).t
    rw[←MD,card_sdiff_add_card_eq_card hV]
  have quS(f)(u v)(k):∑p∈((range k×ˢ range k).image (fun t=>(sn u t.1,sn v t.2))),f p=pS f u v k k:=by
   rw[sum_image,sum_product_right]
   intro p _ q _ he
   let⟨h1,h2⟩:=Prod.mk.inj he
   cases u<;>cases v<;>simp only[sn,Bool.false_eq_true,if_false,if_true,neg_inj,Nat.cast_inj] at h1 h2<;>exact Prod.ext h1 h2
  have qua(k):box (0,0) k⊆univ.biUnion (fun b:Bool×Bool=>(range (k+1)×ˢ range (k+1)).image (fun t=>(sn b.1 t.1,sn b.2 t.2))):=by
   intro p hp;rw[mem_box] at hp;apply mem_biUnion.2
   refine⟨(decide (0<=p.1),decide (0<=p.2)),mem_univ _,mG.2
    ⟨(p.1.natAbs,p.2.natAbs),?_,?_⟩⟩
   ·rw[mem_product,mem_range,mem_range];omega
   ·apply Prod.ext<;>simp only[sn,decide_eq_true_eq]<;>split<;>omega
  have top{f:(ℤ×ℤ)->R}{d ε}(h:RM f d)(hf:∀p,0<=f p)(hd:d<ε):∀ᶠ n:N in aT,∑p∈box (0,0) n,f p<=4*ε*((n:R)+1)^2:=by
   have ht:∀ᶠ n:N in aT,∀b:Bool×Bool,pS f b.1 b.2 (n+1) (n+1)<=ε*((n:R)+1)^2:=by
    apply Ea.2;intro b
    let⟨m,hm⟩:=h b.1 b.2 _ (sub_pos.2 hd);filter_upwards[EG m] with n hn
    have hh:=(abs_lt.1 (hm (n+1) (by omega) (n+1) (by omega))).2
    rw[px _ _ _ (by omega) (by omega),Nat.cast_succ,mA,←sq];exact mulR (by linarith only[hh]) (sN _)
   filter_upwards[ht] with n hn;apply(Sl (qua n) (fun x _ _=>hf x)).t;apply(sUB _ _ hf).t
   apply Ln (b:=∑ _b:Bool×Bool,ε*((n:R)+1)^2)
   ·apply su
    intro b _;rw[quS];exact hn b
   ·rw[sK,card_univ,rd,Fintype.card_bool,nE]
    push_cast;exact lq (by ring)
  let frF(f:(ℤ×ℤ)->R)(c:R)(n:N):Finset (ℤ×ℤ):=(box (0,0) n).filter (fun p=>c<=f p)
  have far(f)(hf:∀p,0<=f p)(c)(n):(#(frF f c n):R)*c<=∑p∈box (0,0) n,f p:=by
   rw[←nE,←sK]
   apply Ln (b:=∑p∈frF f c n,f p)
   ·exact su fun p hp=>(mf.1 hp).2
   ·exact Sl (fb _ _) (fun p _ _=>hf p)
  have IH{A:(ℤ×ℤ)->Prop}{C K T R s}{q}{c}(hc:0<c)(hs:s<=T)(hq:q∈box (0,0) (K*R))(h:¬Wd A q T C)(hg:Wd A (0,0) R (C+K)):∃z:(ℤ×ℤ),∃k:N,q∈box z (C*k)∧box z k⊆
     frF (fun p=>|rf (fun q=>gate (A q)) s p-c|) c ((C+K+1)*R):=by
   unfold Wd at h;push Not at h;let⟨k,hk,z,hz,hz'⟩:=h;have he:=ma hz hq
   have hk':k<R:=by
    by_contra! h'
    have hz'':z∈box (0,0) ((C+K)*k):=by rw[AM];exact bm (nA (ml K h') _) he
    let⟨p,hp,hA⟩:=hg k h' z hz'';exact hz' p hp hA
   refine⟨z,k,mX.1 hz,?_⟩;intro p hp;apply mf.2;constructor
   ·apply bm _ (ma hp he)
    rw[AM,AM,om];have:=ml C hk'.le;omega
   ·dsimp only
    rw[(show rf (fun q=>gate (A q)) s p=0 from by
     unfold rf Rg;simp only[sn,if_true,ee,Cd]
     have hh (i:N)(hi:i∈range s)(j:N)(hj:j∈range s):gate (A (((i:ℤ),(j:ℤ))+p))=0:=by
      apply Go;apply hz'
      rw[mem_box] at hp⊢;rw[mem_range] at hi hj;simp;omega
     rw[sum_eq_zero,zd];intro j hj;rw[sum_eq_zero (fun i hi=>hh i hi j hj),zd]),zero_sub,abs_neg,ao hc]
  refine ⟨@squares,?_⟩
  intro A c h hc C K ε hε
  let L:=C+K+1;let b:=ε*c/(8*((C:ℝ)+2)^2*((L:ℝ)+1)^2);have hb:0<b:=by positivity
  obtain⟨s,_,d,hd,hm⟩:=h.2 _ hb;let f:=fun p=>|rf (fun q=>gate (A q)) s p-c|;have hf (p):0<=f p:=An _
  have hl:Filter.Tendsto (fun n:N=>L*n) (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ) aT:=TA (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ) (f₁:=id)
    (.fa fun n=>np _ (Nat.succ_pos _))
    (tendsto_id.mono_left UL)
  filter_upwards[EG s] with T ht
  filter_upwards[(squares (A:=A) h.1 hc (C+K)).fm UL,hl.ev (top (f:=f) hm hf ((LA d).tl hd)),(eg 0).fm UL] with R hr hr' hR
  let E:=frF f c (L*R);let V:=(box 0 (K*R)).filter (fun q=>¬Wd A q T C)
  have hdil:#V<=(C+2)^2*#E:=by apply dil;intro q hq;obtain⟨hq,hq'⟩:=mf.1 hq;exact IH (A:=A) hc ht hq hq' hr
  have hdil':(#V:ℝ)<=((C:ℝ)+2)^2*#E:=by exact_mod_cast hdil
  have he:(#E:ℝ)*c<=4*b*((L:ℝ)*R+1)^2:=by have hh:=(far f hf c (L*R)).t hr';rw[cM] at hh;exact hh
  have hM:(L:ℝ)*R+1<=((L:ℝ)+1)*R:=by
   have hR':(1:ℝ)<=R:=by exact_mod_cast hR
   linarith only[hR']
  apply LL hdil';apply lt_of_mul_lt_mul_right _ hc.le;rw[mA];apply LL (mulL he (by positivity))
  apply LL (b:=((C:ℝ)+2)^2*(4*b*(((L:ℝ)+1)*R)^2))
  ·gcongr
  ·have heq:((C:ℝ)+2)^2*(4*b*(((L:ℝ)+1)*R)^2)=ε*(R:ℝ)^2*c/2:=by unfold b;field_simp;ring
   rw[heq];exact half_lt_self (by positivity)
end Planar
end
section
open Finset Filter Topology
open scoped Classical
namespace Planar
/- Uniform approximation on an open disk by polynomials times the
linear boundary weight, with both sides extended by zero. -/
set_option maxHeartbeats 670000 in
lemma weightedApproximation (ρ:R) :
  let value(p:(MvPolynomial (Fin 2) ℝ))(z:(ℝ×ℝ)):R:=MvPolynomial.eval ![z.1,z.2] p
  let disk(ρ:R):={z:(ℝ×ℝ)|0<ρ^2-z.1^2-z.2^2}
  let weight(ρ:R)(z:(ℝ×ℝ)):R:=max 0 (ρ^2-z.1^2-z.2^2)
  let Wt(ρ:R)(p:(MvPolynomial (Fin 2) ℝ))(z:(ℝ×ℝ)):R:=weight ρ z*value p z
  (∀z∈disk ρ,‖z‖< |ρ|+1)->∀f:(ℝ×ℝ)->R,Continuous f->(∀z∉disk ρ,f z=0)->
   ∀e:R,0<e->∃p:(MvPolynomial (Fin 2) ℝ),∀z,|f z-Wt ρ p z|<=e := by
  intro value disk weight Wt support
  have vZ(z):value 0 z=0:=map_zero _
  have vld(p q)(z):value (p+q) z=value p z+value q z:=map_add ..
  have vm(p q)(z):value (p*q) z=value p z*value q z:=map_mul ..
  have vC(c)(z):value (MvPolynomial.C c) z=c:=MvPolynomial.eval_C _
  have cV(p):Continuous (value p):=by
   apply p.continuous_eval.cp (show Continuous (fun z:(ℝ×ℝ)=>(![z.1,z.2]:Fin 2->R)) from ?_)
   fun_prop
  have cW(ρ):Continuous (weight ρ):=by unfold weight;fun_prop
  have weight_pos{ρ}{z}(hz:z∈disk ρ):0<weight ρ z:=lO hz (lX _ _)
  have wO{ρ}(p){z}(hz:z∉disk ρ):Wt ρ p z=0:=by unfold Wt weight;rw[mq (lN hz),zero_mul]
  let vH:(MvPolynomial (Fin 2) ℝ)→ₐ[R] C((ℝ×ℝ),R) :={
   toFun p:=⟨value p,cV p⟩
   map_zero':=ContinuousMap.ext vZ
   map_add' p q:=ContinuousMap.ext (vld p q)
   map_one':=ContinuousMap.ext fun z=>by change value 1 z=1;simp[value]
   map_mul' p q:=ContinuousMap.ext (vm p q)
   commutes' c:=ContinuousMap.ext fun z=>by
    change value (algebraMap R (MvPolynomial (Fin 2) ℝ) c) z=c
    rw[MvPolynomial.algebraMap_eq,vC]}
  have pX{ε:R}{f}(hf:Continuous f){K}(hK:IsCompact K)(he:0<ε):∃p:(MvPolynomial (Fin 2) ℝ),∀z∈K,|f z-value p z|<=ε:=by
   obtain⟨g,hm,hg⟩:=ContinuousMap.exists_mem_subalgebra_near_continuous_of_isCompact_of_separatesPoints
     (by
      intro z w hzw
      have he (j:Fin 2):value (MvPolynomial.X j) z≠value (MvPolynomial.X j) w->
        ∃f∈(fun g:C((ℝ×ℝ),R)=>(g:(ℝ×ℝ)->R)) '' (vH.range:Set C((ℝ×ℝ),R)),f z≠f w:=fun h=>⟨_,⟨vH _,⟨MvPolynomial.X j,rfl⟩,rfl⟩,h⟩
      by_cases h:z.1=w.1
      ·apply he 1
       simp[value];exact fun he=>hzw (Prod.ext h he)
      apply he 0;simpa[value] using h) ⟨f,hf⟩ hK he
   obtain⟨p,rfl⟩:=vH.mem_range.1 hm;refine⟨p,fun z hz=>?_⟩;rw[aC,←na];exact(hg _ hz).le
  have LV{ε:R}{K}(hK:IsCompact K){f}(hf:Continuous f)(hs:∀z∉disk ρ,f z=0)(he:0<ε):∃δ:R,0<δ∧∀z∈K,ε<=|f z|->δ<=weight ρ z:=by
   by_cases h:(K∩{z|ε<=|f z|}).Nonempty
   ·let⟨z,hz,hz'⟩:=(hK.inter_right (isClosed_le Cc hf.abs)).exists_isMinOn
     h (cW ρ).continuousOn
    refine⟨weight ρ z,weight_pos ?_,fun w hw hw'=>hz' ⟨hw,hw'⟩⟩;by_contra hn
    have hh:ε<=|f z|:=hz.2
    rw[hs z hn,aZ] at hh
    exact he.not_ge hh
   exact⟨1,oP,fun z hz hz'=>(h ⟨z,hz,hz'⟩).elim⟩
  intro f hf hs e he
  let K:=cB (0:(ℝ×ℝ)) (|ρ|+1);have hK:IsCompact K:=iC _ _
  let⟨δ,hδ,hl⟩:=LV hK hf hs (Hp he);let d (z:(ℝ×ℝ)):=max δ (weight ρ z);have hd (z:(ℝ×ℝ)):0<d z:=hδ.te (Lx _ _)
  let g (z:(ℝ×ℝ)):=f z/d z
  let⟨p,hp⟩:=pX (hf.div (continuous_const.max (cW _))
   (fun z=>(hd z).ne')) hK
   (by positivity:0<e/2/(ρ^2+1))
  refine⟨p,fun z=>?_⟩;by_cases hz:z∈disk ρ
  ·have hk:z∈K:=by rw[mB,dz];exact(support z hz).le
   have hw:=weight_pos hz
   exact(aL _ (weight ρ z*g z) _).t ((Aa (by
    rcases la (e/2) |f z|with hv|hv
    ·have hh:d z=weight ρ z:=max_eq_right (hl z hk hv)
     unfold g;rw[hh,mul_div_cancel₀ _ hw.ne',bf,aZ];exact (Hp he).le
    have hr:0<=weight ρ z/d z:=dn hw.le (hd z).le
    rw[show f z-weight ρ z*g z=(1-weight ρ z/d z)*f z by unfold g;ring,Am,Ao (by bound)]
    exact(mO (An _) (sub_le_self _ hr)).t hv) (by
    unfold Wt;rw[←Ml,Am,ao hw]
    exact(MM (by
     unfold weight;rw[max_le_iff]
     constructor<;>nlinarith only[sN z.1,sN z.2]) (hp _ hk) (An _) (by positivity)).tq
     (dc _ (by positivity)))).tq (add_halves e))
  rw[hs z hz,wO _ hz,bf,aZ];exact he.le
end Planar
end
section
open Finset Filter Topology FL
open scoped Classical
namespace Planar
/- Exactness of the linear complex persists under perturbation. A
nearby realization admits a common nonzero rescaling in the old space. -/
set_option maxHeartbeats 960000 in
lemma localRedrawing {St LB ι:Type*} [Fintype St] [Fintype LB]
 (a:St->(Fin 4)->LB)(X:St->R×R)(m h:LB->R)
 (D:St->((Fin 4)->R)→ₗ[R]((Fin 4)->R))(S:Submodule R (LB->R))
 (one:(1:LB->R)∈S)(slope:m∈S)(height:h∈S)
 (ann:∀f∈S,∀e,D e (f∘a e)=0)
 (generate:∀f g:LB->R,(∀e,D e (fun r=>f (a e r)+g (a e r)*(X e).1)=0)->
  ∃u∈S,∃v∈S,∃w∈S,f=u+h*w∧g=v+m*w)
 {l:Filter ι}
 (Y:ι->St->R×R)(u v:ι->LB->R)
 (hX:∀e,Filter.Tendsto (fun n=>Y n e) l (𝓝 (X e)))
 (hm:∀i,Filter.Tendsto (fun n=>u n i) l (𝓝 (m i)))
 (hh:∀i,Filter.Tendsto (fun n=>v n i) l (𝓝 (h i)))
 (hy:∀ᶠ n in l,∀e r,(Y n e).2=u n (a e r)*(Y n e).1+v n (a e r)):
 ∀ᶠ n in l,∃b∈S,(∀i,b i≠0)∧u n*b∈S∧v n*b∈S := by
  let test(Y:St->R×R):((LB->R)×(LB->R))→ₗ[R](St->(Fin 4)->R):={
   toFun w e:=D e (fun r=>w.1 (a e r)+w.2 (a e r)*(Y e).1)
   map_add' u v:=by
    funext e;rw[Pi.add_apply,←map_add];congr 1;funext r
    simp only[Pi.add_apply,Prod.fst_add,Prod.snd_add];ring
   map_smul' c w:=by
    funext e;rw[Pi.smul_apply,RingHom.id_apply,←Mp];congr 1;funext r
    simp only[Prod.smul_fst,Prod.smul_snd,Pi.smul_apply,sQ];ring
  }
  let vy(u v:LB->R):(↥S×↥S×↥S)→ₗ[R]((LB->R)×(LB->R)) :={
   toFun q:=(q.1.1+v*q.2.2.1,q.2.1.1+u*q.2.2.1)
   map_add' q r:=by apply Prod.ext<;>simp only[Prod.fst_add,Prod.snd_add,Submodule.coe_add]<;>ring
   map_smul' c q:=by apply Prod.ext<;>simp[smul_add]}
  have tk:(test X).ker<=(vy m h).range:=by
   intro w hw
   let⟨u,hu,v,hv,z,hz,h0,h1⟩:=generate _ _ (fun e=>CF (LinearMap.mem_ker.1 hw) e)
   exact⟨(⟨u,hu⟩,⟨v,hv⟩,⟨z,hz⟩),Prod.ext h0.s h1.s⟩
  let Inc(Y:St->R×R)(u v:LB->R):Prop:=∀e r,(Y e).2=u (a e r)*(Y e).1+v (a e r)
  have OO{Y}{u v}(hy:Inc Y u v)(q):test Y (vy u v q)=0:=by
   funext e;have hh:q.1.1+(Y e).1•q.2.1.1+(Y e).2•q.2.2.1∈S:=S.add_mem (S.add_mem q.1.2 (S.smul_mem _ q.2.1.2)) (S.smul_mem _ q.2.2.2);refine Eq.trans ?_ (ann _ hh e)
   change D e (fun r=>(q.1.1+v*q.2.2.1) (a e r)+(q.2.1.1+u*q.2.2.1) (a e r)*(Y e).1)=_;congr 1;funext r
   simp[ca,Pi.add_apply,Pi.mul_apply,Pi.smul_apply,sQ,hy e r];ring
  have difference{Y u v}(hy:Inc Y u v):test Y (h-v,m-u)=0:=by
   funext e
   have hh:h+(Y e).1•m-(Y e).2•(1:LB->R)∈S:=Submodule.sub_mem _ (Submodule.add_mem _ height
     (Submodule.smul_mem _ _ slope)) (Submodule.smul_mem _ _ one)
   refine Eq.trans ?_ (ann _ hh e);change D e (fun r=>(h-v) (a e r)+(m-u) (a e r)*(Y e).1)=_;congr 1;funext r
   simp only[ca,Pi.sub_apply,Pi.add_apply,Pi.smul_apply,Pi.one_apply,sQ,hy e r];ring
  let A (n) := test (Y n);let B (n) := vy (u n) (v n);let x (n) := (h - v n, m - u n)
  let H (e) := D e
  have ha (w) : Filter.Tendsto (fun n => A n w) l (𝓝 (test X w)) := by
    apply tendsto_pi_nhds.mpr;intro e
    let f (z : ℝ × ℝ) (r) := w.1 (a e r) + w.2 (a e r) * z.1
    have ht : Filter.Tendsto (fun n => f (Y n e)) l (𝓝 (f (X e))) :=
      tendsto_pi_nhds.mpr fun _ =>
        Tc.add (Tc.mul (hX e).fst_nhds)
    exact ((H e).continuous_of_finiteDimensional.tendsto _).comp ht
  have hb (q) : Filter.Tendsto (fun n => B n q) l (𝓝 (vy m h q)) := by
    exact (Tc.add ((tendsto_pi_nhds.mpr hh).mul Tc)).prodMk_nhds
      (Tc.add ((tendsto_pi_nhds.mpr hm).mul Tc))
  have hx : Filter.Tendsto x l (𝓝 0) := by
    have hu := (Tc (x := m)).sub (tendsto_pi_nhds.mpr hm)
    have hv := (Tc (x := h)).sub (tendsto_pi_nhds.mpr hh);rw [bf] at hu hv;exact hv.prodMk_nhds hu
  let⟨q,hq,hq'⟩ := Correction.kerLift _ _ tk
    A B ha hb (hy.mono fun _ hn => OO hn) x hx
      (hy.mono fun _ hn => difference hn)
  have hn : ∀ᶠ n in l, ∀ i, (1 + (q n).2.2.val i) ≠ 0 := by
    apply Ea.mpr;intro i
    have hc : Continuous (fun w : (↥S×↥S×↥S) => 1 + w.2.2.val i) :=
      continuous_const.add ((nY _).comp
        (by fun_prop))
    exact ((hc.tendsto 0).comp hq).eventually
      (isOpen_ne.mem_nhds (by simp))
  filter_upwards [hq',hn] with n he hn';let a := (q n).1.val;let c := (q n).2.1.val;let b := (q n).2.2.val
  change (a + v n * b,c + u n * b) = (h - v n,m - u n) at he
  have hu : u n * (1 + b) = m - c := by
    have ht := cA Prod.snd he;change c + u n * b = m - u n at ht
    rw [MD,mo];have ht' := eq_sub_iff_add_eq.mp ht;rw [← ht'];abel
  have hv : v n * (1 + b) = h - a := by
    have ht := cA Prod.fst he;change a + v n * b = h - v n at ht
    rw [MD,mo];have ht' := eq_sub_iff_add_eq.mp ht;rw [← ht'];abel
  refine ⟨1+b,Submodule.add_mem _ one (q n).2.2.property,hn',?_,?_⟩
  · rw [hu]
    exact Submodule.sub_mem _ slope (q n).2.1.property
  · rw [hv]
    exact Submodule.sub_mem _ height (q n).1.property
end Planar
end
section
open Finset Filter Topology FL.FR.Average FL.FR.Ay
open scoped Classical BigOperators
namespace Planar
universe u v
/- A single exceptional set controls countably many sampling estimates.
Also obtain a diagonal on which a decreasing family of sets has
almost surely the same intersection as all its standard sections. -/
set_option maxHeartbeats 1650000 in
lemma regularSamples (Ω:N->Type u) [∀n,Fintype (Ω n)] :
  let limit{X:Type}[TopologicalSpace X][Nonempty X](f:N->X):X:=(↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ).limUnder f
  let gate(p:Prop):R:=if p then 1 else 0
  let Fq{α:Type u}[Fintype α](p:α->Prop):R:=𝔼 x,gate (p x)
  let TY(P:(∀n,Ω n)->Prop):Prop:=∀ε:R,0<ε->∃A:(∀n,Ω n->Prop),(∀ᶠ n in (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ),Fq (A n)<=ε)∧∀r:(∀n,Ω n),(∀ᶠ n in (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ),¬A n (r n))->P r
  let sample(r:(∀n,Ω n))(f:(∀n,Ω n→R)):N->R:=fun n=>f n (r n)
  let Hr(r:(∀n,Ω n))(f:(∀n,Ω n→R)):R:=limit (sample r f)
  let move(π:(∀n,Equiv.Perm (Ω n)))(r:(∀n,Ω n)):(∀n,Ω n):=fun n=>π n (r n)
  let BD(f:(∀n,Ω n→R))(M:R):Prop:=∀n x,|f n x|<=M
  let diff(f g:(∀n,Ω n→R))(n:N):R:=𝔼 x,|f n x-g n x|
  let NR(f g:(∀n,Ω n→R)):Prop:=Filter.Tendsto (diff f g) (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ) (𝓝 0)
  let Profile(F:N->(∀n,Ω n→R))(g:(∀n,Ω n→R)):Prop:=∀ε:R,0<ε->∀δ:R,0<δ->∃m:N,∀k:N,∀ᶠ n in (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ),Fq (fun x=>∃j:N,m<=j∧j<=k∧ε< |F j n x-g n x|)<=δ
  let mass(f:(∀n,Ω n→R))(n:N):R:=𝔼 x,|f n x|
  let Lg(F:N->(∀n,Ω n→R))(g:(∀n,Ω n→R))(r:(∀n,Ω n)):Prop:=∀ε:R,0<ε->∀ᶠ j in aT,∀ᶠ n in (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ),|F j n (r n)-g n (r n)|<ε
  let dY(j:N):R:=(1/(2:R))^j
  let ER(F:N->N->(∀n,Ω n→R))(g:(∀n,Ω n→R)):Prop:=∀ε:R,0<ε->∃m:N,∀k:N,∀ᶠ n in (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ),∃E:Ω n->R,(∀x,0<=E x)∧(𝔼 x,E x)<=ε∧∀i≥m,i<=k->∀j≥m,j<=k->∀x,|F i j n x-g n x|<=E x
  ((((∀{P Q:(∀n,Ω n)->Prop}(_:TY P)(_:TY Q),TY (fun r=>P r∧Q r)) ∧
  (∀{P:(∀n,Ω n)->Prop}[∀n,Nonempty (Ω n)](_:TY P)(A:(∀n,Ω n->Prop)){δ}(_:0<δ)(_:∀ᶠ n in (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ),δ<=Fq (A n)),∃r:(∀n,Ω n),P r∧∀ᶠ n in (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ),A n (r n))) ∧
  ((∀{ι:Type v}[Countable ι]{T:ι->(∀n,Ω n)->Prop}(_:∀i,TY (T i)),TY (fun r=>∀i,T i r)) ∧
  ((∀{P:(∀n,Ω n)->Prop}(_:TY P)(π),TY (fun r=>P (move π r))) ∧
  (∀{A:N->(∀n,Ω n->Prop)}{C}(_:0<=C)(_:∀j,∀ᶠ n in (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ),Fq (A j n)<=C*dY j),TY (fun r=>∀ᶠ j in aT,∀ᶠ n in (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ),¬A j n (r n)))))) ∧
  (((∀{f:(∀n,Ω n→R)}{M}(_:∀ᶠ n in (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ),mass f n<=M),TY (fun r=>Filter.Tendsto (sample r f) (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ) (𝓝 (Hr r f)))) ∧
  ((∀{f g:(∀n,Ω n→R)}(_:NR f g),TY (fun r=>Filter.Tendsto (fun n=>f n (r n)-g n (r n)) (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ) (𝓝 0))) ∧
  (∀{F:N->(∀n,Ω n→R)}{M}(_:∀j,BD (F j) M)(_:∀t:R,0<t->∃j,∀ᶠ n in (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ),mass (F j) n<=t),TY (fun r=>∀ε:R,0<ε->∃j,|Hr r (F j)|<ε)))) ∧
  ((∀{F}{g:(∀n,Ω n→R)}(_:Profile F g),TY (Lg F g)) ∧
  ((∀{g:(∀n,Ω n→R)}{M:R}{F}(_:ER F g)(_:∀i j,BD (F i j) M)(_:BD g M),TY (fun r=>∀ε:R,0<ε->∃m:N,∀i≥m,∀j≥m,|Hr r (F i j)-Hr r g|<ε)) ∧
  (∀{J:Type v}[Finite J][∀n,Nonempty (Ω n)](A:J->N->(∀n,Ω n->Prop))(_:∀i j k,j<=k->∀n x,A i k n x->A i j n x)(Q:N->N->Prop)(_:∀j,∀ᶠ n in (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ),Q j n),∃ν:N->N,Filter.Tendsto ν (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ) aT∧(∀ᶠ n in (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ),Q (ν n) n)∧∀i,TY (fun r:(∀n,Ω n)=>(∀j,∀ᶠ n in (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ),A i j n (r n))->∀ᶠ n in (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ),A i (ν n) n (r n))))))) := by
  intro limit gate Fq TY sample Hr move BD diff NR Profile mass Lg dY ER
  have Lc{X:Type}[TopologicalSpace X][T2Space X][Nonempty X]{f}{s:Set X}(hs:IsCompact s)(h:∀ᶠ n in (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ),f n∈s):Filter.Tendsto f (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ) (𝓝 (limit f)):=by
   let⟨x,_,hx⟩:=hs.ultrafilter_le_nhds' ((Ultrafilter.of aT).map f) h;rw[Ultrafilter.coe_map] at hx
   have ht:Filter.Tendsto f (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ) (𝓝 x):=hx;unfold limit;rwa[ht.limUnder_eq]
  have lI{f}{M:R}(h:∀ᶠ n in (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ),|f n|<=M):Filter.Tendsto f (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ) (𝓝 (limit f)):=Lc (isCompact_Icc (a:=-M) (b:=M)) (h.m fun n hn=>abs_le.1 hn)
  have Im{f}{M:R}(h:∀n,0<=f n)(hb:∀n,f n<=M):Filter.Tendsto f (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ) (𝓝 (limit f)):=Lc (isCompact_Icc (a:=0) (b:=M)) (.fa fun n=>⟨h n,hb n⟩)
  have dP(j):0<dY j:=by unfold dY;positivity
  have dZ:Filter.Tendsto dY aT (𝓝 0):=tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) (by norm_num)
  have dyS(S:Finset N):∑i∈S,dY i<=2:=by
   apply(summable_geometric_two.sum_le_tsum S (fun i _=>(dP i).le)).tq
   exact tsum_geometric_two
  have dyA(j k):dY (j+k)=dY j*dY k:=pow_add ..
  have gA(p):0<=gate p:=by unfold gate;split<;>simp
  have gl(p):gate p<=1:=by unfold gate;split<;>simp
  have gO{p}(hp:p):gate p=1:=ip hp
  have Go{p}(hp:¬p):gate p=0:=iG hp
  have GM{p q}(h:p->q):gate p<=gate q:=by
   by_cases hp:p
   ·rw[gO hp,gO (h hp)]
   ·rw[Go hp]
    exact gA _
  have fq{α:Type u}[Fintype α]{p q:α->Prop}(h:∀x,p x->q x):Fq p<=Fq q:=EE fun x _=>GM (h x)
  have fO{α:Type u}[Fintype α](p q:α->Prop):Fq (fun x=>p x∨q x)<=Fq p+Fq q:=by
   unfold Fq;rw[←ED];apply EE;intro x _
   by_cases h:p x∨q x
   ·rw[gO h]
    rcases h with hp|hq
    ·rw[gO hp]
     exact AR (gA _)
    ·rw[gO hq]
     exact aD (gA _)
   ·rw[Go h]
    exact an (gA _) (gA _)
  have fQ{α:Type u}[Fintype α][Nonempty α](p:α->Prop):Fq p<=1:=expect_le univ_nonempty fun _ _=>gl _
  have fN{α:Type u}[Fintype α](p:α->Prop):0<=Fq p:=En fun _ _=>gA _
  have frU{α:Type u}[Fintype α](S:Finset N)(p:N->α->Prop):Fq (fun x=>∃j∈S,p j x)<=∑j∈S,Fq (p j):=by induction S using iO with
   |empty=>simp[Fq,gate,Finset.expect]
   |insert j S hj ih=>
    rw[sum_insert hj];apply Ln _ (Aa LR ih);apply Ln _ (fO _ _);simp
  have fm{α:Type u}[Fintype α]{p:α->Prop}{f:α->R}{t}(ht:0<t)(hf:∀x,0<=f x)(h:∀x,p x->t<=f x):Fq p<=(𝔼 x,f x)/t:=by
   unfold Fq;rw[Li ht,expect_mul];apply EE;intro x _;by_cases hp:p x
   ·rw[gO hp,om]
    exact h x hp
   ·rw[Go hp,zero_mul]
    exact hf x
  have DL(f g:(∀n,Ω n→R))(n:N){ε}(hε:0<ε):Fq (fun x=>ε< |f n x-g n x|)<=diff f g n/ε:=fm hε (fun _=>An _) (fun _ hx=>hx.le)
  have Fp{α:Type u}[Fintype α](π:Equiv.Perm α)(p):Fq (fun x=>p (π x))=Fq p:=PM π (fun x=>gate (p x))
  have FQ{α:Type u}[Fintype α]{p q:α->Prop}(hp:∀x,q x->p x):Fq (fun x=>p x∧¬q x)=Fq p-Fq q:=by
   unfold Fq;rw[←Ed]
   apply ec rfl;intro x _;by_cases h:q x
   ·simp[gate,h,hp _ h]
   ·simp[gate,h]
  have preserve{P:(∀n,Ω n)->Prop}(h:TY P)(π):TY (fun r=>P (move π r)):=by
   intro ε hε;let⟨A,hA,hp⟩:=h _ hε
   exact⟨fun n x=>A n (π n x),hA.m fun n hn=>(Fp (π n) _).le.trans hn,fun r hr=>hp _ hr⟩
  have mono{P Q:(∀n,Ω n)->Prop}(h:TY P)(h':∀r,P r->Q r):TY Q:=by intro ε hε;let⟨A,hA,hp⟩:=h _ hε;exact ⟨A,hA,fun r h=>h' r (hp r h)⟩
  have both{P Q:(∀n,Ω n)->Prop}(hp:TY P)(hq:TY Q):TY (fun r=>P r∧Q r):=by
   intro ε hε;let⟨A,hA,hp'⟩:=hp _ (Hp hε)
   let⟨B,hB,hq'⟩:=hq _ (Hp hε);refine⟨fun n x=>A n x∨B n x,?_,?_⟩
   ·filter_upwards[hA,hB] with n hn hn'
    exact(fO _ _).t ((Aa hn hn').t (by rw[add_halves]))
   ·intro r hr;exact ⟨hp' r (hr.m fun _ x a=>x (.inl a)),hq' r (hr.m fun _ x a=>x (.inr a))⟩
  have ofAll{P:(∀n,Ω n)->Prop}(h:∀r,P r):TY P:=by
   intro ε hε;refine⟨fun _ _=>False,.fa ?_,fun r _=>h r⟩;intro n
   simp[Fq,gate,Finset.expect,hε.le]
  have unt(A:N->(∀n,Ω n->Prop))(c:N->R){ε}(hc:∀j,∀ᶠ n in (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ),Fq (A j n)<=c j)(hs:∀S:Finset N,∑j∈S,c j<=ε):∃B:(∀n,Ω n->Prop),(∀ᶠ n in (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ),Fq (B n)<=ε)∧∀r:(∀n,Ω n),(∀ᶠ n in (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ),¬B n (r n))->∀j,∀ᶠ n in (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ),¬A j n (r n):=by
   let⟨ν,hν,hv⟩:=sw (fun j n=>Fq (A j n)<=c j) hc;refine⟨fun n x=>∃j∈range (ν n+1),A j n x,?_,?_⟩
   ·filter_upwards[hv] with n hn
    exact(frU _ (fun j=>A j n)).t
     ((su (fun i hi=>hn _ (Nat.le_of_lt_succ (mem_range.1 hi)))).t (hs _))
   ·intro r hr j
    filter_upwards[hr,hν.ev (EG j)] with n hn hj;exact fun h=>hn ⟨j,mem_range.2 (Nat.lt_succ_of_le hj),h⟩
  have nat{T:N->(∀n,Ω n)->Prop}(h:∀j,TY (T j)):TY (fun r=>∀j,T j r):=by
   intro ε hε
   choose A hA hT using fun j=>h j (ε/2*dY j) (MP (Hp hε) (dP j))
   have hs (S:Finset N):∑j∈S,ε/2*dY j<=ε:=by rw[←Mu];exact(mulL (dyS S) (Hp hε).le).t (by rw[div_mul_cancel₀ _ (by norm_num)])
   let⟨B,hB,hu⟩:=unt A _ hA hs;exact⟨B,hB,fun r hr j=>hT j r (hu r hr j)⟩
  have allOf{ι:Type v}[Countable ι]{T:ι->(∀n,Ω n)->Prop}(h:∀i,TY (T i)):TY (fun r=>∀i,T i r):=by
   rcases isEmpty_or_nonempty ι with hι|hι
   ·exact ofAll fun _ i=>isEmptyElim i
   let⟨f,hf⟩:=exists_surjective_nat ι
   apply mono (nat (fun j=>h (f j)));intro r hr i;obtain⟨j,rfl⟩:=hf i;exact hr j
  have found{P:(∀n,Ω n)->Prop}[∀n,Nonempty (Ω n)](h:TY P)(A:(∀n,Ω n->Prop)){δ}(hδ:0<δ)(hA:∀ᶠ n in (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ),δ<=Fq (A n)):∃r:(∀n,Ω n),P r∧∀ᶠ n in (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ),A n (r n):=by
   let⟨B,hB,hp⟩:=h _ (Hp hδ);let r:=fun n=>Classical.epsilon (fun x=>A n x∧¬B n x)
   have he:∀ᶠ n in (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ),A n (r n)∧¬B n (r n):=by
    filter_upwards[hA,hB] with n ha hb
    apply Classical.epsilon_spec (p:=fun x=>A n x∧¬B n x);by_contra! h';have h1:=fq h';linarith only[h1,ha,hb,hδ]
   exact ⟨r,hp r (he.m fun _ x=>x.2),he.m fun _ x=>x.1⟩
  have tail{A:N->(∀n,Ω n->Prop)}{C}(hC:0<=C)(h:∀j,∀ᶠ n in (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ),Fq (A j n)<=C*dY j):TY (fun r=>∀ᶠ j in aT,∀ᶠ n in (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ),¬A j n (r n)):=by
   intro ε hε;have ht:=(dZ.cm C).mc 2;rw[mul_zero,zero_mul] at ht;let⟨m,hm⟩:=((TO.1 ht).2 _ hε).exists
   have hs (S:Finset N):∑j∈S,C*dY (m+j)<=ε:=by simp[dyA,←mA,←Mu];exact(mulL (dyS S) (mN hC (dP m).le)).t hm.le
   let⟨B,hB,h'⟩:=unt (fun j=>A (m+j)) _ (fun j=>h (m+j)) hs;refine⟨B,hB,?_⟩;intro r hr
   filter_upwards[EG m] with j hj;simpa[Nat.add_sub_of_le hj] using h' r hr (j-m)
  have rare{A:(∀n,Ω n->Prop)}(h:Filter.Tendsto (fun n=>Fq (A n)) (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ) (𝓝 0)):TY (fun r=>∀ᶠ n in (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ),¬A n (r n)):=by
   intro ε hε
   exact⟨A,((TO.1 h).2 _ hε).m fun _ hn=>hn.le,fun _ hr=>hr⟩
  have lim{f}{M}(hf:BD f M)(r:(∀n,Ω n)):Filter.Tendsto (sample r f) (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ) (𝓝 (Hr r f)):=lI (.fa fun n=>hf n (r n))
  have finite{f:(∀n,Ω n→R)}{M}(h:∀ᶠ n in (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ),mass f n<=M):TY (fun r=>Filter.Tendsto (sample r f) (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ) (𝓝 (Hr r f))):=by
   intro ε hε;obtain⟨J,hJ,hJ0⟩:=(((TO.1 (NL.const_div_atTop _)).2 _ hε).and (eg 0)).exists
   refine⟨fun n x=>(J:R)< |f n x|,?_,?_⟩
   ·filter_upwards[h] with n hn
    have hpos:(0:R)<J:=by positivity
    exact(fm hpos (by simp) (fun _ hx=>hx.le)).t
     ((dd hn hpos.le).t hJ.le)
   ·intro r hr
    exact lI (M:=J) (hr.m fun _ hn=>lN hn)
  have agree{f g:(∀n,Ω n→R)}(h:NR f g):TY (fun r=>Filter.Tendsto (fun n=>f n (r n)-g n (r n)) (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ) (𝓝 0)):=by
   have ht (j):Filter.Tendsto (fun n=>Fq (fun x=>dY j< |f n x-g n x|)) (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ) (𝓝 0):=by
    have hh:=Filter.Tendsto.div_const h (dY j);rw[zd] at hh;exact Sq (fun _=>fN _) (fun n=>DL _ _ n (dP j)) hh
   apply mono (nat (T:=fun j r=>∀ᶠ n in (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ),¬dY j< |f n (r n)-g n (r n)|)
    (fun j=>rare (ht j)))
   intro r hr;apply Metric.tendsto_nhds.2;intro ε hε;let⟨j,hj⟩:=((TO.1 dZ).2 _ hε).exists
   filter_upwards[hr j] with n hn;rw[Dq,bZ];exact lt_of_le_of_lt (le_of_not_gt hn) hj
  have small{F:N->(∀n,Ω n→R)}{M}(hb:∀j,BD (F j) M)(h:∀t:R,0<t->∃j,∀ᶠ n in (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ),mass (F j) n<=t):TY (fun r=>∀ε:R,0<ε->∃j,|Hr r (F j)|<ε):=by
   have ht (k:N):TY (fun r=>∃j,|Hr r (F j)|<=dY k):=by
    intro δ hδ;have hk:=dP k
    let⟨j,hj⟩:=h (δ*dY k) (by positivity);refine⟨fun n x=>dY k< |F j n x|,?_,?_⟩
    ·filter_upwards[hj] with n hn
     exact(fm hk (by simp) (fun _ hx=>hx.le)).t
      ((Di hk).2 hn)
    ·intro r hr
     exact⟨j,Lt (lim (hb j) r).abs
      (hr.m fun _ hn=>lN hn)⟩
   apply mono (nat ht);intro r hr ε hε;let⟨k,hk⟩:=((TO.1 dZ).2 _ hε).exists;let⟨j,hj⟩:=hr k;exact ⟨j,lt_of_le_of_lt hj hk⟩
  have samples{F}{g:(∀n,Ω n→R)}(h:Profile F g):TY (Lg F g):=by
   have ht (i:N):TY (fun r=>∀ᶠ j in aT,∀ᶠ n in (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ),|F j n (r n)-g n (r n)|<=dY i):=by
    intro ε hε
    let⟨m,hm⟩:=h _ (dP i) _ hε;let A:=fun k n (x:Ω n)=>∃j:N,m<=j∧j<=k∧dY i< |F j n x-g n x|
    let⟨ν,hν,hv⟩:=sw (fun k n=>Fq (A k n)<=ε) hm;refine⟨fun n=>A (ν n) n,hv.m (fun n hn=>hn (ν n) LR),?_⟩
    intro r hr;filter_upwards[EG m] with j hj;filter_upwards[hr,hν.ev (EG j)] with n hn hjn;exact le_of_not_gt fun h=>hn ⟨j,hj,hjn,h⟩
   apply mono (nat ht);intro r hr ε hε;let⟨i,hi⟩:=((TO.1 dZ).2 _ hε).exists
   exact(hr i).m fun _ hj=>hj.m (fun _ x=>lt_of_le_of_lt x hi)
  have rectLimit{g:(∀n,Ω n→R)}{M:R}{F}(h:ER F g)(hb:∀i j,BD (F i j) M)(hg:BD g M):TY (fun r=>∀ε:R,0<ε->∃m:N,∀i≥m,∀j≥m,|Hr r (F i j)-Hr r g|<ε):=by
   have ht (a:N):TY (fun r=>∃m:N,∀i≥m,∀j≥m,|Hr r (F i j)-Hr r g|<=dY a):=by
    intro δ hδ;have ha:=dP a
    let⟨m,hm⟩:=h _ (MP hδ ha);let A:=fun k n (x:Ω n)=>∃i≥m,i<=k∧∃j≥m,j<=k∧dY a< |F i j n x-g n x|
    have hp (k):∀ᶠ n in (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ),Fq (A k n)<=δ:=by
     filter_upwards[hm k] with n hn;let⟨E,hE,hmean,hbound⟩:=hn
     apply Ln _ ((Di ha).2 hmean);apply fm ha hE
     rintro x ⟨i,hi,hin,j,hj,hjn,hx⟩
     exact hx.le.t (hbound i hi hin j hj hjn x)
    let⟨ν,hν,hv⟩:=sw (fun k n=>Fq (A k n)<=δ) hp;refine⟨fun n=>A (ν n) n,hv.m (fun n hn=>hn (ν n) LR),?_⟩
    intro r hr;refine⟨m,?_⟩;intro i hi j hj;apply Lt ((lim (hb i j) r).sub (lim hg r)).abs
    filter_upwards[hr,hν.ev (EG i),hν.ev (EG j)]
     with n hn hin hjn
    exact lN (fun hx=>hn ⟨i,hi,hin,j,hj,hjn,hx⟩)
   apply mono (nat ht);intro r hr ε hε;let⟨a,ha⟩:=((TO.1 dZ).2 _ hε).exists;let⟨m,hm⟩:=hr a
   exact⟨m,fun i hi j hj=>lt_of_le_of_lt (hm i hi j hj) ha⟩
  have select{J:Type v}[Finite J][∀n,Nonempty (Ω n)](A:J->N->(∀n,Ω n->Prop))(h:∀i j k,j<=k->∀n x,A i k n x->A i j n x)(Q:N->N->Prop)(hQ:∀j,∀ᶠ n in (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ),Q j n):∃ν:N->N,Filter.Tendsto ν (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ) aT∧(∀ᶠ n in (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ),Q (ν n) n)∧∀i,TY (fun r:(∀n,Ω n)=>(∀j,∀ᶠ n in (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ),A i j n (r n))->∀ᶠ n in (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ),A i (ν n) n (r n)):=by
   let c (i:J)(j:N):=limit (fun n=>Fq (A i j n))
   have hc (i:J)(j:N):Filter.Tendsto (fun n=>Fq (A i j n)) (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ) (𝓝 (c i j)):=Im (fun _=>fN _) (fun _=>fQ _)
   let m (i:J):=⨅j,c i j
   have hb (i:J):BddBelow (Set.range (c i)):=⟨0,by
    rintro _ ⟨j,rfl⟩
    exact ge_of_tendsto' (hc _ _) (fun _=>fN _)⟩
   have hg (j:N):∀ᶠ n in (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ),Q j n∧∀i,m i-dY j<Fq (A i j n):=by
    refine(hQ j).and (Ea.2 fun i=>?_)
    exact(hc i j).ev (lt_mem_nhds
     ((sub_lt_self _ (dP j)).te (ciInf_le (hb i) j)))
   let⟨ν,hν,hν'⟩:=sw _ hg;refine⟨ν,hν,hν'.m (fun n hn=>(hn _ LR).1),?_⟩;intro i ε he
   let⟨j,hj⟩:=exists_lt_of_ciInf_lt
    (show(⨅j,c i j)< m i+ε/3 from lt_add_of_pos_right _ (by positivity))
   refine⟨fun n x=>A i j n x∧¬A i (ν n) n x,?_,?_⟩
   ·filter_upwards[hν',hν.ev (EG j),(hc i j).ev (gx hj),(dZ.cp hν).ev (gx (show(0:R)<ε/3 by positivity))]
     with n hn hj' ht hd
    rw[FQ (h i j _ hj' n)];change dY (ν n)<ε/3 at hd;linarith only[(hn _ LR).2 i,ht,hd,he]
   ·intro r hr hr'
    exact(hr.and (hr' j)).m (by simp)
  exact ⟨⟨⟨@both,@found⟩,⟨@allOf,⟨@preserve,@tail⟩⟩⟩,⟨⟨@finite,⟨@agree,@small⟩⟩,⟨@samples,⟨@rectLimit,@select⟩⟩⟩⟩
end Planar
end
section
open Finset Filter Topology FL.FR.Average FL.FR.Ay
open scoped Classical BigOperators
namespace Planar
universe u
/- Square and rectangular limits for two commuting sequences of finite
permutations. At a typical marked point the sample field has the
projected mean, also after translating the origin. -/
set_option maxHeartbeats 1100000 in
lemma fieldMeans (Ω:N->Type u) [∀n,Fintype (Ω n)] [∀n,Nonempty (Ω n)]
    (X Y:(∀n,Equiv.Perm (Ω n))) (comm:∀n,Commute (X n) (Y n)) :
  let limit (f:N->R):R:=(↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ).limUnder f
  let shift{α:Type u}(π:Equiv.Perm α)(m:N)(f:α->R)(x:α):R:=𝔼 k∈range m,f ((π^k) x)
  let BD(f:(∀n,Ω n→R))(M:R):Prop:=∀n x,|f n x|<=M
  let mass(f:(∀n,Ω n→R))(n:N):R:=𝔼 x,|f n x|
  let diff(f g:(∀n,Ω n→R))(n:N):R:=𝔼 x,|f n x-g n x|
  let Ah(F:N->(∀n,Ω n→R))(g:(∀n,Ω n→R)):Prop:=∀ε:R,0<ε->∀ᶠ j in aT,∀ᶠ n in (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ),diff (F j) g n<=ε
  let Sh(π:(∀n,Equiv.Perm (Ω n)))(f:(∀n,Ω n→R))(m:N):(∀n,Ω n→R):=fun n=>shift (π n) m (f n)
  let PJ(π:(∀n,Equiv.Perm (Ω n)))(f g:(∀n,Ω n→R)):Prop:=Ah (Sh π f) g
  let gate(p:Prop):R:=if p then 1 else 0
  let Fq{α:Type u}[Fintype α](p:α->Prop):R:=𝔼 x,gate (p x)
  let TY(P:(∀n,Ω n)->Prop):Prop:=∀ε:R,0<ε->∃A:(∀n,Ω n->Prop),(∀ᶠ n in (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ),Fq (A n)<=ε)∧∀r:(∀n,Ω n),(∀ᶠ n in (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ),¬A n (r n))->P r
  let sample(r:(∀n,Ω n))(f:(∀n,Ω n→R)):N->R:=fun n=>f n (r n)
  let Hr(r:(∀n,Ω n))(f:(∀n,Ω n→R)):R:=limit (sample r f)
  let move(π:(∀n,Equiv.Perm (Ω n)))(r:(∀n,Ω n)):(∀n,Ω n):=fun n=>π n (r n)
  let sn(b:Bool)(i:N):ℤ:=if b then i else-(i:ℤ)
  let Rg(f:ℤ×ℤ->R)(u v:Bool)(i j:N):R:=𝔼 b∈range j,𝔼 a∈range i,f (sn u a,sn v b)
  let RM(f:ℤ×ℤ->R)(c:R):Prop:=∀u v:Bool,∀ε:R,0<ε->∃m:N,∀i≥m,∀j≥m,|Rg f u v i j-c|<ε
  let rf(f:ℤ×ℤ->R)(k:N)(p:ℤ×ℤ):R:=Rg (fun q=>f (q+p)) true true k k
  let Hm(f:ℤ×ℤ->R)(c:R):Prop:=RM f c∧∀ε:R,0<ε->∃k:N,0<k∧∃d:R,|d|<ε∧RM (fun p=>|rf f k p-c|) d
  let AlM(f:(ℤ×ℤ)->R)(c:R):Prop:=Hm f c∧∀k:N,0<k->∃d:R,RM (fun p=>|rf f k p-c|) d
  let translate(p:ℤ×ℤ):(∀n,Equiv.Perm (Ω n)):=fun n=>X n^p.1*Y n^p.2
  let field(r:(∀n,Ω n))(f:(∀n,Ω n→R))(p:ℤ×ℤ):R:=Hr (move (translate p) r) f
  let pair(f g:(∀n,Ω n→R))(M:R):Prop:=BD f M∧BD g M∧∃h:(∀n,Ω n→R),BD h M∧PJ X f h∧PJ Y h g
  (∀{f:(∀n,Ω n→R)}{M:R},BD f M->∃g,pair f g M)∧
  ∀{f g:(∀n,Ω n→R)}{M:R},pair f g M->
   (∀{ε:R},0<ε->∀ᶠ n in (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ),mass g n<=mass f n+ε)∧
   TY (fun r=>RM (field r f) (Hr r g))∧
   TY (fun r=>Hm (field r f) (Hr r g))∧
   TY (fun r=>AlM (field r f) (Hr r g))∧
   ((∀n x,0<=f n x)->TY (fun r=>Hm (field r f) (Hr r g)∧∀p:ℤ×ℤ,0<field r f p->0<Hr r g)) := by
  intro limit shift BD mass diff Ah Sh PJ gate Fq TY sample Hr move sn Rg RM rf Hm AlM translate field pair
  obtain ⟨_,_,ortho,_,_,_,project,both⟩:=finiteProjection Ω
  have pc{f:(∀n,Ω n→R)}{M:R}(hf:BD f M):∃g,pair f g M:=project X Y hf
  refine ⟨@pc,?_⟩
  obtain ⟨⟨⟨join,_⟩,allOf,moveTy,_⟩,⟨_,agree,small⟩,_,rectLimit,_⟩:=regularSamples.{_,0} Ω
  let NR(f g:(∀n,Ω n→R)):Prop:=Filter.Tendsto (diff f g) (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ) (𝓝 0)
  let act(π:(∀n,Equiv.Perm (Ω n)))(f:(∀n,Ω n→R)):(∀n,Ω n→R):=fun n x=>f n (π n x)
  let ER(F:N->N->(∀n,Ω n→R))(g:(∀n,Ω n→R)):Prop:=∀ε:R,0<ε->∃m:N,∀k:N,∀ᶠ n in (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ),∃E:Ω n->R,(∀x,0<=E x)∧(𝔼 x,E x)<=ε∧∀i≥m,i<=k->∀j≥m,j<=k->∀x,|F i j n x-g n x|<=E x
  let Inv(π:(∀n,Equiv.Perm (Ω n)))(f:(∀n,Ω n→R)):Prop:=NR (act π f) f
  let inv(π:(∀n,Equiv.Perm (Ω n))):(∀n,Equiv.Perm (Ω n)):=fun n=>(π n)⁻¹
  let power(π:(∀n,Equiv.Perm (Ω n)))(k:N):(∀n,Equiv.Perm (Ω n)):=fun n=>π n^k
  let orient(π:(∀n,Equiv.Perm (Ω n)))(b:Bool):(∀n,Equiv.Perm (Ω n)):=if b then π else inv π
  let RE(f:(∀n,Ω n→R))(u v:Bool)(i j:N):(∀n,Ω n→R):=Sh (orient Y v) (Sh (orient X u) f i) j
  let square(f:(∀n,Ω n→R))(k:N):(∀n,Ω n→R):=RE f true true k k
  let dY(j:N):R:=(1/(2:R))^j
  let dV(f g:(∀n,Ω n→R))(k:N):(∀n,Ω n→R):=fun n x=>|square f (k+1) n x-g n x|
  have mono{P Q:(∀n,Ω n)->Prop}(h:TY P)(h':∀r,P r->Q r):TY Q:=by intro ε hε;let⟨A,hA,hp⟩:=h _ hε;exact ⟨A,hA,fun r h=>h' r (hp r h)⟩
  have lI{f}{M:R}(h:∀ᶠ n in (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ),|f n|<=M):Filter.Tendsto f (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ) (𝓝 (limit f)):=by
   obtain ⟨x,_,hx⟩:=(isCompact_Icc (a:=-M) (b:=M)).ultrafilter_le_nhds' ((Ultrafilter.of aT).map f) (h.m (fun n hn=>abs_le.1 hn))
   rw[Ultrafilter.coe_map] at hx
   have ht:Filter.Tendsto f (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ) (𝓝 x):=hx
   unfold limit;rwa[ht.limUnder_eq]
  have lim{f}{M}(hf:BD f M)(r:(∀n,Ω n)):Filter.Tendsto (sample r f) (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ) (𝓝 (Hr r f)):=lI (.fa fun n=>hf n (r n))
  have nonneg{f:(∀n,Ω n→R)}{M:R}(hf:BD f M):0<=M:=(An _).t (hf 0 (Classical.arbitrary (Ω 0)))
  have shiftBound{f:(∀n,Ω n→R)}{M:R}(hf:BD f M)(hM:0<=M)(π:(∀n,Equiv.Perm (Ω n)))(k:N):BD (Sh π f k) M:=by
   intro n x
   rcases Nat.eq_zero_or_pos k with rfl|hk
   ·simpa[Sh,shift] using hM
   exact (AE _ _).t (expect_le (nonempty_range_iff.2 hk.ne') (fun j _=>hf n ((π n^j) x)))
  have dP(j):0<dY j:=by unfold dY;positivity
  have dZ:Filter.Tendsto dY aT (𝓝 0):=tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) (by norm_num)
  have DN(f g:(∀n,Ω n→R))(n):0<=diff f g n:=En fun _ _=>An _
  have dT(f g h:(∀n,Ω n→R))(n):diff f h n<=diff f g n+diff g h n:=by unfold diff;rw[←ED];exact EE (fun x _=>aL _ _ _)
  have DA(π:(∀n,Equiv.Perm (Ω n)))(f g)(n:N):diff (act π f) (act π g) n=diff f g n:=PM (π n) (fun x=>|f n x-g n x|)
  have map{f g:(∀n,Ω n→R)}(h:NR f g)(π):NR (act π f) (act π g):=by unfold NR;rwa[show diff (act π f) (act π g)=diff f g by funext n;exact DA ..]
  have trans{f g h:(∀n,Ω n→R)}(hfg:NR f g)(hgh:NR g h):NR f h:=by
   have hh:=Filter.Tendsto.add hfg hgh
   rw[add_zero] at hh;exact Sq (DN f h) (dT f g h) hh
  have multiple{f g:(∀n,Ω n→R)}{r}(h:NR f g):Filter.Tendsto (fun n=>r*diff f g n) (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ) (𝓝 0):=by simpa using Filter.Tendsto.const_mul r h
  have back{π:(∀n,Equiv.Perm (Ω n))}{f:(∀n,Ω n→R)}(h:Inv π f):Inv (inv π) f:=by
   have he:diff (act (inv π) f) f=diff (act π f) f:=by funext n;exact ji (π n) (f n)
   unfold Inv NR;rwa[he]
  have powers{π:(∀n,Equiv.Perm (Ω n))}{f:(∀n,Ω n→R)}(h:Inv π f)(j):Inv (power π j) f:=Sq (DN _ _) (fun n=>juP (π n) j (f n)) (multiple h)
  have signed{f:(∀n,Ω n→R)}{π}(h:Inv π f)(z:ℤ):Inv (fun n=>π n^z) f:=by cases z with
   |ofNat j=>
    simp;exact powers h _
   |negSucc j=>
    have he:(fun n=>π n^Int.negSucc j)=power (inv π) (j+1):=by rfl
    rw[he];exact powers (back h) _
  have travel{f:(∀n,Ω n→R)}(hx:Inv X f)(hy:Inv Y f)(p):Inv (translate p) f:=by exact trans (map (signed hx p.1) (fun n=>Y n^p.2)) (signed hy p.2)
  have sumShift(p q)(n):translate (p+q) n=translate p n*translate q n:=by
   simp[translate,Prod.fst_add,Prod.snd_add,zpow_add]
   rw[mA,←mA (X n^q.1),((comm n).zpow_zpow q.1 p.2).eq];group
  have additive(r)(f)(p q):field (move (translate p) r) f q=field r f (q+p):=by
   have he:move (translate q) (move (translate p) r)=move (translate (q+p)) r:=by
    funext n
    unfold move;rw[sumShift];rfl
   unfold field;rw[he]
  have signedEq(π:(∀n,Equiv.Perm (Ω n)))(u)(a n:N):π n^sn u a=orient π u n^a:=by cases u<;>simp[orient,sn,inv,inv_pow,zpow_neg]
  have finiteRect(f)(u v)(i j n)(x):RE f u v i j n x=Rg (fun p=>f n (translate p n x)) u v i j:=by simp[RE,Sh,shift,Rg,translate,Equiv.Perm.mul_apply,signedEq]
  have bounded{f}{M}(hf:BD f M)(hM:0<=M)(u v)(i j):BD (RE f u v i j) M:=shiftBound (shiftBound hf hM (orient X u) i) hM (orient Y v) j
  have averages(r:(∀n,Ω n)){f}{M}(hf:BD f M)(u v:Bool)(i j:N):Hr r (RE f u v i j)=Rg (field r f) u v i j:=by
   apply Filter.Tendsto.limUnder_eq;change Filter.Tendsto (fun n=>RE f u v i j n (r n)) (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ) (𝓝 (Rg (field r f) u v i j))
   simp[finiteRect,Rg];refine ta (range j) (fun b=>ta (range i) (fun a=>?_))
   exact lim hf (move (translate (sn u a,sn v b)) r)
  have invX{f g:(∀n,Ω n→R)}{M:R}(h:pair f g M):Inv X g:=(both comm h).1
  have invY{f g:(∀n,Ω n→R)}{M:R}(h:pair f g M):Inv Y g:=(both comm h).2.1
  have massBound{f g:(∀n,Ω n→R)}{M:R}(h:pair f g M){ε:R}(he:0<ε):∀ᶠ n in (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ),mass g n<=mass f n+ε:=(both comm h).2.2.2.1 he
  have same{f g:(∀n,Ω n→R)}{M:R}(h:pair f g M):TY (fun r=>∀p:ℤ×ℤ,field r g p=Hr r g):=by
   apply allOf (ι:=ℤ×ℤ);intro p
   have hb:BD (act (translate p) g) M:=fun n x=>h.2.1 n _
   have h0:NR (act (translate p) g) g:=travel (invX h) (invY h) p
   exact mono (agree (f:=act (translate p) g) (g:=g) h0) fun r hr=>sub_eq_zero.1 (lU ((lim hb r).sub (lim h.2.1 r)) hr)
  have rg{f g:(∀n,Ω n→R)}{M:R}(h:pair f g M):TY (fun r=>RM (field r f) (Hr r g)):=by
   apply allOf (ι:=Bool);intro u;apply allOf (ι:=Bool);intro v
   apply mono (rectLimit (F:=RE f u v) (g:=g) (M:=M) ((both comm h).2.2.2.2 u v) (bounded h.1 (nonneg h.1) u v) h.2.1)
   intro r hr ε hε
   obtain ⟨m,hm⟩:=hr ε hε
   refine ⟨m,?_⟩
   intro i hi j hj
   rw[←averages r h.1]
   exact hm _ hi _ hj
  have dev{f g:(∀n,Ω n→R)}{M:R}(h:pair f g M)(k):BD (dV f g k) (2*M):=by
   intro n x;unfold dV;rw[abs_abs]
   exact(AS _ _).t ((Aa
    (bounded h.1 (nonneg h.1) true true (k+1) (k+1) n x)
    (h.2.1 n x)).t (by linarith only))
  have smallMass{f g:(∀n,Ω n→R)}{M:R}(h:pair f g M){ε}(hε:0<ε):∃k,∀ᶠ n in (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ),mass (dV f g k) n<=ε:=by
   let⟨j,hj,hj0⟩:=(((both comm h).2.2.1 _ hε).and (eg 0)).exists;rcases j with _|k
   ·omega
   ·refine⟨k,?_⟩
    simp only[mass,dV,abs_abs];exact hj
  have difference{f g:(∀n,Ω n→R)}{M:R}(h:pair f g M){r}(hc:∀p,field r g p=Hr r g)(k)(p):field r (dV f g k) p=|rf (field r f) (k+1) p-Hr r g|:=by
   let s:=move (translate p) r;have hb:BD (square f (k+1)) M:=bounded h.1 (nonneg h.1) true true (k+1) (k+1)
   have he:field r (dV f g k) p=|Hr s (square f (k+1))-Hr s g|:=Filter.Tendsto.limUnder_eq (((lim hb s).sub (lim h.2.1 s)).abs)
   have he':Hr s g=Hr r g:=hc p;rw[he,he'];unfold square rf;rw[averages s h.1]
   rw[show field s f=(fun q=>field r f (q+p)) from funext (additive r f p)]
  intro f g M h
  refine ⟨fun he=>massBound h he,rg h,?_⟩
  have hom:TY (fun r=>Hm (field r f) (Hr r g)):=by
   choose D hD using fun k=>pc (dev h k)
   have hs (t:R)(ht:0<t):∃k,∀ᶠ n in (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ),mass (D k) n<=t:=by
    let⟨k,hk⟩:=smallMass h (Hp ht);refine⟨k,?_⟩
    filter_upwards[hk,massBound (hD k) (Hp ht)] with n hn hn'
    linarith only[hn,hn']
   have low:=small (F:=D) (M:=2*M) (fun k=>(hD k).2.1) hs
   apply mono (join (rg h) (join (same h) (join low (allOf (fun k=>rg (hD k))))))
   rintro r ⟨hr,hc,hsmall,hrect⟩;refine⟨hr,?_⟩
   intro ε hε;let⟨k,hk⟩:=hsmall _ hε;refine⟨k+1,SU _,Hr r (D k),hk,?_⟩
   rw[←funext (difference h hc k)];exact hrect k
  refine ⟨hom,?_,?_⟩
  ·choose D hD using fun k=>pc (dev h k)
   apply mono (join hom (join (same h) (allOf (fun k=>rg (hD k)))))
   rintro r ⟨hr,hc,hs⟩
   refine ⟨hr,?_⟩
   rintro (_|k) hk
   ·omega
   ·refine ⟨Hr r (D k),?_⟩
    rw[←funext (difference h hc k)];exact hs k
  intro hf
  let ct(t x:R):R:=max (t-max x 0) 0
  have cN(t x):0<=ct t x:=lX _ _
  have uo{t}(ht:0<t)(x):ct t x<=t:=max_le (by simp) ht.le
  have Cz(t x y):|ct t x-ct t y|<=1*|x-y|:=by 
   unfold ct;rw[om];apply(abs_max_sub_max_le_abs ..).t
   rw[sub_sub_sub_cancel_left,aC];exact abs_max_sub_max_le_abs ..
  have cU{t}(ht:0<t)(x):ct t x*x<=t^2:=by
   rcases la x t with hx|hx
   ·rw[sq]
    exact(mulL hx (cN _ _)).t
     (mulR (uo ht _) ht.le)
   ·unfold ct;rw[max_eq_right (sub_nonpos.2 (hx.t (Lx _ _))),zero_mul]
    exact sN _
  have lipschitz{π:(∀n,Equiv.Perm (Ω n))}{a:(∀n,Ω n→R)}(hh:Inv π a){c}(φ:R->R)(hφ:∀x y,|φ x-φ y|<=c*|x-y|):Inv π (fun n x=>φ (a n x)):=by
   apply Sq (DN _ _) _ (multiple (r:=c) hh);intro n;unfold diff;rw[mx];exact EE fun _ _=>hφ _ _
  have gA(p):0<=gate p:=by unfold gate;split<;>simp
  have gO{p}(hp:p):gate p=1:=ip hp
  have Go{p}(hp:¬p):gate p=0:=iG hp
  have fm{α:Type u}[Fintype α]{p:α->Prop}{f:α->R}{t}(ht:0<t)(hf:∀x,0<=f x)(h:∀x,p x->t<=f x):Fq p<=(𝔼 x,f x)/t:=by
   unfold Fq;rw[Li ht,expect_mul];apply EE;intro x _;by_cases hp:p x
   ·rw[gO hp,om]
    exact h x hp
   ·rw[Go hp,zero_mul]
    exact hf x
  have low{δ t}(hδ:0<δ)(ht:0<t):∀ᶠ n in (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ),Fq (fun x=>δ<f n x∧g n x<t/2)<=4*t/δ:=by
   let z:=fun n x=>ct t (g n x);have hz:BD z t:=fun _ _=>(Ao (cN _ _)).le.trans (uo ht _)
   have hi:Filter.Tendsto (fun n=>(𝔼 x,z n x*g n x)-𝔼 x,z n x*f n x) (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ) (𝓝 0):=by
    have hb:=h.2.2.choose_spec.1;have hp:=h.2.2.choose_spec.2.1;have hq:=h.2.2.choose_spec.2.2
    simpa using
     (ortho (π:=Y) (f:=h.2.2.choose) (g:=g) (z:=z) (M:=M) (K:=t) hq hb hz (lipschitz (π:=Y) (a:=g) (c:=1) (invY h) (ct t) (Cz t))).add (ortho (π:=X) (f:=f) (g:=h.2.2.choose) (z:=z) (M:=M) (K:=t) hp h.1 hz (lipschitz (π:=X) (a:=g) (c:=1) (invX h) (ct t) (Cz t)))
   filter_upwards[(TO.1 hi).1 (-(t^2)) (neg_neg_of_pos (by positivity))] with n hn
   have he:(𝔼 x,z n x*g n x)<=t^2:=expect_le univ_nonempty fun _ _=>cU ht _
   have hb:(𝔼 x,z n x*f n x)<=2*t^2:=by linarith only[he,hn]
   have hc:0<t/2*δ:=by positivity
   apply Ln _ (show(𝔼 x,z n x*f n x)/(t/2*δ)<=4*t/δ from
    (dd hb hc.le).t (lq (by field_simp;ring)))
   apply fm hc (fun x=>mN (cN _ _) (hf n x));rintro x ⟨hx,hx'⟩
   have hv:t/2<=z n x:=by have hh:max (g n x) 0<=t/2:=max_le hx'.le (Hp ht).le;exact le_max_of_le_left (by linarith only[hh])
   exact (mul_le_mul hv hx.le hδ.le (cN _ _))
  have positive:TY (fun r=>0<Hr r f->0<Hr r g):=by
   have hh (j):TY (fun r=>dY j<Hr r f->0<Hr r g):=by
    intro ε hε;let t:=ε*dY j/4;have hj:=dP j
    have ht:0<t:=by positivity
    refine⟨fun n x=>dY j<f n x∧g n x<t/2,?_,?_⟩
    ·have he:4*t/dY j=ε:=by unfold t;field_simp
     simpa[he] using low hj ht
    ·intro r hr hr'
     apply(Hp ht).te;apply gf (lim h.2.1 r);filter_upwards[hr,(TO.1 (lim h.1 r)).1 _ hr'] with n hn hn'
     exact lN (fun h'=>hn ⟨hn',h'⟩)
   apply mono (allOf hh);intro r hr hr';let⟨j,hj⟩:=((TO.1 dZ).2 _ hr').exists;exact hr j hj
  refine join hom ?_
  apply allOf (ι:=ℤ×ℤ);intro p
  apply mono (join (moveTy positive (translate p)) (same h))
  rintro r ⟨hr,hc⟩ h'
  rw[←hc p];exact hr h'
end Planar
end
section
open Finset Filter Module NumberField FL.FR.Atlas
open scoped Classical BigOperators
namespace Planar
/- Enough rational rays, avoiding small hyperplanes, fix a linear
chart up to homothety. Express all rational rays using a uniform
finite set of coordinates in the rescaled basis. -/
set_option maxHeartbeats 1700000 in
lemma projectiveFrames (E:Type*)[NA E][NormedSpace R E](K:IntermediateField ℚ R)(α:Type*)(cache:Finset R->Finset R) :
  let HS(X:Finset α)(x:α->E)(M:R):=∀y:E→ₗ[R] R,y≠0->(#(X.filter fun l=>y (x l)=0):R)<M
  let Sp(X:Finset α)(x:α->E):=∀y:E→ₗ[R] R,(∀l∈X,y (x l)=0)->y=0
  let Uses(U:Finset R)(C:E≃ₗ[R] (Fin (finrank R E)->R))(x:E):=∃t:R,t≠0∧∀i,C (t•x) i∈U
  let HT(U:Finset R)(x:α->E)(Z:Finset α):=∃C:E≃ₗ[R] (Fin (finrank R E)->R),∀l∈Z,Uses U C (x l)
  let RI(K:IntermediateField ℚ R)(C:(E≃ₗ[ℝ](Fin (finrank ℝ E)->ℝ)))(x:E):=∀i,C x i∈K
  let Ray(K:IntermediateField ℚ R)(C:(E≃ₗ[ℝ](Fin (finrank ℝ E)->ℝ)))(x:E):=∃t:R,t≠0∧RI K C (t•x)
  let LI(U:Finset R)(C:(E≃ₗ[ℝ](Fin (finrank ℝ E)->ℝ)))(x:α->E)(X:Finset α)(s:α->R):=(∀i∈X,s i≠0)∧∀l∈X,∀i,C (s l•x l) i∈U
  let Match(K:IntermediateField ℚ R)(C D:(E≃ₗ[ℝ](Fin (finrank ℝ E)->ℝ)))(a:R):=a≠0∧∀u,RI K C u↔RI K D (a•u)
  let bg:R:=(finrank R E:R)+1
  let divides(U:Finset R):=(U×ˢ U).image (fun p=>p.1/p.2)
  let refined(U:Finset R):=divides (divides (cache U))
  (∀{C:(E≃ₗ[ℝ](Fin (finrank ℝ E)->ℝ))}{B:Basis ((Fin (finrank ℝ E))) R E}{u:E}{U:Finset R},(∀i j,C (B i) j∈U)->
    (∀j,C u j∈insert 0 (insert 1 U))->∀i,B.equivFun u i∈cache U)->
  (∀{X:Finset α}{x:α->E}{s:α->R},Sp X x->(∀i∈X,s i≠0)->
    ∃B:Basis ((Fin (finrank ℝ E))) R E,∀j,∃l∈X,B j=s l•x l)->
  (∀{X:Finset α}{x:α->E}{C D:(E≃ₗ[ℝ](Fin (finrank ℝ E)->ℝ))}{t:R},HS X x t->0<t->bg*t<#X->
   (∀i∈X,Ray K C (x i))->(∀i∈X,Ray K D (x i))->∃a:R,Match K C D a)∧
  ∀{U:Finset R}{C:(E≃ₗ[ℝ](Fin (finrank ℝ E)->ℝ))}{X:Finset α}{x:α->E}{t:R},HS X x t->0<t->bg*t<#X->HT U x X->
   (∀i∈X,x i≠0)->(∀i∈X,Ray K C (x i))->
   ∃(D:(E≃ₗ[ℝ](Fin (finrank ℝ E)->ℝ)))(s:α->R),LI (refined U) D x X s∧∀i∈X,RI K C (s i•x i) := by
  intro HS Sp Uses HT RI Ray LI Match bg divides refined bC bO
  let tK(K:IntermediateField ℚ R):=(projection K).choose
  have tKC(x:K):tK K x=x:=(projection K).choose_spec x
  have cK{u}(hu:u∈K):(tK K u:R)=u:=cA Subtype.val (tKC (⟨u,hu⟩:K))
  have KM{u}(hu:u∈K)(v):tK K (u*v)=tK K u*tK K v:=by
   have hh:=Mp (tK K) (⟨u,hu⟩:K) v
   change tK K (u*v)=(⟨u,hu⟩:K)*tK K v at hh;exact hh.t (cA (·*tK K v) (tKC (⟨u,hu⟩:K)).s)
  have riSmul{C:(E≃ₗ[ℝ](Fin (finrank ℝ E)->ℝ))}{u:E}{a:R}(h:RI K C u)(ha:a∈K):RI K C (a•u):=by intro i;rw[Mp,Pi.smul_apply,sQ];exact K.mul_mem ha (h _)
  have project{C:(E≃ₗ[ℝ](Fin (finrank ℝ E)->ℝ))}{u:E}{ι:Type}{z:ι->E}{I:Finset ι}(h:∀i∈I,RI K C (z i))(hu:RI K C u){r:ι->R}(he:u=∑i∈I,r i•z i):u=∑i∈I,(tK K (r i):R)•z i:=by
   apply C.injective;funext j;have hh:=cA (fun x=>tK K (C x j)) he;simp at hh⊢;rw[←cK (hu j),hh]
   rw[show(↑(∑i∈I,tK K (r i*C (z i) j)):R)=∑i∈I,(tK K (r i*C (z i) j):R) from map_sum K.val _ _];apply Sc rfl
   intro i hi;rw[Mc (r i),KM (h i hi j)];change(tK K (C (z i) j):R)*(tK K (r i):R)=_;rw[cK (h i hi j),Mc]
  have coordinate{C:(E≃ₗ[ℝ](Fin (finrank ℝ E)->ℝ))}{u:E}{ι:Type}[Fintype ι]{B:Basis ι R E}(h:RI K C u)(hb:∀i,RI K C (B i))(i:ι):B.equivFun u i∈K:=by
   have he:u=B.equivFun.symm (fun j=>(tK K (B.equivFun u j):R)):=by
    rw[Basis.equivFun_symm_apply]
    exact(project (I:=univ) (fun j _=>hb j) h (by simp))
   exact(CF (B.equivFun.eq_symm_apply.1 he) i).s ▸ (by simp)
  let ft(B:Basis ((Fin (finrank ℝ E))) R E){r:(Fin (finrank ℝ E))->R}(hr:∀i,r i≠0):=B.unitsSMul fun i=>Units.mk0 _ (hr i)
  have sy(B){r:(Fin (finrank ℝ E))->R}(hr:∀i,r i≠0)(i:(Fin (finrank ℝ E))):ft B hr i=r i•B i:=by simp[ft,Basis.unitsSMul_apply]
  have hO(B){r:(Fin (finrank ℝ E))->R}(hr:∀i,r i≠0)(u:E)(a:R)(i:(Fin (finrank ℝ E))):(ft B hr).equivFun (a•u) i=a*B.equivFun u i/r i:=by
   have he:a•u=(ft B hr).equivFun.symm
     (fun i=>a*B.equivFun u i/r i):=by
    rw[Basis.equivFun_symm_apply]
    calc
     _=∑i,a•B.equivFun u i•B i:=by rw[←Finset.smul_sum,B.sum_equivFun]
     _=_:=Sc rfl fun j _=>by rw[sy,sS,sS,divC _ (hr j)]
   exact CF ((ft B hr).equivFun.eq_symm_apply.1 he) i
  have raI{C:(E≃ₗ[ℝ](Fin (finrank ℝ E)->ℝ))}{B:Basis ((Fin (finrank ℝ E))) R E}{u:E}(hb:∀i,RI K C (B i)):RI K C u↔∀i,B.equivFun u i∈K:=by
   refine⟨fun h=>coordinate h hb,fun h=>?_⟩
   have hh:RI K C (∑i∈univ,(fun i => B.equivFun u i • B i) i):=by
    intro j;rw[map_sum,sY]
    exact K.sum_mem fun i hi=>(fun i x => riSmul (hb i) (h i)) i hi j
   rwa[B.sum_equivFun] at hh
  have rev{C D:(E≃ₗ[ℝ](Fin (finrank ℝ E)->ℝ))}{a:R}(h:Match K C D a):Match K D C a⁻¹:=by refine⟨iz h.1,fun v=>?_⟩;rw[h.2,smul_inv_smul₀ h.1]
  have transfer{C D:(E≃ₗ[ℝ](Fin (finrank ℝ E)->ℝ))}{a:R}{u:E}(h:Match K C D a)(hu:Ray K C u):Ray K D u:=by
   let⟨t,ht,hu⟩:=hu
   exact⟨a*t,mz h.1 ht,by rw[mul_smul];exact(h.2 _).1 hu⟩
  have scale{C:(E≃ₗ[ℝ](Fin (finrank ℝ E)->ℝ))}{u:E}{a:R}(h:Ray K C u)(ha:a≠0):Ray K C (a•u):=by
   let⟨t,ht,hu⟩:=h
   exact⟨t/a,div_ne_zero ht ha,by rw[sS,divC _ ha];exact hu⟩
  have mOB{C D:(E≃ₗ[ℝ](Fin (finrank ℝ E)->ℝ))}{B:Basis ((Fin (finrank ℝ E))) R E}{a:R}(hc:∀i,RI K C (B i))(ha:a≠0)(hd:∀i,RI K D (a•B i)):Match K C D a:=by
   have hd':∀i,RI K D (ft B (fun _=>ha) i):=fun i=>by rw[sy];exact hd i
   refine⟨ha,fun v=>?_⟩
   rw[raI hc,raI hd'];simp[hO,Dc _ ha]
  have mOF{C D:(E≃ₗ[ℝ](Fin (finrank ℝ E)->ℝ))}{B:Basis ((Fin (finrank ℝ E))) R E}{u:E}(hc:∀i,RI K C (B i))(hd:∀i,Ray K D (B i))(hu:RI K C u)(hn:∀i,B.equivFun u i≠0)(hv:Ray K D u):∃a:R,Match K C D a:=by
   unfold Ray at hd;choose r hr h using hd;let⟨a,ha,hu'⟩:=hv;refine⟨a,mOB hc ha ?_⟩
   have hh:∀i,RI K D (ft B hr i):=fun i=>by rw[sy];exact h i
   intro i;have he:=coordinate hu' hh i;rw[hO] at he
   have hz:=riSmul (h i) (by
    have:=K.div_mem he (coordinate hu hc i)
    rwa[div_right_comm,mul_div_cancel_right₀ _ (hn i)] at this)
   rwa[sS,divC _ (hr i)] at hz
  have unique{X:Finset α}{x:α->E}{M}(h:HS X x M){Z}(hz:Z⊆X)(hm:M<=#Z){y:E→ₗ[R] R}(hy:∀l∈Z,y (x l)=0):y=0:=by
   by_contra hn
   exact(h y hn).neG (hm.t (Cl.2 (CL
    (fun i hi=>mf.2 ⟨hz hi,hy i hi⟩))))
  have spanning{X:Finset α}{x:α->E}{t:R}(h:HS X x t)(hx:t<=#X):Sp X x:=fun _ hz=>unique h (Subset.refl _) hx hz
  have one:1<=bg:=by unfold bg;simp
  have FO{X:Finset α}{x:α->E}{t:R}{s:α->R}(hx:HS X x t)(ht:0<t)(hc:bg*t<#X)(hs:∀i∈X,s i≠0):∃B:Basis ((Fin (finrank ℝ E))) R E,(∀j,∃l∈X,B j=s l•x l)∧∃l∈X,∀j,B.equivFun (s l•x l) j≠0:=by
   have hh:=spanning hx ((lu ht.le one).t hc.le);obtain⟨B,hb⟩:=bO hh hs
   obtain⟨l,hl,h⟩:∃l∈X,∀i,B.equivFun (x l) i≠0:=by
    by_contra! h
    let T (i:(Fin (finrank ℝ E))):=X.filter fun l=>B.coord i (x l)=0
    have he:X⊆univ.biUnion T:=by
     intro l hl;let⟨j,hj⟩:=h l hl;exact mem_biUnion.2 ⟨j,mem_univ _,mf.2 ⟨hl,hj⟩⟩
    have hi (i:(Fin (finrank ℝ E))):(#(T i):R)<=t:=by
     have hh:B.coord i≠0:=by intro hz;have hh:B.equivFun (B i) i=0:=DFunLike.congr_fun hz (B i);simp at hh
     exact(hx _ hh).le
    have hl:=(Cl (α:=R)).2 ((CL he).t card_biUnion_le);rw[Nat.cast_sum] at hl
    have hp:=hl.t (su (fun i _=>hi i));simp only[sK,card_univ,nE,cf] at hp;unfold bg at hc
    linarith only[hp,hc,ht]
   exact⟨B,hb,l,hl,fun j=>by rw[Mp,Pi.smul_apply,sQ];exact mz (hs l hl) (h _)⟩
  have chooseChart{U:Finset R}{X:Finset α}{x:α->E}(h:HT U x X):∃(C:(E≃ₗ[ℝ](Fin (finrank ℝ E)->ℝ)))(s:α->R),LI U C x X s:=by
   let⟨C,h⟩:=h;unfold Uses at h;choose! s hs h1 using h
   exact ⟨C,s,hs,h1⟩
  have shr{X:Finset α}{x:α->E}{C D:(E≃ₗ[ℝ](Fin (finrank ℝ E)->ℝ))}{t:R}(hx:HS X x t)(ht:0<t)(hc:bg*t<#X)(hC:∀i∈X,Ray K C (x i))(hD:∀i∈X,Ray K D (x i)):∃a:R,Match K C D a:=by
   obtain⟨s,hs,hh⟩:∃s:α->R,(∀i∈X,s i≠0)∧∀i∈X,RI K C (s i•x i):=by
    unfold Ray at hC;choose! s hs hs' using hC
    exact⟨s,hs,hs'⟩
   let⟨B,hb,l,hl,hb'⟩:=FO hx ht hc hs;refine mOF (B:=B) ?_ ?_ (hh _ hl) hb' (scale (hD _ hl) (hs _ hl))
   ·intro j
    let⟨i,hi,he⟩:=hb j;rw[he];exact hh _ hi
   intro j;let⟨i,hi,he⟩:=hb j;rw[he];exact scale (hD _ hi) (hs _ hi)
  have ratio{U:Finset R}{a b:R}(ha:a∈U)(hb:b∈U):a/b∈divides U:=mG.2 ⟨(a,b),(mem_product.2 ⟨ha,hb⟩),rfl⟩
  have normalize{U:Finset R}{C:(E≃ₗ[ℝ](Fin (finrank ℝ E)->ℝ))}{u:E}(h:Ray K C u)(hn:u≠0)(hu:∀i,C u i∈U):∃r:R,r≠0∧RI K C (r•u)∧∀i,C (r•u) i∈divides U:=by
   let⟨j,hj⟩:=ey C hn;refine⟨(C u j)⁻¹,iz hj,fun i=>?_,fun i=>?_⟩
   ·rw[Mp,Pi.smul_apply,sQ,←div_eq_inv_mul]
    exact(by
     let⟨a,ha,hh⟩:=h;have hd:=K.div_mem (hh i) (hh j)
     simpa only[Mp,Pi.smul_apply,sQ,mul_div_mul_left _ _ ha] using hd)
   rw[Mp,Pi.smul_apply,sQ,←div_eq_inv_mul];exact ratio (hu i) (hu j)
  have standard{C:(E≃ₗ[ℝ](Fin (finrank ℝ E)->ℝ))}{B:Basis ((Fin (finrank ℝ E))) R E}{u:E}(hr:∀i,Ray K C (B i))(hu:Ray K C u)(hh:∀i,B.equivFun u i=1):∃a:R,Match K B.equivFun C a:=by
   refine mOF (B:=B) ?_ hr ?_ ?_ hu
   ·intro j k
    rw[Basis.equivFun_self];split<;>simp
   ·intro j
    rw[hh];simp
   intro i;rw[hh];exact one_ne_zero
  have refineBasis{U:Finset R}{C D:(E≃ₗ[ℝ](Fin (finrank ℝ E)->ℝ))}{B:Basis ((Fin (finrank ℝ E))) R E}{u:E}(hb:∀i j,D (B i) j∈U)(hl:∀i,Ray K C (B i))(hu:Ray K C u)(hU:∀i,D u i∈U)(hn:∀i,B.equivFun u i≠0):∃(B':Basis ((Fin (finrank ℝ E))) R E)(a:R),Match K B'.equivFun C a∧∀y,(∀i,D y i∈U)->∀i,B'.equivFun y i∈divides (cache U):=by
   let B':=ft B hn
   have he (y:E)(i:(Fin (finrank ℝ E))):B'.equivFun y i=B.equivFun y i/B.equivFun u i:=by
    simpa only[one_smul,om] using hO B hn y 1 i
   let⟨a,ha⟩:=standard (B:=B') (fun i=>by
    rw[show B' i=_ from sy B hn i];exact scale (hl i) (hn i)) hu (fun i=>(he _ i).t (div_self (hn i)))
   refine⟨B',a,ha,fun y hy i=>?_⟩;rw[he]
   exact ratio (bC hb (fun j=>mem_insert_of_mem (mem_insert_of_mem (hy j))) i)
    (bC hb (fun j=>mem_insert_of_mem (mem_insert_of_mem (hU j))) i)
  have refineChart{U:Finset R}{C:(E≃ₗ[ℝ](Fin (finrank ℝ E)->ℝ))}{X:Finset α}{x:α->E}{t:R}(hx:HS X x t)(ht:0<t)(hc:bg*t<#X)(h:HT U x X)(hn:∀i∈X,x i≠0)(hr:∀i∈X,Ray K C (x i)):∃(D:(E≃ₗ[ℝ](Fin (finrank ℝ E)->ℝ)))(s:α->R),LI (refined U) D x X s∧∀i∈X,RI K C (s i•x i):=by
   let⟨D,s,hd⟩:=chooseChart h;let⟨B,hb,i,hi,hu⟩:=FO hx ht hc hd.1
   have h1 (j:(Fin (finrank ℝ E))):(∀k,D (B j) k∈U)∧Ray K C (B j):=by
    let⟨l,hl,he⟩:=hb j;rw[he]
    exact⟨hd.2 l hl,scale (hr l hl) (hd.1 l hl)⟩
   let⟨B',a,ha,hh⟩:=refineBasis (B:=B) (fun j=>(h1 j).1) (fun j=>(h1 j).2)
    (scale (hr i hi) (hd.1 i hi)) (hd.2 _ hi) hu
   let A:=(ft B' (fun _=>ha.1)).equivFun
   have hf (l)(hl:l∈X):∃c:R,c≠0∧(∀j,A (c•x l) j∈refined U)∧RI K C (c•x l):=by
    let⟨c,hc,hc',hf⟩:=normalize (transfer (rev ha) (scale (hr _ hl) (hd.1 _ hl)))
     (smul_ne_zero (hd.1 _ hl) (hn _ hl)) (hh _ (hd.2 _ hl))
    refine⟨a*(c*s l),mz ha.1 (mz hc (hd.1 _ hl)),fun j=>?_,?_⟩
    ·unfold A
     rw[mul_smul,mul_smul,hO,Dc _ ha.1];exact hf j
    rw[mul_smul,mul_smul];exact(ha.2 _).1 hc'
   choose! g hg hg' hg'' using hf;exact⟨A,g,⟨hg,hg'⟩,hg''⟩
  exact ⟨@shr,@refineChart⟩
end Planar
end
section
open Finset Filter Module NumberField FL.FR.Atlas
open scoped Classical BigOperators
namespace Planar
/- Transfer a three-vector estimate from bounded coordinates to
matching charts. At finitely many places discard a small exceptional
set. At each good place matching charts suffice on the entire set. -/
set_option maxHeartbeats 2200000 in
lemma chartTransfer (E:Type*)[NA E][NormedSpace R E](K:IntermediateField ℚ R)(α:Type*)(cache:Finset R->Finset R) :
  let HS(X:Finset α)(x:α->E)(M:R):=∀y:E→ₗ[R] R,y≠0->(#(X.filter fun l=>y (x l)=0):R)<M
  let Sp(X:Finset α)(x:α->E):=∀y:E→ₗ[R] R,(∀l∈X,y (x l)=0)->y=0
  let Uses(U:Finset R)(C:E≃ₗ[R] (Fin (finrank R E)->R))(x:E):=∃t:R,t≠0∧∀i,C (t•x) i∈U
  let HT(U:Finset R)(x:α->E)(Z:Finset α):=∃C:E≃ₗ[R] (Fin (finrank R E)->R),∀l∈Z,Uses U C (x l)
  let RI(K:IntermediateField ℚ R)(C:(E≃ₗ[ℝ](Fin (finrank ℝ E)->ℝ)))(x:E):=∀i,C x i∈K
  let Ray(K:IntermediateField ℚ R)(C:(E≃ₗ[ℝ](Fin (finrank ℝ E)->ℝ)))(x:E):=∃t:R,t≠0∧RI K C (t•x)
  let LI(U:Finset R)(C:(E≃ₗ[ℝ](Fin (finrank ℝ E)->ℝ)))(x:α->E)(X:Finset α)(s:α->R):=(∀i∈X,s i≠0)∧∀l∈X,∀i,C (s l•x l) i∈U
  let _Match(K:IntermediateField ℚ R)(C D:(E≃ₗ[ℝ](Fin (finrank ℝ E)->ℝ)))(a:R):=a≠0∧∀u,RI K C u↔RI K D (a•u)
  let bg:R:=(finrank R E:R)+1
  let divides(U:Finset R):=(U×ˢ U).image (fun p=>p.1/p.2)
  let refined(U:Finset R):=divides (divides (cache U))
  let tK(K:IntermediateField ℚ R):=(projection K).choose
  let sA(v:AbsoluteValue K R)(x:R):R:=v (tK K x)
  let Pk{ι:Type}[Fintype ι](g:ι->R):=(insert (0:R) (univ.image g)).max' (insert_nonempty ..)
  let mg(v:AbsoluteValue K R)(C:(E≃ₗ[ℝ](Fin (finrank ℝ E)->ℝ)))(u:E):=Pk fun i=>sA v (C u i)
  let Ce(U:Finset R)(v:AbsoluteValue K R)(M:R):Prop:=1<=M∧
   (∀a∈cache U,a∈K->sA v a<=M)∧
   (∀a∈cache U,a∈K->a≠0->1<=M*sA v a)∧
   (∀(f:(Fin (finrank ℝ E))->K)(b:R),0<=b->(∀i,v (f i)<=b)->v (∑i,f i)<=M*b)
  let qt:=2*bg
  let Aw(M:R)(U:Finset R)(x:α->E)(c:α->Bool):=∀(I:Finset α)(t:R),0<t->(∀i∈I,x i≠0)->
    HT U x I->HS I x t->
    ∃b:Bool,(#(I.filter fun l=>c l≠b):R)<=M*t
  let Joined(U:Finset R)(x:α->E)(t:R)(X Y:Finset α):=∀c,Aw (qt) U x c->∃z:Bool,bg*t<(#(X.filter fun i=>c i=z):R)∧bg*t<(#(Y.filter fun i=>c i=z):R)
  (∀{C:(E≃ₗ[ℝ](Fin (finrank ℝ E)->ℝ))}{B:Basis ((Fin (finrank ℝ E))) R E}{u:E}{U:Finset R},(∀i j,C (B i) j∈U)->
    (∀j,C u j∈insert 0 (insert 1 U))->∀i,B.equivFun u i∈cache U)->
  (∀{X:Finset α}{x:α->E}{s:α->R},Sp X x->(∀i∈X,s i≠0)->
    ∃B:Basis ((Fin (finrank ℝ E))) R E,∀j,∃l∈X,B j=s l•x l)->
  (∀{U:Finset R}{a:R},a∈U->a∈cache U)->
  ∀aF:AbsoluteValue K R->(E≃ₗ[ℝ](Fin (finrank ℝ E)->ℝ))->R->E->E->E->Prop,
   let lM(v:AbsoluteValue K R)(C:(E≃ₗ[ℝ](Fin (finrank ℝ E)->ℝ)))(x:α->E)(X:Finset α)(M:R):=∀i∈X,∀j∈X,∀k∈X,aF v C M (x i) (x j) (x k)
   (∀{U:Finset R}{C D:(E≃ₗ[ℝ](Fin (finrank ℝ E)->ℝ))}{x:α->E}{X:Finset α}{s:α->R}{M:R}{v:AbsoluteValue K R},Ce U v M->
     LI U D x X s->(∀i∈X,x i≠0)->(∀i∈X,RI K C (s i•x i))->
     (∀i∈X,∀j∈X,mg v C (s i•x i)<=M^2*mg v C (s j•x j))->lM v C x X (M^3))->
   (∀{U:Finset R}{C:(E≃ₗ[ℝ](Fin (finrank ℝ E)->ℝ))}{X Y:Finset α}{x:α->E}{t M:R}{W:Finset (AbsoluteValue K R)},
     (∀v∈W,Ce (refined U) v M)->0<t->(Sp X x->HT U x X)->HS X x t->
     (∀i∈X,x i≠0)->Y⊆X->(∀i∈Y,Ray K C (x i))->
     ∃Z:Finset α,(#Z:R)<=(bg+#W)*t∧∀v∈W,lM v C x (Y \ Z) (M^3)) ∧
   ∀{U:Finset R}{C D:(E≃ₗ[ℝ](Fin (finrank ℝ E)->ℝ))}{X Y:Finset α}{x:α->E}{t:R}{s s':α->R},Joined U x t X Y->
    (∀a∈U,a∈K)->0<t->LI U C x X s->LI U D x Y s'->HS X x t->HS Y x t->
    (∀l∈X,x l≠0)->(∀l∈Y,x l≠0)->(∀l∈Y,Ray K C (x l))∧∀v:AbsoluteValue K R,Ce U v 1->lM v C x Y 1 := by
  intro HS Sp Uses HT RI Ray LI Match bg divides refined tK sA Pk mg Ce qt Aw Joined bC bO ea
  obtain ⟨shr,refineChart⟩:=projectiveFrames E K α cache bC bO
  have tKC(x:K):tK K x=x:=(projection K).choose_spec x
  have cK{u}(hu:u∈K):(tK K u:R)=u:=cA Subtype.val (tKC (⟨u,hu⟩:K))
  have KM{u}(hu:u∈K)(v):tK K (u*v)=tK K u*tK K v:=by
   have hh:=Mp (tK K) (⟨u,hu⟩:K) v
   change tK K (u*v)=(⟨u,hu⟩:K)*tK K v at hh;exact hh.t (cA (·*tK K v) (tKC (⟨u,hu⟩:K)).s)
  have zt(v:AbsoluteValue K R)(a):0<=sA v a:=v.nonneg _
  have KN{a:R}(ha:a∈K)(hn:a≠0):tK K a≠0:=by intro he;apply hn;rw[←cK ha,he];rfl
  have zP{a:R}(v:AbsoluteValue K R)(ha:a∈K)(hn:a≠0):0<sA v a:=v.pos (KN ha hn)
  have zT{a:R}(v:AbsoluteValue K R)(ha:a∈K)(b):sA v (a*b)=sA v a*sA v b:=by unfold sA;rw[KM ha,map_mul]
  have pk{ι:Type}[Fintype ι](g:ι->R):0<=Pk g:=le_max' _ _ (ei _ _)
  have LK{ι:Type}[Fintype ι](g)(i:ι):g i<=Pk g:=le_max' _ _ (by simp)
  have PK{b:R}{ι:Type}[Fintype ι]{g:ι->R}(hb:0<=b)(h:∀i,g i<=b):Pk g<=b:=by 
   apply max'_le
   intro x hx;rcases mem_insert.1 hx with rfl|hx
   ·exact hb
   let⟨j,_,hj⟩:=mG.1 hx;exact hj.s.le.t (h j)
  have mgN(v:AbsoluteValue K R)(C)(u:E):0<=mg v C u:=pk _
  have Ey(v:AbsoluteValue K R)(C)(u:E)(i:(Fin (finrank ℝ E))):sA v (C u i)<=mg v C u:=LK (fun i=>sA v (C u i)) i
  have mgP{C:(E≃ₗ[ℝ](Fin (finrank ℝ E)->ℝ))}{u:E}(v:AbsoluteValue K R)(h:RI K C u)(hu:u≠0):0< mg v C u:=by
   let⟨i,hi⟩:=ey C hu
   exact(zP v (h i) hi).te (Ey ..)
  have gm{a:R}(v:AbsoluteValue K R)(C)(ha:a∈K)(u:E):mg v C (a•u)=sA v a*mg v C u:=by
   simp[mg,Mp,Pi.smul_apply,sQ,zT v ha];let g:=fun i => sA v (C u i);let ha:=zt v a
   apply ly (PK (mN ha (pk g))
    (fun i=>mulL (LK _ i) ha))
   have he:Pk g∈insert (0:R) (univ.image g):=max'_mem ..;rcases mem_insert.1 he with he|he
   ·rw[he,mul_zero]
    exact pk _
   let⟨i,_,hi⟩:=mG.1 he;rw[←hi];exact LK (fun i=>(sA v a)*g i) i
  have pos{U:Finset R}{v:AbsoluteValue K R}{M:R}(h:Ce U v M):0<M:=one_pos.te h.1
  have rT{U:Finset R}{C:(E≃ₗ[ℝ](Fin (finrank ℝ E)->ℝ))}{u:E}(h:∀a∈U,a∈K)(hu:∀i,C u i∈U):RI K C u:=fun i=>h _ (hu i)
  have factor{C:(E≃ₗ[ℝ](Fin (finrank ℝ E)->ℝ))}{u:E}{a:R}(hu:u≠0)(h:RI K C u)(ha:RI K C (a•u)):a∈K:=by
   let⟨i,hi⟩:=ey C hu;have hh:=ha i;rw[Mp,Pi.smul_apply,sQ] at hh
   simpa[mul_div_cancel_right₀ _ hi] using K.div_mem hh (h i)
  have project{C:(E≃ₗ[ℝ](Fin (finrank ℝ E)->ℝ))}{u:E}{ι:Type}{z:ι->E}{I:Finset ι}(h:∀i∈I,RI K C (z i))(hu:RI K C u){r:ι->R}(he:u=∑i∈I,r i•z i):u=∑i∈I,(tK K (r i):R)•z i:=by
   apply C.injective;funext j;have hh:=cA (fun x=>tK K (C x j)) he;simp at hh⊢;rw[←cK (hu j),hh]
   rw[show(↑(∑i∈I,tK K (r i*C (z i) j)):R)=∑i∈I,(tK K (r i*C (z i) j):R) from map_sum K.val _ _];apply Sc rfl
   intro i hi;rw[Mc (r i),KM (h i hi j)];change(tK K (C (z i) j):R)*(tK K (r i):R)=_;rw[cK (h i hi j),Mc]
  have coordinate{C:(E≃ₗ[ℝ](Fin (finrank ℝ E)->ℝ))}{u:E}{ι:Type}[Fintype ι]{B:Basis ι R E}(h:RI K C u)(hb:∀i,RI K C (B i))(i:ι):B.equivFun u i∈K:=by
   have he:u=B.equivFun.symm (fun j=>(tK K (B.equivFun u j):R)):=by
    rw[Basis.equivFun_symm_apply]
    exact(project (I:=univ) (fun j _=>hb j) h (by simp))
   exact(CF (B.equivFun.eq_symm_apply.1 he) i).s ▸ (by simp)
  let ft(B:Basis ((Fin (finrank ℝ E))) R E){r:(Fin (finrank ℝ E))->R}(hr:∀i,r i≠0):=B.unitsSMul fun i=>Units.mk0 _ (hr i)
  have sy(B){r:(Fin (finrank ℝ E))->R}(hr:∀i,r i≠0)(i:(Fin (finrank ℝ E))):ft B hr i=r i•B i:=by simp[ft,Basis.unitsSMul_apply]
  have hO(B){r:(Fin (finrank ℝ E))->R}(hr:∀i,r i≠0)(u:E)(a:R)(i:(Fin (finrank ℝ E))):(ft B hr).equivFun (a•u) i=a*B.equivFun u i/r i:=by
   have he:a•u=(ft B hr).equivFun.symm
     (fun i=>a*B.equivFun u i/r i):=by
    rw[Basis.equivFun_symm_apply]
    calc
     _=∑i,a•B.equivFun u i•B i:=by rw[←Finset.smul_sum,B.sum_equivFun]
     _=_:=Sc rfl fun j _=>by rw[sy,sS,sS,divC _ (hr j)]
   exact CF ((ft B hr).equivFun.eq_symm_apply.1 he) i
  have rev{C D:(E≃ₗ[ℝ](Fin (finrank ℝ E)->ℝ))}{a:R}(h:Match K C D a):Match K D C a⁻¹:=by refine⟨iz h.1,fun v=>?_⟩;rw[h.2,smul_inv_smul₀ h.1]
  have transfer{C D:(E≃ₗ[ℝ](Fin (finrank ℝ E)->ℝ))}{a:R}{u:E}(h:Match K C D a)(hu:Ray K C u):Ray K D u:=by
   let⟨t,ht,hu⟩:=hu
   exact⟨a*t,mz h.1 ht,by rw[mul_smul];exact(h.2 _).1 hu⟩
  have rays{U:Finset R}{C:(E≃ₗ[ℝ](Fin (finrank ℝ E)->ℝ))}{X:Finset α}{x:α->E}{s:α->R}(h:LI U C x X s)(hU:∀a∈U,a∈K):∀i∈X,Ray K C (x i):=fun i hi=>⟨s i,h.1 _ hi,rT hU (h.2 _ hi)⟩
  have restrict{X:Finset α}{x:α->E}{M N}(h:HS X x M){Z}(hz:Z⊆X)(hm:M<=N):HS Z x N:=fun y hy=>LL (Cl.2 (CL (ff _ hz)))
    ((h y hy).te hm)
  have unique{X:Finset α}{x:α->E}{M}(h:HS X x M){Z}(hz:Z⊆X)(hm:M<=#Z){y:E→ₗ[R] R}(hy:∀l∈Z,y (x l)=0):y=0:=by
   by_contra hn
   exact(h y hn).neG (hm.t (Cl.2 (CL
    (fun i hi=>mf.2 ⟨hz hi,hy i hi⟩))))
  have spanning{X:Finset α}{x:α->E}{t:R}(h:HS X x t)(hx:t<=#X):Sp X x:=fun _ hz=>unique h (Subset.refl _) hx hz
  have one:1<=bg:=by unfold bg;simp
  have chooseChart{U:Finset R}{X:Finset α}{x:α->E}(h:HT U x X):∃(C:(E≃ₗ[ℝ](Fin (finrank ℝ E)->ℝ)))(s:α->R),LI U C x X s:=by
   let⟨C,h⟩:=h;unfold Uses at h;choose! s hs h1 using h
   exact ⟨C,s,hs,h1⟩
  have unit{U:Finset R}{C:(E≃ₗ[ℝ](Fin (finrank ℝ E)->ℝ))}{u:E}{v:AbsoluteValue K R}(h:Ce U v 1)(hk:RI K C u)(hu:u≠0)(hh:∀i,C u i∈U):mg v C u=1:=by
   refine ly (PK zl fun i=>h.2.1 _ (ea (hh i)) (hk i)) ?_;let⟨i,hi⟩:=ey C hu
   exact((ly (h.2.1 _ (ea (hh i)) (hk i)) (by simpa[om] using h.2.2.1 _ (ea (hh i)) (hk i) hi))).s.le.trans (Ey ..)
  have combine{U:Finset R}{C:(E≃ₗ[ℝ](Fin (finrank ℝ E)->ℝ))}{v:AbsoluteValue K R}{M:R}{b:R}(h:Ce U v M){y:(Fin (finrank ℝ E))->E}{r:(Fin (finrank ℝ E))->R}(hb:0<=b)(hr:∀i,r i∈K)(hc:∀i,sA v (r i)*mg v C (y i)<=b):mg v C (∑i,r i•y i)<=M*b:=by
   refine PK (mN (pos h).le hb) (fun j=>?_);simp[map_sum,sY,Mp,Pi.smul_apply,sQ,sA];apply h.2.2.2 _ _ hb;intro i
   rw[KM (hr i),map_mul];exact(mulL (Ey v C _ j) (zt _ _)).t (hc i)
  have control{U:Finset R}{C D:(E≃ₗ[ℝ](Fin (finrank ℝ E)->ℝ))}{u:E}{a:R}{b:R}{B:Basis ((Fin (finrank ℝ E))) R E}{v:AbsoluteValue K R}{M:R}(h:Ce U v M)(hd:∀i j,D (B i) j∈U)(hu:∀i,D u i∈insert 0 (insert 1 U))(hc:∀i,RI K C (a•B i))(hx:RI K C (a•u))(ha:a≠0)(hb:0<=b)(hh:∀i,mg v C (a•B i)<=b):mg v C (a•u)<=M^2*b:=by
   let hr:∀_:(Fin (finrank ℝ E)),a≠0:=fun _=>ha;have hc':∀i,RI K C (ft B hr i):=fun i=>by rw[sy];exact hc i
   have hr' (i):B.equivFun u i∈K:=by have:=coordinate hx hc' i;rwa[hO,Dc _ ha] at this
   have he:a•u=∑i,B.equivFun u i•(a•B i):=by
    conv=>lhs;rhs;rw[←B.sum_equivFun u]
    rw[Finset.smul_sum]
    exact Sc rfl fun _ _=>smul_comm ..
   rw[he,sq,mA]
   exact combine h (mN (pos h).le hb) hr' fun i=>MM (h.2.1 _ (bC hd hu i) (hr' i)) (hh i) (mgN ..) (pos h).le
  let tV(C:(E≃ₗ[ℝ](Fin (finrank ℝ E)->ℝ)))(i:(Fin (finrank ℝ E))):=Basis.ofEquivFun C i
  let AP(v:AbsoluteValue K R)(D C:(E≃ₗ[ℝ](Fin (finrank ℝ E)->ℝ)))(a:R):=Pk fun i=>mg v C (a•tV D i)
  have stE(C:(E≃ₗ[ℝ](Fin (finrank ℝ E)->ℝ)))(i j:(Fin (finrank ℝ E))):C (tV C i) j=if i=j then 1 else 0:=by
   have h:=(Basis.ofEquivFun C).equivFun_self i j;rw[Basis.equivFun_ofEquivFun] at h;exact h
  have amN(v:AbsoluteValue K R)(D C:(E≃ₗ[ℝ](Fin (finrank ℝ E)->ℝ)))(a):0<=AP v D C a:=pk _
  have bound{U:Finset R}{C D:(E≃ₗ[ℝ](Fin (finrank ℝ E)->ℝ))}{u:E}{a:R}{v:AbsoluteValue K R}(h:Ce U v 1)(hu:RI K D u):mg v C (a•u)<=AP v D C a*mg v D u:=by
   have he:a•u=∑i,D u i•(a•tV D i):=by
    have hh:=(Basis.ofEquivFun D).sum_equivFun u
    rw[Basis.equivFun_ofEquivFun] at hh
    calc
     _=a•(∑i,D u i•tV D i):=by unfold tV;rw[hh]
     _=_:=by
      rw[Finset.smul_sum]
      exact Sc rfl fun _ _=>smul_comm ..
   calc
    _=_:=cA (mg v C) he
    _<=1*(AP v D C a*mg v D u):=by
     apply combine h (mN (amN ..) (mgN ..)) hu
     intro i
     rw[Mc]
     exact MM (LK (fun i=>mg v C (a•tV D i)) i)
      (Ey ..) (zt ..) (amN ..)
    _=_:=om _
  have maxBound{U:Finset R}{C D:(E≃ₗ[ℝ](Fin (finrank ℝ E)->ℝ))}{a:R}{b:R}{B:Basis ((Fin (finrank ℝ E))) R E}{v:AbsoluteValue K R}(hv:Ce U v 1)(hu:∀a∈U,a∈K)(hm:Match K D C a)(h:∀i j,D (B i) j∈U)(hb:0<=b)(hh:∀i,mg v C (a•B i)<=b):AP v D C a<=b:=by
   apply PK hb;intro j
   have he:∀i,D (tV D j) i∈insert (0:R) (insert 1 U):=by intro i;rw[stE];split<;>simp
   have hc:=control hv h he (fun i=>(hm.2 _).1 (rT hu (h i)))
    ((hm.2 _).1 ((by intro j;rw[stE];split<;>simp))) hm.1 hb hh
   simpa using hc
  have typical{U:Finset R}{C D:(E≃ₗ[ℝ](Fin (finrank ℝ E)->ℝ))}{X:Finset α}{x:α->E}{t:R}{s:α->R}{a:R}{v:AbsoluteValue K R}(h:LI U D x X s)(hv:Ce U v 1)(hu:∀a∈U,a∈K)(hm:Match K D C a)(hx:HS X x t)(ht:0<t)(hn:∀l∈X,x l≠0):(#(X.filter fun l=>mg v C (a•s l•x l)≠AP v D C a):R)<t:=by
   let g (l):=mg v C (a•s l•x l);let Y:=X.filter fun l=>g l≠AP v D C a;by_contra! hsmall
   change t<=(#Y:R) at hsmall;have hy:=card_pos.1 (Nat.cast_pos.1 (lt_of_lt_of_le ht hsmall));have hs:Y⊆X:=fb _ _
   let⟨l,hl,hmax⟩:=Y.exists_max_image g hy
   let⟨B,hB⟩:=bO (spanning (restrict hx hs LR) hsmall) (s:=s)
    (fun i hi=>h.1 i (hs hi))
   apply(mf.1 hl).2
   refine ly ((by
    have hr:=rT hu (h.2 l (hs hl));have he:=bound hv (C:=C) (a:=a) hr
    rwa[unit hv hr (smul_ne_zero (h.1 l (hs hl)) (hn l (hs hl))) (h.2 l (hs hl)),mo] at he))
    (maxBound hv (B:=B) hu hm ?_ (mgN ..) ?_)
   ·intro j k
    let⟨p,hp,he⟩:=hB j;rw[he];exact h.2 _ (hs hp) _
   intro j;let⟨p,hp,he⟩:=hB j;rw[he];exact hmax _ hp
  intro aF lM calm
  have two:2<=qt:=by unfold qt;linarith only[one]
  have tested{U:Finset R}{C:(E≃ₗ[ℝ](Fin (finrank ℝ E)->ℝ))}{x:α->E}{c}(hU:∀a∈U,a∈K)(h:∀i,c i=true->Ray K C (x i))(hchart:∀(I:Finset α)(t:R),0<t->(∀i∈I,x i≠0)->∀(D:(E≃ₗ[ℝ](Fin (finrank ℝ E)->ℝ)))(s:α->R),LI U D x I s->HS I x t->∀a:R,Match K D C a->∃z,(#(I.filter (fun i=>c i≠z)):R)<=qt*t):Aw (qt) U x c:=by
   intro I t ht hn hh hx;obtain⟨D,s,hd⟩:=chooseChart hh;let Y:=I.filter fun i=>c i≠false;by_cases hy:(#Y:R)<=qt*t
   ·exact⟨false,hy⟩
   have hc:bg*t<#Y:=LL
    (mulR ((by unfold qt;linarith only[one])) ht.le) (ln hy)
   obtain⟨a,ha⟩:=shr (restrict hx (show Y⊆I from fb _ _) LR) ht hc
    (fun i hi=>rays hd hU _ (mf.1 hi).1)
    (fun i hi=>h i (by simpa using(mf.1 hi).2))
   exact hchart I t ht hn D s hd hx a ha
  let ExactAt(v:AbsoluteValue K R)(C D:(E≃ₗ[ℝ](Fin (finrank ℝ E)->ℝ)))(a:R)(u:E):=mg v D (a•u)=AP v C D a*mg v C u
  let test(v:AbsoluteValue K R)(C D:(E≃ₗ[ℝ](Fin (finrank ℝ E)->ℝ)))(a:R)(x:α->E)(l:α):Bool:=decide (∃t:R,t≠0∧RI K C (t•x l)∧ExactAt v C D a (t•x l))
  let fE(K:IntermediateField ℚ R)(C:(E≃ₗ[ℝ](Fin (finrank ℝ E)->ℝ)))(x:α->E)(i:α):Bool:=decide (Ray K C (x i))
  have exactScale{v:AbsoluteValue K R}{C D:(E≃ₗ[ℝ](Fin (finrank ℝ E)->ℝ))}{u:E}{a:R}{b:R}(h:ExactAt v C D a u)(hb:b∈K):ExactAt v C D a (b•u):=by
   unfold ExactAt at h⊢
   rw[smul_comm a b,gm v D hb,gm v C hb,h,Mf]
  have testAt{v:AbsoluteValue K R}{C D:(E≃ₗ[ℝ](Fin (finrank ℝ E)->ℝ))}{a:R}{b:R}{x:α->E}{l}(hn:x l≠0)(hb:b≠0)(hu:RI K C (b•x l)):test v C D a x l=true↔ExactAt v C D a (b•x l):=by
   unfold test;rw[decide_eq_true_iff];refine⟨?_,(fun h=>⟨b,hb,hu,h⟩)⟩;rintro⟨t,ht,hr,he⟩
   have he':=exactScale (b:=b/t) he (factor (a:=b/t) (smul_ne_zero ht hn) hr
    (by rw[sS,divC _ ht];exact hu))
   rwa[sS,divC _ ht] at he'
  have testable{v:AbsoluteValue K R}{C D:(E≃ₗ[ℝ](Fin (finrank ℝ E)->ℝ))}{a:R}{U:Finset R}(hm:Match K C D a)(hU:∀a∈U,a∈K)(hv:Ce U v 1)(x:α->E):Aw (qt) U x (test v C D a x):=by
   refine tested hU (C:=C) ?_ ?_
   ·intro l hl
    let⟨t,ht,hr,_⟩:=of_decide_eq_true hl;exact⟨t,ht,hr⟩
   intro I t ht hn A s hl hx b hb;refine⟨(decide (AP v A D (a*b)=AP v C D a*AP v A C b)),?_⟩
   apply(Cl.2 ((CL (by
    intro l hh';let⟨hi,hc⟩:=mf.1 hh';by_contra he;apply hc;apply Bool.eq_iff_iff.2
    rw[testAt (C:=C) (D:=D) (a:=a) (v:=v) (x:=x) (hn l hi) (mz hb.1 (hl.1 l hi)) (by
     rw[mul_smul]
     exact(hb.2 _).1 (rT hU (hl.2 _ hi)))];unfold ExactAt;rw[mul_smul,←mul_smul a b,(Classical.byContradiction fun hu=>he (mU _ (mf.2 ⟨hi,hu⟩))),(Classical.byContradiction fun hu=>he (ur _ (mf.2 ⟨hi,hu⟩)))]
    simp)).t (card_union_le (I.filter fun l=>mg v C (b•s l•x l)≠AP v A C b) (I.filter fun l=>mg v D ((a*b)•s l•x l)≠AP v A D (a*b))))).t
   rw[CA]
   linarith only[(typical hl hv hU hb hx ht hn),(typical (C:=D) (a:=a*b) hl hv hU ⟨mz hm.1 hb.1,fun v=>by rw[hb.2,hm.2,mul_smul]⟩ hx ht hn),mulR (two) ht.le]
  have attains{v:AbsoluteValue K R}{X Y:Finset α}{x:α->E}{U:Finset R}{C D:(E≃ₗ[ℝ](Fin (finrank ℝ E)->ℝ))}{a:R}{t:R}{s:α->R}(h:LI U D x X s)(hv:Ce U v 1)(hu:∀a∈U,a∈K)(hm:Match K D C a)(hx:HS X x t)(ht:0<t)(hn:∀l∈X,x l≠0)(hy:Y⊆X)(hc:bg*t<#Y):∃l∈Y,mg v C (a•s l•x l)=AP v D C a:=by
   by_contra! hne
   exact(typical h hv hu hm hx ht hn).neG (((lu ht.le (one)).t hc.le).t
    (Cl.2 (CL (fun l hl=>mf.2 ⟨hy hl,hne l hl⟩))))
  have similarity{v:AbsoluteValue K R}{X Y:Finset α}{x:α->E}{U:Finset R}{C D:(E≃ₗ[ℝ](Fin (finrank ℝ E)->ℝ))}{a:R}{t:R}{s:α->R}{s':α->R}{u:E}(h:Joined U x t X Y)(hv:Ce U v 1)(hu:∀a∈U,a∈K)(hm:Match K D C a)(ht:0<t)(hc:LI U C x X s)(hd:LI U D x Y s')(hx:HS X x t)(hy:HS Y x t)(hx':∀l∈X,x l≠0)(hy':∀l∈Y,x l≠0)(hr:RI K D u):mg v C (a•u)=AP v D C a*mg v D u:=by
   refine ly (bound hv hr) ?_;have hh:=bound hv (C:=D) (a:=a⁻¹) ((hm.2 _).1 hr);rw[iV hm.1] at hh
   have hp:=mulL hh (amN v D C a)
   rwa[←mA,←(show 1=AP v D C a*AP v C D a⁻¹ from by
    let⟨z,hx1,hy1⟩:=h _ (testable hm hu hv x)
    let⟨l,hl,he⟩:=attains hd hv hu hm hy ht hy' (fb _ _) hy1;let⟨hl,hh⟩:=mf.1 hl;have hr:=rT hu (hd.2 l hl)
    let⟨j,hj,hj'⟩:=attains hc hv hu (rev hm) hx ht hx' (fb _ _) hx1;let⟨hj,hh'⟩:=mf.1 hj;have hr':=rT hu (hc.2 j hj)
    have hg:=(testAt (x:=x) (C:=D) (v:=v) (D:=C) (a:=a) (hx' j hj)
     (mz (rev hm).1 (hc.1 j hj)) (by
      rw[mul_smul];exact((rev hm).2 _).1 hr')).1 (hh'.t (by
       rw[←hh,testAt (x:=x) (C:=D) (v:=v) (D:=C) (a:=a) (hy' l hl) (hd.1 l hl) hr];unfold ExactAt;rw[he,unit hv hr (smul_ne_zero (hd.1 l hl) (hy' l hl)) (hd.2 l hl),mo]))
    unfold ExactAt at hg;rw[mul_smul,smul_inv_smul₀ hm.1,hj',unit hv hr' (smul_ne_zero (hc.1 j hj) (hx' j hj)) (hc.2 j hj)] at hg
    exact hg),om] at hp
  have atOne{v:AbsoluteValue K R}{X Y:Finset α}{x:α->E}{U:Finset R}{C D:(E≃ₗ[ℝ](Fin (finrank ℝ E)->ℝ))}{a:R}{t:R}{s:α->R}{s'}(h:Joined U x t X Y)(hv:Ce U v 1)(hu:∀a∈U,a∈K)(hm:Match K D C a)(ht:0<t)(hc:LI U C x X s)(hd:LI U D x Y s')(hx:HS X x t)(hy:HS Y x t)(hx':∀l∈X,x l≠0)(hy':∀l∈Y,x l≠0):lM v C x Y 1:=by
   obtain⟨D',hd'⟩:∃D':(E≃ₗ[ℝ](Fin (finrank ℝ E)->ℝ)),LI U D' x Y (fun l=>a*s' l):=by
    refine⟨(ft (Basis.ofEquivFun D) (fun _=>hm.1)).equivFun,fun l hl=>mz hm.1 (hd.1 _ hl),fun l hl i=>?_⟩
    rw[mul_smul,hO,Basis.equivFun_ofEquivFun,Dc _ hm.1];exact hd.2 _ hl _
   have hr (l)(hl:l∈Y):=rT hu (hd.2 l hl)
   have he (l)(hl:l∈Y):mg v C ((a*s' l)•x l)=AP v D C a:=by
    rw[mul_smul,similarity h hv hu hm ht hc hd hx hy hx' hy' (hr l hl),unit hv (hr l hl) (smul_ne_zero (hd.1 l hl) (hy' l hl)) (hd.2 l hl),mo]
   have hh:lM v C x Y (1^3):=by
    apply calm hv hd' hy'
    ·intro l hl
     rw[mul_smul];exact(hm.2 _).1 (hr l hl)
    intro i hi j hj;rw[he i hi,he j hj,one_pow,om]
   simpa using hh
  let dr(v:AbsoluteValue K R)(C:(E≃ₗ[ℝ](Fin (finrank ℝ E)->ℝ)))(x:α->E)
    (X:Finset α)(s:α->R)(M:R):=X.filter fun j=>∃i∈X,M^2*mg v C (s j•x j)< mg v C (s i•x i)
  have finitePlaces{U:Finset R}{C D:(E≃ₗ[ℝ](Fin (finrank ℝ E)->ℝ))}{X:Finset α}{x:α->E}{t:R}{s:α->R}{M:R}{W:Finset (AbsoluteValue K R)}(hv:∀v∈W,Ce U v M)(hl:LI U D x X s)(hn:∀i∈X,x i≠0)(hr:∀i∈X,RI K C (s i•x i))(hx:HS X x t)(ht:0<t):∃Z:Finset α,(#Z:R)<=#W*t∧∀v∈W,lM v C x (X \ Z) (M^3):=by
   let Z:=W.biUnion fun v=>dr v C x X s M;refine⟨Z,?_,fun v hV=>?_⟩
   ·have hh (v)(hV:v∈W):=(show(#(dr v C x X s M):R)<t from by
    let g (l):=mg v C (s l•x l)
    let Y:=dr v C x X s M;by_contra! hsmall;have hy:=card_pos.1 (Nat.cast_pos.1 (lt_of_lt_of_le ht hsmall))
    have hs:Y⊆X:=fb _ _;obtain⟨l,hl',hmax⟩:=Y.exists_max_image g hy
    obtain⟨B,hB⟩:=bO (spanning (restrict hx hs LR) hsmall) (s:=s)
     (fun i hi=>hl.1 i (hs hi))
    obtain⟨_,i,hi,hlt⟩:=mf.1 hl';apply hlt.not_ge
    have he (j):(∀k,D (B j) k∈U)∧RI K C (B j)∧mg v C (B j)<=g l:=by
     obtain⟨p,hp,hp'⟩:=hB j;rw[hp']
     exact⟨hl.2 _ (hs hp),hr _ (hs hp),hmax _ hp⟩
    have hh:=control (hv _ hV) (B:=B) (a:=1) (C:=C) (fun j=>(he j).1)
     (fun j=>mem_insert_of_mem (mem_insert_of_mem (hl.2 _ hi j)))
     (fun j=>by rw[one_smul];exact(he j).2.1) (by rw[one_smul];exact hr _ hi)
     Oz (mgN ..)
     (fun j=>by rw[one_smul];exact(he j).2.2)
    rwa[one_smul] at hh);apply(Cl.2 (card_biUnion_le:#Z<=_)).t;rw[Nat.cast_sum]
    exact(su (fun i hi=>(hh _ hi).le)).tq (by simp)
   have hs:X \ Z⊆X:=sdiff_subset
   apply calm (hv _ hV) (D:=D) (s:=s)
    ⟨fun i hi=>hl.1 i (hs hi),fun i hi=>hl.2 i (hs hi)⟩
    (fun i hi=>hn _ (hs hi)) (fun i hi=>hr _ (hs hi))
   intro i hi j hj
   exact lN fun h=>(mem_sdiff.1 hj).2
    (mem_biUnion.2 ⟨v,hV,mf.2 ⟨hs hj,i,hs hi,h⟩⟩)
  have manyPlaces{U:Finset R}{C:(E≃ₗ[ℝ](Fin (finrank ℝ E)->ℝ))}{X Y:Finset α}{x:α->E}{t:R}{M:R}{W:Finset (AbsoluteValue K R)}(hv:∀v∈W,Ce (refined U) v M)(ht:0<t)(hh:Sp X x->HT U x X)(hx:HS X x t)(hn:∀i∈X,x i≠0)(hy:Y⊆X)(hr:∀i∈Y,Ray K C (x i)):∃Z:Finset α,(#Z:R)<=(bg+#W)*t∧∀v∈W,lM v C x (Y \ Z) (M^3):=by
   by_cases hc:bg*t<#Y
   ·have hs:=restrict hx hy LR
    let⟨D,s,h1,h2⟩:=refineChart (U:=U) (C:=C) (x:=x) (X:=Y) hs ht hc (by
      obtain ⟨D,hD⟩:=hh (fun y he=>spanning hs ((lu ht.le one).t hc.le) y (fun i hi=>he _ (hy hi)))
      exact ⟨D,fun i hi=>hD _ (hy hi)⟩)
     (fun i hi=>hn i (hy hi)) hr
    let⟨Z,hz,he⟩:=finitePlaces (U:=refined U) (C:=C) (x:=x) (X:=Y) hv h1 (fun i hi=>hn i (hy hi)) h2 hs ht
    exact⟨Z,hz.t (mulR
     (aD (zl.t one)) ht.le),he⟩
   refine⟨Y,(lN hc).t (mulR (le_add_of_nonneg_right (CN #W)) ht.le),?_⟩;intro _ _ i hi;exact False.elim ((mem_sdiff.1 hi).2 (mem_sdiff.1 hi).1)
  refine ⟨@manyPlaces,?_⟩
  intro U C D X Y x t s s' h hU ht hc hd hx hy hx' hy'
  obtain⟨a,ha⟩:∃a:R,Match K D C a:=by
   let⟨z,hx,hz⟩:=h _ (show Aw (qt) U x (fE K C x) from by
    refine tested hU (C:=C) (fun _ hi=>of_decide_eq_true hi) ?_;intro I t ht _ D s hd _ a ha
    have he:(I.filter fun i=>fE K C x i≠true)=∅:=by
     refine filter_false_of_mem fun i hi hu=>hu ?_
     exact decide_eq_true (transfer ha (rays hd hU i hi))
    refine⟨true,?_⟩;rw[he,card_empty,cz];exact mN (by linarith only[two]) ht.le)
   have hp:=MP (zero_lt_one.te (one)) ht;let⟨l,hl⟩:=card_pos.1 (Nat.cast_pos.1 (hp.trans hx))
   let⟨hl,he⟩:=mf.1 hl;have he':=he.s.t (decide_eq_true ((rays hc hU) l hl))
   exact shr (restrict hy (fb _ _) LR) ht hz
    (fun i hi=>(rays hd hU) _ (mf.1 hi).1)
    (fun i hi=>of_decide_eq_true ((mf.1 hi).2.t he'))
  exact ⟨fun l hl=>transfer ha (rays hd hU l hl),fun _ hv=>atOne h hv hU ha ht hc hd hx hy hx' hy'⟩
end Planar
end
section
open Finset Filter Topology Module
open scoped Classical BigOperators
namespace Planar
/- Partition by the values of a continuous observable on a compact ball. -/
set_option maxHeartbeats 680000 in
lemma partition{d:N}{t:R}{a}(ha:Continuous a)(R)
  (ht:0<t):∃(I:Finset ℝ)(g:ℝ->(Fin d->ℝ)->ℝ),(∀c,Continuous (g c)∧∀x,0<=g c x∧g c x<=1)∧(∀x,(∑c∈I,g c x)<=1)∧(∀x,‖x‖<=R->(∑c∈I,g c x)=1)∧∀c x,0<g c x->|a x-c|<=t:=by
 let⟨I,hI⟩:=((iC (0:(Fin d->ℝ)) R).image ha).elim_finite_subcover
  (fun c:ℝ=>Metric.ball c (t/2)) (by simp)
  (fun x _=>Set.mem_iUnion.2 ⟨x,Metric.mem_ball_self (Hp ht)⟩)
 let w (c:ℝ)(x:(Fin d->ℝ)):=if c∈I then max 0 (t-|a x-c|) else 0
 let z (x:(Fin d->ℝ)):=max (t/2) (∑c∈I,w c x);let g (c:ℝ)(x:(Fin d->ℝ)):=w c x/z x
 have hw (c:ℝ):Continuous (w c):=by unfold w;split<;>fun_prop
 have hn (c x):0<=w c x:=by grind
 have hz (x):0<z x:=(by grind);have hc:Continuous z:=by unfold z;fun_prop
 refine⟨I,g,?_,?_,?_,?_⟩
 ·intro c
  refine⟨(hw c).div hc (by grind),fun x=>⟨dn (hn c x) (hz x).le,(div_le_one (hz x)).2 ?_⟩⟩;by_cases h:c∈I
  ·exact(oS (f:=fun b=>w b x) (fun _ _=>hn _ _) h).t (lX _ _)
  ·grind
 ·intro x
  unfold g;rw[←sum_div,div_le_one (hz x)];exact lX _ _
 ·intro x hx
  let⟨c,hc'⟩:=Set.mem_iUnion.1 (hI (Set.mem_image_of_mem a
   (show x∈cB (0:(Fin d->ℝ)) R by simpa using hx)))
  let⟨hm,hc''⟩:=Set.mem_iUnion.1 hc';rw[Metric.mem_ball,Dq] at hc'';unfold g;rw[←sum_div,dQ (hz x).ne',om]
  exact(max_eq_right (by apply Ln _ (oS (f:=fun b=>w b x) (fun _ _=>hn _ _) hm);grind)).s
 intro c x h;have hh:=(div_pos_iff_of_pos_right (hz x)).1 h;grind
/- Use compactness to obtain simultaneous hyperplane estimates. -/
set_option maxHeartbeats 680000 in
lemma uniformSections{E:Type*}[NA E][NormedSpace R E][FD R E]{ι α:Type*}{F:Filter ι}{Z:ι->Finset α}{W:ι->α->E}{M:ι->R}
  (hb:∃C:R,0<C∧∀ᶠ i in F,∀l∈Z i,‖W i l‖<=C)
  (ht:∀y:E→ₗ[R] R,y≠0->∃t:R,0<t∧∀ᶠ i in F,(#((Z i).filter fun l=>|y (W i l)|<=t):R)<M i):∀ᶠ i in F,∀y:E→ₗ[R] R,y≠0->(#((Z i).filter fun l=>y (W i l)=0):R)<M i:=by
 have⟨C,hC,hb'⟩:=hb;let S:=Metric.sphere (0:E→L[R] R) 1
 have hr (y:S):(y.1:E→ₗ[R] R)≠0:=by
  intro he;have hh:y.1=0:=by ext x;exact DFunLike.congr_fun he x
  have hp:=y.2;simp[S,hh] at hp
 choose t hp hh using fun y:S=>ht _ (hr y);let A (y:S):=Metric.ball y.1 (t y/C)
 have⟨I,hI⟩:=(isCompact_sphere (0:E→L[R] R) 1).elim_finite_subcover A
  (fun _=>Metric.isOpen_ball) (fun y hy=>Set.mem_iUnion.2
   ⟨⟨y,hy⟩,Metric.mem_ball_self (Dv (hp _) hC)⟩)
 filter_upwards[hb',(eF I).2 (fun y _=>hh y)] with i hi hu;intro y hy
 let a:=LinearMap.toContinuousLinearMap y
 have ha:a≠0:=fun h=>hy (LinearMap.toContinuousLinearMap.map_eq_zero_iff.1 h);let b:=‖a‖⁻¹•a
 have h1:b∈S:=by
  rw[show S=Metric.sphere 0 1 from rfl,Metric.mem_sphere,dz]
  rw[show b=‖a‖⁻¹•a from rfl,nr,na,ao
   (by positivity),inv_mul_cancel₀ (by positivity)]
 have⟨y',h'⟩:=Set.mem_iUnion.1 (hI h1);have⟨hm,hc⟩:=Set.mem_iUnion.1 h'
 have he:‖b-y'.1‖*C<t y':=(lt_div_iff₀ hC).1 (by rw[←de];exact hc)
 apply LL _ (hu y' hm);apply Cl.2;apply CL;intro l hl;have⟨hl',hz⟩:=mf.1 hl
 have hz':b (W i l)=0:=by change ‖a‖⁻¹*y (W i l)=0;rw[hz,mul_zero]
 have hw:=(b-y'.1).le_opNorm (W i l);rw[sub_apply,hz',zero_sub,norm_neg,na] at hw
 exact mf.2 ⟨hl',hw.t ((mulL (hi l hl')
  (Nm _)).t he.le)⟩
/- The span of a configuration and the dual evaluation map.
An inclusion of spaces of evaluations forces projective equivalence. -/
set_option maxHeartbeats 650000 in
lemma coordinates (LB E:Type*)[AddCommGroup E][Module R E][FD R E] :
  let El(x:LB->E):(E→ₗ[R] R)→ₗ[R](LB->R):={
   toFun y l:=y (x l)
   map_add' _ _:=rfl
   map_smul' _ _:=rfl}
  let wR(w:LB->E)(b:LB->R):(E→ₗ[R] R)→ₗ[R](LB->R):={
   toFun y:=El w y*b
   map_add' _ _:=by rw[map_add,AM]
   map_smul' t y:=by rw[Mp,smul_mul_assoc];rfl}
  (∀{x:LB->E},Ij (El x)->∃B:Basis (Fin (finrank R E)) R E,∀i,∃l,B i=x l)∧
  ∀{x w:LB->E}{b:LB->R},Ij (El x)->Ij (El w)->(∀l,b l≠0)->(wR w b).range<=(El x).range->
   ∃T:E≃ₗ[ℝ] E,∀i,T (x i)=b i•w i := by
  intro El wR
  have basis{x:LB->E}(hx:Ij (El x)):∃B:Basis (Fin (finrank R E)) R E,∀i,∃l,B i=x l:=by
   let⟨T,ht,he,hi⟩:=exists_linearIndependent R (Set.range x)
   have hs:⊤<=Submodule.span R (Set.range (Subtype.val:T->E)):=by
    rw[Subtype.range_coe,he,(show Submodule.span R (Set.range x)=⊤ from by
     by_contra hn
     let⟨y,hy,hz⟩:=Submodule.exists_le_ker_of_lt_top _ (lt_top_iff_ne_top.2 hn);apply hy
     exact hx (funext fun i=>LinearMap.mem_ker.1 (hz (Submodule.subset_span
      (by simp)))))]
   let B:=Basis.mk hi hs;let e:=B.indexEquiv (finBasis R E);refine⟨B.reindex e,fun i=>?_⟩
   rw[Basis.reindex_apply];let⟨l,hl⟩:=ht (e.symm i).2;exact⟨l,(Basis.mk_apply hi hs _).t hl.s⟩
  have scaled{w:LB->E}{b:LB->R}(hw:Ij (El w))(hb:∀l,b l≠0):Ij (wR w b):=by
   intro y z he;apply hw;funext l;exact mul_right_cancel₀ (hb l) (CF he l)
  have equivalence{x w:LB->E}{b:LB->R}(hx:Ij (El x))(hw:Ij (El w))(hb:∀l,b l≠0)(hh:(wR w b).range<=(El x).range):∃T:E≃ₗ[ℝ] E,∀i,T (x i)=b i•w i:=by
   let⟨L,hL⟩:=(El x).exists_leftInverse_of_injective (LinearMap.ker_eq_bot.2 hx);let G:=L.comp (wR w b)
   have hg (y):El x (G y)=wR w b y:=by
    let⟨z,hz⟩:=hh (show wR w b y∈(wR w b).range from⟨_,rfl⟩)
    change El x (L (wR w b y))=_;rw[←hz,show L (El x z)=z from LinearMap.congr_fun hL z]
   have hi:Ij G:=by intro y z he;exact scaled hw hb (by rw[←hg,←hg,he])
   let R:=LinearEquiv.ofBijective G ⟨hi,LinearMap.injective_iff_surjective.1 hi⟩;let J:=Module.evalEquiv ℝ E
   refine⟨((J.trans R.dualMap).trans J.symm),fun i=>J.injective ?_⟩;change J (J.symm (R.dualMap (J (x i))))=_
   rw[J.apply_symm_apply];apply LinearMap.ext;intro y;change G y (x i)=y (b i•w i);rw[Mp,sQ,Mc]
   exact CF (hg y) i
  exact ⟨@basis,@equivalence⟩
end Planar
end
section
open Finset Filter Topology Module
open scoped Classical BigOperators
namespace Planar
/- Count cells intersected by the displacements of nearly parallel paths.
In the coordinates given by dot product and area, only the area
coordinate needs the small transverse bound. -/
set_option maxHeartbeats 670000 in
lemma transverseCells :
  let Ga(p q:R×R):R:=|q.1-p.1|+|q.2-p.2|
  let cell(h:R)(p:R×R):(ℤ×ℤ):=(⌊p.1/h⌋,⌊p.2/h⌋)
  let l1(p:R×R):R:=|p.1|+|p.2|
  let dot(p q:R×R):R:=p.1*q.1+p.2*q.2
  let det(p q:R×R):R:=p.1*q.2-p.2*q.1
  let fa(p q:R×R):R×R:=(dot p q,det p q)
  let TE(h:R)(p o x:R×R):(ℤ×ℤ):=cell h (fa p (x-o))
  let tR(h A u:R):Finset ℤ:=Icc (-(⌈A*u/h⌉₊:ℤ)) (⌈A*u/h⌉₊:ℤ)
  let Tp(h K ε r:R):Finset (ℤ×ℤ):=tR h (K*(2*(2*K+4))) r×ˢ tR h (8*K) (ε*r)
  let tO(h K:R):R:=(2*(K*(2*(2*K+4)))/h+3)*(2*(8*K)/h+3)
  let Fr(o v x:R×R)(t ε:R):Prop:=l1 (x-o-t•v)<=2*ε*t
  (((∀{h}(_:0<h){p o x y}(_:TE h p o x=TE h p o y),l1 p*Ga x y<4*h) ∧
  (∀{h K ε r}(_:0<h)(_:0<=K)(_:1<=r)(_:1<=ε*r),(#(Tp h K ε r):R)<=tO h K*ε*r^2)) ∧
  ((∀{o v x}{t ε}(_:0<t)(_:|(x.1-o.1)/t-v.1|<=ε)(_:|(x.2-o.2)/t-v.2|<=ε),Fr o v x t ε) ∧
  ((∀{o v x}{t ε K r}(_:Fr o v x t ε)(_:l1 v<=K)(_:0<=t)(_:t<=2*r)(_:ε<=1),Ga o x<=(2*K+4)*r) ∧
  (∀{o u v x y}{s t ε K r h}(_:0<h)(_:l1 u<=K)(_:l1 v<=K)(_:det u v=0)(_:0<=s)(_:0<=t)(_:s<=2*r)(_:t<=2*r)(_:0<=ε)(_:ε<=1)(_:Fr o u x s ε)(_:Fr o v y t ε),TE h u x y∈Tp h K ε r)))) := by
  intro Ga cell l1 dot det fa TE tR Tp tO Fr
  have gN(p q):0<=Ga p q:=by unfold Ga;positivity
  have GC(p q):Ga p q=Ga q p:=by unfold Ga;rw[aC q.1,aC q.2]
  have ga(p q r):Ga p r<=Ga p q+Ga q r:=by unfold Ga;grind
  have cG{h}(hh:0<h){p q}(he:cell h p=cell h q):Ga p q<2*h:=by
   let⟨h1,h2⟩:=Prod.mk.inj he;unfold Ga
   linarith only[FL.FR.fC hh h1,FL.FR.fC hh h2]
  have l1Nn(p):0<=l1 p:=an (An _) (An _)
  have l1Sub(p q):l1 (q-p)=Ga p q:=rfl
  have l1X(p):|p.1|<=l1 p:=AR (An _)
  have l1Y(p):|p.2|<=l1 p:=aD (An _)
  have l1Scl(r)(p):l1 (r•p)=|r| *l1 p:=by simp[l1,Prod.smul_fst,Prod.smul_snd,sQ,Am,MD]
  have l1Add(p q):l1 (p+q)<=l1 p+l1 q:=by simp only[l1,Prod.fst_add,Prod.snd_add];grind
  have DB(p q):|dot p q|<=l1 p*l1 q:=by
   apply(aA _ _).t;rw[Am,Am];unfold l1;rw[AM]
   exact Aa (mulL (l1X _) (An _))
    (mulL (l1Y _) (An _))
  have deB(p q):|det p q|<=l1 p*l1 q:=by
   apply(AS _ _).t;rw[Am,Am];unfold l1;rw[AM]
   exact Aa (mulL (l1Y _) (An _))
    (mulL (l1X _) (An _))
  have frS(p x y):fa p (x-y)=fa p x-fa p y:=by ext<;>simp[fa,dot,det]<;>ring
  have frL(p x):l1 p*l1 x<=2*l1 (fa p x):=by
   let c:=p.1^2+p.2^2;let u:=dot p x;let v:=det p x
   have hc:0<=c:=by positivity
   have he:(l1 p)^2<=2*c:=by have hh:=sN (|p.1|-|p.2|);unfold l1 c;nlinarith only[hh,sa p.1,sa p.2]
   have hx:c*|x.1|<=|p.1| *|u|+|p.2| *|v|:=by
    rw[←Ao hc,←Am,←Am,←Am,show c*x.1=p.1*u-p.2*v by unfold c u v dot det;ring];exact AS _ _
   have hy:c*|x.2|<=|p.2| *|u|+|p.1| *|v|:=by
    rw[←Ao hc,←Am,←Am,←Am,show c*x.2=p.2*u+p.1*v by unfold c u v dot det;ring];exact aA _ _
   have hf:c*l1 x<=l1 p*l1 (fa p x):=by change c*(|x.1|+|x.2|)<=(|p.1|+|p.2|)*(|u|+|v|);linarith only[hx,hy]
   rcases(l1Nn p).eq_or_lt with hp|hp
   ·rw[←hp,zero_mul]
    exact mN (by norm_num) (l1Nn _)
   ·apply LM _ hp
    linarith only[hf,mulR he (l1Nn x)]
  have separate{h}(hh:0<h){p o x y}(he:TE h p o x=TE h p o y):l1 p*Ga x y<4*h:=by
   apply((show l1 p*Ga x y<=2*Ga (fa p (x-o)) (fa p (y-o)) from by
    rw[←l1Sub,←l1Sub,←frS,uu]
    exact frL p _)).tl
   have hc:=cG hh (p:=fa p (x-o)) (q:=fa p (y-o)) he;linarith only[hc]
  have Sm{h A u x}(hh:0<h)(hx:|x|<=A*u):⌊x/h⌋∈tR h A u:=by
   have hc:|x/h|<=((⌈A*u/h⌉₊):R):=by rw[av,ao hh];exact(dd hx hh.le).t (lC _)
   let⟨hl,hu⟩:=abs_le.1 hc;unfold tR;rw[mem_Icc];constructor
   ·apply Int.le_floor.2
    push_cast;exact hl
   ·have hb:=(Int.floor_le (x/h)).t hu
    exact_mod_cast hb
  have Rc{h A u}(hh:0<h)(hA:0<=A)(hu:1<=u):(#(tR h A u):R)<=(2*A/h+3)*u:=by
   have he:#(tR h A u)=2*⌈A*u/h⌉₊+1:=by unfold tR;rw[Int.card_Icc];omega
   rw[he];push_cast
   have hc:=Nat.ceil_lt_add_one (show 0<=A*u/h from dn
    (mN hA (zl.t hu)) hh.le)
   grind
  have count{h K ε r}(hh:0<h)(hK:0<=K)(hr:1<=r)(he:1<=ε*r):(#(Tp h K ε r):R)<=tO h K*ε*r^2:=by
   unfold Tp;rw[Cr,cM];have hr':=zl.t hr
   apply(MM (Rc hh (A:=K*(2*(2*K+4))) (by positivity) hr)
    (Rc hh (A:=8*K) (by positivity) he) (CN _) (by positivity)).t
   exact lq (by unfold tO;ring)
  have close{o v x}{t ε}(ht:0<t)(hx:|(x.1-o.1)/t-v.1|<=ε)(hy:|(x.2-o.2)/t-v.2|<=ε):Fr o v x t ε:=by
   have he (a b:R)(h:|a/t-b|<=ε):|a-t*b|<=ε*t:=by
    have hh:=mulR h ht.le
    have he:|a/t-b| *t=|a-t*b|:=by rw[←show|(a/t-b)*t|=|a/t-b| *t by rw[Am,ao ht],sM,divC _ ht.ne',Mc b t]
    rwa[he] at hh
   simp only[Fr,l1,Prod.fst_sub,Prod.snd_sub,Prod.smul_fst,Prod.smul_snd,sQ];grind
  have distBound{o v x}{t ε K r}(h:Fr o v x t ε)(hv:l1 v<=K)(ht:0<=t)(htr:t<=2*r)(he:ε<=1):Ga o x<=(2*K+4)*r:=by
   have hK:=(l1Nn v).t hv;have hh:=l1Add (x-o-t•v) (t•v);rw[ub,l1Scl,Ao ht,l1Sub] at hh;unfold Fr at h
   nlinarith only[hK,hh,h,he,ht,htr,hv]
  have du(u x y):det u (x-y)=det u x-det u y:=by simp[det];ring
  have dtSc(u v)(s):det u (s•v)=s*det u v:=by simp[det];ring
  have det_self(u):det u u=0:=by unfold det;ring
  have contain{o u v x y}{s t ε K r h}(hh:0<h)(hu:l1 u<=K)(hv:l1 v<=K)(hp:det u v=0)(hs:0<=s)(ht:0<=t)(hsr:s<=2*r)(htr:t<=2*r)(he:0<=ε)(he':ε<=1)(hx:Fr o u x s ε)(hy:Fr o v y t ε):TE h u x y∈Tp h K ε r:=by
   have hK:=(l1Nn u).t hu;have h1:=distBound hx hu hs hsr he';unfold TE Tp cell fa;rw[mm];constructor
   ·apply Sm hh
    have hb:Ga x y<=2*(2*K+4)*r:=by rw[GC] at h1;linarith only[h1,(distBound hy hv ht htr he'),ga x o y]
    apply(DB _ _).t;rw[l1Sub,mA K _ r];exact MM hu (by linarith only[hb]) (gN _ _) hK
   ·apply Sm hh
    have heq:det u (y-x)=det u (y-o-t•v)-det u (x-o-s•u):=by simp only[du,dtSc,hp,det_self,mul_zero,bZ,uu]
    rw[heq];apply(AS _ _).t
    linarith only[((deB u _).t (MM hu hy (l1Nn _) hK)),((deB u _).t (MM hu hx (l1Nn _) hK)),(mulL hsr (show 0<=K*ε by positivity)),(mulL htr (show 0<=K*ε by positivity))]
  exact ⟨⟨@separate,@count⟩,⟨@close,⟨@distBound,@contain⟩⟩⟩
end Planar
end
section
open Finset Filter Topology FL.FR.Average FL.FR.Ay
open scoped Classical BigOperators
namespace Planar
/- The closure of a countable list of marked orbits contains every limit
of translates. The diagonal is chosen once for the full list. -/
lemma moveLimit {Ω:N->Type*} [∀n,Nonempty (Ω n)]
    {ι:Type*} [Countable ι] [Nonempty ι] (translate:(ℤ×ℤ)->(∀n,Equiv.Perm (Ω n)))
    (add:∀p q n,translate (p+q) n=translate p n*translate q n)
    (r:(∀n,Ω n))(A:ι->(∀n,Ω n->Prop))(q:N->(ℤ×ℤ)) :
  let move(π:(∀n,Equiv.Perm (Ω n)))(r:(∀n,Ω n)):(∀n,Ω n):=fun n=>π n (r n)
  let os(r:(∀n,Ω n))(A:(∀n,Ω n->Prop))(p:(ℤ×ℤ)):Prop:=∀ᶠ n in (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ),A n (move (translate p) r n)
  ∃s:(∀n,Ω n),∀i x,os s (A i) x↔∀ᶠ n in (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ),os r (A i) (q n+x) := by
  intro move os
  let P:=fun(i:ι×(ℤ×ℤ)) n (s:Ω n)=>A i.1 n (translate i.2 n s)↔(fun i x=>∀ᶠ n in (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ),os r (A i) (q n+x)) i.1 i.2
  have hh (F:Finset (ι×(ℤ×ℤ))):∀ᶠ n in (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ),∃s,∀i∈F,P i n s:=by
   let⟨m,hm⟩:=((ef F.finite_toSet).2
    fun i _=>eT (fun m=>os r (A i.1) (q m+i.2))).exists
   have hu (i:ι×(ℤ×ℤ))(hi:i∈F):∀ᶠ n in (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ),P i n (translate (q m) n (r n)):=by
    filter_upwards[eT
     (fun n=>A i.1 n (move (translate (q m+i.2)) r n))] with n hn
    unfold P;apply Iff.trans _ (hm i hi);unfold move at hn;rw[Ad (q m),add,Equiv.Perm.mul_apply] at hn
    rw[Ad (q m)];exact hn
   exact((ef F.finite_toSet).2 hu).m fun _ hn=>⟨_,hn⟩
  let⟨s,hs⟩:=(show ∃r:(∀n,Ω n),∀i,∀ᶠ n in (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ),P i n (r n) from by
   let⟨f,hf⟩:=exists_surjective_nat (ι × (ℤ×ℤ))
   let V:=fun j=>(range (j+1)).image f;let⟨k,hk,hv⟩:=sw _ (fun j=>hh (V j))
   refine⟨(fun n=>Classical.epsilon (fun x=>∀i∈V (k n),P i n x)),?_⟩;intro i;obtain⟨j,rfl⟩:=hf i
   filter_upwards[hv,hk.ev (EG j)] with n hn ht;exact Classical.epsilon_spec (hn (k n) LR) _ (mem_image.2 ⟨j,mem_range.2 (by omega),rfl⟩))
  refine⟨s,?_⟩;intro i x;constructor
  ·intro hn
   let⟨n,h1,h2⟩:=((hs (i,x)).and hn).exists;exact h1.1 h2
  ·intro hn
   exact(hs (i,x)).m fun _ h'=>h'.2 hn
end Planar
end
section
open Finset Filter Topology TopologicalSpace FL.FR.Average FL.FR.Ay
open scoped Classical BigOperators
namespace Planar
universe u v
/- Continuous observations on a compact mark space admit simultaneous
homogeneous means, strictly positive where a positive sample is observed. -/
set_option maxHeartbeats 1500000 in
lemma observable (Ω:N->Type u) [∀n,Fintype (Ω n)] [∀n,Nonempty (Ω n)]
    (X Y:(∀n,Equiv.Perm (Ω n))) (comm:∀n,Commute (X n) (Y n))
    {K:Type v} [TopologicalSpace K] [CompactSpace K] [T2Space K]
    [SecondCountableTopology K] (A:(∀n,Ω n->Prop))(v:∀n,Ω n->K) :
  let limit (f:N->R):R:=(↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ).limUnder f
  let gate(p:Prop):R:=if p then 1 else 0
  let Fq{α:Type u}[Fintype α](p:α->Prop):R:=𝔼 x,gate (p x)
  let TY(P:(∀n,Ω n)->Prop):Prop:=∀ε:R,0<ε->∃A:(∀n,Ω n->Prop),(∀ᶠ n in (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ),Fq (A n)<=ε)∧∀r:(∀n,Ω n),(∀ᶠ n in (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ),¬A n (r n))->P r
  let sample(r:(∀n,Ω n))(f:(∀n,Ω n→R)):N->R:=fun n=>f n (r n)
  let Hr(r:(∀n,Ω n))(f:(∀n,Ω n→R)):R:=limit (sample r f)
  let move(π:(∀n,Equiv.Perm (Ω n)))(r:(∀n,Ω n)):(∀n,Ω n):=fun n=>π n (r n)
  let sn(b:Bool)(i:N):ℤ:=if b then i else-(i:ℤ)
  let Rg(f:ℤ×ℤ->R)(u v:Bool)(i j:N):R:=𝔼 b∈range j,𝔼 a∈range i,f (sn u a,sn v b)
  let RM(f:ℤ×ℤ->R)(c:R):Prop:=∀u v:Bool,∀ε:R,0<ε->∃m:N,∀i≥m,∀j≥m,|Rg f u v i j-c|<ε
  let rf(f:ℤ×ℤ->R)(k:N)(p:ℤ×ℤ):R:=Rg (fun q=>f (q+p)) true true k k
  let Hm(f:ℤ×ℤ->R)(c:R):Prop:=RM f c∧∀ε:R,0<ε->∃k:N,0<k∧∃d:R,|d|<ε∧RM (fun p=>|rf f k p-c|) d
  let translate(p:ℤ×ℤ):(∀n,Equiv.Perm (Ω n)):=fun n=>X n^p.1*Y n^p.2
  let field(r:(∀n,Ω n))(f:(∀n,Ω n→R))(p:ℤ×ℤ):R:=Hr (move (translate p) r) f
  let tv(A:(∀n,Ω n->Prop))(v:∀n,Ω n->K)(f:K->R):(∀n,Ω n→R):=fun n x=>if A n x then f (v n x) else 0
  TY (fun r=>∀f:C(K,R),∃c:R,Hm (field r (tv A v f)) c∧((∀k,0<=f k)->∀p,0<field r (tv A v f) p->0<c)) := by
  intro limit gate Fq TY sample Hr move sn Rg RM rf Hm translate field tv
  obtain ⟨pc,pair⟩:=fieldMeans Ω X Y comm
  obtain ⟨⟨⟨join,_⟩,allOf,_⟩,_⟩:=regularSamples.{_,0} Ω
  let AlM(f:(ℤ×ℤ)->R)(c:R):Prop:=Hm f c∧∀k:N,0<k->∃d:R,RM (fun p=>|rf f k p-c|) d
  let UE(f g:(ℤ×ℤ)->R)(ε:R):=∀p:(ℤ×ℤ),|f p-g p|<=ε
  let Spp(f:(ℤ×ℤ)->R):Prop:=∃c:R,Hm f c∧∀p:(ℤ×ℤ),0<f p->0<c
  let BD(f:(∀n,Ω n→R))(M:R):Prop:=∀n x,|f n x|<=M
  let dY(j:N):R:=(1/(2:R))^j
  let OT(f:C(K,R))(j:N):C(K,R):=⟨fun x=>max (f x-dY j) 0,(f.continuous.sub Cc).max Cc⟩
  have dP(j):0<dY j:=by unfold dY;positivity
  have dZ:Filter.Tendsto dY aT (𝓝 0):=tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) (by norm_num)
  have mono{P Q:(∀n,Ω n)->Prop}(h:TY P)(h':∀r,P r->Q r):TY Q:=by intro ε hε;let⟨A,hA,hp⟩:=h _ hε;exact ⟨A,hA,fun r h=>h' r (hp r h)⟩
  have lI{f}{M:R}(h:∀ᶠ n in (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ),|f n|<=M):Filter.Tendsto f (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ) (𝓝 (limit f)):=by
   obtain ⟨x,_,hx⟩:=(isCompact_Icc (a:=-M) (b:=M)).ultrafilter_le_nhds' ((Ultrafilter.of aT).map f) (h.m (fun n hn=>abs_le.1 hn))
   rw[Ultrafilter.coe_map] at hx
   have ht:Filter.Tendsto f (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ) (𝓝 x):=hx
   unfold limit;rwa[ht.limUnder_eq]
  have lim{f}{M}(hf:BD f M)(r:(∀n,Ω n)):Filter.Tendsto (sample r f) (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ) (𝓝 (Hr r f)):=lI (.fa fun n=>hf n (r n))
  have rect{f g:(ℤ×ℤ)->R}{ε:R}(h:UE f g ε)(u v)(i j):|Rg f u v i j-Rg g u v i j|<=ε:=by
   have he:=(An _).t (h (0,0))
   rcases i.eq_zero_or_pos with rfl|hi
   ·simpa[Rg] using he
   rcases j.eq_zero_or_pos with rfl|hj
   ·simpa[Rg] using he
   unfold Rg;rw[←Ed];apply(AE _ _).t;apply expect_le (nonempty_range_iff.2 hj.ne');intro y _;rw[←Ed]
   apply(AE _ _).t;exact expect_le (nonempty_range_iff.2 hi.ne') fun _ _=>h _
  have dev{f g:(ℤ×ℤ)->R}{a b ε:R}(h:UE f g ε)(k)(hc:|a-b|<=ε):UE (fun p=>|rf f k p-a|) (fun p=>|rf g k p-b|) (2*ε):=by
   intro p
   apply(abs_abs_sub_abs_le _ _).t;rw[sub_sub_sub_comm,two_mul]
   exact(AS _ _).t (Aa ((rect (f:=fun q=>f (q+p)) (g:=fun q=>g (q+p))
     (fun q=>h (q+p)) ..)) hc)
  have diag{f:(ℤ×ℤ)->R}{a:R}(h:RM f a):Filter.Tendsto (fun n=>Rg f true true n n) (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ) (𝓝 a):=by
   apply Metric.tendsto_nhds.2
   intro t ht;let⟨m,hm⟩:=h true true t ht;filter_upwards[(EG m).fm UL] with n hn;rw[Dq];exact hm _ hn _ hn
  have monotone{f g:(ℤ×ℤ)->R}{a b:R}(h:RM f a)(k:RM g b)(hfg:∀p,f p<=g p):a<=b:=by
   apply LO (diag h) (diag k);intro n
   exact EE fun _ _=>EE fun _ _=>hfg _
  have avg{f g:(ℤ×ℤ)->R}{a b ε:R}(h:UE f g ε)(hf:RM f a)(hg:RM g b):|a-b|<=ε:=le_of_tendsto' ((diag hf).sub (diag hg)).abs fun _=>rect h ..
  have mns{f:(ℤ×ℤ)->R}(h:∀ε:R,0<ε->∃g b,UE f g ε∧RM g b):∃a:R,RM f a:=by
   let v:=fun n=>Rg f true true n n
   have hv:Filter.Tendsto v (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ) (𝓝 (limit v)):=by
    let⟨g,b,he,hg⟩:=h _ oP;apply lI (M:=|b|+2)
    filter_upwards[Metric.tendsto_nhds.1 (diag hg) _ oP] with n hn;rw[Dq] at hn;unfold v
    exact(aSB _ _).t (by
     linarith only[(rect he true true n n),hn,aL (Rg f true true n n) (Rg g true true n n) b])
   refine⟨limit v,?_⟩;intro u w t ht;let⟨g,b,he,hg⟩:=h (t/4) (by positivity)
   have hc:=le_of_tendsto' (hv.sub (diag hg)).abs fun _=>rect he ..;let⟨m,hm⟩:=hg u w (t/4) (by positivity)
   refine⟨m,fun i hi j hj=>?_⟩;rw[aC] at hc;apply LL (aL _ b _);apply LL (Aa (aL _ (Rg g u w i j) _) hc)
   linarith only[ht,rect he u w i j,hm _ hi _ hj]
  have unH{f:(ℤ×ℤ)->R}(h:∀ε:R,0<ε->∃g b,UE f g ε∧AlM g b):∃a:R,Hm f a:=by
   let⟨a,ha⟩:=mns (f:=f) fun t ht=>by let⟨g,b,he,hg⟩:=h t ht;exact⟨g,b,he,hg.1.1⟩
   have hall (k:N)(hk:0<k):∃d,RM (fun p=>|rf f k p-a|) d:=by
    refine mns (f:=fun p=>|rf f k p-a|) ?_;intro t ht;let⟨g,b,he,hg⟩:=h _ (Hp ht)
    let⟨d,hd⟩:=hg.2 k hk;have hh:=dev he k (avg he ha hg.1.1);rw[two_mul,add_halves] at hh;exact ⟨(fun p=>|rf g k p-b|),d,hh,hd⟩
   refine⟨a,ha,?_⟩;intro t ht;let⟨g,b,he,hg⟩:=h (t/4) (by positivity);let⟨k,hk,d,hd,hm⟩:=hg.1.2 _ (Hp ht)
   let⟨c,hc⟩:=hall k hk;refine⟨k,hk,c,?_,hc⟩
   exact LL (aSB _ d) (by linarith only[hd,avg (dev he k (avg he ha hg.1.1)) hc hm])
  have Tt(f:C(K,R)):BD (tv A v f) ‖f‖:=by
   intro n x;unfold tv;split
   ·exact f.norm_coe_le_norm _
   ·simp
  have ET{f g:C(K,R)}{ε}(hε:0<=ε)(h:∀k,|f k-g k|<=ε)(r):UE (field r (tv A v f)) (field r (tv A v g)) ε:=by
   intro p;let s:=move (translate p) r;apply Lt ((lim (Tt f) s).sub (lim (Tt g) s)).abs
   filter_upwards with n;unfold sample tv;split;exact h _;simp[hε]
  have coT:TY (fun r=>∀f:C(K,R),∃c:R,Hm (field r (tv A v f)) c∧((∀k,0<=f k)->∀p,0<field r (tv A v f) p->0<c)):=by
   let d:=denseSeq C(K,R);choose g hg using fun i=>pc (Tt (d i));have hh:=allOf (fun i=>(pair (hg i)).2.2.2.1)
   have hc:=allOf (fun i=>allOf (fun j=>(show TY (fun r=>Spp (field r (tv A v (OT (d i) j)))) from by
    obtain⟨g,hg⟩:=pc (Tt (OT (d i) j))
    have hh (n)(x:Ω n):0<=tv A v (OT (d i) j) n x:=by
     unfold tv;split
     ·exact lX _ _
     ·exact LR
    exact mono ((pair hg).2.2.2.2 hh) fun r hr=>⟨Hr r g,hr⟩)))
   apply mono (join hh hc);rintro r ⟨hr,hs⟩ f
   have approx (ε:R)(hε:0<ε):∃i,∀k,|f k-d i k|<=ε:=by
    obtain⟨i,hi⟩:=(denseRange_denseSeq C(K,R)).exists_dist_lt f hε;refine⟨i,fun k=>?_⟩;rw[←Dq]
    exact(ContinuousMap.dist_apply_le_dist _).t hi.le
   obtain⟨c,hm⟩:=unH (f:=field r (tv A v f)) fun ε hε=>by
    obtain⟨i,hi⟩:=approx ε hε
    exact⟨field r (tv A v (d i)),Hr r (g i),ET (f:=f) (g:=d i) hε.le hi r,hr i⟩
   refine⟨c,hm,?_⟩;intro hf p hp;obtain⟨j,hj⟩:=((TO.1 dZ).2 _ (Hp hp)).exists;obtain⟨i,hi⟩:=approx _ (dP j)
   let a:=OT (d i) j;have ha (k):a k<=f k:=max_le (by linarith only[(abs_le.1 (hi k)).1]) (hf k)
   have he (k):|f k-a k|<=2*dY j:=by rw[Ao (sub_nonneg.2 (ha k))];have h':d i k-dY j<=a k:=Lx _ _;linarith only[h',(abs_le.1 (hi k)).2]
   have hw:=(abs_le.1 (ET (f:=f) (g:=a) (by have:=dP j;positivity) he r p)).2;obtain⟨b,hb,hb'⟩:=hs i j
   apply lO (hb' p ?_) (monotone hb.1 hm.1 fun p=>by
    let s:=move (translate p) r
    apply LO (lim (Tt a) s)
     (lim (Tt f) s)
    intro n;unfold sample tv;split;exact ha _;exact LR)
   change field r (tv A v f) p - field r (tv A v a) p <= 2*dY j at hw
   linarith only[hw,hj,hp]
  exact coT
end Planar
end
section
open Finset Filter Topology Module
open scoped Classical BigOperators
namespace Planar
open Polynomial
/- Extract the affine and constant data by dividing out a common last
factor on each pencil. This uses only polynomial identities at the marks. -/
set_option maxHeartbeats 670000 in
lemma factorSlope {St LB:Type*} (ra:St->(Fin 4)->LB) (m h:LB->R)
    (used:∀i,∃e r,ra e r=i) (V:Submodule R (LB->R)) :
  let pC(r:N)(p:(Polynomial ℝ))(x y:R):R:=∑j∈range (r+1),p.coeff j*x^(r-j)*y^j
  let Reduced(a:St->(Fin 4)->LB)(m h:LB->R)
    (d:N)(target:LB->R->R):Prop:=∃P:N->LB->(Polynomial ℝ),(∀r≤d+1,∀j,(fun i=>(P r i).coeff j)∈V)∧(∀e,∃q:(Polynomial ℝ),q.natDegree<=d∧∀j,P (d+1) (a e j)=(X-C (m (a e j)))*q)∧∀i x,target i x=∑r∈range (d+2),pC r (P r i) x (m i*x+h i)
  (∀{f:LB->R},Reduced ra m h 0 (fun i _=>f i)->
   ∃a b:LB->R,a∈V∧b∈V∧(∀e,∃t,∀j,b (ra e j)=t)∧f=a+h*b)∧
  ∀(S:Submodule R (LB->R)), V<=S ->
   (∀{k:LB->R},(∀e,∃t,∀j,k (ra e j)=t)->h*k∈S)->
   ∀{f g:LB->R},Reduced ra m h 1 (fun i x=>f i+g i*x)->
   ∃u∈S,∃w∈S,∃z∈S,f=u+h*z∧g=w+m*z := by
  intro pC Reduced
  have pcF{d:N}(q)(hd:q.natDegree<=d)(m h x):pC (d+1) ((X-C m)*q) x (m*x+h)=h*pC d q x (m*x+h):=by
   let y:=m*x+h
   have hx:pC (d+1) (X*q) x y=y*pC d q x y:=by
    unfold pC;rw[sum_range_succ',coeff_X_mul_zero,zero_mul,zero_mul,add_zero,Mu];refine Sc rfl fun j _=>?_
    rw[coeff_X_mul,Nat.add_sub_add_right,pw];ring
   have hc:pC (d+1) (C m*q) x y=m*x*pC d q x y:=by
    unfold pC;rw[sum_range_succ,coeff_C_mul,coeff_eq_zero_of_natDegree_lt
     (nS hd),mul_zero,zero_mul,zero_mul,add_zero,Mu]
    refine Sc rfl fun j hj=>?_;have he:d+1-j=d-j+1:=by have:=mem_range.1 hj;omega
    rw[coeff_C_mul,he,pw];ring
   have he:pC (d+1) ((X-C m)*q) x y=pC (d+1) (X*q) x y-pC (d+1) (C m*q) x y:=by simp[pC,sM,coeff_sub,Sd]
   grind
  have pcd(p q)(d)(h x y):pC d (p+C h*q) x y=pC d p x y+h*pC d q x y:=by
   simp only[pC,Mu,←Sa]
   exact Sc rfl fun j _=>by rw[coeff_add,coeff_C_mul];ring
  constructor
  ·intro f hp
   let⟨P,hc,ht,he⟩:=hp
   refine⟨fun i=>(P 0 i).coeff 0,fun i=>(P 1 i).coeff 1,hc 0 (by decide) 0,hc 1 (by decide) 1,?_,?_⟩
   ·intro e
    let⟨q,hq,hf⟩:=ht e;refine⟨q.coeff 0,fun j=>?_⟩;change(P (0+1) (ra e j)).coeff (0+1)=_
    rw[hf,sM,coeff_sub,coeff_X_mul,coeff_C_mul,coeff_eq_zero_of_natDegree_lt (nS hq),mul_zero,bZ]
   ·funext i
    obtain⟨e,j,rfl⟩:=used i;let⟨q,hq,hf⟩:=ht e;have hh:=he (ra e j) 0;rw[sum_range_succ,hf,pcF q hq] at hh
    simp[Pi.add_apply,Pi.mul_apply,hf,sM,coeff_sub,coeff_X_mul,coeff_C_mul,coeff_eq_zero_of_natDegree_lt (nS hq),mul_zero,bZ]
    simpa[pC] using hh
  intro S incl closed f g proof
  have extract{d:N}{target}(hp:Reduced ra m h d target):∃(P:N->LB->(Polynomial ℝ))(Q:LB->(Polynomial ℝ)),(∀r<d,∀j,(fun i=>(P r i).coeff j)∈S)∧(∀j,(fun i=>(Q i).coeff j)∈S)∧∀i x,target i x=(∑r∈range d,pC r (P r i) x (m i*x+h i))+pC d (Q i) x (m i*x+h i):=by
   let⟨P,hc,ht,he⟩:=hp;let q:=fun i=>P (d+1) i/ₘ (X-C (m i))
   have hq (e:St):∃t:(Polynomial ℝ),t.natDegree<=d∧(∀j,P (d+1) (ra e j)=(X-C (m (ra e j)))*t)∧∀j,q (ra e j)=t:=by
    let⟨t,hd,hf⟩:=ht e;refine⟨t,hd,hf,fun j=>?_⟩;unfold q
    rw[hf,mul_divByMonic_cancel_left _ (monic_X_sub_C _)]
   let Q:=fun i=>P d i+C (h i)*q i;refine⟨P,Q,fun r hr j=>incl (hc _ (by omega) j),?_,?_⟩
   ·intro j
    simp[Q,coeff_add,coeff_C_mul]
    exact Submodule.add_mem _ (incl (hc _ (Nat.le_succ d) j)) (by
     apply closed;intro e;let⟨t,_,_,hf⟩:=hq e
     exact ⟨t.coeff j,fun i=>by rw[hf]⟩)
   ·intro i x
    obtain⟨e,j,rfl⟩:=used i;let⟨t,hd,hf,hq⟩:=hq e;unfold Q
    rw[he,sum_range_succ,sum_range_succ,hf,hq,pcF _ hd,pcd,add_assoc]
  let⟨P,Q,hp,hq,he⟩:=extract (d:=1) proof
  let u:=fun i=>(P 0 i).coeff 0;let v':=fun i=>(Q i).coeff 0;let w:=fun i=>(Q i).coeff 1
  have hc (i):f i=u i+h i*w i∧g i=v' i+m i*w i:=by
   have e0:=he i 0;have e1:=he i 1
   norm_num[pC,sum_range_succ] at e0 e1;unfold u v' w;constructor<;>linarith only[e0,e1]
  exact⟨u,hp 0 (by decide) 0,v',hq 0,w,hq 1,funext fun i=>(hc i).1,funext fun i=>(hc i).2⟩
end Planar
end
section
open Finset Filter Topology FL.FR FL.FR.Sw FL.FR.Ay
open scoped Classical BigOperators
namespace Planar
/- A covering estimate for bad centres, and the resulting lower bound
for a nonnegative function with a homogeneous positive mean. -/
set_option maxHeartbeats 890000 in
lemma densityControl (Ty:N->Filter (ℕ×ℕ×(ℤ×ℤ))) :
  let box(p:(ℤ×ℤ))(k:N):Finset (ℤ×ℤ):=Icc (p.1-k) (p.1+k)×ˢ Icc (p.2-k) (p.2+k)
  let sn(b:Bool)(i:N):ℤ:=if b then i else-(i:ℤ)
  let Rg(f:ℤ×ℤ->R)(u v:Bool)(i j:N):R:=𝔼 b∈range j,𝔼 a∈range i,f (sn u a,sn v b)
  let RM(f:ℤ×ℤ->R)(c:R):Prop:=∀u v:Bool,∀ε:R,0<ε->∃m:N,∀i≥m,∀j≥m,|Rg f u v i j-c|<ε
  let rf(f:ℤ×ℤ->R)(k:N)(p:ℤ×ℤ):R:=Rg (fun q=>f (q+p)) true true k k
  let Hm(f:ℤ×ℤ->R)(c:R):Prop:=RM f c∧∀ε:R,0<ε->∃k:N,0<k∧∃d:R,|d|<ε∧RM (fun p=>|rf f k p-c|) d
  let nested:Filter (N×N):=(aT:Filter N).curry (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ)
  let aM(q:(ℤ×ℤ))(R K:N)(u:(ℤ×ℤ)->ℝ):ℝ:=(∑p∈box q (K*R),u p)/(R:ℝ)^2
  let vM(J:N)(u:(ℕ×ℕ×(ℤ×ℤ))->R)(b:N×N):=aM 0 b.2 J fun q=>u (b.1,b.2,q)
  let Lh(J K:ℕ)(g:(ℕ×ℕ×(ℤ×ℤ))->R)(ε:R)(x:(ℕ×ℕ×(ℤ×ℤ))):=∀r:ℕ,0<r->box x.2.2 (K*r)⊆box 0 (J*x.2.1)->
    ∑z∈box x.2.2 (K*r),g (x.1,x.2.1,z)<=ε*(r:R)^2
  (∀{K}{P:(ℕ×ℕ×(ℤ×ℤ))->Prop},(∀ᶠ x in Ty K,P x)↔∀ε:ℝ,0<ε->∀ᶠ T:N in aT,∀ᶠ R in (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ),(#((box 0 (K*R)).filter (fun q=>¬P (T,R,q))):ℝ)<ε*(R:ℝ)^2)->
  (∀{f:(ℤ×ℤ)->ℝ}(_:∀p,0<=f p){c ε:ℝ}(_:RM f c)(_:|c|<=ε)(_:0<ε)(K:N),∀ᶠ R:N in aT,∑p∈box 0 (K*R),f p<=(8*(K+1:ℝ)^2)*ε*(R:ℝ)^2)->
  (∀{ε:R}{W:(ℕ×ℕ×(ℤ×ℤ))->Prop}(J K N)(_:0<ε)(_:∀a:R,0<a->∃g:(ℕ×ℕ×(ℤ×ℤ))->R,(∀x,0<=g x)∧(∀ᶠ b in nested,vM N g b<=a)∧∀ᶠ b in nested,∀q∈box 0 (J*b.2),Lh N K g ε (b.1,b.2,q)->W (b.1,b.2,q)),∀ᶠ x in Ty J,W x)∧
  ∀{b:R}{g:(ℤ×ℤ)->ℝ}(_:∀z,0<=g z)(_:0<b)(_:Hm g b)(J),∀ᶠ x in Ty J,∀R:ℕ,x.1<=R->R<=x.2.1->b/2*(R:ℝ)^2<=∑z∈box x.2.2 (2*R),g z := by
  intro box sn Rg RM rf Hm nested aM vM Lh Et eU
  let Cp(K:N):=(2*K+1:R)^2
  have mem_box{p q}{k}:q∈box p k↔(p.1-↑k<=q.1∧q.1<=p.1+↑k)∧(p.2-↑k<=q.2∧q.2<=p.2+↑k):=by simp[box,mm,mem_Icc]
  have cx(p)(k):p∈box p k:=by simp[mem_box]
  have mX{p q}{k}:p∈box q k↔q∈box p k:=by rw[mem_box,mem_box];omega
  have ma{p q r}{j k}(h:p∈box q j)(h':q∈box r k):p∈box r (j+k):=by rw[mem_box] at h h'⊢;omega
  have bm{p}{j k}(h:j<=k):box p j⊆box p k:=by intro q hq;rw[mem_box] at hq⊢;omega
  have card_box(p)(k):#(box p k)=(2*k+1)^2:=by unfold box;rw[Cr,Int.card_Icc,Int.card_Icc,sq];congr 1<;>omega
  have aP(K):0<Cp K:=by unfold Cp;positivity
  have bX(K){R}(hR:0<R)(q):(#(box q (K*R)):ℝ)<=Cp K*(R:ℝ)^2:=by
   unfold Cp;rw[card_box,←mw];push_cast
   apply Pw (by positivity);linarith only[show(1:ℝ)<=R by exact_mod_cast hR]
  have Nl:Filter.Tendsto Prod.fst nested aT:=tendsto_def.2 fun _ h=>eventually_curry_iff.2 (by
    filter_upwards[h] with i hi;exact .fa fun _=>hi)
  have nG:Filter.Tendsto Prod.snd nested (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ):=tendsto_def.2 fun _ h=>eventually_curry_iff.2 (.fa fun _=>h)
  have maB{ε:R}(E T:Finset (ℤ×ℤ))(K:ℕ){g:(ℤ×ℤ)->R}(hg:∀p,0<=g p)(he:0<=ε)(h:∀p∈T,∃r:ℕ,0<r∧box p (K*r)⊆E∧ε*(r:R)^2<=∑z∈box p (K*r),g z):(#T:R)*ε<=Cp (K+K)*∑z∈E,g z:=by
   induction E using Finset.strongInductionOn generalizing T with
   |_ E ih=>
    have hc:=(aP (K+K)).le;rcases T.eq_empty_or_nonempty with ht|ht
    ·simpa only[ht,card_empty,cz,zero_mul] using
      (mN hc (sum_nonneg (fun p _=>hg p)))
    choose! r hpos hsub hsum using h;have⟨p,hp,hmax⟩:=T.exists_max_image r ht;let V:=box p (K*r p)
    let W:=box p ((K+K)*r p);have hV:=hsub p hp
    have hlt:E \ V⊂E:=by refine⟨sdiff_subset,?_⟩;intro hh;have hv:p∈V:=cx _ _;exact (mem_sdiff.1 (hh (hV hv))).2 hv
    have hs (q)(hq:q∈T \ W):∃n:ℕ,0<n∧box q (K*n)⊆E \ V∧ε*(n:R)^2<=∑z∈box q (K*n),g z:=by
     have⟨hq,hq'⟩:=mem_sdiff.1 hq;refine⟨r q,hpos q hq,?_,hsum q hq⟩;intro x hx
     refine mem_sdiff.2 ⟨hsub q hq hx,?_⟩;intro hv;apply hq';apply bm _ (ma (mX.1 hx) hv);rw[AM]
     exact aa (ml _ (hmax q hq)) LR
    have hw:(#W:R)*ε<=Cp (K+K)*∑z∈V,g z:=by
     apply(mulR (bX _ (hpos p hp) p) he).t;rw[mA,Mc _ ε]
     exact mulL (hsum p hp) hc
    have hh:=Cl (α:=R)|>.mpr (card_le_card_sdiff_add_card (s:=T) (t:=W));rw[CA] at hh;apply(mulR hh he).t
    rw[AM];apply(Aa (ih _ hlt _ hs) hw).t;rw[←MD,sum_sdiff hV]
  have Tf{ε:R}{W:(ℕ×ℕ×(ℤ×ℤ))->Prop}(J K N)(he:0<ε)(h:∀a:R,0<a->∃g:(ℕ×ℕ×(ℤ×ℤ))->R,(∀x,0<=g x)∧(∀ᶠ b in nested,vM N g b<=a)∧∀ᶠ b in nested,∀q∈box 0 (J*b.2),Lh N K g ε (b.1,b.2,q)->W (b.1,b.2,q)):∀ᶠ x in Ty J,W x:=by
   refine (Et (K:=J) (P:=W)).2 fun e he'=>?_
   suffices hh:∀ᶠ b in nested,(#((box 0 (J*b.2)).filter (fun q=>¬W (b.1,b.2,q))):R)<e*(b.2:R)^2 from
    (eventually_curry_iff.1 hh)
   have hc:=aP (K+K);let a:=(e*ε/2)/Cp (K+K);have⟨g,hg,hm,hw⟩:=h a (by positivity)
   filter_upwards[hm,hw,nG.ev ((eg 0).fm UL)]
    with b hb hu hn
   let T:=(box 0 (J*b.2)).filter (fun q=>¬W (b.1,b.2,q));change(#T:R)<e*(b.2:R)^2
   have hh:=maB (box 0 (N*b.2)) T K (fun z=>hg (b.1,b.2,z)) he.le
    (by intro q hq;have⟨hq,hq'⟩:=mf.1 hq;have hf:=mt (hu q hq) hq';unfold Lh at hf;push Not at hf;exact ⟨_,hf.choose_spec.1,hf.choose_spec.2.1,hf.choose_spec.2.2.le⟩)
   unfold vM aM at hb;rw[Di (by positivity:0<(b.2:R)^2)] at hb;have hn':=mulL hb hc.le
   rw[←mA,show Cp (K+K)*a=e*ε/2 from dc _ hc.ne'] at hn';apply lt_of_mul_lt_mul_right _ he.le
   apply LL (hh.t hn');have hp:0<e*ε*(b.2:R)^2:=by positivity
   linarith only[hp]
  have HI{q:(ℤ×ℤ)}{m R:N}{b:ℝ}{g:(ℤ×ℤ)->ℝ}(hg:∀z,0<=g z)(hb:0<b)(hm:0< m)(hr:m<=R)(hl:∑p∈box q R,|rf g m p-b|<=b/2*(R:ℝ)^2):b/2*(R:ℝ)^2<=∑z∈box q (2*R),g z:=by
   have hc:(R:ℝ)^2<=(#(box q R):ℝ):=by rw[card_box];push_cast;gcongr;linarith only[show 0<=(R:ℝ) from CN _]
   have hh:=su (s:=box q R) (fun p _=>neg_le_abs (rf g m p-b));rw[sum_neg_distrib,Sd,sK,nE] at hh
   apply Ln _ ((show ∑p∈box q R,rf g m p<=∑z∈box q (2*R),g z from by
    let c:=∑z∈box q (2*R),g z
    have hc (i j:ℕ)(hi:i∈range m)(hj:j∈range m):∑p∈box q R,g (((i:ℤ),(j:ℤ))+p)<=c:=by
     let d:=((i:ℤ),(j:ℤ))
     rw[←sum_image (f:=g) (show Set.InjOn (d+·) ↑(box q R) from
      fun _ _ _ _ h=>add_left_cancel h)]
     refine Sl ?_ (fun _ _ _=>hg _);intro z hz;obtain⟨p,hp,rfl⟩:=mG.1 hz;rw[mem_box] at hp⊢
     rw[mem_range] at hi hj;simp only[d,Prod.fst_add,Prod.snd_add];omega
    have hp:(0:ℝ)< m:=by exact_mod_cast hm
    simp only[rf,Rg,sn,if_true,ee,Cd];rw[←sum_div,sum_comm,Di hp]
    change _<=c*m;have he:c*m=∑ _∈range m,c:=by simp[Mc]
    rw[he];apply su;intro j hj
    rw[←sum_div,sum_comm,Di hp];rw[he];exact su (fun i hi=>hc i j hi hj)))
   nlinarith only[hl,hh,mulR hc hb.le]
  have HY{b:R}{g:(ℤ×ℤ)->ℝ}(hg:∀z,0<=g z)(hb:0<b)(hh:Hm g b)(J):∀ᶠ x in Ty J,∀R:ℕ,x.1<=R->R<=x.2.1->b/2*(R:ℝ)^2<=∑z∈box x.2.2 (2*R),g z:=by
   refine Tf (W:=fun x=>∀R:ℕ,x.1<=R->R<=x.2.1->b/2*(R:ℝ)^2<=∑z∈box x.2.2 (2*R),g z) J 1 (J+1) (Hp hb) (fun a ha=>?_);have⟨e,he,hc⟩:=eb ha (8*((↑(J+1:ℕ):ℝ)+1)^2)
   have⟨m,hm,d,hd,hd'⟩:=hh.2 e he;refine⟨fun x=>|rf g m x.2.2-b|,fun _=>An _,?_,?_⟩
   ·filter_upwards[nG.ev
     ((eU (f:=fun p=>|rf g m p-b|) (fun _=>An _) hd' hd.le he (J+1)).fm UL),nG.ev ((eg 0).fm UL)] with u h1 hu
    unfold vM aM;rw[Di (by positivity:0<(u.2:ℝ)^2)];exact h1.t (mulR hc (sN _))
   filter_upwards[Nl.ev (EG m)] with u hu;intro q hq h R hR hR';have hr:=hu.t hR;apply HI hg hb hm hr
   have hs:box q (1*R)⊆box 0 ((J+1)*u.2):=by intro z hz;refine bm ?_ (ma hz hq);rw[AM,om,om,Ad];exact add_le_add_right hR' _
   simpa[om] using h R (hm.te hr) hs
  exact ⟨@Tf,@HY⟩
end Planar
end
section
open Finset Filter Topology Module
open scoped Classical BigOperators
namespace Planar
open FL.FR.Infinity
/- Projective normalization if one of the four marks lies at infinity. -/
set_option maxHeartbeats 850000 in
lemma atInfinity (R:(Fin 4)->ℝ×ℝ²)(y:(Fin 4)->ℝ)(u v:ℝ){r:ℝ}{w:(Fin 4)}
   (hv:v≠0)(hw:1-u≠0)(hc:u*(1-v)/(v*(1-u))=r)
   (h1:y 2=(1-u)*y 0+u*y 1)(h2:y 3=(1-v)*y 0+v*y 1)
   (e2:R 2=(1-u)•R 0+u•R 1)(e3:R 3=(1-v)•R 0+v•R 1)
   (he:y w=0∧∀j,j≠w->y j≠0) :
  let i:(Fin 4)->(Fin 4):=![3,2,1,0]
  let j:(Fin 4)->(Fin 4):=![2,3,0,1]
  let l:(Fin 4)->(Fin 4):=![1,0,3,2]
  let SL(s:(Fin 4)):=(y s)⁻¹•R s
  SL (i w)+(-r)•SL (j w)=(1-r)•SL (l w) := by
  intro i j l SL
  have hd:(1-v)*(1-(1-u))/((1-u)*(1-(1-v)))=r:=by grind
  have hd':R 3=(1-(1-v))•R 1+(1-v)•R 0:=by rw[sub_sub_cancel,Ad];exact e3
  have hv':1-(1-v)≠0:=by grind
  let⟨h0,hn⟩:=he;fin_cases w
  ·change y 0=0 at h0
   exact first (x:=y 1) (y:=y 2) (z:=y 3) (a:=R 0) hv hw (by grind) (by grind)
    (by grind) hc (by grind)
    (by grind) (e2) (e3)
  ·change y 1=0 at h0
   exact first (x:=y 0) (y:=y 3) (z:=y 2) (a:=R 1) hw hv' (by grind) (hn 3 (by decide))
    (hn 2 (by decide)) hd (by grind)
    (by grind) hd' (by rw[sub_sub_cancel,Ad];exact e2)
  ·change y 2=0 at h0
   exact thi (x:=y 1) (y:=y 0) (z:=y 3) hw hv' (hn 1 (by decide)) (hn 0 (by decide)) (hn 3 (by decide))
    hd (by grind)
    (by grind) hd'
  ·change y 3=0 at h0
   exact thi (x:=y 0) (y:=y 1) (z:=y 2) hv hw (hn 0 (by decide)) (hn 1 (by decide)) (hn 2 (by decide))
    hc (by grind) h1 (e2)
end Planar
end
section
open Finset Filter Topology FL.FR.Average FL.FR.Ay
open scoped Classical BigOperators
namespace Planar
universe u
/- The forward and backward averages of a difference telescope. -/
lemma coboundary {Ω:N->Type u} (π:(∀n,Equiv.Perm (Ω n))) (u:(∀n,Ω n→R)) :
  let shift{α:Type u}(π:Equiv.Perm α)(m:N)(f:α->R)(x:α):R:=𝔼 k∈range m,f ((π^k) x)
  let act(π:(∀n,Equiv.Perm (Ω n)))(f:(∀n,Ω n→R)):(∀n,Ω n→R):=fun n x=>f n (π n x)
  let inv(π:(∀n,Equiv.Perm (Ω n))):(∀n,Equiv.Perm (Ω n)):=fun n=>(π n)⁻¹
  let Sh(π:(∀n,Equiv.Perm (Ω n)))(f:(∀n,Ω n→R))(m:N):(∀n,Ω n→R):=fun n=>shift (π n) m (f n)
  let increment(π:(∀n,Equiv.Perm (Ω n)))(u:(∀n,Ω n→R)):(∀n,Ω n→R):=fun n x=>u n (π n x)-u n x
  let fW(π:(∀n,Equiv.Perm (Ω n)))(u:(∀n,Ω n→R))(j:N):(∀n,Ω n→R):=fun n x=>(u n (((π n)^j) x)-u n x)/j
  let bK(π:(∀n,Equiv.Perm (Ω n)))(u:(∀n,Ω n→R))(j:N):(∀n,Ω n→R):=fun n x=>(u n x-u n ((((π n)⁻¹)^j) x))/j
  Sh π (increment π u)=fW π u ∧
   (fun j=>act (inv π) (Sh (inv π) (increment π u) j))=bK π u := by
  intro shift act inv Sh increment fW bK
  have iE{α:Type u}(π)(m)(f:α->R)(x):shift π m f x=(∑k∈range m,f ((π^k) x))/m:=by unfold shift;rw[ee,Cd]
  have foT:Sh π (increment π u)=fW π u:=by
   funext j n x;unfold Sh fW;rw[iE];apply cA (·/(j:R))
   simpa[pW,Equiv.Perm.mul_apply,pow_zero,Equiv.Perm.one_apply,increment] using(Finset.sum_range_sub (fun i=>u n (((π n)^i) x)) j)
  have bac:(fun j=>act (inv π) (Sh (inv π) (increment π u) j))=bK π u:=by
   funext j n x
   unfold act Sh bK;rw[iE];apply cA (·/(j:R));have h:=Finset.sum_range_sub' (fun i=>u n ((((π n)⁻¹)^i) x)) j
   simp only[pow_zero,Equiv.Perm.one_apply] at h;refine Eq.trans (Sc rfl ?_) h;intro i _;unfold increment inv
   rw[pW,Equiv.Perm.mul_apply,←Equiv.Perm.mul_apply ((π n)⁻¹^i) ((π n)⁻¹),←pw,pW,Equiv.Perm.mul_apply,←Equiv.Perm.mul_apply (π n) (π n)⁻¹,ic,Equiv.Perm.one_apply]
  exact ⟨foT,bac⟩
/- Simultaneous control of two families of tails and a diagonal stop. -/
lemma combineTails {Ω:N->Type u} [∀n,Fintype (Ω n)] :
  let gate(p:Prop):R:=if p then 1 else 0
  let Fq{α:Type u}[Fintype α](p:α->Prop):R:=𝔼 x,gate (p x)
  let Fu(T:(N->N->(∀n,Ω n->Prop)))(j m k:N):(∀n,Ω n->Prop):=fun n x=>∃a:N,m<=a∧a<=k∧¬T j a n x
  let Valid(T:(N->N->(∀n,Ω n->Prop))):Prop:=∀j:N,∀δ:R,0<δ->∃m:N,∀k:N,∀ᶠ n in (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ),Fq (Fu T j m k n)<=δ
  let dY(j:N):R:=(1/(2:R))^j
  (∀{A B:(N->N->(∀n,Ω n->Prop))},Valid A->Valid B->Valid (fun j k n x=>A j k n x∧B j k n x)) ∧
   ∀{T:(N->N->(∀n,Ω n->Prop))},Valid T->∃m ν:N->N,Filter.Tendsto ν (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ) aT∧∀j,∀ᶠ n in (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ),Fq (Fu T j (m j) (ν n) n)<=(dY j)^2 := by
  intro gate Fq Fu Valid dY
  have dP(j):0<dY j:=by unfold dY;positivity
  have gA(p):0<=gate p:=by unfold gate;split<;>simp
  have gO{p}(hp:p):gate p=1:=ip hp
  have Go{p}(hp:¬p):gate p=0:=iG hp
  have GM{p q}(h:p->q):gate p<=gate q:=by
   by_cases hp:p
   ·rw[gO hp,gO (h hp)]
   ·rw[Go hp]
    exact gA _
  have fq{α:Type u}[Fintype α]{p q:α->Prop}(h:∀x,p x->q x):Fq p<=Fq q:=EE fun x _=>GM (h x)
  have fO{α:Type u}[Fintype α](p q:α->Prop):Fq (fun x=>p x∨q x)<=Fq p+Fq q:=by
   unfold Fq;rw[←ED];apply EE;intro x _
   by_cases h:p x∨q x
   ·rw[gO h]
    rcases h with hp|hq
    ·rw[gO hp]
     exact AR (gA _)
    ·rw[gO hq]
     exact aD (gA _)
   ·rw[Go h]
    exact an (gA _) (gA _)
  have both{A B:(N->N->(∀n,Ω n->Prop))}(h:Valid A)(h':Valid B):Valid (fun j k n x=>A j k n x∧B j k n x):=by
   intro j δ hδ
   let⟨a,ha⟩:=h j _ (Hp hδ);let⟨b,hb⟩:=h' j _ (Hp hδ);refine⟨max a b,?_⟩;intro k
   filter_upwards[ha k,hb k] with n hn hn';apply Ln _ ((fO _ _).t ((Aa hn hn').t (by linarith)));apply fq
   rintro x ⟨l,hl,hl',hx⟩;rcases not_and_or.1 hx with hx|hx
   ·exact .inl ⟨l,(by order),hl',hx⟩
   ·exact .inr ⟨l,(by order),hl',hx⟩
  refine ⟨@both,?_⟩
  intro T h
  choose m hm using fun j=>h j _ (pow_pos (dP j) 2)
  let p:=fun k n=>∀j≤k,Fq (Fu T j (m j) k n)<=(dY j)^2
  have hp (k):∀ᶠ n in (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ),p k n:=(ef (fI k)).2 fun j _=>hm j k;let⟨ν,hν,hv⟩:=sw p hp;refine⟨m,ν,hν,?_⟩
  intro j;filter_upwards[hv,hν.ev (EG j)] with n hn hj;tauto
end Planar
end
section
open Finset Filter Topology FL.FR FL.FR.Sw FL.FR.Ay
open scoped Classical BigOperators
namespace Planar
/- Choose a slowly growing diagonal of small nonnegative fields,
both on a fixed square and about a typical moving centre. -/
set_option maxHeartbeats 960000 in
lemma spatial (Ty:N->Filter (ℕ×ℕ×(ℤ×ℤ))) :
  let box(p:(ℤ×ℤ))(k:N):Finset (ℤ×ℤ):=Icc (p.1-k) (p.1+k)×ˢ Icc (p.2-k) (p.2+k)
  let sn(b:Bool)(i:N):ℤ:=if b then i else-(i:ℤ)
  let Rg(f:ℤ×ℤ->R)(u v:Bool)(i j:N):R:=𝔼 b∈range j,𝔼 a∈range i,f (sn u a,sn v b)
  let RM(f:ℤ×ℤ->R)(c:R):Prop:=∀u v:Bool,∀ε:R,0<ε->∃m:N,∀i≥m,∀j≥m,|Rg f u v i j-c|<ε
  let dY(j:N):R:=(1/(2:R))^j
  let TH(g:N->(ℤ×ℤ)->R):Prop:=(∀ᶠ j in aT,∀p,0<=g j p)∧∀ᶠ j in aT,∃d:R,|d|<=dY j∧RM (g j) d
  let aM(q:(ℤ×ℤ))(R K:N)(u:(ℤ×ℤ)->ℝ):ℝ:=(∑p∈box q (K*R),u p)/(R:ℝ)^2
  (∀{K}{P:(ℕ×ℕ×(ℤ×ℤ))->Prop},(∀ᶠ x in Ty K,P x)↔∀ε:ℝ,0<ε->∀ᶠ T:N in aT,∀ᶠ R in (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ),(#((box 0 (K*R)).filter (fun q=>¬P (T,R,q))):ℝ)<ε*(R:ℝ)^2)->
  (∀(K),Filter.Tendsto (fun x:(ℕ×ℕ×(ℤ×ℤ))=>x.1) (Ty K) aT)->∀J,
   ∀g,TH g->∀b:N->N,∃j:N->N,Filter.Tendsto j aT aT∧Filter.Tendsto (fun n=>(b (j n):ℝ)/n) aT (𝓝 0)∧
   ∀K,Filter.Tendsto (fun i:(ℕ×ℕ×(ℤ×ℤ))=>aM i.2.2 i.1 K (g (j i.1))) (Ty J) (𝓝 0) := by
  intro box sn Rg RM dY TH aM Et tY J
  obtain ⟨_,lZ,lcFl,_⟩:=squareMeans
  let Au(J:N)(f:N->N->(ℤ×ℤ)->ℝ):Prop:=∀ε:ℝ,0<ε->∀ᶠ T:N in aT,∀ᶠ R in (↑(Ultrafilter.of (aT:Filter ℕ)):Filter ℕ),∑q∈box 0 (J*R),|f T R q|<=ε*(R:ℝ)^2
  have dP(j):0<dY j:=by unfold dY;positivity
  have dZ:Filter.Tendsto dY aT (𝓝 0):=tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) (by norm_num)
  have slw(b:N->N)(j)(hj:Filter.Tendsto j aT aT)(h:∀ᶠ n:N in aT,(b (j n):ℝ)/n<=dY (j n)):Filter.Tendsto (fun n=>(b (j n):ℝ)/n) aT (𝓝 0):=Sz (.fa fun _=>by positivity) h (dZ.cp hj)
  have fxP(b:N->N)(j):∀ᶠ n:N in aT,(b j:ℝ)/n<=dY j:=by
   have hh:=iN.cm (b j:ℝ);rw[mul_zero] at hh
   filter_upwards[hh.ev (gx (dP j))] with n hn;rw[DQ];exact hn.le
  have converge{J}{f}(h:Au J f):Filter.Tendsto (fun x:(ℕ×ℕ×(ℤ×ℤ))=>f x.1 x.2.1 x.2.2) (Ty J) (𝓝 0):=by
   apply Metric.tendsto_nhds.2;intro η hη;refine (Et (K:=J) (P:=fun x=>dist (f x.1 x.2.1 x.2.2) 0<η)).2 fun ε hε=>?_
   filter_upwards[h (η*ε/2) (by positivity)] with T ht;filter_upwards[ht,(eg 0).fm UL] with R hr hR
   apply lt_of_mul_lt_mul_left _ hη.le;let A (q:(ℤ×ℤ)):=¬dist (f T R q) 0<η;rw[←nsmul_eq_mul',←sK]
   refine LL (b:=∑q∈(box 0 (J*R)),|f T R q|) ?_ (hr.tl ?_)
   ·refine Ln (su (g:=fun q=>|f T R q|) ?_) ?_
    ·simp
    exact Sl (fb _ _) (by simp)
   ·rw[←mA]
    exact mul_lt_mul_of_pos_right (Hl (MP hη hε)) (by positivity)
  intro g h b
  let⟨ν,hν,hb⟩:=ltr (.fa (fxP b))
  refine⟨ν,hν,slw b ν hν hb,fun K=>?_⟩
  apply (converge (J:=J) (lZ (K:=K) (lcFl (J+1) h ν hν))).congr'
  filter_upwards[(tY J).ev (hν.ev h.1)] with x hx
  simp only[aM,Ao (hx _)]
  rfl
end Planar
end
section
open Finset Filter Topology Module
open scoped Classical BigOperators
namespace Planar
open FL.FR
/- A full, locally bounded monotone relation whose directional differences
follow a fixed four-pencil correspondence is the graph of a linear map.
First select one branch using residual uniqueness in every direction. -/
set_option maxHeartbeats 1300000 in
lemma linearBranch (Rel:(ℝ×ℝ)->(ℝ×ℝ)->Prop)(w:(Fin 4)->(ℝ×ℝ))(m:(Fin 4)->ℝ) :
  let l1(p:R×R):R:=|p.1|+|p.2|
  let dot(p q:R×R):R:=p.1*q.1+p.2*q.2
  let det(p q:R×R):R:=p.1*q.2-p.2*q.1
  (∀i j,i≠j->det (w i) (w j)≠0)->
  (∀i j,i≠j->m i≠m j)->
  (∀x,∃u,Rel x u)->
  (∀{x y u v},Rel x u->Rel y v->0<=dot (y-x) (v-u))->
  (∀K:ℝ,∃C:ℝ,0<C∧∀{x u},Rel x u->l1 x<=K->l1 u<=C)->
  Rel 0 0->
  (∀(x:(ℝ×ℝ))(i:(Fin 4))(t:ℝ),∃u v,Rel x u∧Rel (x+t•w i) v∧v.2-u.2=m i*(v.1-u.1))->
  ∃M:(ℝ×ℝ)→L[ℝ] (ℝ×ℝ),(∀i,(M (w i)).2=m i*(M (w i)).1)∧∀{x u},Rel x u->M x=u := by
  intro l1 dot det independent distinct full monotone bounded origin shifts
  have l1Nn(p):0<=l1 p:=an (An _) (An _)
  have l1X(p):|p.1|<=l1 p:=AR (An _)
  have l1Y(p):|p.2|<=l1 p:=aD (An _)
  have l1Add(p q):l1 (p+q)<=l1 p+l1 q:=by simp only[l1,Prod.fst_add,Prod.snd_add];linarith only[aA p.1 q.1,aA p.2 q.2]
  have DB(p q):|dot p q|<=l1 p*l1 q:=by
   apply(aA _ _).t;rw[Am,Am];change _<=(|p.1|+|p.2|)*l1 q;rw[AM]
   exact Aa (mulL (l1X _) (An _))
    (mulL (l1Y _) (An _))
  have nR(x:(ℝ×ℝ)):‖x‖<=l1 x:=by rw[Prod.norm_def,na,na];exact max_le (l1X _) (l1Y _)
  have l1Zero:l1 0=0:=by simp[l1]
  have l1Neg(x:(ℝ×ℝ)):l1 (-x)=l1 x:=by simp[l1]
  have On:Continuous l1:=continuous_fst.abs.add continuous_snd.abs
  have ds{x:(ℝ×ℝ)}(h:x≠0):0<dot x x:=by
   by_contra! h';apply h;unfold dot at h'
   ext<;>simp<;>nlinarith only[h',sN x.1,sN x.2]
  have dL(s:R)(x y:(ℝ×ℝ)):dot (s•x) y=s*dot x y:=by simp[dot];ring
  have tD{ι:Type}{F:Filter ι}{x y}{a b:(ℝ×ℝ)}(hx:Filter.Tendsto x F (𝓝 a))(hy:Filter.Tendsto y F (𝓝 b)):Filter.Tendsto (fun n=>dot (x n) (y n)) F (𝓝 (dot a b)):=(hx.fst_nhds.mul hy.fst_nhds).add (hx.snd_nhds.mul hy.snd_nhds)
  have tendsto_l1{ι:Type}{F:Filter ι}{x}{a:(ℝ×ℝ)}(hx:Filter.Tendsto x F (𝓝 a)):Filter.Tendsto (fun n=>l1 (x n)) F (𝓝 (l1 a)):=hx.fst_nhds.abs.add hx.snd_nhds.abs
  have Db{u v:(ℝ×ℝ)}{M}(hu:l1 u<=M)(hv:l1 v<=M):l1 (u-v)<=2*M:=by
   rw[sE,two_mul]
   exact(l1Add _ _).t (Aa hu ((l1Neg _).le.trans hv))
  let Cu(Rel:(ℝ×ℝ)->(ℝ×ℝ)->Prop)(e:(ℝ×ℝ))(a:ℝ)(M:ℝ):Set (ℝ×ℝ):={x|∃u v,Rel x u∧Rel x v∧l1 u<=M∧l1 v<=M∧dot e u<a∧a<dot e v}
  have thin(e)(a M):IsNowhereDense (Cu Rel e a M):=by
   rw[isNowhereDense_iff_forall_notMem_nhds]
   rintro x ⟨_,v,_,hv,_,hv',_,hgt⟩ h;have hid:Filter.Tendsto id (𝓝[>](0:ℝ)) (𝓝 0):=tW tendsto_id
   have hlim:Filter.Tendsto (fun s:ℝ=>x+s•e) (𝓝[>] 0) (𝓝 x):=by simpa using(Tc (x:=x)).add (hid.smul (Tc (x:=e)))
   have ht:∀ᶠ t:ℝ in 𝓝[>] 0,0<t:=self_mem_nhdsWithin
   let⟨t,ht,hh⟩:=(ht.and (hlim.ev (eventually_mem_set.2 h))).exists;let z:=x+t•e
   have hz:=mem_closure_iff_frequently.1 hh
   have hzero:Filter.Tendsto (fun y=>l1 (y-z)*(2*M)) (𝓝 z) (𝓝 0):=by
    simpa[l1Zero] using(tendsto_l1 ((show Filter.Tendsto id (𝓝 z) (𝓝 z) from tendsto_id).sc z)).mc (2*M)
   apply(MP ht (sub_pos.2 hgt)).neG;apply ge_of_tendsto_of_frequently hzero;apply hz.mono
   rintro y ⟨u,_,hu,_,hu',_,hlt,_⟩
   have he:dot (y-z) (u-v)=dot (y-x) (u-v)+t*(dot e v-dot e u):=by simp[dot,z];ring
   apply Ln _ ((LA _).t ((DB (y-z) (u-v)).t
    (mulL (Db hu' hv') (l1Nn _))))
   rw[he]
   exact(mulL (sub_le_sub_left hlt.le _) ht.le).t
    (aD (monotone hv hu))
  have rsr(e:(ℝ×ℝ)):∀ᶠ x in residual (ℝ×ℝ),∀u v,Rel x u->Rel x v->dot e v<=dot e u:=by
   have hh:∀ᶠ x in residual (ℝ×ℝ),∀a:ℚ,∀M:N,x∉Cu Rel e a M:=by
    apply eventually_countable_forall.2;intro a
    apply eventually_countable_forall.2;intro M;exact(thin e a M).isMeagre
   filter_upwards[hh] with x hx;intro u v hu hv;by_contra! h;have⟨a,ha,ha'⟩:=exists_rat_btwn h
   have⟨M,hM⟩:=eG (max (l1 u) (l1 v));exact hx a M ⟨u,v,hu,hv,(Lx _ _).t hM.le,(lX _ _).t hM.le,ha,ha'⟩
  have unR:∀ᶠ x in residual (ℝ×ℝ),∀u v,Rel x u->Rel x v->u=v:=by
   filter_upwards[rsr (1,0),rsr (0,1)] with x h k
   intro u v hu hv;ext
   ·simpa[dot] using ly (h _ _ hv hu) (h _ _ hu hv)
   ·simpa[dot] using ly (k _ _ hv hu) (k _ _ hu hv)
  have branch:∃F:(ℝ×ℝ)->(ℝ×ℝ),
   (∃C:ℝ,0<C∧∀x,l1 x<=1->l1 (F x)<=C)∧
   (∀{x u},Rel x u->∀y,0<=dot (y-x) (F y-u))∧
   ∀x i (t:ℝ),(F (x+t•w i)).2-(F x).2=m i*((F (x+t•w i)).1-(F x).1) := by
   let⟨f,hf,hr⟩:=Pd.axl;choose g hg using full
   have small (x:(ℝ×ℝ)):=tendsto_l1 (Pd.smL hf x)
   have he (x:(ℝ×ℝ)):∃u,Filter.Tendsto (fun t=>g (t+x)) f (𝓝 u):=by
    obtain⟨C,_,hc⟩:=bounded (l1 x+1)
    have hh:∀ᶠ t in (f:Filter (ℝ×ℝ)),g (t+x)∈cB (0:(ℝ×ℝ)) C:=by
     filter_upwards[(TO.1 (small x)).2 _ (lt_add_one _)] with t ht;rw[mB,dz];exact(nR _).t (hc (hg _) ht.le)
    obtain⟨u,_,hu⟩:=(iC (0:(ℝ×ℝ)) C).ultrafilter_le_nhds'
     (f.map fun t=>g (t+x)) hh
    rw[Ultrafilter.coe_map] at hu;exact⟨u,hu⟩
   choose F hF using he;refine⟨F,?_,?_,?_⟩
   ·obtain⟨C,hC,hc⟩:=bounded 2
    refine⟨C,hC,fun x hx=>?_⟩;apply Lt (tendsto_l1 (hF x))
    filter_upwards[(TO.1 (small x)).2 2 (by linarith only[hx])] with t ht;exact hc (hg _) ht.le
   ·intro x u hu y
    apply gf (tD ((Pd.smL hf y).sc x) ((hF y).sc u));exact .fa fun _=>monotone hu (hg _)
   ·intro x i s
    let y:=x+s•w i
    apply Tu ((hF y).snd_nhds.sub (hF x).snd_nhds)
     (((hF y).fst_nhds.sub (hF x).fst_nhds).cm (m i))
    filter_upwards[(Pd.tn unR x).fm hr,(Pd.tn unR y).fm hr] with t hx hy;obtain⟨u,v,hu,hv,hh⟩:=shifts (t+x) i s
    rw[add_assoc] at hv;rw[hx _ _ (hg _) hu,hy _ _ (hg _) hv];exact hh
  obtain ⟨F,hOD,paired,move⟩:=branch
  have span{u v:(ℝ×ℝ)}(h:det u v≠0)(x):∃a b:ℝ,x=a•u+b•v:=by
   refine⟨det x v/det u v,det u x/det u v,?_⟩
   ext<;>simp
    <;>field_simp<;>unfold det<;>ring
  have parallel(x q:(ℝ×ℝ))(i:(Fin 4))(a:ℝ):let z:=F (x+q+a•w i)-F (x+q)-(F (x+a•w i)-F x)
    z.2=m i*z.1:=by simp only[Prod.snd_sub,Prod.fst_sub,move,Ml]
  have commute(x){i j:(Fin 4)}(h:i≠j)(a b:ℝ):F (x+b•w j+a•w i)-F (x+b•w j)=F (x+a•w i)-F x:=by
   apply sub_eq_zero.1
   apply Pb.Tl (distinct i j h) (parallel x (b•w j) i a);rw[Pb.Rg];exact parallel x (a•w i) j b
  have fixed(x y)(i:(Fin 4))(a:ℝ):F (x+y+a•w i)-F (x+y)=F (x+a•w i)-F x:=by
   let⟨j,k,hj,hk,hjk⟩:=Pb.others i
   obtain⟨b,c,rfl⟩:=span (independent _ _ hjk) y;rw[←add_assoc x,commute _ hk,commute _ hj]
  have DV(x y):F (x+y)-F 0=(F x-F 0)+(F y-F 0):=by
   have hh:F (0+x+y)-F (0+x)=F (0+y)-F 0:=by
    obtain⟨b,c,rfl⟩:=span (independent 0 1 (by decide)) y
    rw[←add_assoc (0+x),←add_assoc 0 (b•w 0),add_right_comm 0 x (b•w 0)];have he:=fixed 0 x 0 b
    have hf:=fixed (0+b•w 0) x 1 c;rw[add_right_comm 0 x (b•w 0)] at he;rw[←sub_add_sub_cancel _ (F (0+b•w 0+x)) _,hf,he,sub_add_sub_cancel]
   rw[za,za] at hh;rw[←sub_add_sub_cancel _ (F x) _,hh,Ad]
  let iH:(ℝ×ℝ)→+(ℝ×ℝ):={toFun:=fun x=>F x-F 0,map_zero':=bf _,map_add':=DV}
  have hmC:Continuous iH:=by
   let⟨C,_,hc⟩:=hOD
   have he:{x:(ℝ×ℝ)|l1 x<=1}∈𝓝 0:=(On.tendsto 0).ev (ge_mem_nhds (by rw[l1Zero];norm_num))
   apply iH.continuous_of_isBounded_nhds_zero he;apply(Metric.isBounded_iff_subset_closedBall 0).2
   refine⟨2*C,?_⟩;rintro _ ⟨x,hx,rfl⟩;rw[mB,dz]
   exact(nR _).t (Db (hc x hx)
    (hc 0 (by rw[l1Zero];norm_num)))
  have continuous:Continuous F:=by have hh:Continuous (fun x=>F x-F 0):=hmC;simpa using hh.add_const (F 0)
  have unique{x u}(hu:Rel x u):F x=u:=by
   let e:=u-F x;have hid:Filter.Tendsto id (𝓝[>](0:ℝ)) (𝓝 0):=tW tendsto_id
   have hlim:Filter.Tendsto (fun s:ℝ=>x+s•e) (𝓝[>] 0) (𝓝 x):=by simpa using(Tc (x:=x)).add (hid.smul (Tc (x:=e)))
   have hh:0<=dot e (F x-u):=by
    apply gf (tD (Tc (x:=e))
     (((continuous.tendsto x).cp hlim).sc u))
    have ht:∀ᶠ t:ℝ in 𝓝[>] 0,0<t:=self_mem_nhdsWithin;filter_upwards[ht] with t hp
    have hm:=paired hu (x+t•e);rw[af,dL] at hm;exact nO hm hp
   by_contra h;have hp:=ds (show e≠0 from SZ.2 (Ne.symm h));rw[←neg_sub u (F x)] at hh
   change 0<=dot e (-e) at hh;simp only[dot,Prod.fst_neg,Prod.snd_neg,mul_neg] at hh hp;linarith only[hh,hp]
  let linear:(ℝ×ℝ)→L[ℝ] (ℝ×ℝ):=iH.toRealLinearMap hmC
  have apL(x):linear x=F x:=by change F x-F 0=F x;rw[unique origin,bZ]
  refine ⟨linear,?_,fun{_ _} hu=>(apL _).t (unique hu)⟩
  intro i
  simpa[one_smul,za,unique origin,Prod.fst_zero,Prod.snd_zero,bZ,apL] using (move 0 i 1)
end Planar
end
section
open Finset Filter Topology Module
open scoped Classical BigOperators
namespace Planar
open NumberField Height
universe u
/- Place-by-place bounds on a four-cycle imply membership in one
finite set of ratios, independently of the size of the array. -/
set_option maxHeartbeats 920000 in
lemma cycleHeights {F:Type*} [Field F] [NumberField F] (σ:F→+*ℝ)
  (Step:AbsoluteValue F ℝ->ℝ->F->ℝ->ℝ->Prop)
  (bounds:∀{v C p a b},Step v C p a b↔0<a∧0<b∧p≠0∧v p*a<=C*b∧b<=C*(v p*a))
  (S:Finset (FinitePlace F)){C:ℝ}(hC:1<=C) :
  let Balanced{ι:Type u}(E:Finset ι)(A B D:ι->(R×ℝ²))(P Q:ι->F)(v:AbsoluteValue F R)
    (C:R):=∃w:(R×ℝ²)->R,∀e∈E,Step v C (P e) (w (B e)) (w (A e))∧Step v C (P e/Q e) (w (B e)) (w (D e))
  let Cn{ι:Type u}(E:Finset ι)(a b c:ι->(R×ℝ²))(p q:ι->F)
    (S:Finset (FinitePlace F))(C:R):=(∀v:InfinitePlace F,Balanced E a b c p q v.1 C)∧∀v:FinitePlace F,Balanced E a b c p q v.1 (if v∈S then C else 1)
  let SC{ι:Type u}(E:Finset ι)(a b c:ι->(R×ℝ²))(p q:ι->R)
    (F:Finset R):Prop:=∀e∈E,∀h∈E,∀f∈E,∀g∈E,a f=a g->b f=b e->b g=b h->
    (a e=a h->(p f/p e)/(p g/p h)∈F)∧(c e=c h->(p f/p e*q e)/(p g/p h*q h)∈F)
  ∃T:Finset ℝ,∀{ι:Type u}(E:Finset ι)(a b c:ι->(R×ℝ²))(p q:ι->F),
   Cn E a b c p q S C->SC E a b c (σ∘p) (σ∘q) T := by
  intro Balanced Cn SC
  let InB(S:Finset (FinitePlace F))(C:R)(x:F):Prop:=(∀v:InfinitePlace F,v x<=C)∧∀v:FinitePlace F,v x<=if v∈S then C else 1
  have finite{C:R}(S)(hC:1<=C):{x:F|InB S C x}.Finite:=by
   let B:=(∏v:InfinitePlace F,C^v.mult)*∏ _v∈S,C
   refine(finite_setOfPred_mulHeight₁_le F B).subset ?_;intro x hx;let⟨hi,hf⟩:=hx;change mulHeight₁ x<=B
   rw[NumberField.mulHeight₁_eq,finprod_eq_prod_of_mulSupport_subset _ (by
    intro v hv;by_contra ht
    have hu:=hf v;change v∉S at ht;rw[iG ht] at hu;exact hv (max_eq_right hu))]
   apply MM
   ·exact prod_le_prod (by simp)
     (fun v _=>Pw (by simp)
      (max_le (hi v) hC) _)
   ·refine prod_le_prod (by simp) ?_
    intro v hv;have ht:=hf v;rw[ip hv] at ht;exact max_le ht hC
   ·positivity
   ·positivity
  let clR:Finset R:=(finite S (one_le_pow₀ (n:=4) hC)).toFinset.image σ
  have chain{v:AbsoluteValue F ℝ}{C a b c:ℝ}{p q:F}(hC:0<=C)(h:Step v C p a b)(g:Step v C q a c):Step v (C^2) (p/q) c b:=by
   have h:=bounds.1 h;have g:=bounds.1 g;apply bounds.2
   have hq:=v.pos g.2.2.1;refine⟨g.2.1,h.2.1,div_ne_zero h.2.2.1 g.2.2.1,?_,?_⟩
   ·rw[map_div₀,dm,Di hq]
    calc
     _<=v p*(C*(v q*a)):=mulL g.2.2.2.2 (by simp)
     _=C*v q*(v p*a):=by ring
     _<=C*v q*(C*b):=mulL h.2.2.2.1 (by positivity)
     _=_:=by ring
   ·rw[map_div₀,dm,←Md,Li hq]
    calc
     _<=C*(v p*a)*v q:=mulR h.2.2.2.2 hq.le
     _=C*v p*(v q*a):=by ring
     _<=C*v p*(C*c):=mulL g.2.2.2.1 (by positivity)
     _=_:=by ring
  have cyB{v:AbsoluteValue F ℝ}{C a b c:ℝ}{p q:F}{d:R}{r s}(hC:0<=C)(h1:Step v C p a b)(h2:Step v C q a c)(h3:Step v C r d b)(h4:Step v C s d c):v ((p/q)/(r/s))<=C^4:=by
   have he:=(bounds.1 (chain (sN C) (chain hC h1 h2) (chain hC h3 h4))).2.2.2.1;rw[←pow_mul] at he
   exact lr he (bounds.1 h1).2.1
  have cycle{ι:Type u}{E:Finset ι}{A B D:ι->(R×ℝ²)}{P Q:ι->F}{v:AbsoluteValue F ℝ}{C:R}(h:Balanced E A B D P Q v C)(hC:0<=C){e i f g}(he:e∈E)(hi:i∈E)(hf:f∈E)(hg:g∈E)(hu:A f=A g)(ht:B f=B e)(hw:B g=B i):(A e=A i->v ((P f/P e)/(P g/P i))<=C^4)∧(D e=D i->v ((P f/P e*Q e)/(P g/P i*Q i))<=C^4):=by
   let⟨w,hh⟩:=h;have hf':=(hh _ hf).1;have hg':=(hh _ hg).1;rw[hu,ht] at hf';rw[hw] at hg';constructor
   ·intro hm
    have hh':=(hh _ he).1;rw[hm] at hh';exact cyB hC hf' hh' hg' (hh _ hi).1
   ·intro hm
    have hh':=(hh _ he).2;rw[hm] at hh';have h0:=cyB hC hf' hh' hg' (hh _ hi).2;simpa only[div_div_eq_mul_div,div_mul_eq_mul_div] using h0
  refine ⟨clR,?_⟩
  intro ι E a b c p q h e he i hi f hf g hg hu ht hw
  have hh (v:InfinitePlace F):=cycle (h.1 v) (zl.t hC) he hi hf hg hu ht hw
  have hk (v:FinitePlace F):=cycle (h.2 v) (by split;exact zl.t hC;exact zl) he hi hf hg hu ht hw;constructor
  ·intro hm
   refine mG.2 ⟨(p f/p e)/(p g/p i),(finite S (one_le_pow₀ (n:=4) hC)).mem_toFinset.2 (by
    refine⟨fun v=>(hh v).1 hm,fun v=>?_⟩
    simpa[FinitePlace.coe_apply,ite_pow,one_pow] using(hk v).1 hm),?_⟩
   simp
  ·intro hm
   refine mG.2 ⟨(p f/p e*q e)/(p g/p i*q i),(finite S (one_le_pow₀ (n:=4) hC)).mem_toFinset.2 (by
    refine⟨fun v=>(hh v).2 hm,fun v=>?_⟩
    simpa[FinitePlace.coe_apply,ite_pow,one_pow] using(hk v).2 hm),?_⟩
   simp
end Planar
end
section
open Finset Filter Topology Module
open scoped Classical BigOperators
namespace Planar
open FL.FR
/- A nonzero linear map on four prescribed directions is an isomorphism
and is determined by the value of one coordinate on one direction. -/
lemma frameMaps {w:(Fin 4)->(ℝ×ℝ)}{m:(Fin 4)->ℝ}
    (hm:∀i j,i≠j->m i≠m j) :
  let det(p q:R×R):R:=p.1*q.2-p.2*q.1
  let FT(M:(ℝ×ℝ)→L[R] (ℝ×ℝ))(w:(Fin 4)->(ℝ×ℝ))(m:(Fin 4)->R):Prop:=∀i,(M (w i)).2=m i*(M (w i)).1
  (∀{M:(ℝ×ℝ)→L[ℝ] (ℝ×ℝ)},FT M w m->(∀i,(M (w i)).1≠0)->Function.Bijective M)∧
  ((∀i j,i≠j->det (w i) (w j)≠0)->
    (∀{M:(ℝ×ℝ)→L[ℝ] (ℝ×ℝ)},FT M w m->∀{i},(M (w i)).1=0->∀x,M x=0)∧
    ∀{M N:(ℝ×ℝ)→L[ℝ] (ℝ×ℝ)},FT M w m->FT N w m->∀{i},(M (w i)).1=(N (w i)).1->M=N) := by
  intro det FT
  have span{u v:(ℝ×ℝ)}(h:det u v≠0)(x):∃a b:ℝ,x=a•u+b•v:=by
   refine⟨det x v/det u v,det u x/det u v,?_⟩
   ext<;>simp
    <;>field_simp<;>unfold det<;>ring
  have single{M:(ℝ×ℝ)→L[ℝ] (ℝ×ℝ)}(hu:FT M w m){i j}(h:det (w i) (w j)≠0)(he:(M (w i)).1=0)(x):(M x).2=m j*(M x).1:=by
   obtain⟨s,t,rfl⟩:=span h x
   simp[map_add,Mp,Prod.smul_fst,Prod.smul_snd,Prod.fst_add,Prod.snd_add,sQ,hu i,hu j,he];ring
  have bijective{M:(ℝ×ℝ)→L[ℝ] (ℝ×ℝ)}(hu:FT M w m)(he:∀i,(M (w i)).1≠0):Bj M:=by
   have hs:SJ M:=by
    intro x
    obtain⟨s,t,hx⟩:=span (by
     have hh:det (M (w 0)) (M (w 1))=(M (w 0)).1*(M (w 1)).1*(m 1-m 0):=by unfold det;rw[hu 0,hu 1];ring
     rw[hh];exact mz (mz (he 0) (he 1)) (SZ.2 (hm _ _ (by decide)))) x
    exact⟨s•w 0+t•w 1,by rw[map_add,Mp,Mp];exact hx.s⟩
   exact⟨(LinearMap.injective_iff_surjective (f:=M.toLinearMap)).2 hs,hs⟩
  refine ⟨@bijective,?_⟩
  intro hw
  have van{M:(ℝ×ℝ)→L[ℝ] (ℝ×ℝ)}(hu:FT M w m){i}(he:(M (w i)).1=0)(x):M x=0:=by
   let⟨j,k,hj,hk,hjk⟩:=Pb.others i
   exact Pb.Tl (hm _ _ hjk)
    (single hu (hw _ _ hj) he x) (single hu (hw _ _ hk) he x)
  have agree{N:(ℝ×ℝ)→L[ℝ] (ℝ×ℝ)}{M:(ℝ×ℝ)→L[ℝ] (ℝ×ℝ)}(hu:FT M w m)(hv:FT N w m){i}(he:(M (w i)).1=(N (w i)).1):M=N:=by
   apply ContinuousLinearMap.ext;intro x
   exact sub_eq_zero.1 (van (show FT (M-N) w m from by
    intro i
    simp only[sub_apply,Prod.fst_sub,Prod.snd_sub,hu i,hv i,Ml]) (i:=i) (sub_eq_zero.2 he) x)
  exact ⟨@van,fun hu hv=>agree hu hv⟩
end Planar
end
section
open Finset Filter Module NumberField FL.FR.Atlas
open scoped Classical BigOperators
namespace Planar
/- Uniform estimates for a finite set of scalars. At all but finitely
many finite places the same constants can be set equal to one. -/
set_option maxHeartbeats 620000 in
lemma placeBounds (E:Type*)[NA E][NormedSpace R E](K:IntermediateField ℚ R)(U:Finset R) :
  let tK(K:IntermediateField ℚ R):=(projection K).choose
  let sA(v:AbsoluteValue K R)(x:R):R:=v (tK K x)
  let Ce(v:AbsoluteValue K R)(M:R):Prop:=1<=M∧
   (∀a∈U,a∈K->sA v a<=M)∧
   (∀a∈U,a∈K->a≠0->1<=M*sA v a)∧
   (∀(f:(Fin (finrank ℝ E))->K)(b:R),0<=b->(∀i,v (f i)<=b)->v (∑i,f i)<=M*b)
  (∀v:AbsoluteValue K R,∀ᶠ M:R in aT,Ce v M) ∧
   (∀[NumberField K],∃S:Finset (FinitePlace K),∀v:FinitePlace K,v∉S->Ce v.1 1) := by
  intro tK sA Ce
  have tKC(x:K):tK K x=x:=(projection K).choose_spec x
  have cK{u}(hu:u∈K):(tK K u:R)=u:=cA Subtype.val (tKC (⟨u,hu⟩:K))
  have KN{a:R}(ha:a∈K)(hn:a≠0):tK K a≠0:=by intro he;apply hn;rw[←cK ha,he];rfl
  have zP{a:R}(v:AbsoluteValue K R)(ha:a∈K)(hn:a≠0):0<sA v a:=v.pos (KN ha hn)
  constructor
  ·intro v
   filter_upwards[((eF U).2 fun a _=>(EG (sA v a)).and (EG (sA v a)⁻¹)),EG (1:R),EG (finrank R E:R)]
    with M hm hM he
   refine⟨hM,fun a ha _=>(hm a ha).1,?_,?_⟩
   ·intro a ha hk hn
    rw[←Di (zP v hk hn),one_div];exact(hm a ha).2
   intro f b hb hf;apply(v.sum_le _ _).t;apply(su (fun i _=>hf i)).t
   simpa using
    (mulR he hb)
  intro nK
  have hh:∀ᶠ v:FinitePlace K in cofinite,∀a∈U,a∈K->a≠0->sA v.1 a=1:=by
   refine(eF _).2 fun a _=>?_
   by_cases h:a∈K∧a≠0
   ·have he:∀ᶠ v:FinitePlace K in cofinite,v (tK K a)=1:=FinitePlace.hasFiniteMulSupport (KN h.1 h.2)
    exact he.m fun _ hv _ _=>hv
   aesop
  have hS:=eventually_cofinite.1 hh;refine⟨hS.toFinset,fun v hv=>?_⟩
  have hh':∀a∈U,a∈K->a≠0->sA v.1 a=1:=Classical.byContradiction fun h=>hv (hS.mem_toFinset.2 h)
  refine⟨LR,?_,(fun a ha hk hn=>by rw[om,hh' a ha hk hn]),?_⟩
  ·intro a ha hk
   by_cases hn:a=0
   ·simp[hn,sA]
   exact (hh' _ ha hk hn).le
  intro f b hb hf;rw[om];have hna:IsNonarchimedean v.1:=v.add_le
  rcases(univ:Finset ((Fin (finrank ℝ E)))).eq_empty_or_nonempty with he|he
  ·simp only[he,sum_empty,map_zero];exact hb
  exact(hna.apply_sum_le_sup he).t (sup'_le he _ fun i _=>hf i)
end Planar
end
section
open Finset Filter Module NumberField FL.FR.Atlas
open scoped Classical BigOperators
namespace Planar
/- Move the two-sided bounds on coefficients between homogeneous representatives. -/
set_option maxHeartbeats 1700000 in
lemma projectiveControl (E:Type*)[NA E][NormedSpace R E](K:IntermediateField ℚ R)(α:Type*)(cache:Finset R->Finset R)
   (CE:E->E->E->R->R->Prop)
   (Step:AbsoluteValue K R->R->K->R->R->Prop)
   (bounds:∀{v C p a b},Step v C p a b↔0<a∧0<b∧p≠0∧v p*a<=C*b∧b<=C*(v p*a)) :
  let RI(K:IntermediateField ℚ R)(C:(E≃ₗ[ℝ](Fin (finrank ℝ E)->ℝ)))(x:E):=∀i,C x i∈K
  let LI(U:Finset R)(C:(E≃ₗ[ℝ](Fin (finrank ℝ E)->ℝ)))(x:α->E)(X:Finset α)(s:α->R):=(∀i∈X,s i≠0)∧∀l∈X,∀i,C (s l•x l) i∈U
  let tK(K:IntermediateField ℚ R):=(projection K).choose
  let sA(v:AbsoluteValue K R)(x:R):R:=v (tK K x)
  let Pk{ι:Type}[Fintype ι](g:ι->R):=(insert (0:R) (univ.image g)).max' (insert_nonempty ..)
  let mg(v:AbsoluteValue K R)(C:(E≃ₗ[ℝ](Fin (finrank ℝ E)->ℝ)))(u:E):=Pk fun i=>sA v (C u i)
  let Ce(U:Finset R)(v:AbsoluteValue K R)(M:R):Prop:=1<=M∧
   (∀a∈cache U,a∈K->sA v a<=M)∧
   (∀a∈cache U,a∈K->a≠0->1<=M*sA v a)∧
   (∀(f:(Fin (finrank ℝ E))->K)(b:R),0<=b->(∀i,v (f i)<=b)->v (∑i,f i)<=M*b)
  let ep(v:AbsoluteValue K R)(C:(E≃ₗ[ℝ](Fin (finrank ℝ E)->ℝ)))(M:R)(u w z:E)(a b:R):=Step v M (tK K a) (mg v C u) (mg v C z)∧Step v M (tK K b) (mg v C w) (mg v C z)
  let aF(v:AbsoluteValue K R)(C:(E≃ₗ[ℝ](Fin (finrank ℝ E)->ℝ)))(M:R)(u w z:E):=∀p q r:R,p≠0->q≠0->r≠0->RI K C (p•u)->RI K C (q•w)->RI K C (r•z)->∀a b,CE (p•u) (q•w) (r•z) a b->ep v C M (p•u) (q•w) (r•z) a b
  let lM(v:AbsoluteValue K R)(C:(E≃ₗ[ℝ](Fin (finrank ℝ E)->ℝ)))(x:α->E)(X:Finset α)(M:R):=∀i∈X,∀j∈X,∀k∈X,aF v C M (x i) (x j) (x k)
  (∀{u w z:E}{a b:R},CE u w z a b->a≠0∧b≠0)->
  (∀{u w z:E}{a b p q r:R},CE u w z a b->p≠0->q≠0->r≠0->CE (p•u) (q•w) (r•z) (r*a/p) (r*b/q))->
  (∀{u w z:E}{a b:R}{C:(E≃ₗ[ℝ](Fin (finrank ℝ E)->ℝ))},CE u w z a b->RI K C u->RI K C w->RI K C z->a∈K∧b∈K)->
  (∀{u w z:E}{a b:R}{U:Finset R}{C:(E≃ₗ[ℝ](Fin (finrank ℝ E)->ℝ))},CE u w z a b->
   (∀i,C u i∈U)->(∀i,C w i∈U)->(∀i,C z i∈U)->a∈cache U∧b∈cache U)->
  ∀{C D:(E≃ₗ[ℝ](Fin (finrank ℝ E)->ℝ))}{x:α->E}{X:Finset α}{s:α->R}{U:Finset R}{v:AbsoluteValue K R}{M:R},
   Ce U v M->LI U D x X s->(∀i∈X,x i≠0)->(∀i∈X,RI K C (s i•x i))->
   (∀i∈X,∀j∈X,mg v C (s i•x i)<=M^2*mg v C (s j•x j))->lM v C x X (M^3) := by
  intro RI LI tK sA Pk mg Ce ep aF lM nz coeffScale tn mem
  have tKC(x:K):tK K x=x:=(projection K).choose_spec x
  have cK{u}(hu:u∈K):(tK K u:R)=u:=cA Subtype.val (tKC (⟨u,hu⟩:K))
  have KM{u}(hu:u∈K)(v):tK K (u*v)=tK K u*tK K v:=by
   have hh:=Mp (tK K) (⟨u,hu⟩:K) v
   change tK K (u*v)=(⟨u,hu⟩:K)*tK K v at hh;exact hh.t (cA (·*tK K v) (tKC (⟨u,hu⟩:K)).s)
  have zt(v:AbsoluteValue K R)(a):0<=sA v a:=v.nonneg _
  have KN{a:R}(ha:a∈K)(hn:a≠0):tK K a≠0:=by intro he;apply hn;rw[←cK ha,he];rfl
  have zP{a:R}(v:AbsoluteValue K R)(ha:a∈K)(hn:a≠0):0<sA v a:=v.pos (KN ha hn)
  have zT{a:R}(v:AbsoluteValue K R)(ha:a∈K)(b):sA v (a*b)=sA v a*sA v b:=by unfold sA;rw[KM ha,map_mul]
  have pk{ι:Type}[Fintype ι](g:ι->R):0<=Pk g:=le_max' _ _ (ei _ _)
  have LK{ι:Type}[Fintype ι](g)(i:ι):g i<=Pk g:=le_max' _ _ (by simp)
  have PK{b:R}{ι:Type}[Fintype ι]{g:ι->R}(hb:0<=b)(h:∀i,g i<=b):Pk g<=b:=by 
   apply max'_le
   intro x hx;rcases mem_insert.1 hx with rfl|hx
   ·exact hb
   let⟨j,_,hj⟩:=mG.1 hx;exact hj.s.le.t (h j)
  have mgN(v:AbsoluteValue K R)(C)(u:E):0<=mg v C u:=pk _
  have Ey(v:AbsoluteValue K R)(C)(u:E)(i:(Fin (finrank ℝ E))):sA v (C u i)<=mg v C u:=LK (fun i=>sA v (C u i)) i
  have mgP{C:(E≃ₗ[ℝ](Fin (finrank ℝ E)->ℝ))}{u:E}(v:AbsoluteValue K R)(h:RI K C u)(hu:u≠0):0< mg v C u:=by
   let⟨i,hi⟩:=ey C hu
   exact(zP v (h i) hi).te (Ey ..)
  have gm{a:R}(v:AbsoluteValue K R)(C)(ha:a∈K)(u:E):mg v C (a•u)=sA v a*mg v C u:=by
   simp[mg,Mp,Pi.smul_apply,sQ,zT v ha];let g:=fun i => sA v (C u i);let ha:=zt v a
   apply ly (PK (mN ha (pk g))
    (fun i=>mulL (LK _ i) ha))
   have he:Pk g∈insert (0:R) (univ.image g):=max'_mem ..;rcases mem_insert.1 he with he|he
   ·rw[he,mul_zero]
    exact pk _
   let⟨i,_,hi⟩:=mG.1 he;rw[←hi];exact LK (fun i=>(sA v a)*g i) i
  have pos{U:Finset R}{v:AbsoluteValue K R}{M:R}(h:Ce U v M):0<M:=one_pos.te h.1
  have factor{C:(E≃ₗ[ℝ](Fin (finrank ℝ E)->ℝ))}{u:E}{a:R}(hu:u≠0)(h:RI K C u)(ha:RI K C (a•u)):a∈K:=by
   let⟨i,hi⟩:=ey C hu;have hh:=ha i;rw[Mp,Pi.smul_apply,sQ] at hh
   simpa[mul_div_cancel_right₀ _ hi] using K.div_mem hh (h i)
  let Std(K:IntermediateField ℚ R)(C:(E≃ₗ[ℝ](Fin (finrank ℝ E)->ℝ)))(u:E)(p:R):=u≠0∧p≠0∧RI K C (p•u)
  have changeRep{C:(E≃ₗ[ℝ](Fin (finrank ℝ E)->ℝ))}{u:E}{p r:R}(h:Std K C u p)(hr:r≠0)(hr':RI K C (r•u)):p/r∈K:=factor (a:=p/r) (smul_ne_zero hr h.1) hr'
   (by rw[sS,divC _ hr];exact h.2.2)
  have HP{a:R}{v:AbsoluteValue K R}{C:(E≃ₗ[ℝ](Fin (finrank ℝ E)->ℝ))}{u:E}{z:E}{M p r:R}(ha:a∈K)(hp:p∈K)(hp':p≠0)(hr:r∈K)(hr':r≠0)(h:Step v M (tK K (r*a/p)) (mg v C (p•u)) (mg v C (r•z))):Step v M (tK K a) (mg v C u) (mg v C z):=by
   apply bounds.2;have h:=bounds.1 h
   have hv:=zP v hr hr'
   have he:v (tK K (r*a/p))*mg v C (p•u)=sA v r*(v (tK K a)*mg v C u):=by
    change sA v (r*a/p)*_=_
    rw[gm v C hp,←mA,←zT v (by bound),divC _ hp',zT v hr,mA]
   have hs:=h.1;have hf:=h.2.1;rw[gm v C hp] at hs;rw[gm v C hr] at hf
   refine⟨pg hs (zP v hp hp').le,pg hf hv.le,KN ha (fun h₀=>h.2.2.1 (by simp[h₀])),?_,?_⟩
   ·apply LM _ hv
    rw[←he,Mf (sA v r),←gm v C hr];exact h.2.2.2.1
   apply LM _ hv;rw[Mf (sA v r) M,←he,←gm v C hr];exact h.2.2.2.2
  have sOO{v:AbsoluteValue K R}{C:(E≃ₗ[ℝ](Fin (finrank ℝ E)->ℝ))}{u w z:E}{M p q r:R}(hu:Std K C u p)(hw:Std K C w q)(hz:Std K C z r)(h:∀a b,CE (p•u) (q•w) (r•z) a b->ep v C M (p•u) (q•w) (r•z) a b):aF v C M u w z:=by
   intro i j k hi hj hk hi' hj' hk' a b he;let⟨ha,hb⟩:=tn he hi' hj' hk'
   have he':=coeffScale he (div_ne_zero hu.2.1 hi) (div_ne_zero hw.2.1 hj)
    (div_ne_zero hz.2.1 hk)
   rw[sS,sS,sS,divC _ hi,divC _ hj,divC _ hk] at he';have h':=h _ _ he'
   have h1:(p/i)•i•u=p•u:=by rw[sS,divC _ hi]
   have h2:(q/j)•j•w=q•w:=by rw[sS,divC _ hj]
   have h3:(r/k)•k•z=r•z:=by rw[sS,divC _ hk]
   exact⟨HP ha (changeRep hu hi hi') (div_ne_zero hu.2.1 hi)
     (changeRep hz hk hk') (div_ne_zero hz.2.1 hk) (by rw[h1,h3];exact h'.1),HP hb (changeRep hw hj hj') (div_ne_zero hw.2.1 hj)
     (changeRep hz hk hk') (div_ne_zero hz.2.1 hk) (by rw[h2,h3];exact h'.2)⟩
  have step{v:AbsoluteValue K R}{U:Finset R}{a:R}{M p q:R}(h:Ce U v M)(hc:a∈cache U)(ha:a∈K)(hn:a≠0)(hp:0<p)(hq:0<q)(hl:p<=M^2*q)(hr:q<=M^2*p):Step v (M^3) (tK K a) p q:=by
   apply bounds.2;refine⟨hp,hq,KN ha hn,?_,?_⟩
   ·exact(MM (h.2.1 _ hc ha) hl hp.le (pos h).le).tq (by ring)
   calc
    _<=M^2*p:=hr
    _<=(M*v (tK K a))*(M^2*p):=lu (by positivity) (h.2.2.1 _ hc ha hn)
    _=_:=by ring
  intro C D x X s U v M h hl hn hr hm
  have hs (i)(hi:i∈X):Std K C (x i) (s i):=⟨hn _ hi,hl.1 _ hi,hr _ hi⟩
  have hp (i)(hi:i∈X):=mgP v (hr i hi) (smul_ne_zero (hl.1 i hi) (hn i hi));intro i hi j hj k hk
  apply sOO (hs _ hi) (hs _ hj) (hs _ hk);intro a b he;let⟨ha,hb⟩:=tn he (hr _ hi) (hr _ hj) (hr _ hk)
  let⟨ha',hb'⟩:=mem he (hl.2 _ hi) (hl.2 _ hj) (hl.2 _ hk)
  exact⟨step h ha' ha (nz he).1 (hp _ hi) (hp _ hk) (hm i hi k hk) (hm k hk i hi),step h hb' hb (nz he).2 (hp _ hj) (hp _ hk) (hm j hj k hk) (hm k hk j hj)⟩
end Planar
end
section
open MeasureTheory Finset Filter Topology FL.FR FL.FR.Sw FL.FR.Ay
open scoped Classical BigOperators
namespace Planar
/- A positive limiting density supplies many marked samples in every
interior ball, even after deleting a negligible exceptional set. -/
set_option maxHeartbeats 890000 in
lemma interiorMass {α ι:Type*} (F:Filter ι)
    (n:ι->N)(nodes bad:ι->Finset α)(site pos:ι->α->(ℝ×ℝ))
    (u:α->ℝ){M c:ℝ}(hc:0<c)(hM:0<M)(hb:∀p,|u p|<=M)
    {z:(ℝ×ℝ)}{r ρ:R}(hr:0<r)(lower:1<=ρ^2) :
  let len2(z:(ℝ×ℝ)):R:=z.1^2+z.2^2
  len2 z<1->
  (∀ᶠ i in F,0<n i)->
  (Filter.Tendsto (fun i=>(#(bad i):ℝ)/(n i:ℝ)^2) F (𝓝 0))->
  (∀{t:R},0<t->∀ᶠ i in F,∀p∈nodes i,dist (site i p) (pos i p)<=t)->
  (∀φ:(ℝ×ℝ)->R,Continuous φ->(∀x,(3:R)<=‖x‖->φ x=0)->
   Filter.Tendsto (fun i=>(∑p∈nodes i,u p*φ (pos i p))/(n i:ℝ)^2) F (𝓝 (c*∫x,φ x)))->
  ∃γ:ℝ,0<γ∧∀ᶠ i in F,∃V:Finset α,γ*(n i:ℝ)^2<=#V∧∀p∈V,
   p∈nodes i∧p∉bad i∧len2 (site i p)<ρ^2∧dist (site i p) z<r∧0<u p := by
  intro len2 hz positive lost close mean
  let Bm(z:(ℝ×ℝ))(r:R)(x:(ℝ×ℝ)):R:=max 0 (r-dist x z)
  have bz(z:(ℝ×ℝ)){r:R}(hr:0<r):0<Bm z r z:=by simpa[Bm] using hr
  have Bp{z x:(ℝ×ℝ)}{r:R}:0<Bm z r x↔dist x z<r:=by simp[Bm]
  have cb(z:(ℝ×ℝ))(r:R):Continuous (Bm z r):=by unfold Bm;fun_prop
  let Of(f:(ℝ×ℝ)->R)(K:R):Prop:=∀x,K<=‖x‖->f x=0
  have compact{f:(ℝ×ℝ)->R}{K:R}(h:Of f K):HasCompactSupport f:=by
   apply HasCompactSupport.of_support_subset_isCompact (iC (0:(ℝ×ℝ)) K);intro x hx;rw[mB,dz]
   exact lN fun h'=>hx (h x h'.le)
  have nq(z):‖z‖^2<=len2 z:=by
   unfold len2;rw[Prod.norm_def,na,na];rcases la |z.1| |z.2|with h|h
   ·rw[max_eq_right h,sa]
    exact aD (sN _)
   rw[mq h,sa];exact AR (sN _)
  have ob{z:(ℝ×ℝ)}{r}(hz:‖z‖<=1)(hr:r<=1):Of (Bm z r) 3:=by
   intro x hx;unfold Bm
   exact mq (by rw[de];linarith only[hx,hr,hz,nN x z])
  have he:Continuous len2:=by unfold len2;fun_prop
  have hd:=he.continuousAt.ev (gx hz)
  obtain⟨η,hη,h⟩:=Metric.eventually_nhds_iff_ball.1 hd;let t:=min 1 (min (r/2) (η/2));have ht:0<t:=lt_min zo (lt_min (Hp hr) (Hp hη))
  have hz':‖z‖<=1:=LQ
   ((nq z).t (hz.le.trans (by norm_num))) zl
  let φ:=Bm z t;have hf:Continuous φ:=cb _ _;have hs:Of φ 3:=ob hz' (mL _ _)
  have hi:0<∫x,φ x:=iP hf
   (hf.icp (compact hs)) (fun _=>Lx _ _)
   (bz z ht).ne'
  let H:=c*∫x,φ x;have hH:0<H:=MP hc hi;let γ:=H/4/M;have hγ:0<γ:=by positivity
  have hlim:=mean φ hf hs;refine⟨γ,hγ,?_⟩
  filter_upwards[positive,hlim.ev (lt_mem_nhds (Hl hH)),lost.ev (gx hγ),close ht] with i hR h1 h2 h3
  let f:=fun p=>u p*φ (pos i p);let V:=(nodes i).filter fun p=>0<f p
  have h4:H/2<(∑p∈nodes i,f p)/(n i:ℝ)^2:=h1
  have hR':0<(n i:ℝ)^2:=by positivity
  have h5:∑p∈nodes i,f p<=(#V:ℝ)*M:=by
   apply sb;intro p _;apply Ln (LA _)
   rw[show f p=_ from rfl,Am,Ao (show 0<=φ _ from Lx _ _)];apply Mo (An _) _|>.t
   ·exact hb p
   exact max_le zl ((sub_le_self _ dist_nonneg).t (mL _ _))
  have h6:2*γ*(n i:ℝ)^2<=#V:=by
   apply lr _ hM;have hh:=((lt_div_iff₀ hR').1 h4).le.trans h5
   refine Ln (lq ?_) hh;unfold γ;field_simp;ring
  refine⟨V \ bad i,?_,?_⟩
  ·have hh:(#(bad i):ℝ)<=γ*(n i:ℝ)^2:=(Di hR').1 (lF h2)
   have hcard:(#V:ℝ)<=#(V \ bad i)+(#(bad i):ℝ):=by exact_mod_cast(card_le_card_sdiff_add_card (s:=V) (t:=bad i))
   linarith only[h6,hcard,hh]
  intro p hp;obtain⟨hv,hl⟩:=mem_sdiff.1 hp;obtain⟨hn,hf⟩:=mf.1 hv;have hb0:0<=φ (pos i p):=Lx _ _
  obtain⟨ha,hb⟩:=(mul_pos_iff.1 hf).resolve_right (fun h=>h.2.neG hb0)
  have hd':=(dG _ _ _).tl (add_lt_add_of_le_of_lt (h3 p hn) (Bp.1 hb));have hm:=mH (1:ℝ) (min (r/2) (η/2))
  have hd1:dist (site i p) z<η:=hd'.te (by have hu:t<=η/2:=hm.t (mH _ _);linarith only[hu])
  have hd2:dist (site i p) z<r:=hd'.te (by have hu:t<=r/2:=hm.t (mL _ _);linarith only[hu])
  exact⟨hn,hl,lO (h _ hd1) lower,hd2,ha⟩
end Planar
end
end
