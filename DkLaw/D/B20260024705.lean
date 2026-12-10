import DkLaw.Basic

namespace DkLaw.D.B20260024705
open DkLaw

def law : Law :=
  ⟨"B20260024705", "/eli/lta/2026/247", "BEKH",
   "Bekendtgørelse om psykologers praksisuddannelse", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 4, []⟩ (.node (.node .leaf "12" ⟨"active", 3, []⟩ .leaf) "13" ⟨"active", 4, []⟩ .leaf)) "14" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 3, []⟩ .leaf) "17" ⟨"active", 3, []⟩ (.node (.node .leaf "18" ⟨"active", 4, []⟩ .leaf) "19" ⟨"active", 1, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 1, []⟩ .leaf) "22" ⟨"active", 1, []⟩ (.node (.node .leaf "3" ⟨"active", 3, []⟩ .leaf) "4" ⟨"active", 5, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 4, []⟩ .leaf) "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 4, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "8", 0⟩, ⟨"§ 2", "9", 0⟩, ⟨"§ 2", "11", 0⟩, ⟨"§ 3, stk. 3", "4", 0⟩, ⟨"§ 6, stk. 3", "6", 1⟩, ⟨"§ 8, stk. 2", "1", 0⟩, ⟨"§ 9, stk. 2", "12", 0⟩, ⟨"§ 9, stk. 3", "10", 0⟩, ⟨"§ 11, stk. 2", "12", 0⟩, ⟨"§ 11, stk. 4", "9", 2⟩, ⟨"§ 11, stk. 4", "12", 0⟩, ⟨"§ 12, stk. 3", "9", 2⟩, ⟨"§ 13, stk. 2", "13", 1⟩, ⟨"§ 17, stk. 2", "17", 1⟩, ⟨"§ 17, stk. 3", "17", 1⟩, ⟨"§ 18, stk. 1", "17", 0⟩, ⟨"§ 18, stk. 2", "18", 1⟩, ⟨"§ 18, stk. 3", "18", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260024705
