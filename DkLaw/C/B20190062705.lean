import DkLaw.Basic
import DkLaw.D.A20260068129

namespace DkLaw.C.B20190062705
open DkLaw

def extRefs_A20260068129_0 : List ExtParaRef := [⟨"§ 2, stk. 2", "A20260068129", "7 b", 0⟩, ⟨"§ 2, stk. 2", "A20260068129", "7 a", 2⟩, ⟨"§ 3", "A20260068129", "4", 0⟩, ⟨"§ 3", "A20260068129", "7 a", 3⟩, ⟨"§ 3", "A20260068129", "7 a", 1⟩, ⟨"§ 3", "A20260068129", "7 a", 2⟩, ⟨"§ 17, stk. 1", "A20260068129", "7 a", 0⟩, ⟨"Indledning (hjemmel)", "A20260068129", "10 b", 0⟩]
def expectedExtFaults_A20260068129_0 : List ParaFault := []
theorem ext_verified_A20260068129_0 : checkExtParaRefsTo DkLaw.D.A20260068129.law extRefs_A20260068129_0 = expectedExtFaults_A20260068129_0 := by decide +kernel

end DkLaw.C.B20190062705
