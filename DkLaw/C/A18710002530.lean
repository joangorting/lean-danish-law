import DkLaw.Basic
import DkLaw.D.A19530016930

namespace DkLaw.C.A18710002530
open DkLaw

def extRefs_A19530016930_0 : List ExtParaRef := [⟨"§ 6", "A19530016930", "7", 0⟩]
def expectedExtFaults_A19530016930_0 : List ParaFault := []
theorem ext_verified_A19530016930_0 : checkExtParaRefsTo DkLaw.D.A19530016930.law extRefs_A19530016930_0 = expectedExtFaults_A19530016930_0 := by decide +kernel

end DkLaw.C.A18710002530
