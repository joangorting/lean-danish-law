import DkLaw.Basic

namespace DkLaw.D.B20260069605
open DkLaw

def law : Law :=
  ⟨"B20260069605", "/eli/lta/2026/696", "BEKH",
   "Bekendtgørelse om tilskud til projekter vedrørende udrulning af fjernvarmedistributionsnet", "Fjernvarmepuljebekendtgørelsen",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node .leaf "12" ⟨"active", 3, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 2, []⟩ .leaf) "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 1, []⟩ (.node .leaf "17" ⟨"active", 2, []⟩ .leaf))) "18" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 9, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 2, []⟩ .leaf)) "6" ⟨"active", 3, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 5, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "1", 0⟩, ⟨"§ 3, stk. 1", "3", 5⟩, ⟨"§ 3, stk. 3", "6", 2⟩, ⟨"§ 3, stk. 7", "2", 0⟩, ⟨"§ 4", "1", 1⟩, ⟨"§ 4", "1", 2⟩, ⟨"§ 4", "3", 0⟩, ⟨"§ 5, stk. 1", "4", 0⟩, ⟨"§ 5, stk. 1", "2", 0⟩, ⟨"§ 6, stk. 1", "2", 0⟩, ⟨"§ 6, stk. 1", "5", 1⟩, ⟨"§ 6, stk. 2", "5", 0⟩, ⟨"§ 7, stk. 1", "1", 2⟩, ⟨"§ 7, stk. 2", "5", 0⟩, ⟨"§ 7, stk. 2", "1", 2⟩, ⟨"§ 8, stk. 1", "3", 0⟩, ⟨"§ 8, stk. 2", "3", 6⟩, ⟨"§ 9, stk. 1", "12", 1⟩, ⟨"§ 9, stk. 3", "4", 0⟩, ⟨"§ 9, stk. 3", "2", 0⟩, ⟨"§ 9, stk. 5", "5", 2⟩, ⟨"§ 11, stk. 2", "8", 0⟩, ⟨"§ 11, stk. 3", "8", 0⟩, ⟨"§ 12, stk. 1", "9", 1⟩, ⟨"§ 14, stk. 1", "12", 0⟩, ⟨"§ 14, stk. 1", "2", 0⟩, ⟨"§ 17, stk. 2", "17", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260069605
