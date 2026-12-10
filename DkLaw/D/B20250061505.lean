import DkLaw.Basic

namespace DkLaw.D.B20250061505
open DkLaw

def law : Law :=
  ⟨"B20250061505", "/eli/lta/2025/615", "BEKH",
   "Bekendtgørelse om frugtplanter og frugtplanteformeringsmateriale", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 5, []⟩ (.node .leaf "12" ⟨"active", 2, []⟩ .leaf)) "13" ⟨"active", 2, []⟩ (.node (.node .leaf "14" ⟨"active", 3, []⟩ .leaf) "15" ⟨"active", 2, []⟩ (.node .leaf "16" ⟨"active", 1, []⟩ .leaf))) "17" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "18" ⟨"active", 2, []⟩ .leaf) "19" ⟨"active", 4, []⟩ (.node .leaf "2" ⟨"active", 1, []⟩ .leaf)) "20" ⟨"active", 2, []⟩ (.node (.node .leaf "21" ⟨"active", 2, []⟩ .leaf) "22" ⟨"active", 3, []⟩ (.node .leaf "23" ⟨"active", 4, []⟩ .leaf)))) "24" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "25" ⟨"active", 2, []⟩ .leaf) "26" ⟨"active", 1, []⟩ (.node .leaf "27" ⟨"active", 1, []⟩ .leaf)) "28" ⟨"active", 3, []⟩ (.node (.node .leaf "29" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 5, []⟩ (.node .leaf "30" ⟨"active", 1, []⟩ .leaf))) "31" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "32" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 3, []⟩ .leaf)) "6" ⟨"active", 4, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 3", "3", 1⟩, ⟨"§ 3, stk. 5", "3", 1⟩, ⟨"§ 4", "3", 1⟩, ⟨"§ 5, stk. 1", "3", 1⟩, ⟨"§ 5, stk. 3", "10", 0⟩, ⟨"§ 11, stk. 1", "6", 1⟩, ⟨"§ 11, stk. 2", "6", 1⟩, ⟨"§ 11, stk. 3", "5", 1⟩, ⟨"§ 14, stk. 3", "12", 0⟩, ⟨"§ 14, stk. 3", "14", 1⟩, ⟨"§ 17, stk. 2", "13", 0⟩, ⟨"§ 17, stk. 2", "17", 1⟩, ⟨"§ 19, stk. 4", "19", 1⟩, ⟨"§ 23, stk. 4", "23", 1⟩, ⟨"§ 23, stk. 4", "23", 3⟩, ⟨"§ 28, stk. 2", "28", 1⟩, ⟨"§ 29, stk. 1", "3", 1⟩, ⟨"§ 29, stk. 1", "6", 1⟩, ⟨"§ 29, stk. 1", "6", 2⟩, ⟨"§ 29, stk. 1", "6", 3⟩, ⟨"§ 29, stk. 1", "8", 0⟩, ⟨"§ 29, stk. 1", "10", 0⟩, ⟨"§ 29, stk. 1", "11", 1⟩, ⟨"§ 29, stk. 1", "11", 2⟩, ⟨"§ 29, stk. 1", "11", 3⟩, ⟨"§ 29, stk. 1", "11", 4⟩, ⟨"§ 29, stk. 1", "15", 0⟩, ⟨"§ 29, stk. 1", "18", 0⟩, ⟨"§ 29, stk. 1", "20", 0⟩, ⟨"§ 29, stk. 1", "21", 0⟩, ⟨"§ 29, stk. 1", "24", 0⟩, ⟨"§ 29, stk. 1", "25", 0⟩, ⟨"§ 29, stk. 1", "3", 4⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250061505
