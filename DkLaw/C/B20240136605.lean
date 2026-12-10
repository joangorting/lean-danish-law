import DkLaw.Basic
import DkLaw.D.A20260043229

namespace DkLaw.C.B20240136605
open DkLaw

def extRefs_A20260043229_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20260043229", "64 b", 1⟩, ⟨"§ 12, stk. 1", "A20260043229", "64 b", 2⟩, ⟨"Indledning (hjemmel)", "A20260043229", "64 b", 5⟩]
def expectedExtFaults_A20260043229_0 : List ParaFault := []
theorem ext_verified_A20260043229_0 : checkExtParaRefsTo DkLaw.D.A20260043229.law extRefs_A20260043229_0 = expectedExtFaults_A20260043229_0 := by decide +kernel

end DkLaw.C.B20240136605
