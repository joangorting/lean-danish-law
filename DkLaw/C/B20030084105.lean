import DkLaw.Basic
import DkLaw.D.A20010028630

namespace DkLaw.C.B20030084105
open DkLaw

def extRefs_A20010028630_0 : List ExtParaRef := [⟨"§ 1", "A20010028630", "24", 2⟩]
def expectedExtFaults_A20010028630_0 : List ParaFault := [⟨"§ 1", "A20010028630 § 24", "missing_para"⟩]
theorem ext_verified_A20010028630_0 : checkExtParaRefsTo DkLaw.D.A20010028630.law extRefs_A20010028630_0 = expectedExtFaults_A20010028630_0 := by decide +kernel

end DkLaw.C.B20030084105
