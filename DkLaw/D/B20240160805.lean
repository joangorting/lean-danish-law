import DkLaw.Basic

namespace DkLaw.D.B20240160805
open DkLaw

def law : Law :=
  ⟨"B20240160805", "/eli/lta/2024/1608", "BEKH",
   "Bekendtgørelse om miljøvurdering af planer og programmer og af konkrete projekter", "Miljøvurderingsbekendtgørelsen",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 4, []⟩ .leaf)) "13" ⟨"active", 3, []⟩ (.node (.node .leaf "14" ⟨"active", 2, []⟩ .leaf) "15" ⟨"active", 4, []⟩ (.node .leaf "16" ⟨"active", 2, []⟩ .leaf))) "17" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 5, []⟩ .leaf) "4" ⟨"active", 12, []⟩ (.node .leaf "5" ⟨"active", 2, []⟩ .leaf)) "6" ⟨"active", 3, []⟩ (.node (.node .leaf "7" ⟨"active", 4, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "3", 0⟩, ⟨"§ 2", "21", 0⟩, ⟨"§ 2", "25", 0⟩, ⟨"§ 3, stk. 1", "2", 0⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 4, stk. 3", "19", 0⟩, ⟨"§ 4, stk. 4", "19", 0⟩, ⟨"§ 4, stk. 5", "19", 0⟩, ⟨"§ 4, stk. 8", "4", 6⟩, ⟨"§ 4, stk. 9", "4", 6⟩, ⟨"§ 4, stk. 10", "4", 6⟩, ⟨"§ 4, stk. 11", "3", 0⟩, ⟨"§ 4, stk. 11", "4", 6⟩, ⟨"§ 4, stk. 12", "4", 6⟩, ⟨"§ 6, stk. 1", "2", 0⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 6, stk. 3", "7", 0⟩, ⟨"§ 6, stk. 3", "8", 0⟩, ⟨"§ 6, stk. 3", "6", 1⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 7, stk. 3", "7", 1⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 8, stk. 3", "8", 1⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 9, stk. 3", "9", 2⟩, ⟨"§ 11", "10", 0⟩, ⟨"§ 12, stk. 4", "12", 1⟩, ⟨"§ 12, stk. 4", "12", 2⟩, ⟨"§ 13, stk. 3", "13", 1⟩, ⟨"§ 14, stk. 2", "14", 1⟩, ⟨"§ 15, stk. 3", "15", 2⟩, ⟨"§ 15, stk. 4", "15", 3⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 2", "§ 21", "missing_para"⟩, ⟨"§ 2", "§ 25", "missing_para"⟩, ⟨"§ 4, stk. 3", "§ 19", "missing_para"⟩, ⟨"§ 4, stk. 4", "§ 19", "missing_para"⟩, ⟨"§ 4, stk. 5", "§ 19", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240160805
