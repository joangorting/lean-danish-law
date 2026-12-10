import DkLaw.Basic

namespace DkLaw.D.B19990024205
open DkLaw

def law : Law :=
  ⟨"B19990024205", "/eli/lta/1999/242", "BEKH",
   "Bekendtgørelse om afgrænsning af Danmarks søterritorium", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 8, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 3, []⟩ (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node .leaf "8" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "2", 0⟩, ⟨"§ 1", "3", 0⟩, ⟨"§ 1", "5", 0⟩, ⟨"§ 2", "1", 0⟩, ⟨"§ 4", "3", 4⟩, ⟨"§ 4", "3", 6⟩, ⟨"§ 6", "2", 0⟩, ⟨"§ 6", "1", 0⟩, ⟨"§ 6", "3", 0⟩, ⟨"§ 6", "5", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19990024205
