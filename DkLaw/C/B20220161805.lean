import DkLaw.Basic
import DkLaw.D.A20240069129

namespace DkLaw.C.B20220161805
open DkLaw

def extRefs_A20240069129_0 : List ExtParaRef := [⟨"§ 4", "A20240069129", "9", 1⟩, ⟨"§ 6, stk. 2", "A20240069129", "4", 1⟩, ⟨"§ 6, stk. 2", "A20240069129", "8", 1⟩, ⟨"Indledning (hjemmel)", "A20240069129", "8", 2⟩, ⟨"Indledning (hjemmel)", "A20240069129", "8 a", 3⟩]
def expectedExtFaults_A20240069129_0 : List ParaFault := []
theorem ext_verified_A20240069129_0 : checkExtParaRefsTo DkLaw.D.A20240069129.law extRefs_A20240069129_0 = expectedExtFaults_A20240069129_0 := by decide +kernel

end DkLaw.C.B20220161805
