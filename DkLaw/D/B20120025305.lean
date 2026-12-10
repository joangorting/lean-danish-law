import DkLaw.Basic

namespace DkLaw.D.B20120025305
open DkLaw

def law : Law :=
  ⟨"B20120025305", "/eli/lta/2012/253", "BEKH",
   "Bekendtgørelse om ansættelse af videnskabeligt personale ved sektorforskningsinstitutioner", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node (.node .leaf "3" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "7", 0⟩, ⟨"§ 3, stk. 1", "9", 0⟩, ⟨"§ 8", "4", 0⟩, ⟨"§ 9", "4", 0⟩, ⟨"§ 10, stk. 3", "4", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20120025305
