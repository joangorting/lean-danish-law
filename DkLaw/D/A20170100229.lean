import DkLaw.Basic

namespace DkLaw.D.A20170100229
open DkLaw

def law : Law :=
  ⟨"A20170100229", "/eli/lta/2017/1002", "LBKH",
   "Bekendtgørelse af lov om retsforholdet mellem arbejdsgivere og funktionærer", "Funktionærloven",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "10" ⟨"active", 3, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 2, []⟩ .leaf)) "15" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"repealed", 0, []⟩ (.node .leaf "17 a" ⟨"active", 2, []⟩ .leaf)) "18" ⟨"repealed", 0, []⟩ (.node (.node .leaf "18 a" ⟨"repealed", 0, []⟩ .leaf) "19" ⟨"active", 5, []⟩ .leaf))) "2" ⟨"active", 10, []⟩ (.node (.node (.node (.node .leaf "2 a" ⟨"active", 2, []⟩ .leaf) "2 b" ⟨"active", 3, []⟩ (.node .leaf "20" ⟨"active", 2, []⟩ .leaf)) "21" ⟨"active", 2, []⟩ (.node (.node .leaf "22" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 3, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 4, []⟩ .leaf) "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 4, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "10", 0⟩, ⟨"§ 1, stk. 3", "14", 0⟩, ⟨"§ 2 b, stk. 1", "2", 2⟩, ⟨"§ 2 b, stk. 1", "2", 3⟩, ⟨"§ 2 b, stk. 2", "2 b", 1⟩, ⟨"§ 3, stk. 1", "2", 0⟩, ⟨"§ 3, stk. 2", "2", 0⟩, ⟨"§ 6, stk. 1", "2", 0⟩, ⟨"§ 6, stk. 1", "2", 6⟩, ⟨"§ 6, stk. 3", "6", 1⟩, ⟨"§ 7, stk. 4", "7", 2⟩, ⟨"§ 9, stk. 3", "2 b", 0⟩, ⟨"§ 9, stk. 3", "3", 0⟩, ⟨"§ 9, stk. 3", "5", 0⟩, ⟨"§ 9, stk. 3", "6", 0⟩, ⟨"§ 9, stk. 3", "7", 0⟩, ⟨"§ 9, stk. 3", "8", 0⟩, ⟨"§ 10, stk. 3", "11", 0⟩, ⟨"§ 10, stk. 3", "13", 0⟩, ⟨"§ 11, stk. 1", "10", 0⟩, ⟨"§ 21, stk. 2", "2", 0⟩, ⟨"§ 21, stk. 2", "5", 0⟩, ⟨"§ 21, stk. 2", "7", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20170100229
