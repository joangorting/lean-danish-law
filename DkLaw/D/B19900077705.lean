import DkLaw.Basic

namespace DkLaw.D.B19900077705
open DkLaw

def law : Law :=
  ⟨"B19900077705", "/eli/lta/1990/777", "BEKH",
   "Bekendtgørelse om udvidelse af den kommunale tjenestemandsrets kompetence", "",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "1", 1⟩, ⟨"§ 3", "1", 1⟩, ⟨"§ 4", "1", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19900077705
