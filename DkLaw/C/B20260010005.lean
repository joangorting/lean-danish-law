import DkLaw.Basic
import DkLaw.D.A20240025429

namespace DkLaw.C.B20260010005
open DkLaw

def extRefs_A20240025429_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240025429", "52 a", 1⟩]
def expectedExtFaults_A20240025429_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20240025429 § 52 a", "missing_para"⟩]
theorem ext_verified_A20240025429_0 : checkExtParaRefsTo DkLaw.D.A20240025429.law extRefs_A20240025429_0 = expectedExtFaults_A20240025429_0 := by decide +kernel

end DkLaw.C.B20260010005
