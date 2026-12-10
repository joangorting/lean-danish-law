import DkLaw.Basic

namespace DkLaw.D.B19940023805
open DkLaw

def law : Law :=
  ⟨"B19940023805", "/eli/lta/1994/238", "BEKH",
   "Bekendtgørelse om ændring af reglerne om konsumption i patentloven, varemærkeloven og lov om beskyttelse af halvlederprodukters udformning (topografi)", "",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "6", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 2", "§ 6", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19940023805
