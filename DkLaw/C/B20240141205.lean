import DkLaw.Basic
import DkLaw.D.A20260064129

namespace DkLaw.C.B20240141205
open DkLaw

def extRefs_A20260064129_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260064129", "124 a", 0⟩, ⟨"§ 1, stk. 1", "A20260064129", "136 b", 0⟩, ⟨"§ 1, stk. 1", "A20260064129", "136 e", 0⟩, ⟨"§ 1, stk. 3", "A20260064129", "128 b", 1⟩, ⟨"§ 2, stk. 1", "A20260064129", "124", 0⟩, ⟨"§ 2, stk. 1", "A20260064129", "128 b", 2⟩, ⟨"§ 2, stk. 1", "A20260064129", "136 e", 1⟩, ⟨"§ 2, stk. 1", "A20260064129", "128 b", 1⟩, ⟨"§ 2, stk. 2", "A20260064129", "136 e", 1⟩, ⟨"§ 7, stk. 1", "A20260064129", "128 b", 2⟩, ⟨"§ 7, stk. 1", "A20260064129", "136 e", 1⟩, ⟨"§ 7, stk. 2", "A20260064129", "136 e", 1⟩, ⟨"Indledning (hjemmel)", "A20260064129", "128 a", 1⟩, ⟨"Indledning (hjemmel)", "A20260064129", "128 a", 2⟩]
def expectedExtFaults_A20260064129_0 : List ParaFault := []
theorem ext_verified_A20260064129_0 : checkExtParaRefsTo DkLaw.D.A20260064129.law extRefs_A20260064129_0 = expectedExtFaults_A20260064129_0 := by decide +kernel

end DkLaw.C.B20240141205
