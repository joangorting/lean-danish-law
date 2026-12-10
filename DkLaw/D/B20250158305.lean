import DkLaw.Basic

namespace DkLaw.D.B20250158305
open DkLaw

def law : Law :=
  ⟨"B20250158305", "/eli/lta/2025/1583", "BEKH",
   "Bekendtgørelse om apotekere og lægers tilknytning til virksomheder, der er en del af ordningen med medicinsk cannabis", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node .leaf "12" ⟨"active", 2, []⟩ .leaf)) "13" ⟨"active", 4, []⟩ (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 2, []⟩ (.node .leaf "16" ⟨"active", 2, []⟩ .leaf))) "2" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 4, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 3, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "1", 0⟩, ⟨"§ 3, stk. 1", "4", 0⟩, ⟨"§ 3, stk. 1", "5", 0⟩, ⟨"§ 3, stk. 1", "7", 0⟩, ⟨"§ 3, stk. 3", "2", 0⟩, ⟨"§ 3, stk. 4", "3", 1⟩, ⟨"§ 6, stk. 1", "6", 2⟩, ⟨"§ 6, stk. 3", "6", 2⟩, ⟨"§ 7", "4", 0⟩, ⟨"§ 8, stk. 1", "8", 2⟩, ⟨"§ 8, stk. 3", "8", 2⟩, ⟨"§ 9", "10", 0⟩, ⟨"§ 10, stk. 3", "8", 0⟩, ⟨"§ 11, stk. 1", "4", 0⟩, ⟨"§ 11, stk. 1", "10", 0⟩, ⟨"§ 13, stk. 1", "12", 0⟩, ⟨"§ 15, stk. 1", "3", 1⟩, ⟨"§ 15, stk. 1", "12", 1⟩, ⟨"§ 15, stk. 1", "13", 1⟩, ⟨"§ 15, stk. 1", "13", 2⟩, ⟨"§ 15, stk. 1", "13", 3⟩, ⟨"§ 15, stk. 1", "14", 0⟩, ⟨"§ 15, stk. 1", "13", 4⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250158305
