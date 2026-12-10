import DkLaw.Basic
import DkLaw.D.A20260095329

namespace DkLaw.C.B20260078205
open DkLaw

def extRefs_A20260095329_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260095329", "9 i", 16⟩]
def expectedExtFaults_A20260095329_0 : List ParaFault := []
theorem ext_verified_A20260095329_0 : checkExtParaRefsTo DkLaw.D.A20260095329.law extRefs_A20260095329_0 = expectedExtFaults_A20260095329_0 := by decide +kernel

end DkLaw.C.B20260078205
