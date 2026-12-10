import DkLaw.Basic
import DkLaw.D.A20160117829

namespace DkLaw.C.B20230167005
open DkLaw

def extRefs_A20160117829_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20160117829", "6 e", 0⟩]
def expectedExtFaults_A20160117829_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20160117829 § 6 e", "missing_para"⟩]
theorem ext_verified_A20160117829_0 : checkExtParaRefsTo DkLaw.D.A20160117829.law extRefs_A20160117829_0 = expectedExtFaults_A20160117829_0 := by decide +kernel

end DkLaw.C.B20230167005
