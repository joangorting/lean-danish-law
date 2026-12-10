import DkLaw.Basic
import DkLaw.D.A20260066329

namespace DkLaw.C.B20150130305
open DkLaw

def extRefs_A20260066329_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260066329", "40", 0⟩]
def expectedExtFaults_A20260066329_0 : List ParaFault := []
theorem ext_verified_A20260066329_0 : checkExtParaRefsTo DkLaw.D.A20260066329.law extRefs_A20260066329_0 = expectedExtFaults_A20260066329_0 := by decide +kernel

end DkLaw.C.B20150130305
