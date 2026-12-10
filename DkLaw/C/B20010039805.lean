import DkLaw.Basic
import DkLaw.D.A20250129429

namespace DkLaw.C.B20010039805
open DkLaw

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 2", "A20250129429", "49", 2⟩, ⟨"§ 2", "A20250129429", "47", 3⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := [⟨"§ 2", "A20250129429 § 49", "repealed_para"⟩, ⟨"§ 2", "A20250129429 § 47", "repealed_para"⟩]
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

end DkLaw.C.B20010039805
