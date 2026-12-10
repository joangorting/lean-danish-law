import DkLaw.Basic
import DkLaw.D.A20090099529

namespace DkLaw.C.B20100141805
open DkLaw

def extRefs_A20090099529_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20090099529", "49", 3⟩]
def expectedExtFaults_A20090099529_0 : List ParaFault := []
theorem ext_verified_A20090099529_0 : checkExtParaRefsTo DkLaw.D.A20090099529.law extRefs_A20090099529_0 = expectedExtFaults_A20090099529_0 := by decide +kernel

end DkLaw.C.B20100141805
