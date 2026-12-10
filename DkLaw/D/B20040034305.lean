import DkLaw.Basic

namespace DkLaw.D.B20040034305
open DkLaw

def law : Law :=
  ⟨"B20040034305", "/eli/lta/2004/343", "BEKH",
   "Bekendtgørelse om bevaring og kassation af arkivalier inden for Plantedirektoratets område", "",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 5, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3", "2", 1⟩, ⟨"§ 3", "2", 2⟩, ⟨"§ 3", "2", 3⟩, ⟨"§ 3", "2", 4⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20040034305
