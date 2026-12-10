import DkLaw.Basic
import DkLaw.D.A19860032530

namespace DkLaw.C.B19960007005
open DkLaw

def extRefs_A19860032530_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A19860032530", "3", 1⟩, ⟨"§ 1, stk. 2", "A19860032530", "6", 2⟩, ⟨"§ 1, stk. 3", "A19860032530", "6", 2⟩, ⟨"§ 1, stk. 4", "A19860032530", "11", 0⟩]
def expectedExtFaults_A19860032530_0 : List ParaFault := []
theorem ext_verified_A19860032530_0 : checkExtParaRefsTo DkLaw.D.A19860032530.law extRefs_A19860032530_0 = expectedExtFaults_A19860032530_0 := by decide +kernel

end DkLaw.C.B19960007005
