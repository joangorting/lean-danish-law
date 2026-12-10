import DkLaw.Basic

namespace DkLaw.D.B19940080505
open DkLaw

def law : Law :=
  ⟨"B19940080505", "/eli/lta/1994/805", "BEKH",
   "Bekendtgørelse om forskudsregistrering og beregning af indeholdelsesprocent for 1995", "",
   (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 3, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 1, stk. 3", "1", 1⟩, ⟨"§ 1, stk. 4", "1", 1⟩, ⟨"§ 2", "1", 1⟩, ⟨"§ 3", "1", 1⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 5, stk. 3", "5", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19940080505
