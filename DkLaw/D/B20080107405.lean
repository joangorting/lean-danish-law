import DkLaw.Basic

namespace DkLaw.D.B20080107405
open DkLaw

def law : Law :=
  ⟨"B20080107405", "/eli/lta/2008/1074", "BEKH",
   "Bekendtgørelse om regnskab og revision for tilskudsmodtagere, som modtager tilskud fra Kulturministeriet i henhold til finansloven.", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 6, []⟩ .leaf) "14" ⟨"active", 1, []⟩ (.node .leaf "2" ⟨"active", 1, []⟩ .leaf))) "3" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 5, []⟩ .leaf) "5" ⟨"active", 1, []⟩ (.node .leaf "6" ⟨"active", 2, []⟩ .leaf)) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 5, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "13", 0⟩, ⟨"§ 7, stk. 1", "8", 0⟩, ⟨"§ 7, stk. 1", "13", 0⟩, ⟨"§ 9, stk. 3", "2", 0⟩, ⟨"§ 9, stk. 3", "5", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20080107405
