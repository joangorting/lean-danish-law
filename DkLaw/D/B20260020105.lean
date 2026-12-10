import DkLaw.Basic

namespace DkLaw.D.B20260020105
open DkLaw

def law : Law :=
  ⟨"B20260020105", "/eli/lta/2026/201", "BEKH",
   "Bekendtgørelse om iværksættelse af fængselsstraf, forvaring og forvandlingsstraf for bøde i fængsel eller arresthus (iværksættelsesbekendtgørelsen)", "Iværksættelsesbekendtgørelsen",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 4, []⟩ (.node .leaf "11" ⟨"active", 5, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 3, []⟩ .leaf) "14" ⟨"active", 3, []⟩ (.node .leaf "15" ⟨"active", 2, []⟩ .leaf))) "16" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 3, []⟩ .leaf) "18" ⟨"active", 3, []⟩ (.node .leaf "19" ⟨"active", 1, []⟩ .leaf)) "2" ⟨"active", 1, []⟩ (.node (.node .leaf "20" ⟨"active", 3, []⟩ .leaf) "21" ⟨"active", 1, []⟩ (.node .leaf "22" ⟨"active", 1, []⟩ .leaf)))) "23" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "24" ⟨"active", 4, []⟩ .leaf) "25" ⟨"active", 4, []⟩ (.node .leaf "26" ⟨"active", 4, []⟩ .leaf)) "27" ⟨"active", 1, []⟩ (.node (.node .leaf "28" ⟨"active", 2, []⟩ .leaf) "29" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 3, []⟩ .leaf))) "30" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 3, []⟩ .leaf) "5" ⟨"active", 4, []⟩ (.node .leaf "6" ⟨"active", 2, []⟩ .leaf)) "7" ⟨"active", 3, []⟩ (.node (.node .leaf "8" ⟨"active", 3, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 6, stk. 1", "25", 2⟩, ⟨"§ 6, stk. 2", "25", 2⟩, ⟨"§ 8, stk. 1", "10", 2⟩, ⟨"§ 8, stk. 2", "4", 2⟩, ⟨"§ 8, stk. 2", "4", 3⟩, ⟨"§ 8, stk. 3", "8", 2⟩, ⟨"§ 10, stk. 4", "8", 2⟩, ⟨"§ 10, stk. 4", "8", 3⟩, ⟨"§ 11, stk. 2", "266", 0⟩, ⟨"§ 11, stk. 2", "266 a", 0⟩, ⟨"§ 11, stk. 2", "288", 0⟩, ⟨"§ 11, stk. 4", "9", 0⟩, ⟨"§ 11, stk. 5", "8", 2⟩, ⟨"§ 11, stk. 5", "8", 3⟩, ⟨"§ 13, stk. 1", "9", 0⟩, ⟨"§ 18, stk. 2", "1", 0⟩, ⟨"§ 18, stk. 2", "2", 0⟩, ⟨"§ 18, stk. 3", "19", 0⟩, ⟨"§ 19", "14", 1⟩, ⟨"§ 24, stk. 3", "20", 0⟩, ⟨"§ 24, stk. 4", "14", 1⟩, ⟨"§ 24, stk. 4", "14", 2⟩, ⟨"§ 24, stk. 4", "24", 1⟩, ⟨"§ 25, stk. 2", "266", 0⟩, ⟨"§ 25, stk. 2", "266 a", 0⟩, ⟨"§ 25, stk. 2", "288", 0⟩, ⟨"§ 27", "11", 0⟩, ⟨"§ 28, stk. 1", "29", 0⟩, ⟨"§ 28, stk. 2", "28", 1⟩, ⟨"§ 30, stk. 2", "6", 1⟩, ⟨"§ 30, stk. 2", "7", 3⟩, ⟨"§ 30, stk. 2", "11", 2⟩, ⟨"§ 30, stk. 2", "25", 2⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 11, stk. 2", "§ 266", "missing_para"⟩, ⟨"§ 11, stk. 2", "§ 266 a", "missing_para"⟩, ⟨"§ 11, stk. 2", "§ 288", "missing_para"⟩, ⟨"§ 25, stk. 2", "§ 266", "missing_para"⟩, ⟨"§ 25, stk. 2", "§ 266 a", "missing_para"⟩, ⟨"§ 25, stk. 2", "§ 288", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260020105
