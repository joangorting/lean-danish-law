import DkLaw.Basic
import DkLaw.D.A20230069129

namespace DkLaw.C.B20160094805
open DkLaw

def extRefs_A20230069129_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20230069129", "4", 0⟩, ⟨"§ 1, stk. 1", "A20230069129", "5", 0⟩, ⟨"§ 3, stk. 1", "A20230069129", "16", 0⟩, ⟨"Indledning (hjemmel)", "A20230069129", "27", 3⟩]
def expectedExtFaults_A20230069129_0 : List ParaFault := []
theorem ext_verified_A20230069129_0 : checkExtParaRefsTo DkLaw.D.A20230069129.law extRefs_A20230069129_0 = expectedExtFaults_A20230069129_0 := by decide +kernel

end DkLaw.C.B20160094805
