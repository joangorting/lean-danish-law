import DkLaw.Basic

namespace DkLaw.D.B20190098505
open DkLaw

def law : Law :=
  ⟨"B20190098505", "/eli/lta/2019/985", "BEKH",
   "Bekendtgørelse om henlæggelse til Miljøstyrelsen, Arbejdstilsynet og Søfartsstyrelsen af opgaver og tilsyn vedrørende Europa-Parlamentets og Rådets forordning (EF) nr. 1907/2006 om registrering, vurde", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 6, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "1", 0⟩, ⟨"§ 2, stk. 5", "2", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20190098505
