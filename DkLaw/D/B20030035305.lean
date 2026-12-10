import DkLaw.Basic

namespace DkLaw.D.B20030035305
open DkLaw

def law : Law :=
  ⟨"B20030035305", "/eli/lta/2003/353", "BEKH",
   "Bekendtgørelse om løn- og andre ansættelsesvilkår for ledere og lærere ved undervisning mv. efter lov om støtte til folkeoplysende voksenundervisning (folkeoplysningsloven)", "Folkeoplysningscirkulæret",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 3, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 5, []⟩ .leaf)) "3" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 7, []⟩ .leaf) "5" ⟨"active", 1, []⟩ (.node .leaf "6" ⟨"active", 1, []⟩ .leaf)) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 4, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "4", 0⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 4, stk. 7", "4", 0⟩, ⟨"§ 4, stk. 7", "11", 0⟩, ⟨"§ 4, stk. 7", "5", 0⟩, ⟨"§ 9, stk. 3", "9", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20030035305
