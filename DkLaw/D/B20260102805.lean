import DkLaw.Basic

namespace DkLaw.D.B20260102805
open DkLaw

def law : Law :=
  ⟨"B20260102805", "/eli/lta/2026/1028", "BEKH",
   "Bekendtgørelse om forstligt formeringsmateriale", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 5, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 3, []⟩ .leaf) "14" ⟨"active", 1, []⟩ (.node .leaf "15" ⟨"active", 1, []⟩ .leaf))) "16" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 1, []⟩ .leaf) "18" ⟨"active", 2, []⟩ (.node .leaf "19" ⟨"active", 1, []⟩ .leaf)) "2" ⟨"active", 1, []⟩ (.node (.node .leaf "20" ⟨"active", 3, []⟩ .leaf) "21" ⟨"active", 3, []⟩ .leaf))) "22" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "23" ⟨"active", 1, []⟩ .leaf) "24" ⟨"active", 3, []⟩ (.node .leaf "25" ⟨"active", 1, []⟩ .leaf)) "26" ⟨"active", 2, []⟩ (.node (.node .leaf "27" ⟨"active", 1, []⟩ .leaf) "28" ⟨"active", 4, []⟩ (.node .leaf "29" ⟨"active", 2, []⟩ .leaf))) "3" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 2, []⟩ (.node .leaf "6" ⟨"active", 1, []⟩ .leaf)) "7" ⟨"active", 4, []⟩ (.node (.node .leaf "8" ⟨"active", 3, []⟩ .leaf) "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "8", 1⟩, ⟨"§ 3, stk. 3", "3", 1⟩, ⟨"§ 4", "3", 1⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 8, stk. 3", "8", 1⟩, ⟨"§ 9, stk. 1", "6", 0⟩, ⟨"§ 12", "13", 0⟩, ⟨"§ 18, stk. 1", "13", 0⟩, ⟨"§ 24, stk. 3", "24", 1⟩, ⟨"§ 25", "6", 0⟩, ⟨"§ 26, stk. 1", "3", 1⟩, ⟨"§ 26, stk. 1", "11", 1⟩, ⟨"§ 26, stk. 1", "11", 2⟩, ⟨"§ 26, stk. 1", "11", 3⟩, ⟨"§ 26, stk. 1", "11", 5⟩, ⟨"§ 26, stk. 1", "12", 0⟩, ⟨"§ 26, stk. 1", "13", 3⟩, ⟨"§ 26, stk. 1", "14", 0⟩, ⟨"§ 26, stk. 1", "16", 0⟩, ⟨"§ 26, stk. 1", "19", 0⟩, ⟨"§ 26, stk. 1", "20", 1⟩, ⟨"§ 26, stk. 1", "20", 2⟩, ⟨"§ 26, stk. 1", "21", 1⟩, ⟨"§ 26, stk. 1", "21", 2⟩, ⟨"§ 26, stk. 1", "4", 0⟩, ⟨"§ 26, stk. 1", "23", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260102805
