import DkLaw.Basic
import DkLaw.D.A20260038829

namespace DkLaw.C.B20200028605
open DkLaw

def extRefs_A20260038829_0 : List ExtParaRef := [⟨"§ 1", "A20260038829", "1 b", 0⟩, ⟨"§ 3, stk. 1", "A20260038829", "1 b", 0⟩, ⟨"§ 6", "A20260038829", "2 c", 2⟩, ⟨"§ 7", "A20260038829", "1 b", 0⟩, ⟨"§ 7", "A20260038829", "2 c", 0⟩, ⟨"Indledning (hjemmel)", "A20260038829", "1 b", 2⟩, ⟨"Indledning (hjemmel)", "A20260038829", "30 b", 0⟩]
def expectedExtFaults_A20260038829_0 : List ParaFault := []
theorem ext_verified_A20260038829_0 : checkExtParaRefsTo DkLaw.D.A20260038829.law extRefs_A20260038829_0 = expectedExtFaults_A20260038829_0 := by decide +kernel

end DkLaw.C.B20200028605
