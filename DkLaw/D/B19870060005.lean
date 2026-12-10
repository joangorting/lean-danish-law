import DkLaw.Basic

namespace DkLaw.D.B19870060005
open DkLaw

def law : Law :=
  ⟨"B19870060005", "/eli/lta/1987/600", "BEKH",
   "Bekendtgørelse om mærkning af genanvendelsesemballager", "",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 2, []⟩ (.node .leaf "7" ⟨"active", 3, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "3", 0⟩, ⟨"§ 3, stk. 1", "1", 0⟩, ⟨"§ 4", "2", 0⟩, ⟨"§ 5", "1", 2⟩, ⟨"§ 6, stk. 1", "1", 0⟩, ⟨"§ 6, stk. 1", "3", 0⟩, ⟨"§ 6, stk. 1", "4", 0⟩, ⟨"§ 7, stk. 2", "1", 2⟩, ⟨"§ 7, stk. 3", "1", 0⟩, ⟨"§ 7, stk. 3", "3", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19870060005
