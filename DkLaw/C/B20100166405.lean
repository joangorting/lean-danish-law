import DkLaw.Basic
import DkLaw.D.A20260043229

namespace DkLaw.C.B20100166405
open DkLaw

def extRefs_A20260043229_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260043229", "213", 1⟩, ⟨"§ 1, stk. 1", "A20260043229", "221", 0⟩, ⟨"Indledning (hjemmel)", "A20260043229", "213", 2⟩]
def expectedExtFaults_A20260043229_0 : List ParaFault := []
theorem ext_verified_A20260043229_0 : checkExtParaRefsTo DkLaw.D.A20260043229.law extRefs_A20260043229_0 = expectedExtFaults_A20260043229_0 := by decide +kernel

end DkLaw.C.B20100166405
