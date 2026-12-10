import DkLaw.Basic
import DkLaw.D.A20240100829

namespace DkLaw.C.B20260027605
open DkLaw

def extRefs_A20240100829_0 : List ExtParaRef := [⟨"§ 1, stk. 4", "A20240100829", "17", 0⟩, ⟨"§ 2, stk. 1", "A20240100829", "6", 0⟩, ⟨"§ 2, stk. 1", "A20240100829", "7", 0⟩, ⟨"§ 2, stk. 1", "A20240100829", "2", 3⟩, ⟨"§ 4, stk. 3", "A20240100829", "6", 0⟩, ⟨"§ 4, stk. 3", "A20240100829", "7", 0⟩, ⟨"§ 4, stk. 3", "A20240100829", "2", 1⟩, ⟨"§ 11, stk. 1", "A20240100829", "1", 3⟩, ⟨"§ 11, stk. 1", "A20240100829", "70 c", 0⟩, ⟨"Indledning (hjemmel)", "A20240100829", "3", 1⟩]
def expectedExtFaults_A20240100829_0 : List ParaFault := []
theorem ext_verified_A20240100829_0 : checkExtParaRefsTo DkLaw.D.A20240100829.law extRefs_A20240100829_0 = expectedExtFaults_A20240100829_0 := by decide +kernel

end DkLaw.C.B20260027605
