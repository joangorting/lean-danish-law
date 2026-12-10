import DkLaw.Basic
import DkLaw.D.A20260068129

namespace DkLaw.C.B20210019605
open DkLaw

def extRefs_A20260068129_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260068129", "7 c", 5⟩]
def expectedExtFaults_A20260068129_0 : List ParaFault := []
theorem ext_verified_A20260068129_0 : checkExtParaRefsTo DkLaw.D.A20260068129.law extRefs_A20260068129_0 = expectedExtFaults_A20260068129_0 := by decide +kernel

end DkLaw.C.B20210019605
