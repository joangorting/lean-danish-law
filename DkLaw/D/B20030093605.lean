import DkLaw.Basic

namespace DkLaw.D.B20030093605
open DkLaw

def law : Law :=
  ⟨"B20030093605", "/eli/lta/2003/936", "BEKH",
   "Bekendtgørelse om a conto overførsel og endelig afregning af Særlig Pensionsopsparing fra de statslige told- og skattemyndigheder til Arbejdsmarkedets Tillægspension", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "1", 0⟩, ⟨"§ 3", "1", 0⟩, ⟨"§ 3", "2", 0⟩, ⟨"§ 4", "3", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20030093605
