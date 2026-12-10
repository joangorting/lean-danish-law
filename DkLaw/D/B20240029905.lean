import DkLaw.Basic

namespace DkLaw.D.B20240029905
open DkLaw

def law : Law :=
  ⟨"B20240029905", "/eli/lta/2024/299", "BEKH",
   "Bekendtgørelse om tilskud til yngre fiskeres førstegangsetablering", "Førstegangsetableringsbekendtgørelsen",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 2, []⟩ .leaf)) "13" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 2, []⟩ .leaf) "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 1, []⟩ (.node .leaf "17" ⟨"active", 5, []⟩ .leaf))) "18" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 4, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 5", "6", 0⟩, ⟨"§ 8", "2", 0⟩, ⟨"§ 8", "13", 0⟩, ⟨"§ 11", "1", 0⟩, ⟨"§ 12, stk. 1", "3", 0⟩, ⟨"§ 13, stk. 3", "13", 2⟩, ⟨"§ 14, stk. 1", "15", 0⟩, ⟨"§ 14, stk. 1", "8", 0⟩, ⟨"§ 14, stk. 2", "14", 1⟩, ⟨"§ 15, stk. 1", "8", 0⟩, ⟨"§ 17, stk. 5", "17", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240029905
