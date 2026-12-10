import DkLaw.Basic

namespace DkLaw.D.A20080091529
open DkLaw

def law : Law :=
  ⟨"A20080091529", "/eli/lta/2008/915", "LBKH",
   "Bekendtgørelse af lov om færgefart", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "1 a" ⟨"active", 1, []⟩ (.node .leaf "10" ⟨"active", 1, []⟩ .leaf)) "2" ⟨"active", 6, []⟩ (.node (.node .leaf "3" ⟨"active", 5, []⟩ .leaf) "4" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 2, []⟩ .leaf) "7 a" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 3", "3", 1⟩, ⟨"§ 3, stk. 4", "3", 1⟩, ⟨"§ 3, stk. 5", "3", 4⟩, ⟨"§ 4, stk. 1", "2", 2⟩, ⟨"§ 4, stk. 1", "2", 4⟩, ⟨"§ 4, stk. 1", "2", 5⟩, ⟨"§ 4, stk. 1", "3", 2⟩, ⟨"§ 4, stk. 1", "3", 4⟩, ⟨"§ 4, stk. 1", "3", 5⟩, ⟨"§ 4, stk. 1", "4", 2⟩, ⟨"§ 5, stk. 1", "4", 0⟩, ⟨"§ 5, stk. 1", "2", 2⟩, ⟨"§ 5, stk. 1", "3", 0⟩, ⟨"§ 5, stk. 4", "2", 5⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 7, stk. 2", "6", 0⟩, ⟨"§ 7 a, stk. 1", "3", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20080091529
