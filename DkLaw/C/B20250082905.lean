import DkLaw.Basic
import DkLaw.D.A20260047029

namespace DkLaw.C.B20250082905
open DkLaw

def extRefs_A20260047029_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260047029", "6", 4⟩, ⟨"§ 5, stk. 1", "A20260047029", "6", 2⟩, ⟨"Indledning (hjemmel)", "A20260047029", "6", 4⟩]
def expectedExtFaults_A20260047029_0 : List ParaFault := []
theorem ext_verified_A20260047029_0 : checkExtParaRefsTo DkLaw.D.A20260047029.law extRefs_A20260047029_0 = expectedExtFaults_A20260047029_0 := by decide +kernel

end DkLaw.C.B20250082905
