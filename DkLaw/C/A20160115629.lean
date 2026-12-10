import DkLaw.Basic
import DkLaw.D.A20260067529

namespace DkLaw.C.A20160115629
open DkLaw

def extRefs_A20260067529_0 : List ExtParaRef := [⟨"§ 42", "A20260067529", "17", 0⟩]
def expectedExtFaults_A20260067529_0 : List ParaFault := []
theorem ext_verified_A20260067529_0 : checkExtParaRefsTo DkLaw.D.A20260067529.law extRefs_A20260067529_0 = expectedExtFaults_A20260067529_0 := by decide +kernel

end DkLaw.C.A20160115629
