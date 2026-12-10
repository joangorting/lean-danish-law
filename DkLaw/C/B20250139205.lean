import DkLaw.Basic
import DkLaw.D.A20240144630

namespace DkLaw.C.B20250139205
open DkLaw

def extRefs_A20240144630_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240144630", "3", 0⟩]
def expectedExtFaults_A20240144630_0 : List ParaFault := []
theorem ext_verified_A20240144630_0 : checkExtParaRefsTo DkLaw.D.A20240144630.law extRefs_A20240144630_0 = expectedExtFaults_A20240144630_0 := by decide +kernel

end DkLaw.C.B20250139205
