import DkLaw.Basic
import DkLaw.D.A20070053630

namespace DkLaw.C.B20090010405
open DkLaw

def extRefs_A20070053630_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20070053630", "13", 2⟩]
def expectedExtFaults_A20070053630_0 : List ParaFault := []
theorem ext_verified_A20070053630_0 : checkExtParaRefsTo DkLaw.D.A20070053630.law extRefs_A20070053630_0 = expectedExtFaults_A20070053630_0 := by decide +kernel

end DkLaw.C.B20090010405
