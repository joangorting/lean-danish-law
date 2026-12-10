import DkLaw.Basic
import DkLaw.D.A20240145230

namespace DkLaw.C.B20260035105
open DkLaw

def extRefs_A20240145230_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240145230", "4", 2⟩]
def expectedExtFaults_A20240145230_0 : List ParaFault := []
theorem ext_verified_A20240145230_0 : checkExtParaRefsTo DkLaw.D.A20240145230.law extRefs_A20240145230_0 = expectedExtFaults_A20240145230_0 := by decide +kernel

end DkLaw.C.B20260035105
