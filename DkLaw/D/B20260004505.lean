import DkLaw.Basic

namespace DkLaw.D.B20260004505
open DkLaw

def law : Law :=
  ⟨"B20260004505", "/eli/lta/2026/45", "BEKH",
   "Bekendtgørelse om selvforskyldt ledighed", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 8, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 4, []⟩ (.node .leaf "15" ⟨"active", 2, []⟩ .leaf))) "16" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 3, []⟩ .leaf) "18" ⟨"active", 2, []⟩ (.node .leaf "19" ⟨"active", 2, []⟩ .leaf)) "2" ⟨"active", 6, []⟩ (.node (.node .leaf "20" ⟨"active", 2, []⟩ .leaf) "21" ⟨"active", 2, []⟩ (.node .leaf "22" ⟨"active", 4, []⟩ .leaf)))) "23" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "24" ⟨"active", 4, []⟩ .leaf) "25" ⟨"active", 6, []⟩ (.node .leaf "26" ⟨"active", 6, []⟩ .leaf)) "27" ⟨"active", 9, []⟩ (.node (.node .leaf "28" ⟨"active", 2, []⟩ .leaf) "29" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))) "30" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "31" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 4, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 4, []⟩ (.node .leaf "9" ⟨"active", 7, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 4", "3", 0⟩, ⟨"§ 3", "53", 2⟩, ⟨"§ 4, stk. 2", "9", 2⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 8, stk. 1", "8", 2⟩, ⟨"§ 8, stk. 1", "8", 3⟩, ⟨"§ 9, stk. 6", "9", 1⟩, ⟨"§ 10, stk. 5", "10", 3⟩, ⟨"§ 24, stk. 1", "27", 0⟩, ⟨"§ 26, stk. 2", "25", 0⟩, ⟨"§ 26, stk. 3", "25", 0⟩, ⟨"§ 26, stk. 5", "7", 0⟩, ⟨"§ 26, stk. 5", "8", 0⟩, ⟨"§ 27, stk. 1", "24", 0⟩, ⟨"§ 27, stk. 4", "27", 2⟩, ⟨"§ 27, stk. 4", "27", 3⟩, ⟨"§ 27, stk. 5", "27", 1⟩, ⟨"§ 27, stk. 6", "27", 1⟩, ⟨"§ 27, stk. 7", "27", 2⟩, ⟨"§ 27, stk. 7", "27", 3⟩, ⟨"§ 27, stk. 8", "27", 2⟩, ⟨"§ 27, stk. 8", "27", 3⟩, ⟨"§ 27, stk. 9", "24", 0⟩, ⟨"§ 27, stk. 9", "27", 1⟩, ⟨"§ 28, stk. 2", "27", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 3", "§ 53", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260004505
