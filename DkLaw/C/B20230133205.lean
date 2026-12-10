import DkLaw.Basic
import DkLaw.D.A20050039530

namespace DkLaw.C.B20230133205
open DkLaw

def extRefs_A20050039530_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20050039530", "6", 0⟩, ⟨"Indledning (hjemmel)", "A20050039530", "9", 0⟩]
def expectedExtFaults_A20050039530_0 : List ParaFault := []
theorem ext_verified_A20050039530_0 : checkExtParaRefsTo DkLaw.D.A20050039530.law extRefs_A20050039530_0 = expectedExtFaults_A20050039530_0 := by decide +kernel

end DkLaw.C.B20230133205
