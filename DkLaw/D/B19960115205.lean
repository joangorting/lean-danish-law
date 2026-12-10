import DkLaw.Basic

namespace DkLaw.D.B19960115205
open DkLaw

def law : Law :=
  ⟨"B19960115205", "/eli/lta/1996/1152", "BEKH",
   "Bekendtgørelse om tilskud til visse befordringsudgifter for elever under erhvervsuddannelse eller landbrugets grunduddannelse", "",
   (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 1, []⟩ (.node .leaf "7" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "1", 1⟩, ⟨"§ 1, stk. 3", "1", 2⟩, ⟨"§ 4", "1", 1⟩, ⟨"§ 4", "3", 0⟩, ⟨"§ 4", "1", 2⟩, ⟨"§ 5, stk. 2", "1", 0⟩, ⟨"§ 6", "5", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19960115205
