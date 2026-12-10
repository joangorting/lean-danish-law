import DkLaw.Basic
import DkLaw.D.A20260047029

namespace DkLaw.C.B20200028305
open DkLaw

def extRefs_A20260047029_0 : List ExtParaRef := [⟨"§ 1", "A20260047029", "5 d", 0⟩, ⟨"§ 1", "A20260047029", "48", 2⟩, ⟨"§ 3, stk. 1", "A20260047029", "5 d", 0⟩, ⟨"§ 6", "A20260047029", "5 d", 0⟩, ⟨"§ 7, stk. 2", "A20260047029", "5 d", 0⟩, ⟨"Indledning (hjemmel)", "A20260047029", "5 d", 2⟩, ⟨"Indledning (hjemmel)", "A20260047029", "49 a", 0⟩]
def expectedExtFaults_A20260047029_0 : List ParaFault := []
theorem ext_verified_A20260047029_0 : checkExtParaRefsTo DkLaw.D.A20260047029.law extRefs_A20260047029_0 = expectedExtFaults_A20260047029_0 := by decide +kernel

end DkLaw.C.B20200028305
