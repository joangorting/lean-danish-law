import DkLaw.Basic
import DkLaw.D.A20260064129

namespace DkLaw.C.B20130138905
open DkLaw

def extRefs_A20260064129_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260064129", "116", 1⟩, ⟨"§ 1, stk. 1", "A20260064129", "116", 2⟩, ⟨"§ 3, stk. 1", "A20260064129", "116", 4⟩, ⟨"Indledning (hjemmel)", "A20260064129", "116", 6⟩]
def expectedExtFaults_A20260064129_0 : List ParaFault := []
theorem ext_verified_A20260064129_0 : checkExtParaRefsTo DkLaw.D.A20260064129.law extRefs_A20260064129_0 = expectedExtFaults_A20260064129_0 := by decide +kernel

end DkLaw.C.B20130138905
