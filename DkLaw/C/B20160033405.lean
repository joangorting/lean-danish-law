import DkLaw.Basic
import DkLaw.D.A20240092729

namespace DkLaw.C.B20160033405
open DkLaw

def extRefs_A20240092729_0 : List ExtParaRef := [⟨"§ 9, stk. 1", "A20240092729", "21", 0⟩, ⟨"§ 10, stk. 3", "A20240092729", "3", 0⟩, ⟨"§ 10, stk. 3", "A20240092729", "16", 0⟩, ⟨"Indledning (hjemmel)", "A20240092729", "29", 1⟩, ⟨"Indledning (hjemmel)", "A20240092729", "29", 2⟩, ⟨"Indledning (hjemmel)", "A20240092729", "71", 5⟩, ⟨"Indledning (hjemmel)", "A20240092729", "72", 0⟩, ⟨"Indledning (hjemmel)", "A20240092729", "78", 6⟩, ⟨"Indledning (hjemmel)", "A20240092729", "89", 3⟩]
def expectedExtFaults_A20240092729_0 : List ParaFault := []
theorem ext_verified_A20240092729_0 : checkExtParaRefsTo DkLaw.D.A20240092729.law extRefs_A20240092729_0 = expectedExtFaults_A20240092729_0 := by decide +kernel

end DkLaw.C.B20160033405
