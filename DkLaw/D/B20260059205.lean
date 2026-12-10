import DkLaw.Basic

namespace DkLaw.D.B20260059205
open DkLaw

def law : Law :=
  ⟨"B20260059205", "/eli/lta/2026/592", "BEKH",
   "Bekendtgørelse om anvendelse og tekniske krav til seriel operatørmåling", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "10" ⟨"active", 3, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 5, []⟩ (.node (.node .leaf "13" ⟨"active", 5, []⟩ .leaf) "14" ⟨"active", 2, []⟩ .leaf)) "15" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 6, []⟩ .leaf) "17" ⟨"active", 6, []⟩ (.node .leaf "18" ⟨"active", 1, []⟩ .leaf)) "19" ⟨"active", 4, []⟩ (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 2, []⟩ .leaf))) "21" ⟨"active", 5, []⟩ (.node (.node (.node (.node .leaf "22" ⟨"active", 2, []⟩ .leaf) "23" ⟨"active", 2, []⟩ (.node .leaf "24" ⟨"active", 4, []⟩ .leaf)) "25" ⟨"active", 2, []⟩ (.node (.node .leaf "26" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 5, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 6, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 10, stk. 2", "30", 0⟩, ⟨"§ 10, stk. 2", "33", 0⟩, ⟨"§ 12, stk. 3", "13", 0⟩, ⟨"§ 14, stk. 1", "3", 0⟩, ⟨"§ 14, stk. 1", "13", 0⟩, ⟨"§ 14, stk. 1", "15", 0⟩, ⟨"§ 14, stk. 1", "17", 0⟩, ⟨"§ 15, stk. 1", "16", 0⟩, ⟨"§ 15, stk. 2", "15", 1⟩, ⟨"§ 16, stk. 4", "13", 1⟩, ⟨"§ 16, stk. 6", "16", 2⟩, ⟨"§ 16, stk. 6", "16", 3⟩, ⟨"§ 16, stk. 6", "16", 4⟩, ⟨"§ 17, stk. 1", "16", 0⟩, ⟨"§ 19, stk. 1", "16", 0⟩, ⟨"§ 19, stk. 3", "16", 4⟩, ⟨"§ 19, stk. 4", "16", 4⟩, ⟨"§ 21, stk. 1", "16", 4⟩, ⟨"§ 25, stk. 1", "3", 0⟩, ⟨"§ 25, stk. 1", "5", 1⟩, ⟨"§ 25, stk. 1", "6", 0⟩, ⟨"§ 25, stk. 1", "7", 1⟩, ⟨"§ 25, stk. 1", "9", 2⟩, ⟨"§ 25, stk. 1", "10", 3⟩, ⟨"§ 25, stk. 1", "13", 0⟩, ⟨"§ 25, stk. 1", "18", 0⟩, ⟨"§ 25, stk. 1", "20", 0⟩, ⟨"§ 25, stk. 1", "21", 1⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 10, stk. 2", "§ 30", "missing_para"⟩, ⟨"§ 10, stk. 2", "§ 33", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260059205
