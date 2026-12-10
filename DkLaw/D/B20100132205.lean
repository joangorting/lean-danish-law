import DkLaw.Basic

namespace DkLaw.D.B20100132205
open DkLaw

def law : Law :=
  ⟨"B20100132205", "/eli/lta/2010/1322", "BEKH",
   "Bekendtgørelse om deklaration af elektricitet til forbrugerne (Elmærkningsbekendtgørelsen)", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 2, []⟩ (.node .leaf "15" ⟨"active", 3, []⟩ .leaf))) "2" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 4, []⟩ (.node .leaf "5" ⟨"active", 4, []⟩ .leaf)) "6" ⟨"active", 4, []⟩ (.node (.node .leaf "7" ⟨"active", 4, []⟩ .leaf) "8" ⟨"active", 6, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "3", 0⟩, ⟨"§ 2, stk. 1", "4", 0⟩, ⟨"§ 3, stk. 1", "6", 0⟩, ⟨"§ 3, stk. 1", "4", 0⟩, ⟨"§ 3, stk. 2", "6", 0⟩, ⟨"§ 4, stk. 1", "7", 0⟩, ⟨"§ 4, stk. 3", "12", 0⟩, ⟨"§ 5, stk. 4", "5", 2⟩, ⟨"§ 6, stk. 1", "3", 0⟩, ⟨"§ 6, stk. 1", "7", 0⟩, ⟨"§ 7, stk. 1", "4", 1⟩, ⟨"§ 7, stk. 2", "6", 0⟩, ⟨"§ 7, stk. 3", "8", 0⟩, ⟨"§ 7, stk. 4", "6", 2⟩, ⟨"§ 8, stk. 1", "8", 2⟩, ⟨"§ 8, stk. 1", "8", 3⟩, ⟨"§ 8, stk. 1", "8", 4⟩, ⟨"§ 8, stk. 1", "8", 5⟩, ⟨"§ 8, stk. 4", "8", 2⟩, ⟨"§ 8, stk. 4", "8", 3⟩, ⟨"§ 8, stk. 5", "8", 2⟩, ⟨"§ 8, stk. 5", "8", 3⟩, ⟨"§ 8, stk. 6", "8", 2⟩, ⟨"§ 8, stk. 6", "8", 3⟩, ⟨"§ 8, stk. 6", "8", 4⟩, ⟨"§ 8, stk. 6", "8", 5⟩, ⟨"§ 9, stk. 2", "8", 0⟩, ⟨"§ 9, stk. 3", "9", 1⟩, ⟨"§ 11, stk. 1", "6", 3⟩, ⟨"§ 11, stk. 1", "8", 6⟩, ⟨"§ 13, stk. 2", "11", 1⟩, ⟨"§ 14, stk. 1", "2", 0⟩, ⟨"§ 14, stk. 1", "5", 0⟩, ⟨"§ 14, stk. 1", "10", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20100132205
