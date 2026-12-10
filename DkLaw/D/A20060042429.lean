import DkLaw.Basic

namespace DkLaw.D.A20060042429
open DkLaw

def law : Law :=
  ⟨"A20060042429", "/eli/lta/2006/424", "LBKH",
   "Bekendtgørelse af Lov om foreningsfrihed på arbejdsmarkedet", "Foreningsfrihedsloven",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 3, [2, 3]⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node (.node .leaf "4" ⟨"active", 2, []⟩ .leaf) "4 a" ⟨"active", 2, []⟩ .leaf)) "4 b" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "4 c" ⟨"active", 3, []⟩ .leaf) "4 d" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 1, []⟩ (.node .leaf "6" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3", "1", 0⟩, ⟨"§ 3", "2", 0⟩, ⟨"§ 3", "4 c", 0⟩, ⟨"§ 3", "4 d", 0⟩, ⟨"§ 4, stk. 2", "1", 0⟩, ⟨"§ 4, stk. 2", "2", 0⟩, ⟨"§ 2", "4 c", 0⟩, ⟨"§ 2", "2", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20060042429
