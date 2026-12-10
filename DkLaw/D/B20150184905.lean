import DkLaw.Basic

namespace DkLaw.D.B20150184905
open DkLaw

def law : Law :=
  ⟨"B20150184905", "/eli/lta/2015/1849", "BEKH",
   "Bekendtgørelse om overgangsbestemmelser ved anvendelse af visse‌‌ bestemmelser i ‌årsregnskabsloven, som disse er ændret ved lov nr. 738 af 1. juni 2015 om ændring af årsregnskabsloven og forskellige ", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ (.node .leaf "7" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 6", "1", 0⟩, ⟨"§ 6", "5", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20150184905
