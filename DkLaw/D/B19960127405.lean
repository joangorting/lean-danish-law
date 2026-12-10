import DkLaw.Basic

namespace DkLaw.D.B19960127405
open DkLaw

def law : Law :=
  ⟨"B19960127405", "/eli/lta/1996/1274", "BEKH",
   "Bekendtgørelse om udvidelse af den retlige beskyttelse af halvlederprodukters topografi til også at omfatte personer fra visse lande og territorier(* 1)", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 3, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "1", 0⟩, ⟨"§ 3, stk. 3", "1", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19960127405
