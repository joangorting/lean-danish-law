import DkLaw.Basic

namespace DkLaw.D.B20150090905
open DkLaw

def law : Law :=
  ⟨"B20150090905", "/eli/lta/2015/909", "BEKH",
   "Bekendtgørelse om beredskab ved forurening af havet fra olie- og gasanlæg, rørledninger og andre platforme", "Beredskabsbekendtgørelsen",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 3, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 2, []⟩ .leaf)) "15" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 3, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node .leaf "18" ⟨"active", 2, []⟩ .leaf)) "19" ⟨"active", 1, []⟩ (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 1, []⟩ .leaf))) "21" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "22" ⟨"active", 1, []⟩ .leaf) "23" ⟨"active", 1, []⟩ (.node .leaf "24" ⟨"active", 3, []⟩ .leaf)) "25" ⟨"active", 2, []⟩ (.node (.node .leaf "26" ⟨"active", 4, []⟩ .leaf) "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 6, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 5", "3", 0⟩, ⟨"§ 9, stk. 5", "9", 1⟩, ⟨"§ 9, stk. 6", "10", 0⟩, ⟨"§ 10, stk. 1", "9", 3⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 10, stk. 3", "10", 1⟩, ⟨"§ 11, stk. 1", "9", 0⟩, ⟨"§ 12, stk. 1", "9", 0⟩, ⟨"§ 14, stk. 1", "13", 0⟩, ⟨"§ 15, stk. 2", "9", 4⟩, ⟨"§ 16, stk. 1", "3", 0⟩, ⟨"§ 17", "16", 0⟩, ⟨"§ 18, stk. 2", "18", 1⟩, ⟨"§ 24, stk. 1", "2", 0⟩, ⟨"§ 24, stk. 1", "6", 0⟩, ⟨"§ 24, stk. 1", "9", 1⟩, ⟨"§ 24, stk. 1", "11", 0⟩, ⟨"§ 24, stk. 1", "12", 0⟩, ⟨"§ 24, stk. 1", "14", 0⟩, ⟨"§ 24, stk. 1", "15", 0⟩, ⟨"§ 24, stk. 1", "21", 0⟩, ⟨"§ 24, stk. 1", "5", 0⟩, ⟨"§ 24, stk. 1", "17", 0⟩, ⟨"§ 26, stk. 2", "26", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20150090905
