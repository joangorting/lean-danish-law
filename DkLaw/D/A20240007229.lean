import DkLaw.Basic

namespace DkLaw.D.A20240007229
open DkLaw

def law : Law :=
  ⟨"A20240007229", "/eli/lta/2024/72", "LBKH",
   "Bekendtgørelse af lov om vurdering og styring af oversvømmelsesrisikoen fra vandløb og søer", "Oversvømmelsesloven",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "12" ⟨"active", 3, []⟩ .leaf) "13" ⟨"active", 1, []⟩ .leaf)) "14" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 3, []⟩ .leaf) "16" ⟨"active", 2, []⟩ .leaf) "17" ⟨"active", 5, []⟩ (.node .leaf "18" ⟨"active", 7, []⟩ .leaf))) "19" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 4, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 5, []⟩ .leaf) "8" ⟨"active", 6, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 3", "4", 0⟩, ⟨"§ 5, stk. 1", "3", 1⟩, ⟨"§ 8, stk. 1", "7", 5⟩, ⟨"§ 8, stk. 1", "9", 0⟩, ⟨"§ 9, stk. 1", "7", 5⟩, ⟨"§ 10, stk. 1", "7", 5⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 12, stk. 3", "12", 1⟩, ⟨"§ 16, stk. 1", "15", 0⟩, ⟨"§ 16, stk. 2", "16", 1⟩, ⟨"§ 18, stk. 2", "3", 2⟩, ⟨"§ 18, stk. 3", "3", 1⟩, ⟨"§ 18, stk. 3", "3", 3⟩, ⟨"§ 18, stk. 4", "5", 1⟩, ⟨"§ 18, stk. 5", "7", 1⟩, ⟨"§ 18, stk. 6", "8", 1⟩, ⟨"§ 18, stk. 7", "8", 5⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20240007229
