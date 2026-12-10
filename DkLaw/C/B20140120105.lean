import DkLaw.Basic
import DkLaw.D.A20230105129

namespace DkLaw.C.B20140120105
open DkLaw

def extRefs_A20230105129_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20230105129", "22", 0⟩]
def expectedExtFaults_A20230105129_0 : List ParaFault := []
theorem ext_verified_A20230105129_0 : checkExtParaRefsTo DkLaw.D.A20230105129.law extRefs_A20230105129_0 = expectedExtFaults_A20230105129_0 := by decide +kernel

end DkLaw.C.B20140120105
