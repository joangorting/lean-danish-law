import DkLaw.Basic
import DkLaw.D.A20260043229

namespace DkLaw.C.B20200192305
open DkLaw

def extRefs_A20260043229_0 : List ExtParaRef := [⟨"§ 13", "A20260043229", "204", 0⟩]
def expectedExtFaults_A20260043229_0 : List ParaFault := []
theorem ext_verified_A20260043229_0 : checkExtParaRefsTo DkLaw.D.A20260043229.law extRefs_A20260043229_0 = expectedExtFaults_A20260043229_0 := by decide +kernel

end DkLaw.C.B20200192305
