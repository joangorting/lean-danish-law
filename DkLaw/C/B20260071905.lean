import DkLaw.Basic
import DkLaw.D.A20260064129

namespace DkLaw.C.B20260071905
open DkLaw

def extRefs_A20260064129_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260064129", "85 a", 3⟩, ⟨"§ 1, stk. 2", "A20260064129", "85 a", 3⟩, ⟨"§ 1, stk. 2", "A20260064129", "104", 0⟩, ⟨"§ 1, stk. 2", "A20260064129", "110", 0⟩, ⟨"§ 1, stk. 2", "A20260064129", "79", 0⟩, ⟨"§ 3", "A20260064129", "107", 0⟩, ⟨"§ 3", "A20260064129", "108", 0⟩, ⟨"§ 3", "A20260064129", "85 a", 0⟩, ⟨"§ 4, stk. 2", "A20260064129", "85 a", 1⟩, ⟨"Indledning (hjemmel)", "A20260064129", "85 a", 5⟩]
def expectedExtFaults_A20260064129_0 : List ParaFault := []
theorem ext_verified_A20260064129_0 : checkExtParaRefsTo DkLaw.D.A20260064129.law extRefs_A20260064129_0 = expectedExtFaults_A20260064129_0 := by decide +kernel

end DkLaw.C.B20260071905
