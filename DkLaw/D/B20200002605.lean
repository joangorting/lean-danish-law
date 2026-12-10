import DkLaw.Basic

namespace DkLaw.D.B20200002605
open DkLaw

def law : Law :=
  ⟨"B20200002605", "/eli/lta/2020/26", "BEKH",
   "Bekendtgørelse om beskyttelse af dyr under transport", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 1, []⟩ (.node .leaf "17" ⟨"active", 2, []⟩ .leaf))) "18" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 1, []⟩ (.node .leaf "21" ⟨"active", 1, []⟩ .leaf)) "22" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "23" ⟨"active", 1, []⟩ .leaf) "24" ⟨"active", 2, []⟩ .leaf) "25" ⟨"active", 2, []⟩ (.node .leaf "26" ⟨"active", 1, []⟩ .leaf)))) "27" ⟨"active", 3, []⟩ (.node (.node (.node (.node (.node .leaf "28" ⟨"active", 4, []⟩ .leaf) "29" ⟨"active", 4, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "30" ⟨"active", 4, []⟩ .leaf)) "31" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "32" ⟨"active", 1, []⟩ .leaf) "33" ⟨"active", 2, []⟩ .leaf) "34" ⟨"active", 1, []⟩ (.node .leaf "35" ⟨"active", 1, []⟩ .leaf))) "36" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "37" ⟨"active", 3, []⟩ .leaf) "38" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"active", 2, []⟩ .leaf)) "6" ⟨"active", 3, []⟩ (.node (.node .leaf "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3", "9", 0⟩, ⟨"§ 4, stk. 1", "3", 0⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 6, stk. 3", "6", 1⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 13, stk. 3", "9", 0⟩, ⟨"§ 13, stk. 3", "13", 1⟩, ⟨"§ 13, stk. 4", "4", 0⟩, ⟨"§ 14", "3", 0⟩, ⟨"§ 14", "13", 0⟩, ⟨"§ 21", "20", 0⟩, ⟨"§ 22", "20", 0⟩, ⟨"§ 27, stk. 1", "13", 0⟩, ⟨"§ 27, stk. 1", "26", 0⟩, ⟨"§ 27, stk. 2", "27", 1⟩, ⟨"§ 28, stk. 1", "4", 0⟩, ⟨"§ 28, stk. 1", "13", 0⟩, ⟨"§ 36, stk. 1", "3", 0⟩, ⟨"§ 36, stk. 1", "5", 2⟩, ⟨"§ 36, stk. 1", "6", 0⟩, ⟨"§ 36, stk. 1", "8", 0⟩, ⟨"§ 36, stk. 1", "9", 1⟩, ⟨"§ 36, stk. 1", "9", 3⟩, ⟨"§ 36, stk. 1", "10", 0⟩, ⟨"§ 36, stk. 1", "12", 0⟩, ⟨"§ 36, stk. 1", "13", 1⟩, ⟨"§ 36, stk. 1", "13", 3⟩, ⟨"§ 36, stk. 1", "14", 0⟩, ⟨"§ 36, stk. 1", "24", 0⟩, ⟨"§ 36, stk. 1", "25", 1⟩, ⟨"§ 36, stk. 1", "26", 0⟩, ⟨"§ 36, stk. 1", "28", 3⟩, ⟨"§ 36, stk. 1", "29", 3⟩, ⟨"§ 36, stk. 1", "30", 3⟩, ⟨"§ 36, stk. 1", "31", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20200002605
