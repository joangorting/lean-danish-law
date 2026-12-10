import DkLaw.Basic
import DkLaw.D.A20240113329

namespace DkLaw.C.B20090124405
open DkLaw

def extRefs_A20240113329_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240113329", "10", 1⟩, ⟨"Indledning (hjemmel)", "A20240113329", "15", 1⟩]
def expectedExtFaults_A20240113329_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20240113329 § 15", "repealed_para"⟩]
theorem ext_verified_A20240113329_0 : checkExtParaRefsTo DkLaw.D.A20240113329.law extRefs_A20240113329_0 = expectedExtFaults_A20240113329_0 := by decide +kernel

end DkLaw.C.B20090124405
