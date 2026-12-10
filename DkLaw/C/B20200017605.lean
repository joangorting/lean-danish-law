import DkLaw.Basic
import DkLaw.D.A20260038129

namespace DkLaw.C.B20200017605
open DkLaw

def extRefs_A20260038129_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260038129", "66 p", 2⟩, ⟨"§ 1, stk. 1", "A20260038129", "18", 0⟩, ⟨"§ 1, stk. 3", "A20260038129", "66 q", 0⟩, ⟨"§ 4, stk. 1", "A20260038129", "66 q", 2⟩, ⟨"Indledning (hjemmel)", "A20260038129", "66 p", 3⟩]
def expectedExtFaults_A20260038129_0 : List ParaFault := []
theorem ext_verified_A20260038129_0 : checkExtParaRefsTo DkLaw.D.A20260038129.law extRefs_A20260038129_0 = expectedExtFaults_A20260038129_0 := by decide +kernel

end DkLaw.C.B20200017605
