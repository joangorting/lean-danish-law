import DkLaw.Basic

namespace DkLaw.D.B20030919105
open DkLaw

def law : Law :=
  ⟨"B20030919105", "/eli/retsinfo/2003/9191", "BEKH",
   "Teknisk forskrift om F-gasanlæg og kogeapparater til sprit eller petroleum i skibe", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 5, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "2", 2⟩, ⟨"§ 3, stk. 1", "2", 2⟩, ⟨"§ 3, stk. 1", "2", 3⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 2", "§ 2, stk. 2", "stk_out_of_range"⟩, ⟨"§ 3, stk. 1", "§ 2, stk. 2", "stk_out_of_range"⟩, ⟨"§ 3, stk. 1", "§ 2, stk. 3", "stk_out_of_range"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20030919105
