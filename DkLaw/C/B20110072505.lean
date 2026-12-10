import DkLaw.Basic
import DkLaw.D.A20240015129

namespace DkLaw.C.B20110072505
open DkLaw

def extRefs_A20240015129_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240015129", "18", 0⟩, ⟨"Indledning (hjemmel)", "A20240015129", "29", 0⟩]
def expectedExtFaults_A20240015129_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20240015129 § 18", "repealed_para"⟩]
theorem ext_verified_A20240015129_0 : checkExtParaRefsTo DkLaw.D.A20240015129.law extRefs_A20240015129_0 = expectedExtFaults_A20240015129_0 := by decide +kernel

end DkLaw.C.B20110072505
