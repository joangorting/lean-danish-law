import DkLaw.Basic

namespace DkLaw.D.A20150112329
open DkLaw

def law : Law :=
  ⟨"A20150112329", "/eli/lta/2015/1123", "LBKH",
   "Bekendtgørelse af lov om forbrugerbeskyttelse ved erhvervelse af fast ejendom m.v.", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 3, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 2, []⟩ (.node .leaf "15" ⟨"active", 1, []⟩ .leaf))) "16" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 2, []⟩ .leaf) "18" ⟨"active", 1, []⟩ (.node .leaf "19" ⟨"active", 2, []⟩ .leaf)) "2" ⟨"active", 7, []⟩ (.node (.node .leaf "2 a" ⟨"active", 3, []⟩ .leaf) "20" ⟨"active", 1, []⟩ (.node .leaf "21" ⟨"active", 4, []⟩ .leaf)))) "21 a" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "22" ⟨"active", 3, []⟩ .leaf) "23" ⟨"active", 1, []⟩ (.node .leaf "24" ⟨"active", 1, []⟩ .leaf)) "25" ⟨"active", 1, []⟩ (.node (.node .leaf "26" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf))) "4 a" ⟨"active", 4, [4]⟩ (.node (.node (.node .leaf "4 b" ⟨"active", 2, []⟩ .leaf) "5" ⟨"active", 3, []⟩ (.node .leaf "6" ⟨"active", 3, []⟩ .leaf)) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "2 a", 0⟩, ⟨"§ 2, stk. 1", "5", 0⟩, ⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 2, stk. 3", "5", 0⟩, ⟨"§ 2, stk. 4", "2", 2⟩, ⟨"§ 2, stk. 4", "2", 1⟩, ⟨"§ 2 a, stk. 1", "2", 1⟩, ⟨"§ 2 a, stk. 3", "2", 1⟩, ⟨"§ 4, stk. 1", "2", 0⟩, ⟨"§ 4 a, stk. 1", "2", 0⟩, ⟨"§ 4 b, stk. 2", "4 b", 1⟩, ⟨"§ 5, stk. 1", "2", 0⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 5, stk. 3", "5", 1⟩, ⟨"§ 7, stk. 1", "8", 0⟩, ⟨"§ 7, stk. 1", "11", 0⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 9", "8", 0⟩, ⟨"§ 10, stk. 1", "8", 0⟩, ⟨"§ 10, stk. 2", "8", 0⟩, ⟨"§ 10, stk. 3", "8", 0⟩, ⟨"§ 11, stk. 1", "8", 0⟩, ⟨"§ 11, stk. 1", "6", 3⟩, ⟨"§ 11, stk. 2", "14", 0⟩, ⟨"§ 11, stk. 2", "17", 0⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 12, stk. 1", "11", 0⟩, ⟨"§ 12, stk. 1", "6", 3⟩, ⟨"§ 13", "8", 0⟩, ⟨"§ 15", "16", 0⟩, ⟨"§ 16, stk. 2", "16", 1⟩, ⟨"§ 17, stk. 2", "12", 0⟩, ⟨"§ 18", "13", 0⟩, ⟨"§ 18", "16", 0⟩, ⟨"§ 19, stk. 1", "6", 3⟩, ⟨"§ 19, stk. 1", "8", 0⟩, ⟨"§ 19, stk. 1", "14", 0⟩, ⟨"§ 19, stk. 1", "16", 0⟩, ⟨"§ 19, stk. 2", "19", 1⟩, ⟨"§ 21, stk. 1", "5", 0⟩, ⟨"§ 21, stk. 1", "2", 5⟩, ⟨"§ 21, stk. 4", "20", 0⟩, ⟨"§ 21 a", "1", 0⟩, ⟨"§ 21 a", "2", 0⟩, ⟨"§ 22, stk. 1", "19", 1⟩, ⟨"§ 22, stk. 1", "19", 2⟩, ⟨"§ 26", "24", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20150112329
