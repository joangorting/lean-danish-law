import DkLaw.Basic
import DkLaw.D.A20260043229

namespace DkLaw.C.B20170072105
open DkLaw

def extRefs_A20260043229_0 : List ExtParaRef := [⟨"§ 17", "A20260043229", "243 d", 0⟩, ⟨"§ 18", "A20260043229", "16", 0⟩, ⟨"§ 18", "A20260043229", "243 d", 0⟩, ⟨"Indledning (hjemmel)", "A20260043229", "242", 0⟩]
def expectedExtFaults_A20260043229_0 : List ParaFault := []
theorem ext_verified_A20260043229_0 : checkExtParaRefsTo DkLaw.D.A20260043229.law extRefs_A20260043229_0 = expectedExtFaults_A20260043229_0 := by decide +kernel

end DkLaw.C.B20170072105
