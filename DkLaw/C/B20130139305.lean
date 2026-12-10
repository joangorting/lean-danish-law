import DkLaw.Basic
import DkLaw.D.A20140006929

namespace DkLaw.C.B20130139305
open DkLaw

def extRefs_A20140006929_0 : List ExtParaRef := [⟨"§ 10", "A20140006929", "20", 0⟩, ⟨"§ 11", "A20140006929", "20", 0⟩, ⟨"§ 25, stk. 1", "A20140006929", "11", 0⟩, ⟨"Indledning (hjemmel)", "A20140006929", "4", 2⟩, ⟨"Indledning (hjemmel)", "A20140006929", "11", 2⟩, ⟨"Indledning (hjemmel)", "A20140006929", "20", 0⟩, ⟨"Indledning (hjemmel)", "A20140006929", "24", 6⟩]
def expectedExtFaults_A20140006929_0 : List ParaFault := []
theorem ext_verified_A20140006929_0 : checkExtParaRefsTo DkLaw.D.A20140006929.law extRefs_A20140006929_0 = expectedExtFaults_A20140006929_0 := by decide +kernel

end DkLaw.C.B20130139305
