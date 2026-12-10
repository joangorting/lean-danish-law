import DkLaw.Basic

namespace DkLaw.D.B20010011805
open DkLaw

def law : Law :=
  ⟨"B20010011805", "/eli/lta/2001/118", "BEKH",
   "Bekendtgørelse om beregning af den afgiftspligtige vægt for produkter, der indeholder visse industrielle drivhusgasser", "",
   (.node (.node .leaf "1" ⟨"active", 6, []⟩ .leaf) "2" ⟨"active", 3, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 3", "18", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 2, stk. 3", "§ 18", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20010011805
