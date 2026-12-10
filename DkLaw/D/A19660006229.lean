import DkLaw.Basic

namespace DkLaw.D.A19660006229
open DkLaw

def law : Law :=
  ⟨"A19660006229", "/eli/lta/1966/62", "LBKH",
   "Bekendtgørelse af Loven af 1926 om ændring i amtstueforordningen af 8. juli 1840.", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ (.node .leaf "7" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "7", 0⟩, ⟨"§ 3", "2", 0⟩, ⟨"§ 7", "1", 0⟩, ⟨"§ 7", "3", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A19660006229
