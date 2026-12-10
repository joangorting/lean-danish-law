import DkLaw.Basic

namespace DkLaw.D.A20190073529
open DkLaw

def law : Law :=
  ⟨"A20190073529", "/eli/lta/2019/735", "LBKH",
   "Bekendtgørelse af lov om det europæiske selskab (SE-loven)", "SE-loven",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"repealed", 0, []⟩ .leaf)) "12" ⟨"repealed", 0, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"repealed", 0, []⟩ (.node .leaf "15" ⟨"active", 3, []⟩ .leaf))) "16" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 6, []⟩ .leaf) "17 a" ⟨"active", 9, []⟩ (.node .leaf "17 b" ⟨"active", 1, []⟩ .leaf)) "17 c" ⟨"active", 1, []⟩ (.node (.node .leaf "17 d" ⟨"active", 3, []⟩ .leaf) "18" ⟨"active", 2, []⟩ .leaf))) "19" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 2, []⟩ (.node .leaf "21" ⟨"active", 4, []⟩ .leaf)) "22" ⟨"active", 4, []⟩ (.node (.node .leaf "23" ⟨"active", 2, []⟩ .leaf) "24" ⟨"active", 1, []⟩ (.node .leaf "25" ⟨"active", 1, []⟩ .leaf))) "3" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 4, []⟩ (.node .leaf "6" ⟨"active", 2, []⟩ .leaf)) "7" ⟨"active", 5, []⟩ (.node (.node .leaf "8" ⟨"repealed", 0, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 6, stk. 1", "5", 2⟩, ⟨"§ 6, stk. 1", "5", 3⟩, ⟨"§ 15, stk. 2", "17 a", 0⟩, ⟨"§ 15, stk. 3", "17 a", 0⟩, ⟨"§ 17, stk. 5", "17", 4⟩, ⟨"§ 17, stk. 6", "17", 3⟩, ⟨"§ 17, stk. 6", "17", 4⟩, ⟨"§ 17 a, stk. 3", "17", 2⟩, ⟨"§ 17 a, stk. 7", "17 a", 3⟩, ⟨"§ 17 a, stk. 7", "17 a", 6⟩, ⟨"§ 17 a, stk. 9", "17 a", 1⟩, ⟨"§ 17 a, stk. 9", "17 a", 3⟩, ⟨"§ 17 c", "16", 0⟩, ⟨"§ 17 d, stk. 1", "17 a", 0⟩, ⟨"§ 17 d, stk. 2", "17 a", 6⟩, ⟨"§ 17 d, stk. 3", "17 d", 2⟩, ⟨"§ 19, stk. 2", "19", 1⟩, ⟨"§ 20, stk. 2", "15", 0⟩, ⟨"§ 21, stk. 1", "7", 5⟩, ⟨"§ 21, stk. 1", "17 a", 3⟩, ⟨"§ 21, stk. 1", "17 a", 5⟩, ⟨"§ 21, stk. 1", "17 a", 6⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20190073529
