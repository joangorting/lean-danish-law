import DkLaw.Basic
import DkLaw.D.A20070053630

namespace DkLaw.C.B20100094605
open DkLaw

def extRefs_A20070053630_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20070053630", "9", 0⟩]
def expectedExtFaults_A20070053630_0 : List ParaFault := []
theorem ext_verified_A20070053630_0 : checkExtParaRefsTo DkLaw.D.A20070053630.law extRefs_A20070053630_0 = expectedExtFaults_A20070053630_0 := by decide +kernel

end DkLaw.C.B20100094605
