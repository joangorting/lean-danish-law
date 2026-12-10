import DkLaw.Basic

namespace DkLaw.D.B20030103605
open DkLaw

def law : Law :=
  ⟨"B20030103605", "/eli/lta/2003/1036", "BEKH",
   "Bekendtgørelse om opgørelse og indberetning af realkreditinstitutters største udlån og nedskrivninger", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 7, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 3", "2", 1⟩, ⟨"§ 2, stk. 3", "2", 2⟩, ⟨"§ 3, stk. 1", "2", 1⟩, ⟨"§ 3, stk. 1", "2", 2⟩, ⟨"§ 3, stk. 1", "2", 3⟩, ⟨"§ 3, stk. 1", "2", 7⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20030103605
