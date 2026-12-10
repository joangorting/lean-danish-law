import DkLaw.Basic

namespace DkLaw.D.B19940083405
open DkLaw

def law : Law :=
  ⟨"B19940083405", "/eli/lta/1994/834", "BEKH",
   "Bekendtgørelse om dækning af udgifter til sygebehandling og optræning samt proteser m.m. efter lov om forsikring mod følger af arbejdsskade", "",
   (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 2, []⟩ (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "2", 0⟩, ⟨"§ 3, stk. 2", "2", 0⟩, ⟨"§ 4, stk. 2", "3", 0⟩, ⟨"§ 5", "4", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19940083405
