import DkLaw.Basic
import DkLaw.D.A20260040229

namespace DkLaw.C.B20110031905
open DkLaw

def extRefs_A20260040229_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20260040229", "137", 0⟩, ⟨"§ 4", "A20260040229", "101", 1⟩, ⟨"§ 5, stk. 1", "A20260040229", "1", 3⟩, ⟨"§ 5, stk. 2", "A20260040229", "101", 1⟩, ⟨"§ 8", "A20260040229", "43", 0⟩, ⟨"§ 9, stk. 2", "A20260040229", "41", 3⟩, ⟨"Indledning (hjemmel)", "A20260040229", "51", 3⟩]
def expectedExtFaults_A20260040229_0 : List ParaFault := []
theorem ext_verified_A20260040229_0 : checkExtParaRefsTo DkLaw.D.A20260040229.law extRefs_A20260040229_0 = expectedExtFaults_A20260040229_0 := by decide +kernel

end DkLaw.C.B20110031905
