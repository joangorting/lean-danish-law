import DkLaw.Basic
import DkLaw.D.A20240108829

namespace DkLaw.C.B20260115205
open DkLaw

def extRefs_A20240108829_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240108829", "2 a", 8⟩]
def expectedExtFaults_A20240108829_0 : List ParaFault := []
theorem ext_verified_A20240108829_0 : checkExtParaRefsTo DkLaw.D.A20240108829.law extRefs_A20240108829_0 = expectedExtFaults_A20240108829_0 := by decide +kernel

end DkLaw.C.B20260115205
