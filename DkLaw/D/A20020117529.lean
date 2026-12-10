import DkLaw.Basic

namespace DkLaw.D.A20020117529
open DkLaw

def law : Law :=
  ⟨"A20020117529", "/eli/lta/2002/1175", "LBKH",
   "Bekendtgørelse af lov om biblioteksafgift", "Biblioteksafgiftsloven",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf)) "3" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 7, []⟩ .leaf) "5" ⟨"active", 2, []⟩ (.node .leaf "6" ⟨"active", 2, []⟩ .leaf)) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 3, stk. 1", "2", 0⟩, ⟨"§ 3, stk. 2", "2", 0⟩, ⟨"§ 3, stk. 3", "2", 0⟩, ⟨"§ 3, stk. 4", "2", 0⟩, ⟨"§ 4, stk. 1", "2", 0⟩, ⟨"§ 4, stk. 1", "3", 0⟩, ⟨"§ 4, stk. 2", "2", 1⟩, ⟨"§ 4, stk. 4", "4", 1⟩, ⟨"§ 4, stk. 4", "4", 2⟩, ⟨"§ 4, stk. 6", "4", 1⟩, ⟨"§ 4, stk. 6", "4", 2⟩, ⟨"§ 4, stk. 7", "2", 0⟩, ⟨"§ 4, stk. 7", "4", 1⟩, ⟨"§ 6, stk. 2", "1", 0⟩, ⟨"§ 6, stk. 2", "5", 0⟩, ⟨"§ 7", "6", 2⟩, ⟨"§ 13", "7", 0⟩, ⟨"§ 13", "4", 0⟩, ⟨"§ 13", "3", 0⟩, ⟨"§ 13", "11", 2⟩, ⟨"§ 2", "2", 0⟩, ⟨"§ 2", "4", 0⟩, ⟨"§ 2", "5", 1⟩, ⟨"§ 2", "11", 2⟩, ⟨"§ 2", "1", 0⟩, ⟨"§ 2", "3", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 13", "§ 11, stk. 2", "stk_out_of_range"⟩, ⟨"§ 2", "§ 11, stk. 2", "stk_out_of_range"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20020117529
