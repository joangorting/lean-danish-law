import DkLaw.Basic
import DkLaw.D.A20260068129

namespace DkLaw.C.B20170013405
open DkLaw

def extRefs_A20260068129_0 : List ExtParaRef := [⟨"§ 1", "A20260068129", "8 a", 0⟩, ⟨"§ 3", "A20260068129", "8 b", 1⟩, ⟨"§ 6, stk. 1", "A20260068129", "8 b", 2⟩, ⟨"Indledning (hjemmel)", "A20260068129", "8 b", 3⟩]
def expectedExtFaults_A20260068129_0 : List ParaFault := []
theorem ext_verified_A20260068129_0 : checkExtParaRefsTo DkLaw.D.A20260068129.law extRefs_A20260068129_0 = expectedExtFaults_A20260068129_0 := by decide +kernel

end DkLaw.C.B20170013405
