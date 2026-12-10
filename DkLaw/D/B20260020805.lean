import DkLaw.Basic

namespace DkLaw.D.B20260020805
open DkLaw

def law : Law :=
  ⟨"B20260020805", "/eli/lta/2026/208", "BEKH",
   "Bekendtgørelse om udarbejdelse af kontrakt og om introduktionsprogrammet efter integrationsloven", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 4, []⟩ (.node (.node .leaf "12" ⟨"active", 3, []⟩ .leaf) "13" ⟨"active", 3, []⟩ .leaf)) "14" ⟨"active", 9, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 3, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node .leaf "18" ⟨"active", 2, []⟩ .leaf))) "19" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "20" ⟨"active", 3, []⟩ .leaf) "21" ⟨"active", 2, []⟩ (.node .leaf "22" ⟨"active", 4, []⟩ .leaf)) "23" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "24" ⟨"active", 1, []⟩ .leaf) "25" ⟨"active", 1, []⟩ .leaf) "26" ⟨"active", 2, []⟩ (.node .leaf "27" ⟨"active", 1, []⟩ .leaf)))) "28" ⟨"active", 1, []⟩ (.node (.node (.node (.node (.node .leaf "29" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 4, []⟩ .leaf) "30" ⟨"active", 2, []⟩ (.node (.node .leaf "31" ⟨"active", 2, []⟩ .leaf) "32" ⟨"active", 1, []⟩ .leaf)) "33" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "34" ⟨"active", 4, []⟩ .leaf) "35" ⟨"active", 2, []⟩ .leaf) "36" ⟨"active", 2, []⟩ (.node .leaf "37" ⟨"active", 2, []⟩ .leaf))) "38" ⟨"active", 4, []⟩ (.node (.node (.node (.node .leaf "39" ⟨"active", 3, []⟩ .leaf) "4" ⟨"active", 4, []⟩ .leaf) "40" ⟨"active", 3, []⟩ (.node .leaf "41" ⟨"active", 3, []⟩ .leaf)) "5" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 5, stk. 2", "4", 2⟩, ⟨"§ 5, stk. 2", "4", 3⟩, ⟨"§ 7, stk. 3", "2", 2⟩, ⟨"§ 7, stk. 3", "7", 1⟩, ⟨"§ 11, stk. 1", "20 d", 4⟩, ⟨"§ 14, stk. 9", "9", 1⟩, ⟨"§ 14, stk. 9", "9 c", 1⟩, ⟨"§ 20, stk. 2", "21", 1⟩, ⟨"§ 30, stk. 1", "70", 0⟩, ⟨"§ 30, stk. 1", "72", 0⟩, ⟨"§ 30, stk. 1", "78", 0⟩, ⟨"§ 30, stk. 1", "79", 0⟩, ⟨"§ 37, stk. 1", "20 d", 0⟩, ⟨"§ 39, stk. 2", "39", 1⟩, ⟨"§ 39, stk. 3", "39", 1⟩, ⟨"§ 40, stk. 2", "40", 1⟩, ⟨"§ 40, stk. 3", "40", 1⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 11, stk. 1", "§ 20 d", "missing_para"⟩, ⟨"§ 14, stk. 9", "§ 9 c", "missing_para"⟩, ⟨"§ 30, stk. 1", "§ 70", "missing_para"⟩, ⟨"§ 30, stk. 1", "§ 72", "missing_para"⟩, ⟨"§ 30, stk. 1", "§ 78", "missing_para"⟩, ⟨"§ 30, stk. 1", "§ 79", "missing_para"⟩, ⟨"§ 37, stk. 1", "§ 20 d", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260020805
