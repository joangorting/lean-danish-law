import DkLaw.Basic
import DkLaw.D.A20210112229

namespace DkLaw.C.A20160019329
open DkLaw

def extRefs_A20210112229_0 : List ExtParaRef := [⟨"§ 22", "A20210112229", "6", 0⟩, ⟨"§ 24", "A20210112229", "6", 0⟩]
def expectedExtFaults_A20210112229_0 : List ParaFault := []
theorem ext_verified_A20210112229_0 : checkExtParaRefsTo DkLaw.D.A20210112229.law extRefs_A20210112229_0 = expectedExtFaults_A20210112229_0 := by decide +kernel

end DkLaw.C.A20160019329
