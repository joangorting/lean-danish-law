import DkLaw.Basic

namespace DkLaw.D.A20250015829
open DkLaw

def law : Law :=
  ⟨"A20250015829", "/eli/lta/2025/158", "LBKH",
   "Bekendtgørelse af lov om Danmarks Grundforskningsfond", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 5, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node .leaf "12" ⟨"active", 2, []⟩ .leaf)) "13" ⟨"active", 2, []⟩ (.node (.node .leaf "13 a" ⟨"active", 3, []⟩ .leaf) "14" ⟨"active", 1, []⟩ (.node .leaf "2" ⟨"active", 4, []⟩ .leaf))) "2 a" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 8, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 5⟩, ⟨"§ 2, stk. 3", "3", 0⟩, ⟨"§ 2, stk. 4", "3", 0⟩, ⟨"§ 2, stk. 4", "2", 1⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 4, stk. 4", "4", 1⟩, ⟨"§ 4, stk. 6", "4", 1⟩, ⟨"§ 7, stk. 1", "1", 5⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 8", "7", 0⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 13 a, stk. 2", "13 a", 1⟩, ⟨"§ 13 a, stk. 3", "13 a", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20250015829
