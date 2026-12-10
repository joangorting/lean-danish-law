import DkLaw.Basic

namespace DkLaw.D.B20250156405
open DkLaw

def law : Law :=
  ⟨"B20250156405", "/eli/lta/2025/1564", "BEKH",
   "Bekendtgørelse om det Centrale TilskudsRegister (CTR)", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 2, []⟩ (.node .leaf "2" ⟨"active", 1, []⟩ .leaf))) "3" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 8, []⟩ .leaf) "5" ⟨"active", 4, []⟩ (.node .leaf "6" ⟨"active", 3, []⟩ .leaf)) "7" ⟨"active", 7, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "3", 3⟩, ⟨"§ 3, stk. 2", "2", 0⟩, ⟨"§ 4, stk. 3", "2", 0⟩, ⟨"§ 4, stk. 4", "2", 0⟩, ⟨"§ 4, stk. 5", "2", 0⟩, ⟨"§ 4, stk. 6", "2", 0⟩, ⟨"§ 4, stk. 7", "6", 1⟩, ⟨"§ 4, stk. 8", "2", 0⟩, ⟨"§ 5, stk. 1", "3", 1⟩, ⟨"§ 5, stk. 1", "3", 2⟩, ⟨"§ 5, stk. 2", "3", 1⟩, ⟨"§ 5, stk. 4", "3", 1⟩, ⟨"§ 6, stk. 1", "11", 0⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 6, stk. 3", "6", 2⟩, ⟨"§ 7, stk. 1", "3", 1⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 7, stk. 3", "3", 1⟩, ⟨"§ 7, stk. 4", "3", 2⟩, ⟨"§ 8, stk. 1", "3", 2⟩, ⟨"§ 8, stk. 2", "3", 2⟩, ⟨"§ 10", "3", 2⟩, ⟨"§ 11", "5", 0⟩, ⟨"§ 11", "6", 0⟩, ⟨"§ 11", "7", 0⟩, ⟨"§ 13", "12", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250156405
