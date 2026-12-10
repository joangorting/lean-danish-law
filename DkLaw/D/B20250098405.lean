import DkLaw.Basic

namespace DkLaw.D.B20250098405
open DkLaw

def law : Law :=
  ⟨"B20250098405", "/eli/lta/2025/984", "BEKH",
   "Bekendtgørelse om optagelse på kostafdelinger og om betaling for kost og logi ved institutioner for erhvervsrettet uddannelse", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 2, []⟩ (.node .leaf "16" ⟨"active", 2, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 4, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 2, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "3", 0⟩, ⟨"§ 2", "8", 0⟩, ⟨"§ 3, stk. 1", "5", 0⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 3, stk. 3", "3", 1⟩, ⟨"§ 3, stk. 4", "3", 1⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 8", "3", 2⟩, ⟨"§ 8", "4", 0⟩, ⟨"§ 8", "6", 0⟩, ⟨"§ 9", "3", 2⟩, ⟨"§ 9", "3", 4⟩, ⟨"§ 9", "5", 0⟩, ⟨"§ 9", "6", 0⟩, ⟨"§ 10", "3", 2⟩, ⟨"§ 10", "3", 4⟩, ⟨"§ 10", "5", 0⟩, ⟨"§ 11, stk. 1", "3", 2⟩, ⟨"§ 11, stk. 1", "3", 4⟩, ⟨"§ 11, stk. 1", "9", 0⟩, ⟨"§ 11, stk. 1", "10", 0⟩, ⟨"§ 11, stk. 2", "3", 3⟩, ⟨"§ 11, stk. 2", "7", 0⟩, ⟨"§ 11, stk. 2", "8", 0⟩, ⟨"§ 12", "5", 0⟩, ⟨"§ 12", "9", 0⟩, ⟨"§ 12", "10", 0⟩, ⟨"§ 14", "9", 0⟩, ⟨"§ 14", "13", 0⟩, ⟨"§ 15, stk. 1", "9", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250098405
