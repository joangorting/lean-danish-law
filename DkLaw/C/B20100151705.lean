import DkLaw.Basic
import DkLaw.D.A20260068129

namespace DkLaw.C.B20100151705
open DkLaw

def extRefs_A20260068129_0 : List ExtParaRef := [⟨"§ 1", "A20260068129", "7 a", 0⟩, ⟨"§ 1", "A20260068129", "4", 1⟩, ⟨"Indledning (hjemmel)", "A20260068129", "7 b", 2⟩]
def expectedExtFaults_A20260068129_0 : List ParaFault := []
theorem ext_verified_A20260068129_0 : checkExtParaRefsTo DkLaw.D.A20260068129.law extRefs_A20260068129_0 = expectedExtFaults_A20260068129_0 := by decide +kernel

end DkLaw.C.B20100151705
