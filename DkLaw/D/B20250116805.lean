import DkLaw.Basic

namespace DkLaw.D.B20250116805
open DkLaw

def law : Law :=
  ⟨"B20250116805", "/eli/lta/2025/1168", "BEKH",
   "Bekendtgørelse om energivirksomheder og bygningsejeres oplysningsforpligtelser overfor slutkunder og slutbrugere om energiforbrug og fakturering m.v.", "Energioplysningsbekendtgørelsen",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 4, []⟩ (.node (.node .leaf "13" ⟨"active", 6, []⟩ .leaf) "14" ⟨"active", 3, []⟩ .leaf)) "15" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 4, []⟩ (.node .leaf "18" ⟨"active", 2, []⟩ .leaf)) "19" ⟨"active", 2, []⟩ (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 4, []⟩ .leaf))) "21" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "22" ⟨"active", 2, []⟩ .leaf) "23" ⟨"active", 2, []⟩ (.node .leaf "24" ⟨"active", 1, []⟩ .leaf)) "25" ⟨"active", 2, []⟩ (.node (.node .leaf "26" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 5, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 6, []⟩ .leaf) "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 4", "3", 1⟩, ⟨"§ 3, stk. 4", "3", 3⟩, ⟨"§ 3, stk. 5", "3", 3⟩, ⟨"§ 4", "3", 0⟩, ⟨"§ 5", "3", 0⟩, ⟨"§ 5", "4", 0⟩, ⟨"§ 6", "3", 0⟩, ⟨"§ 6", "4", 0⟩, ⟨"§ 8, stk. 3", "18", 1⟩, ⟨"§ 8, stk. 3", "8", 4⟩, ⟨"§ 8, stk. 4", "8", 1⟩, ⟨"§ 8, stk. 4", "8", 3⟩, ⟨"§ 8, stk. 6", "8", 5⟩, ⟨"§ 9, stk. 1", "8", 0⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 9, stk. 3", "9", 1⟩, ⟨"§ 9, stk. 3", "9", 2⟩, ⟨"§ 11", "8", 0⟩, ⟨"§ 11", "10", 0⟩, ⟨"§ 12, stk. 1", "8", 0⟩, ⟨"§ 12, stk. 1", "9", 0⟩, ⟨"§ 13, stk. 3", "13", 4⟩, ⟨"§ 13, stk. 4", "13", 1⟩, ⟨"§ 13, stk. 4", "13", 3⟩, ⟨"§ 13, stk. 6", "13", 5⟩, ⟨"§ 14, stk. 1", "13", 0⟩, ⟨"§ 14, stk. 2", "14", 1⟩, ⟨"§ 14, stk. 3", "14", 1⟩, ⟨"§ 14, stk. 3", "14", 2⟩, ⟨"§ 16", "13", 0⟩, ⟨"§ 16", "15", 0⟩, ⟨"§ 17, stk. 1", "13", 0⟩, ⟨"§ 17, stk. 1", "14", 0⟩, ⟨"§ 20, stk. 2", "22", 0⟩, ⟨"§ 20, stk. 4", "20", 1⟩, ⟨"§ 21", "19", 0⟩, ⟨"§ 21", "20", 0⟩, ⟨"§ 22, stk. 1", "20", 0⟩, ⟨"§ 22, stk. 2", "21", 0⟩, ⟨"§ 23, stk. 1", "3", 0⟩, ⟨"§ 23, stk. 1", "17", 0⟩, ⟨"§ 24", "8", 0⟩, ⟨"§ 24", "17", 0⟩, ⟨"§ 25, stk. 1", "3", 0⟩, ⟨"§ 25, stk. 1", "17", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250116805
