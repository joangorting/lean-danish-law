import DkLaw.Basic
import DkLaw.D.A20200088130

namespace DkLaw.C.B20200094005
open DkLaw

def extRefs_A20200088130_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20200088130", "7", 5⟩, ⟨"Indledning (hjemmel)", "A20200088130", "8", 2⟩]
def expectedExtFaults_A20200088130_0 : List ParaFault := []
theorem ext_verified_A20200088130_0 : checkExtParaRefsTo DkLaw.D.A20200088130.law extRefs_A20200088130_0 = expectedExtFaults_A20200088130_0 := by decide +kernel

end DkLaw.C.B20200094005
