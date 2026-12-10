import DkLaw.Basic
import DkLaw.D.A20260011829

namespace DkLaw.C.B19720030405
open DkLaw

def extRefs_A20260011829_0 : List ExtParaRef := [⟨"§ 1", "A20260011829", "69 a", 2⟩]
def expectedExtFaults_A20260011829_0 : List ParaFault := [⟨"§ 1", "A20260011829 § 69 a", "missing_para"⟩]
theorem ext_verified_A20260011829_0 : checkExtParaRefsTo DkLaw.D.A20260011829.law extRefs_A20260011829_0 = expectedExtFaults_A20260011829_0 := by decide +kernel

end DkLaw.C.B19720030405
