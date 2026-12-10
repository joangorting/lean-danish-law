import DkLaw.Basic

namespace DkLaw.D.A20250153829
open DkLaw

def law : Law :=
  ⟨"A20250153829", "/eli/lta/2025/1538", "LBKH",
   "Bekendtgørelse af lov om Kreditforeningen af kommuner og regioner i Danmark", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 3, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 3, []⟩ .leaf) "14" ⟨"active", 3, []⟩ (.node .leaf "15" ⟨"active", 3, []⟩ .leaf))) "16" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 1, []⟩ .leaf) "18" ⟨"active", 5, []⟩ (.node .leaf "19" ⟨"active", 1, []⟩ .leaf)) "2" ⟨"active", 2, []⟩ (.node (.node .leaf "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 1, []⟩ .leaf))) "22" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "23" ⟨"active", 1, []⟩ .leaf) "24" ⟨"active", 1, []⟩ (.node .leaf "25" ⟨"active", 6, []⟩ .leaf)) "26" ⟨"active", 3, []⟩ (.node (.node .leaf "27" ⟨"active", 1, []⟩ .leaf) "28" ⟨"active", 1, []⟩ .leaf)) "3" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 3, []⟩ .leaf) "5" ⟨"active", 2, []⟩ (.node .leaf "6" ⟨"active", 2, []⟩ .leaf)) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 1", "3", 1⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 5, stk. 1", "4", 1⟩, ⟨"§ 5, stk. 2", "4", 3⟩, ⟨"§ 7, stk. 2", "6", 2⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 11, stk. 3", "11", 1⟩, ⟨"§ 14, stk. 3", "14", 1⟩, ⟨"§ 15, stk. 1", "14", 1⟩, ⟨"§ 15, stk. 2", "14", 1⟩, ⟨"§ 15, stk. 3", "15", 1⟩, ⟨"§ 16, stk. 1", "14", 1⟩, ⟨"§ 16, stk. 2", "14", 1⟩, ⟨"§ 18, stk. 4", "3", 1⟩, ⟨"§ 18, stk. 4", "4", 0⟩, ⟨"§ 21", "3", 1⟩, ⟨"§ 21", "4", 0⟩, ⟨"§ 21", "20", 0⟩, ⟨"§ 25, stk. 1", "10", 0⟩, ⟨"§ 25, stk. 1", "64", 5⟩, ⟨"§ 25, stk. 1", "65", 1⟩, ⟨"§ 25, stk. 1", "75", 1⟩, ⟨"§ 25, stk. 2", "14", 0⟩, ⟨"§ 25, stk. 2", "16", 0⟩, ⟨"§ 25, stk. 2", "18", 2⟩, ⟨"§ 25, stk. 2", "183", 0⟩, ⟨"§ 26, stk. 3", "18", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 25, stk. 1", "§ 64", "missing_para"⟩, ⟨"§ 25, stk. 1", "§ 65", "missing_para"⟩, ⟨"§ 25, stk. 1", "§ 75", "missing_para"⟩, ⟨"§ 25, stk. 2", "§ 183", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20250153829
