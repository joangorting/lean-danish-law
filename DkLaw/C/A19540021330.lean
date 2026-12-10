import DkLaw.Basic
import DkLaw.D.A19240007130

namespace DkLaw.C.A19540021330
open DkLaw

def extRefs_A19240007130_0 : List ExtParaRef := [⟨"§ 1", "A19240007130", "4", 0⟩]
def expectedExtFaults_A19240007130_0 : List ParaFault := []
theorem ext_verified_A19240007130_0 : checkExtParaRefsTo DkLaw.D.A19240007130.law extRefs_A19240007130_0 = expectedExtFaults_A19240007130_0 := by decide +kernel

end DkLaw.C.A19540021330
