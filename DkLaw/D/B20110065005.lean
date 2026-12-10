import DkLaw.Basic

namespace DkLaw.D.B20110065005
open DkLaw

def law : Law :=
  ⟨"B20110065005", "/eli/lta/2011/650", "BEKH",
   "Bekendtgørelse om delegation til Arbejdstilsynet af opgaver efter lov om miljøbeskyttelse vedrørende pesticidudbringningsmaskiner i henhold til Europaparlamentets og Rådets direktiv 2009/127/EF", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3", "2", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20110065005
