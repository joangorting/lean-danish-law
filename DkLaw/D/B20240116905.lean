import DkLaw.Basic

namespace DkLaw.D.B20240116905
open DkLaw

def law : Law :=
  ⟨"B20240116905", "/eli/lta/2024/1169", "BEKH",
   "Bekendtgørelse om rørledningsanlæg til transport af CO2", "CO2-rørledningsbekendtgørelsen",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 4, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 2, []⟩ .leaf) "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 2, []⟩ (.node .leaf "17" ⟨"active", 2, []⟩ .leaf))) "18" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 4, []⟩ (.node .leaf "9" ⟨"active", 6, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 9, stk. 4", "9", 3⟩, ⟨"§ 9, stk. 6", "9", 5⟩, ⟨"§ 11, stk. 1", "9", 3⟩, ⟨"§ 11, stk. 1", "9", 0⟩, ⟨"§ 11, stk. 1", "8", 1⟩, ⟨"§ 11, stk. 2", "9", 5⟩, ⟨"§ 12", "11", 1⟩, ⟨"§ 12", "9", 3⟩, ⟨"§ 12", "9", 0⟩, ⟨"§ 12", "8", 1⟩, ⟨"§ 12", "11", 3⟩, ⟨"§ 13, stk. 1", "8", 1⟩, ⟨"§ 14, stk. 2", "14", 1⟩, ⟨"§ 17, stk. 1", "10", 2⟩, ⟨"§ 17, stk. 1", "12", 0⟩, ⟨"§ 17, stk. 1", "14", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240116905
