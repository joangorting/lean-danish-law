import DkLaw.Basic

namespace DkLaw.D.B20090112905
open DkLaw

def law : Law :=
  ⟨"B20090112905", "/eli/lta/2009/1129", "BEKH",
   "Bekendtgørelse om overdragelse og tilbagelevering af visse tilladelser til at anvende radiofrekvenser", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20090112905
