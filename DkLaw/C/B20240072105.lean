import DkLaw.Basic
import DkLaw.D.A20160117829

namespace DkLaw.C.B20240072105
open DkLaw

def extRefs_A20160117829_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20160117829", "4 f", 0⟩, ⟨"Indledning (hjemmel)", "A20160117829", "30", 2⟩]
def expectedExtFaults_A20160117829_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20160117829 § 4 f", "missing_para"⟩]
theorem ext_verified_A20160117829_0 : checkExtParaRefsTo DkLaw.D.A20160117829.law extRefs_A20160117829_0 = expectedExtFaults_A20160117829_0 := by decide +kernel

end DkLaw.C.B20240072105
