import DkLaw.Basic
import DkLaw.D.A20030073229

namespace DkLaw.C.B19930007705
open DkLaw

def extRefs_A20030073229_0 : List ExtParaRef := [⟨"§ 3", "A20030073229", "1", 2⟩]
def expectedExtFaults_A20030073229_0 : List ParaFault := []
theorem ext_verified_A20030073229_0 : checkExtParaRefsTo DkLaw.D.A20030073229.law extRefs_A20030073229_0 = expectedExtFaults_A20030073229_0 := by decide +kernel

end DkLaw.C.B19930007705
