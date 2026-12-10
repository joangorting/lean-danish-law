import DkLaw.Basic

namespace DkLaw.D.B19990041205
open DkLaw

def law : Law :=
  ⟨"B19990041205", "/eli/lta/1999/412", "BEKH",
   "Bekendtgørelse om statsgaranti til lån til forsøgsbyggeri", "",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node .leaf "5" ⟨"active", 7, []⟩ .leaf) "6" ⟨"active", 3, []⟩ (.node .leaf "7" ⟨"active", 3, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "1", 0⟩, ⟨"§ 2, stk. 2", "1", 0⟩, ⟨"§ 6, stk. 3", "6", 2⟩, ⟨"§ 7, stk. 2", "5", 4⟩, ⟨"§ 7, stk. 3", "6", 4⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 7, stk. 3", "§ 6, stk. 4", "stk_out_of_range"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19990041205
