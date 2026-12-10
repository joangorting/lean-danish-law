import DkLaw.Basic

namespace DkLaw.D.B20170025905
open DkLaw

def law : Law :=
  ⟨"B20170025905", "/eli/lta/2017/259", "BEKH",
   "Bekendtgørelse for Grønland om opgørelse af kvalificerede andele", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node (.node .leaf "3" ⟨"active", 3, []⟩ .leaf) "4" ⟨"active", 3, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 7, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "2", 0⟩, ⟨"§ 3, stk. 2", "2", 0⟩, ⟨"§ 3, stk. 2", "6", 0⟩, ⟨"§ 3, stk. 3", "2", 2⟩, ⟨"§ 4, stk. 1", "4", 2⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 7, stk. 1", "3", 0⟩, ⟨"§ 7, stk. 1", "6", 0⟩, ⟨"§ 7, stk. 1", "9", 0⟩, ⟨"§ 7, stk. 2", "3", 0⟩, ⟨"§ 7, stk. 2", "6", 0⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 8, stk. 1", "3", 0⟩, ⟨"§ 8, stk. 1", "6", 0⟩, ⟨"§ 8, stk. 1", "9", 0⟩, ⟨"§ 8, stk. 2", "3", 0⟩, ⟨"§ 8, stk. 2", "6", 0⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 9, stk. 1", "7", 1⟩, ⟨"§ 9, stk. 1", "8", 1⟩, ⟨"§ 9, stk. 2", "7", 1⟩, ⟨"§ 9, stk. 2", "8", 1⟩, ⟨"§ 9, stk. 2", "1", 0⟩, ⟨"§ 9, stk. 3", "9", 2⟩, ⟨"§ 9, stk. 4", "9", 2⟩, ⟨"§ 9, stk. 5", "7", 2⟩, ⟨"§ 9, stk. 5", "8", 2⟩, ⟨"§ 9, stk. 5", "7", 1⟩, ⟨"§ 9, stk. 5", "8", 1⟩, ⟨"§ 9, stk. 6", "7", 1⟩, ⟨"§ 9, stk. 6", "8", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20170025905
