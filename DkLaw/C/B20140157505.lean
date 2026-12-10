import DkLaw.Basic
import DkLaw.D.A20260064129

namespace DkLaw.C.B20140157505
open DkLaw

def extRefs_A20260064129_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260064129", "83", 0⟩, ⟨"§ 1, stk. 1", "A20260064129", "83 a", 0⟩, ⟨"§ 1, stk. 1", "A20260064129", "86", 0⟩, ⟨"§ 1, stk. 2", "A20260064129", "83", 0⟩, ⟨"§ 1, stk. 2", "A20260064129", "83 a", 0⟩, ⟨"§ 1, stk. 2", "A20260064129", "86", 0⟩, ⟨"§ 1, stk. 3", "A20260064129", "83", 0⟩, ⟨"§ 1, stk. 3", "A20260064129", "83 a", 0⟩, ⟨"§ 1, stk. 3", "A20260064129", "86", 0⟩, ⟨"§ 2", "A20260064129", "83", 0⟩, ⟨"§ 2", "A20260064129", "83 a", 0⟩, ⟨"§ 2", "A20260064129", "86", 0⟩, ⟨"§ 3, stk. 2", "A20260064129", "83", 0⟩, ⟨"§ 3, stk. 2", "A20260064129", "86", 0⟩, ⟨"Indledning (hjemmel)", "A20260064129", "139", 0⟩]
def expectedExtFaults_A20260064129_0 : List ParaFault := []
theorem ext_verified_A20260064129_0 : checkExtParaRefsTo DkLaw.D.A20260064129.law extRefs_A20260064129_0 = expectedExtFaults_A20260064129_0 := by decide +kernel

end DkLaw.C.B20140157505
