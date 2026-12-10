import DkLaw.Basic
import DkLaw.D.A19620017030

namespace DkLaw.C.B19630027805
open DkLaw

def extRefs_A19620017030_0 : List ExtParaRef := [⟨"§ 2", "A19620017030", "7", 3⟩, ⟨"§ 2", "A19620017030", "9", 0⟩, ⟨"§ 2", "A19620017030", "38", 3⟩, ⟨"§ 3, stk. 1", "A19620017030", "4", 0⟩]
def expectedExtFaults_A19620017030_0 : List ParaFault := []
theorem ext_verified_A19620017030_0 : checkExtParaRefsTo DkLaw.D.A19620017030.law extRefs_A19620017030_0 = expectedExtFaults_A19620017030_0 := by decide +kernel

end DkLaw.C.B19630027805
