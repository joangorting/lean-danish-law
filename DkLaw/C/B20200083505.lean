import DkLaw.Basic
import DkLaw.D.A20240141929

namespace DkLaw.C.B20200083505
open DkLaw

def extRefs_A20240141929_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20240141929", "7 a", 1⟩, ⟨"§ 1, stk. 1", "A20240141929", "7 a", 2⟩, ⟨"§ 1, stk. 1", "A20240141929", "7 d", 1⟩, ⟨"§ 1, stk. 1", "A20240141929", "7 a", 8⟩, ⟨"§ 1, stk. 3", "A20240141929", "7 d", 1⟩, ⟨"§ 1, stk. 4", "A20240141929", "7 a", 1⟩, ⟨"§ 1, stk. 4", "A20240141929", "7 a", 2⟩, ⟨"Indledning (hjemmel)", "A20240141929", "7 a", 9⟩]
def expectedExtFaults_A20240141929_0 : List ParaFault := []
theorem ext_verified_A20240141929_0 : checkExtParaRefsTo DkLaw.D.A20240141929.law extRefs_A20240141929_0 = expectedExtFaults_A20240141929_0 := by decide +kernel

end DkLaw.C.B20200083505
