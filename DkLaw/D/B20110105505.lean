import DkLaw.Basic

namespace DkLaw.D.B20110105505
open DkLaw

def law : Law :=
  ⟨"B20110105505", "/eli/lta/2011/1055", "BEKH",
   "Bekendtgørelse om teknisk forskrift om autorisation til at udføre fornyelsessyn på fiskeskibe", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "2" ⟨"active", 8, []⟩ .leaf) "3" ⟨"active", 3, []⟩ .leaf)) "4" ⟨"active", 7, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "2", 2⟩, ⟨"§ 2, stk. 1", "2", 2⟩, ⟨"§ 2, stk. 1", "2", 3⟩, ⟨"§ 2, stk. 1", "2", 4⟩, ⟨"§ 2, stk. 1", "2", 5⟩, ⟨"§ 2, stk. 1", "2", 6⟩, ⟨"§ 2, stk. 1", "2", 7⟩, ⟨"§ 2, stk. 1", "2", 8⟩, ⟨"§ 3, stk. 3", "2", 2⟩, ⟨"§ 3, stk. 3", "2", 3⟩, ⟨"§ 3, stk. 3", "2", 4⟩, ⟨"§ 3, stk. 3", "2", 5⟩, ⟨"§ 3, stk. 3", "2", 6⟩, ⟨"§ 3, stk. 3", "2", 7⟩, ⟨"§ 3, stk. 3", "2", 8⟩, ⟨"§ 4, stk. 6", "4", 2⟩, ⟨"§ 8, stk. 1", "2", 2⟩, ⟨"§ 8, stk. 1", "2", 3⟩, ⟨"§ 8, stk. 1", "2", 4⟩, ⟨"§ 8, stk. 1", "2", 5⟩, ⟨"§ 8, stk. 1", "2", 6⟩, ⟨"§ 8, stk. 1", "2", 7⟩, ⟨"§ 8, stk. 1", "2", 8⟩, ⟨"§ 8, stk. 2", "2", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20110105505
