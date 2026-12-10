import DkLaw.Basic

namespace DkLaw.D.A19910089130
open DkLaw

def law : Law :=
  ⟨"A19910089130", "/eli/lta/1991/891", "LOVH",
   "Lov om ophævelse af lov om arbejdsmarkedsbidrag og om ændring af merværdiafgiftsloven (momsloven) m.v. (Tillægsmoms på 3 pct.)", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node .leaf "5" ⟨"active", 8, []⟩ .leaf) "6" ⟨"active", 3, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 5, stk. 1", "6", 3⟩, ⟨"§ 5, stk. 2", "1", 0⟩, ⟨"§ 5, stk. 3", "2", 0⟩, ⟨"§ 5, stk. 4", "2", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A19910089130
