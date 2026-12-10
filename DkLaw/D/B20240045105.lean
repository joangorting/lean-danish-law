import DkLaw.Basic

namespace DkLaw.D.B20240045105
open DkLaw

def law : Law :=
  ⟨"B20240045105", "/eli/lta/2024/451", "BEKH",
   "Bekendtgørelse om tilskud til lokale energifællesskaber og lokal forankring af klimaomstilling", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 3, []⟩ (.node .leaf "11" ⟨"active", 3, []⟩ .leaf)) "12" ⟨"active", 6, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 1, []⟩ (.node .leaf "15" ⟨"active", 1, []⟩ .leaf))) "16" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 5, []⟩ .leaf) "18" ⟨"active", 2, []⟩ (.node .leaf "19" ⟨"active", 4, []⟩ .leaf)) "2" ⟨"active", 3, []⟩ (.node (.node .leaf "20" ⟨"active", 5, []⟩ .leaf) "21" ⟨"active", 1, []⟩ (.node .leaf "22" ⟨"active", 3, []⟩ .leaf)))) "23" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "24" ⟨"active", 6, []⟩ .leaf) "25" ⟨"active", 1, []⟩ (.node .leaf "26" ⟨"active", 2, []⟩ .leaf)) "27" ⟨"active", 1, []⟩ (.node (.node .leaf "28" ⟨"active", 3, []⟩ .leaf) "29" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))) "30" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "31" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 3, []⟩ (.node .leaf "5" ⟨"active", 2, []⟩ .leaf)) "6" ⟨"active", 5, []⟩ (.node (.node .leaf "7" ⟨"active", 4, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "2", 0⟩, ⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 2, stk. 2", "2", 3⟩, ⟨"§ 2, stk. 3", "2", 1⟩, ⟨"§ 3", "5", 0⟩, ⟨"§ 4, stk. 1", "1", 0⟩, ⟨"§ 4, stk. 1", "2", 0⟩, ⟨"§ 4, stk. 2", "2", 3⟩, ⟨"§ 4, stk. 3", "2", 1⟩, ⟨"§ 5, stk. 2", "2", 1⟩, ⟨"§ 6, stk. 2", "8", 0⟩, ⟨"§ 6, stk. 2", "11", 0⟩, ⟨"§ 6, stk. 2", "9", 0⟩, ⟨"§ 6, stk. 2", "12", 0⟩, ⟨"§ 6, stk. 2", "6", 3⟩, ⟨"§ 6, stk. 4", "6", 2⟩, ⟨"§ 6, stk. 5", "6", 2⟩, ⟨"§ 6, stk. 5", "6", 3⟩, ⟨"§ 7, stk. 1", "7", 2⟩, ⟨"§ 7, stk. 4", "7", 1⟩, ⟨"§ 8, stk. 1", "2", 1⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 10, stk. 3", "10", 1⟩, ⟨"§ 11, stk. 1", "2", 1⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 11, stk. 3", "11", 1⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 12, stk. 4", "12", 3⟩, ⟨"§ 14", "2", 1⟩, ⟨"§ 14", "1", 3⟩, ⟨"§ 15", "2", 1⟩, ⟨"§ 15", "2", 2⟩, ⟨"§ 15", "1", 3⟩, ⟨"§ 16, stk. 1", "2", 1⟩, ⟨"§ 16, stk. 3", "16", 1⟩, ⟨"§ 19, stk. 1", "2", 1⟩, ⟨"§ 19, stk. 1", "21", 0⟩, ⟨"§ 19, stk. 2", "19", 1⟩, ⟨"§ 19, stk. 3", "17", 0⟩, ⟨"§ 19, stk. 4", "18", 1⟩, ⟨"§ 20, stk. 1", "2", 1⟩, ⟨"§ 20, stk. 1", "21", 0⟩, ⟨"§ 20, stk. 1", "2", 0⟩, ⟨"§ 20, stk. 2", "20", 1⟩, ⟨"§ 20, stk. 3", "17", 0⟩, ⟨"§ 20, stk. 3", "20", 1⟩, ⟨"§ 20, stk. 4", "20", 1⟩, ⟨"§ 20, stk. 5", "18", 1⟩, ⟨"§ 24, stk. 1", "2", 1⟩, ⟨"§ 24, stk. 3", "21", 0⟩, ⟨"§ 24, stk. 4", "24", 3⟩, ⟨"§ 26, stk. 1", "25", 0⟩, ⟨"§ 28, stk. 3", "28", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240045105
