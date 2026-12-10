import DkLaw.Basic

namespace DkLaw.D.B20020006305
open DkLaw

def law : Law :=
  ⟨"B20020006305", "/eli/lta/2002/63", "BEKH",
   "Bekendtgørelse om forbud mod adgang til og ophold på Flådestation Korsør, Flådestation Frederikshavn, Marinestation København og Marinestation Slipshavn", "",
   (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3", "1", 1⟩, ⟨"§ 3", "1", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20020006305
