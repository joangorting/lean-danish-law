import DkLaw.Basic

namespace DkLaw.D.B20060078205
open DkLaw

def law : Law :=
  ⟨"B20060078205", "/eli/lta/2006/782", "BEKH",
   "Bekendtgørelse om overtagelse af aktiver og passiver, rettigheder og pligter samt ansatte i regionale sociale tilbud og i regionale almene ældreboliger m.v., herunder regler om fordeling af pensionsfo", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node .leaf "4" ⟨"active", 3, []⟩ .leaf)) "5" ⟨"active", 3, []⟩ (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node .leaf "8" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "2", 1⟩, ⟨"§ 3, stk. 2", "2", 1⟩, ⟨"§ 4, stk. 3", "2", 0⟩, ⟨"§ 5, stk. 1", "2", 1⟩, ⟨"§ 5, stk. 1", "2", 2⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 5, stk. 3", "5", 2⟩, ⟨"§ 6", "2", 1⟩, ⟨"§ 6", "3", 1⟩, ⟨"§ 6", "3", 2⟩, ⟨"§ 6", "2", 2⟩, ⟨"§ 6", "5", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20060078205
