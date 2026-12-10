import DkLaw.Basic
import DkLaw.D.A20260044229

namespace DkLaw.C.A20240098229
open DkLaw

def extRefs_A20260044229_0 : List ExtParaRef := [⟨"§ 4 b, stk. 5", "A20260044229", "81", 1⟩, ⟨"§ 4 b, stk. 5", "A20260044229", "81", 2⟩, ⟨"§ 4 b, stk. 5", "A20260044229", "81", 3⟩, ⟨"§ 4 b, stk. 5", "A20260044229", "81", 4⟩, ⟨"§ 4 b, stk. 5", "A20260044229", "81", 5⟩]
def expectedExtFaults_A20260044229_0 : List ParaFault := []
theorem ext_verified_A20260044229_0 : checkExtParaRefsTo DkLaw.D.A20260044229.law extRefs_A20260044229_0 = expectedExtFaults_A20260044229_0 := by decide +kernel

end DkLaw.C.A20240098229
