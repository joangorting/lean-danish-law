import DkLaw.Basic

namespace DkLaw.D.B20260098805
open DkLaw

def law : Law :=
  ⟨"B20260098805", "/eli/lta/2026/988", "BEKH",
   "Bekendtgørelse om kontrakter og anmodninger efter overgangslovens § 5, stk. 2 og 3, i forbindelse med overgangen til en ny sundhedsstruktur", "",
   (.node (.node (.node .leaf "1" ⟨"active", 6, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 8, []⟩ .leaf)) "4" ⟨"active", 7, []⟩ (.node (.node .leaf "5" ⟨"active", 3, []⟩ .leaf) "6" ⟨"active", 1, []⟩ (.node .leaf "7" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 4", "1", 6⟩, ⟨"§ 1, stk. 6", "1", 1⟩, ⟨"§ 3, stk. 3", "5", 1⟩, ⟨"§ 3, stk. 3", "3", 8⟩, ⟨"§ 3, stk. 8", "3", 1⟩, ⟨"§ 4, stk. 3", "4", 2⟩, ⟨"§ 4, stk. 4", "3", 1⟩, ⟨"§ 4, stk. 4", "3", 5⟩, ⟨"§ 4, stk. 4", "4", 2⟩, ⟨"§ 4, stk. 5", "3", 8⟩, ⟨"§ 4, stk. 5", "4", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260098805
