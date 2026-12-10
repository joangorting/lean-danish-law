import DkLaw.Basic
import DkLaw.D.A19620017030

namespace DkLaw.C.A19760024430
open DkLaw

def extRefs_A19620017030_0 : List ExtParaRef := [⟨"§ 18, stk. 3", "A19620017030", "1", 0⟩, ⟨"§ 18, stk. 3", "A19620017030", "2", 0⟩, ⟨"§ 18, stk. 3", "A19620017030", "4", 0⟩, ⟨"§ 18, stk. 3", "A19620017030", "9", 0⟩, ⟨"§ 18, stk. 3", "A19620017030", "37", 0⟩, ⟨"§ 18, stk. 3", "A19620017030", "39", 0⟩]
def expectedExtFaults_A19620017030_0 : List ParaFault := []
theorem ext_verified_A19620017030_0 : checkExtParaRefsTo DkLaw.D.A19620017030.law extRefs_A19620017030_0 = expectedExtFaults_A19620017030_0 := by decide +kernel

end DkLaw.C.A19760024430
