import DkLaw.Basic

namespace DkLaw.D.B20070133905
open DkLaw

def law : Law :=
  ⟨"B20070133905", "/eli/lta/2007/1339", "BEKH",
   "Bekendtgørelse om forebyggelse af forbrydelser mod luftfartens sikkerhed (security)", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 4, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 4, []⟩ .leaf)) "13" ⟨"active", 2, []⟩ (.node (.node .leaf "14" ⟨"active", 3, []⟩ .leaf) "15" ⟨"active", 1, []⟩ (.node .leaf "16" ⟨"active", 1, []⟩ .leaf))) "17" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "18" ⟨"active", 1, []⟩ .leaf) "19" ⟨"active", 1, []⟩ (.node .leaf "2" ⟨"active", 2, []⟩ .leaf)) "20" ⟨"active", 1, []⟩ (.node (.node .leaf "21" ⟨"active", 2, []⟩ .leaf) "22" ⟨"active", 2, []⟩ (.node .leaf "23" ⟨"active", 1, []⟩ .leaf)))) "24" ⟨"active", 1, []⟩ (.node (.node (.node (.node (.node .leaf "25" ⟨"active", 1, []⟩ .leaf) "26" ⟨"active", 1, []⟩ .leaf) "27" ⟨"active", 1, []⟩ (.node .leaf "28" ⟨"active", 1, []⟩ .leaf)) "29" ⟨"active", 1, []⟩ (.node (.node .leaf "3" ⟨"active", 3, []⟩ .leaf) "30" ⟨"active", 2, []⟩ (.node .leaf "31" ⟨"active", 1, []⟩ .leaf))) "32" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "33" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 5, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 5", "8", 0⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 10, stk. 4", "9", 2⟩, ⟨"§ 21, stk. 1", "20", 0⟩, ⟨"§ 22, stk. 1", "21", 0⟩, ⟨"§ 23", "21", 0⟩, ⟨"§ 30, stk. 1", "3", 0⟩, ⟨"§ 30, stk. 1", "4", 0⟩, ⟨"§ 30, stk. 1", "6", 0⟩, ⟨"§ 30, stk. 1", "8", 1⟩, ⟨"§ 30, stk. 1", "8", 3⟩, ⟨"§ 30, stk. 1", "9", 1⟩, ⟨"§ 30, stk. 1", "9", 3⟩, ⟨"§ 30, stk. 1", "10", 1⟩, ⟨"§ 30, stk. 1", "10", 3⟩, ⟨"§ 30, stk. 1", "10", 4⟩, ⟨"§ 30, stk. 1", "11", 0⟩, ⟨"§ 30, stk. 1", "13", 0⟩, ⟨"§ 30, stk. 1", "20", 0⟩, ⟨"§ 30, stk. 1", "21", 0⟩, ⟨"§ 30, stk. 1", "22", 0⟩, ⟨"§ 30, stk. 1", "26", 0⟩, ⟨"§ 30, stk. 2", "7", 0⟩, ⟨"§ 30, stk. 2", "16", 0⟩, ⟨"§ 30, stk. 2", "17", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20070133905
