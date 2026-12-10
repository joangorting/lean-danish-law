import DkLaw.Basic

namespace DkLaw.D.B20050123205
open DkLaw

def law : Law :=
  ⟨"B20050123205", "/eli/lta/2005/1232", "BEKH",
   "Bekendtgørelse om homøopatiske lægemidler m.v.", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 4, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node (.node .leaf "12" ⟨"active", 3, []⟩ .leaf) "13" ⟨"active", 1, []⟩ .leaf)) "14" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 3, []⟩ .leaf) "16" ⟨"active", 3, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node .leaf "18" ⟨"active", 3, []⟩ .leaf))) "19" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 3, []⟩ .leaf) "21" ⟨"active", 1, []⟩ (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 5, stk. 1", "4", 0⟩, ⟨"§ 6, stk. 2", "2", 0⟩, ⟨"§ 6, stk. 2", "6", 3⟩, ⟨"§ 7, stk. 3", "12", 1⟩, ⟨"§ 7, stk. 3", "14", 1⟩, ⟨"§ 7, stk. 3", "46", 1⟩, ⟨"§ 9, stk. 1", "2", 0⟩, ⟨"§ 10, stk. 1", "9", 0⟩, ⟨"§ 11, stk. 2", "2", 0⟩, ⟨"§ 11, stk. 2", "11", 3⟩, ⟨"§ 12, stk. 3", "12", 1⟩, ⟨"§ 12, stk. 3", "14", 1⟩, ⟨"§ 12, stk. 3", "46", 1⟩, ⟨"§ 14, stk. 2", "14", 1⟩, ⟨"§ 15, stk. 3", "15", 1⟩, ⟨"§ 17", "2", 0⟩, ⟨"§ 18, stk. 1", "17", 0⟩, ⟨"§ 18, stk. 2", "18", 1⟩, ⟨"§ 18, stk. 3", "18", 1⟩, ⟨"§ 19, stk. 1", "6", 2⟩, ⟨"§ 19, stk. 1", "6", 3⟩, ⟨"§ 19, stk. 1", "11", 2⟩, ⟨"§ 19, stk. 1", "11", 3⟩, ⟨"§ 19, stk. 1", "15", 0⟩, ⟨"§ 19, stk. 1", "18", 2⟩, ⟨"§ 19, stk. 1", "18", 3⟩, ⟨"§ 19, stk. 1", "20", 2⟩, ⟨"§ 19, stk. 1", "14", 1⟩, ⟨"§ 20, stk. 2", "6", 0⟩, ⟨"§ 20, stk. 2", "10", 0⟩, ⟨"§ 21", "20", 2⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 7, stk. 3", "§ 46", "missing_para"⟩, ⟨"§ 12, stk. 3", "§ 46", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20050123205
