import DkLaw.Basic
import DkLaw.D.A19680022530

namespace DkLaw.C.B20100114505
open DkLaw

def extRefs_A19680022530_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A19680022530", "4", 0⟩]
def expectedExtFaults_A19680022530_0 : List ParaFault := []
theorem ext_verified_A19680022530_0 : checkExtParaRefsTo DkLaw.D.A19680022530.law extRefs_A19680022530_0 = expectedExtFaults_A19680022530_0 := by decide +kernel

end DkLaw.C.B20100114505
