import DkLaw.Basic

namespace DkLaw.D.B20240111605
open DkLaw

def law : Law :=
  ⟨"B20240111605", "/eli/lta/2024/1116", "BEKH",
   "Bekendtgørelse om ungekriminalforsorgens reaktioner ved overtrædelse af Ungdomskriminalitetsnævnets afgørelse", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 3, []⟩ (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 1, []⟩ (.node .leaf "16" ⟨"active", 2, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 3, []⟩ .leaf) "4" ⟨"active", 4, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 2, []⟩ (.node (.node .leaf "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 3", "6", 0⟩, ⟨"§ 3, stk. 3", "10", 0⟩, ⟨"§ 4, stk. 1", "3", 1⟩, ⟨"§ 4, stk. 4", "6", 0⟩, ⟨"§ 4, stk. 4", "10", 0⟩, ⟨"§ 5", "3", 0⟩, ⟨"§ 5", "4", 0⟩, ⟨"§ 5", "11", 0⟩, ⟨"§ 5", "14", 0⟩, ⟨"§ 7, stk. 1", "6", 1⟩, ⟨"§ 8", "7", 1⟩, ⟨"§ 9", "8", 0⟩, ⟨"§ 10", "8", 0⟩, ⟨"§ 10", "9", 0⟩, ⟨"§ 10", "11", 0⟩, ⟨"§ 10", "14", 0⟩, ⟨"§ 13, stk. 2", "11", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240111605
