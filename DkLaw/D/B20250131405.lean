import DkLaw.Basic

namespace DkLaw.D.B20250131405
open DkLaw

def law : Law :=
  ⟨"B20250131405", "/eli/lta/2025/1314", "BEKH",
   "Bekendtgørelse om pligtmæssige lagre og indberetningspligt for kritiske lægemidler", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node .leaf "12" ⟨"active", 2, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 3, []⟩ .leaf) "16" ⟨"active", 2, []⟩ (.node .leaf "17" ⟨"active", 1, []⟩ .leaf))) "18" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 6, []⟩ .leaf) "3" ⟨"active", 4, []⟩ .leaf) "4" ⟨"active", 4, []⟩ (.node .leaf "5" ⟨"active", 3, []⟩ .leaf)) "6" ⟨"active", 4, []⟩ (.node (.node .leaf "7" ⟨"active", 4, []⟩ .leaf) "8" ⟨"active", 5, []⟩ (.node .leaf "9" ⟨"active", 5, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 2, stk. 3", "2", 2⟩, ⟨"§ 2, stk. 4", "9", 1⟩, ⟨"§ 2, stk. 4", "9", 4⟩, ⟨"§ 2, stk. 5", "2", 1⟩, ⟨"§ 2, stk. 6", "1", 4⟩, ⟨"§ 4, stk. 1", "2", 1⟩, ⟨"§ 5, stk. 1", "4", 0⟩, ⟨"§ 5, stk. 1", "2", 1⟩, ⟨"§ 6, stk. 1", "3", 1⟩, ⟨"§ 6, stk. 1", "7", 1⟩, ⟨"§ 7, stk. 1", "6", 0⟩, ⟨"§ 7, stk. 1", "7", 2⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 8, stk. 3", "8", 1⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 15, stk. 2", "15", 1⟩, ⟨"§ 16, stk. 1", "2", 1⟩, ⟨"§ 16, stk. 1", "2", 3⟩, ⟨"§ 16, stk. 1", "3", 1⟩, ⟨"§ 16, stk. 1", "3", 3⟩, ⟨"§ 16, stk. 1", "3", 4⟩, ⟨"§ 16, stk. 1", "9", 5⟩, ⟨"§ 16, stk. 1", "11", 1⟩, ⟨"§ 16, stk. 1", "12", 0⟩, ⟨"§ 16, stk. 1", "15", 1⟩, ⟨"§ 16, stk. 1", "15", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250131405
