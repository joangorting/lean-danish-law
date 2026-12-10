import DkLaw.Basic
import DkLaw.D.A20260038129

namespace DkLaw.C.B20160075405
open DkLaw

def extRefs_A20260038129_0 : List ExtParaRef := [⟨"§ 2", "A20260038129", "47", 2⟩, ⟨"§ 2", "A20260038129", "47", 3⟩, ⟨"§ 2", "A20260038129", "47", 4⟩, ⟨"§ 2", "A20260038129", "64", 0⟩]
def expectedExtFaults_A20260038129_0 : List ParaFault := []
theorem ext_verified_A20260038129_0 : checkExtParaRefsTo DkLaw.D.A20260038129.law extRefs_A20260038129_0 = expectedExtFaults_A20260038129_0 := by decide +kernel

end DkLaw.C.B20160075405
