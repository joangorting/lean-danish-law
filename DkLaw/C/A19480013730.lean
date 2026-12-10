import DkLaw.Basic
import DkLaw.D.A19530016930

namespace DkLaw.C.A19480013730
open DkLaw

def extRefs_A19530016930_0 : List ExtParaRef := [⟨"§ 14", "A19530016930", "36", 0⟩]
def expectedExtFaults_A19530016930_0 : List ParaFault := []
theorem ext_verified_A19530016930_0 : checkExtParaRefsTo DkLaw.D.A19530016930.law extRefs_A19530016930_0 = expectedExtFaults_A19530016930_0 := by decide +kernel

end DkLaw.C.A19480013730
