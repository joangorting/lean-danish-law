import DkLaw.Basic

namespace DkLaw.D.B19670017905
open DkLaw

def law : Law :=
  ⟨"B19670017905", "/eli/lta/1967/179", "BEKH",
   "Bekendtgørelse om regler for omsætning af rente til kapitalbeløb i henhold til lov om forsikring mod følger af ulykkestilfælde", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 3, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "1", 0⟩, ⟨"§ 2, stk. 2", "1", 0⟩, ⟨"§ 2, stk. 3", "1", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19670017905
