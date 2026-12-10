import DkLaw.Basic
import DkLaw.D.A20260047029

namespace DkLaw.C.B20250085705
open DkLaw

def extRefs_A20260047029_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260047029", "30", 1⟩, ⟨"§ 1, stk. 1", "A20260047029", "30", 2⟩, ⟨"§ 1, stk. 2", "A20260047029", "30", 0⟩, ⟨"§ 2, stk. 1", "A20260047029", "30", 2⟩, ⟨"§ 2, stk. 1", "A20260047029", "33", 1⟩, ⟨"§ 2, stk. 2", "A20260047029", "30", 6⟩, ⟨"§ 2, stk. 3", "A20260047029", "30", 6⟩, ⟨"§ 2, stk. 4", "A20260047029", "33", 0⟩, ⟨"§ 3, stk. 1", "A20260047029", "30", 2⟩, ⟨"§ 3, stk. 1", "A20260047029", "33", 1⟩, ⟨"§ 4, stk. 1", "A20260047029", "32", 1⟩, ⟨"§ 5", "A20260047029", "32", 0⟩, ⟨"§ 9, stk. 4", "A20260047029", "52 b", 0⟩, ⟨"Indledning (hjemmel)", "A20260047029", "30", 1⟩, ⟨"Indledning (hjemmel)", "A20260047029", "30", 3⟩, ⟨"Indledning (hjemmel)", "A20260047029", "30", 5⟩, ⟨"Indledning (hjemmel)", "A20260047029", "52 b", 0⟩]
def expectedExtFaults_A20260047029_0 : List ParaFault := []
theorem ext_verified_A20260047029_0 : checkExtParaRefsTo DkLaw.D.A20260047029.law extRefs_A20260047029_0 = expectedExtFaults_A20260047029_0 := by decide +kernel

end DkLaw.C.B20250085705
