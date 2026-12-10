import DkLaw.Basic
import DkLaw.D.A20260064129

namespace DkLaw.C.B20230055205
open DkLaw

def extRefs_A20260064129_0 : List ExtParaRef := [⟨"§ 1", "A20260064129", "117 a", 1⟩, ⟨"§ 2", "A20260064129", "117 a", 0⟩, ⟨"§ 3, stk. 1", "A20260064129", "117 a", 0⟩, ⟨"§ 3, stk. 1", "A20260064129", "112", 0⟩, ⟨"§ 3, stk. 1", "A20260064129", "116", 0⟩, ⟨"Indledning (hjemmel)", "A20260064129", "117 a", 2⟩]
def expectedExtFaults_A20260064129_0 : List ParaFault := []
theorem ext_verified_A20260064129_0 : checkExtParaRefsTo DkLaw.D.A20260064129.law extRefs_A20260064129_0 = expectedExtFaults_A20260064129_0 := by decide +kernel

end DkLaw.C.B20230055205
