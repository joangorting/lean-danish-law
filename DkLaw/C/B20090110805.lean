import DkLaw.Basic
import DkLaw.D.A20260045329

namespace DkLaw.C.B20090110805
open DkLaw

def extRefs_A20260045329_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260045329", "12", 6⟩]
def expectedExtFaults_A20260045329_0 : List ParaFault := []
theorem ext_verified_A20260045329_0 : checkExtParaRefsTo DkLaw.D.A20260045329.law extRefs_A20260045329_0 = expectedExtFaults_A20260045329_0 := by decide +kernel

end DkLaw.C.B20090110805
