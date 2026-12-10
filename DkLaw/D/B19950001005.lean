import DkLaw.Basic

namespace DkLaw.D.B19950001005
open DkLaw

def law : Law :=
  ⟨"B19950001005", "/eli/lta/1995/10", "BEKH",
   "Bekendtgørelse om deltagelse i fiskeri uden for dansk fiskeriterritorium og uden for EF's fiskeriaftaler", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 5, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 3, []⟩ (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node .leaf "8" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "1", 0⟩, ⟨"§ 3, stk. 1", "2", 0⟩, ⟨"§ 3, stk. 3", "1", 0⟩, ⟨"§ 3, stk. 5", "1", 0⟩, ⟨"§ 4", "1", 0⟩, ⟨"§ 5, stk. 2", "2", 2⟩, ⟨"§ 5, stk. 3", "3", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19950001005
