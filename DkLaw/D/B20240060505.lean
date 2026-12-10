import DkLaw.Basic

namespace DkLaw.D.B20240060505
open DkLaw

def law : Law :=
  ⟨"B20240060505", "/eli/lta/2024/605", "BEKH",
   "Bekendtgørelse om valg og skift af alment praktiserende læge og om behandling hos læge i praksissektoren", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 6, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 7, []⟩ .leaf)) "3" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 3, []⟩ .leaf) "5" ⟨"active", 3, []⟩ (.node .leaf "6" ⟨"active", 3, []⟩ .leaf)) "7" ⟨"active", 4, []⟩ (.node (.node .leaf "8" ⟨"active", 3, []⟩ .leaf) "9" ⟨"active", 3, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "2", 2⟩, ⟨"§ 1, stk. 1", "2", 7⟩, ⟨"§ 1, stk. 1", "3", 0⟩, ⟨"§ 1, stk. 1", "1", 2⟩, ⟨"§ 1, stk. 1", "1", 3⟩, ⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 1, stk. 3", "2", 2⟩, ⟨"§ 1, stk. 3", "2", 7⟩, ⟨"§ 1, stk. 5", "1", 1⟩, ⟨"§ 2, stk. 6", "2", 1⟩, ⟨"§ 2, stk. 6", "2", 2⟩, ⟨"§ 2, stk. 6", "2", 3⟩, ⟨"§ 2, stk. 6", "2", 4⟩, ⟨"§ 2, stk. 6", "2", 5⟩, ⟨"§ 2, stk. 7", "1", 0⟩, ⟨"§ 2, stk. 7", "2", 1⟩, ⟨"§ 2, stk. 7", "2", 3⟩, ⟨"§ 2, stk. 7", "2", 5⟩, ⟨"§ 2, stk. 7", "2", 2⟩, ⟨"§ 3", "1", 0⟩, ⟨"§ 3", "2", 0⟩, ⟨"§ 4, stk. 1", "1", 0⟩, ⟨"§ 4, stk. 1", "3", 0⟩, ⟨"§ 5, stk. 1", "1", 0⟩, ⟨"§ 5, stk. 1", "3", 0⟩, ⟨"§ 9, stk. 1", "5", 0⟩, ⟨"§ 9, stk. 1", "8", 0⟩, ⟨"§ 11, stk. 2", "1", 5⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240060505
