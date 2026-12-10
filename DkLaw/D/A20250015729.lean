import DkLaw.Basic

namespace DkLaw.D.A20250015729
open DkLaw

def law : Law :=
  ⟨"A20250015729", "/eli/lta/2025/157", "LBKH",
   "Bekendtgørelse af lov om offentlige forskningsinstitutioners kommercielle aktiviteter og samarbejde med fonde", "Tech-trans-loven",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 4, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 3, []⟩ .leaf)) "13 a" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "13 b" ⟨"active", 3, []⟩ .leaf) "13 c" ⟨"active", 2, []⟩ .leaf) "13 d" ⟨"active", 2, []⟩ (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "14 a" ⟨"active", 1, []⟩ .leaf))) "15" ⟨"active", 4, []⟩ (.node (.node (.node (.node .leaf "16" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node (.node .leaf "4" ⟨"active", 9, []⟩ .leaf) "4 a" ⟨"active", 8, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 5, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "4", 0⟩, ⟨"§ 1", "4 a", 0⟩, ⟨"§ 1", "10", 0⟩, ⟨"§ 1", "13", 0⟩, ⟨"§ 1", "13 a", 0⟩, ⟨"§ 4, stk. 1", "1", 0⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 4, stk. 3", "4", 2⟩, ⟨"§ 4, stk. 4", "4", 2⟩, ⟨"§ 4, stk. 7", "4", 1⟩, ⟨"§ 4, stk. 8", "4", 1⟩, ⟨"§ 4 a, stk. 1", "1", 0⟩, ⟨"§ 4 a, stk. 2", "4 a", 1⟩, ⟨"§ 4 a, stk. 3", "4 a", 2⟩, ⟨"§ 4 a, stk. 5", "4 a", 1⟩, ⟨"§ 4 a, stk. 7", "4 a", 1⟩, ⟨"§ 5, stk. 1", "4", 0⟩, ⟨"§ 5, stk. 1", "4 a", 0⟩, ⟨"§ 6", "4", 0⟩, ⟨"§ 6", "4 a", 0⟩, ⟨"§ 7, stk. 1", "4", 0⟩, ⟨"§ 7, stk. 1", "4 a", 0⟩, ⟨"§ 7, stk. 2", "4", 0⟩, ⟨"§ 7, stk. 2", "4 a", 0⟩, ⟨"§ 8, stk. 1", "4", 0⟩, ⟨"§ 8, stk. 1", "6", 0⟩, ⟨"§ 8, stk. 2", "4", 0⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 8, stk. 3", "4", 0⟩, ⟨"§ 8, stk. 4", "9", 1⟩, ⟨"§ 8, stk. 4", "8", 1⟩, ⟨"§ 8, stk. 5", "4", 0⟩, ⟨"§ 8, stk. 5", "8", 1⟩, ⟨"§ 9", "4", 0⟩, ⟨"§ 9", "8", 1⟩, ⟨"§ 10, stk. 3", "10", 2⟩, ⟨"§ 10, stk. 4", "10", 2⟩, ⟨"§ 12", "10", 0⟩, ⟨"§ 12", "11", 0⟩, ⟨"§ 13, stk. 3", "5", 1⟩, ⟨"§ 13 b, stk. 2", "13 b", 1⟩, ⟨"§ 13 b, stk. 3", "13 b", 1⟩, ⟨"§ 13 c, stk. 2", "13 c", 1⟩, ⟨"§ 13 d, stk. 2", "13 d", 1⟩, ⟨"§ 14", "4", 0⟩, ⟨"§ 14", "9", 0⟩, ⟨"§ 15, stk. 3", "8", 2⟩, ⟨"§ 15, stk. 3", "9", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20250015729
