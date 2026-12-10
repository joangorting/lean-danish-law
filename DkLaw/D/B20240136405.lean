import DkLaw.Basic

namespace DkLaw.D.B20240136405
open DkLaw

def law : Law :=
  ⟨"B20240136405", "/eli/lta/2024/1364", "BEKH",
   "Bekendtgørelse om produktionsafgift på fisk landet af danske fiskerfartøjer", "Produktionsafgiftsbekendtgørelsen",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 2, []⟩ (.node .leaf "15" ⟨"active", 2, []⟩ .leaf))) "2" ⟨"active", 7, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 2, []⟩ (.node (.node .leaf "7" ⟨"active", 4, []⟩ .leaf) "8" ⟨"active", 4, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 4", "2", 1⟩, ⟨"§ 2, stk. 5", "6", 0⟩, ⟨"§ 2, stk. 5", "2", 4⟩, ⟨"§ 2, stk. 7", "2", 6⟩, ⟨"§ 3, stk. 1", "2", 4⟩, ⟨"§ 3, stk. 1", "2", 1⟩, ⟨"§ 3, stk. 1", "6", 0⟩, ⟨"§ 3, stk. 2", "2", 2⟩, ⟨"§ 3, stk. 2", "2", 3⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 6, stk. 1", "9", 0⟩, ⟨"§ 6, stk. 1", "10", 0⟩, ⟨"§ 7, stk. 4", "7", 3⟩, ⟨"§ 8, stk. 4", "8", 2⟩, ⟨"§ 9", "6", 0⟩, ⟨"§ 9", "8", 0⟩, ⟨"§ 10, stk. 1", "8", 0⟩, ⟨"§ 10, stk. 2", "8", 0⟩, ⟨"§ 14, stk. 1", "6", 0⟩, ⟨"§ 14, stk. 1", "10", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240136405
