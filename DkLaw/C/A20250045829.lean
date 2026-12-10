import DkLaw.Basic
import DkLaw.D.A20260043229

namespace DkLaw.C.A20250045829
open DkLaw

def extRefs_A20260043229_0 : List ExtParaRef := [⟨"§ 15, stk. 1", "A20260043229", "344", 0⟩, ⟨"§ 15, stk. 1", "A20260043229", "356", 0⟩, ⟨"§ 18, stk. 3", "A20260043229", "354", 0⟩]
def expectedExtFaults_A20260043229_0 : List ParaFault := []
theorem ext_verified_A20260043229_0 : checkExtParaRefsTo DkLaw.D.A20260043229.law extRefs_A20260043229_0 = expectedExtFaults_A20260043229_0 := by decide +kernel

end DkLaw.C.A20250045829
