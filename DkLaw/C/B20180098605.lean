import DkLaw.Basic
import DkLaw.D.A20260068129

namespace DkLaw.C.B20180098605
open DkLaw

def extRefs_A20260068129_0 : List ExtParaRef := [⟨"§ 1", "A20260068129", "7 f", 3⟩, ⟨"§ 2, stk. 1", "A20260068129", "7 f", 3⟩, ⟨"§ 2, stk. 1", "A20260068129", "7 f", 1⟩, ⟨"§ 2, stk. 1", "A20260068129", "7 f", 2⟩, ⟨"Indledning (hjemmel)", "A20260068129", "7 f", 5⟩]
def expectedExtFaults_A20260068129_0 : List ParaFault := []
theorem ext_verified_A20260068129_0 : checkExtParaRefsTo DkLaw.D.A20260068129.law extRefs_A20260068129_0 = expectedExtFaults_A20260068129_0 := by decide +kernel

end DkLaw.C.B20180098605
