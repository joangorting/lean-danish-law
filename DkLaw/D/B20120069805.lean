import DkLaw.Basic

namespace DkLaw.D.B20120069805
open DkLaw

def law : Law :=
  ⟨"B20120069805", "/eli/lta/2012/698", "BEKH",
   "Bekendtgørelse om brug af civile, bevæbnede vagter på danske lastskibe", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 3, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 7, []⟩ .leaf) "6" ⟨"active", 6, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 4, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 3, stk. 1", "1", 1⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 4, stk. 1", "1", 1⟩, ⟨"§ 4, stk. 2", "1", 1⟩, ⟨"§ 6, stk. 1", "1", 1⟩, ⟨"§ 6, stk. 4", "1", 1⟩, ⟨"§ 8, stk. 1", "1", 1⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 9", "1", 1⟩, ⟨"§ 10", "1", 1⟩, ⟨"§ 11, stk. 1", "1", 2⟩, ⟨"§ 11, stk. 1", "4", 0⟩, ⟨"§ 11, stk. 1", "5", 1⟩, ⟨"§ 11, stk. 1", "5", 2⟩, ⟨"§ 11, stk. 1", "5", 3⟩, ⟨"§ 11, stk. 1", "5", 4⟩, ⟨"§ 11, stk. 1", "5", 5⟩, ⟨"§ 11, stk. 1", "5", 6⟩, ⟨"§ 11, stk. 1", "6", 1⟩, ⟨"§ 11, stk. 1", "6", 2⟩, ⟨"§ 11, stk. 1", "6", 4⟩, ⟨"§ 11, stk. 1", "6", 5⟩, ⟨"§ 11, stk. 1", "7", 0⟩, ⟨"§ 11, stk. 1", "8", 1⟩, ⟨"§ 11, stk. 1", "8", 2⟩, ⟨"§ 11, stk. 1", "8", 3⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20120069805
