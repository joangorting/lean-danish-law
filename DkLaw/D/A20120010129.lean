import DkLaw.Basic

namespace DkLaw.D.A20120010129
open DkLaw

def law : Law :=
  ⟨"A20120010129", "/eli/lta/2012/101", "LBKH",
   "Bekendtgørelse af lov om revisionen af statens regnskaber m.m.", "Rigsrevisorloven",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 10, []⟩ .leaf) "1 a" ⟨"active", 6, []⟩ (.node .leaf "10" ⟨"active", 2, []⟩ .leaf)) "11" ⟨"active", 3, []⟩ (.node (.node .leaf "12" ⟨"active", 2, []⟩ .leaf) "13" ⟨"active", 1, []⟩ .leaf)) "14" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 2, []⟩ .leaf) "17" ⟨"active", 4, []⟩ (.node (.node .leaf "18" ⟨"active", 5, []⟩ .leaf) "18 a" ⟨"active", 6, []⟩ .leaf))) "18 b" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "18 c" ⟨"active", 1, []⟩ .leaf) "18 d" ⟨"active", 1, []⟩ (.node .leaf "19" ⟨"active", 2, []⟩ .leaf)) "2" ⟨"active", 4, []⟩ (.node (.node .leaf "20" ⟨"repealed", 0, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 4", "1", 2⟩, ⟨"§ 1, stk. 9", "2", 4⟩, ⟨"§ 1 a, stk. 5", "1 a", 4⟩, ⟨"§ 1 a, stk. 6", "1 a", 4⟩, ⟨"§ 1 a, stk. 6", "1 a", 5⟩, ⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 4, stk. 1", "2", 1⟩, ⟨"§ 6, stk. 1", "4", 0⟩, ⟨"§ 6, stk. 1", "5", 0⟩, ⟨"§ 6, stk. 2", "4", 0⟩, ⟨"§ 6, stk. 3", "4", 2⟩, ⟨"§ 7", "2", 1⟩, ⟨"§ 9, stk. 1", "2", 1⟩, ⟨"§ 9, stk. 2", "2", 1⟩, ⟨"§ 9, stk. 2", "2", 2⟩, ⟨"§ 9, stk. 3", "2", 1⟩, ⟨"§ 10, stk. 1", "2", 1⟩, ⟨"§ 11, stk. 1", "2", 1⟩, ⟨"§ 11, stk. 3", "4", 0⟩, ⟨"§ 11, stk. 3", "5", 0⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 14", "2", 1⟩, ⟨"§ 17, stk. 3", "4", 1⟩, ⟨"§ 17, stk. 3", "4", 2⟩, ⟨"§ 18, stk. 1", "17", 1⟩, ⟨"§ 18, stk. 1", "17", 2⟩, ⟨"§ 18, stk. 1", "17", 4⟩, ⟨"§ 18, stk. 2", "17", 1⟩, ⟨"§ 18, stk. 3", "4", 1⟩, ⟨"§ 18, stk. 3", "4", 2⟩, ⟨"§ 18, stk. 3", "18", 2⟩, ⟨"§ 18, stk. 4", "18", 3⟩, ⟨"§ 18, stk. 5", "18", 3⟩, ⟨"§ 18 a, stk. 2", "18 a", 1⟩, ⟨"§ 18 a, stk. 3", "18 a", 5⟩, ⟨"§ 18 a, stk. 4", "18 a", 1⟩, ⟨"§ 19, stk. 2", "2", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20120010129
