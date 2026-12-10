import DkLaw.Basic
import DkLaw.D.A20250129429
import DkLaw.D.A20260043229

namespace DkLaw.C.B20210014205
open DkLaw

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 7, stk. 2", "A20250129429", "289", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20260043229_0 : List ExtParaRef := [⟨"§ 4", "A20260043229", "5", 1⟩]
def expectedExtFaults_A20260043229_0 : List ParaFault := []
theorem ext_verified_A20260043229_0 : checkExtParaRefsTo DkLaw.D.A20260043229.law extRefs_A20260043229_0 = expectedExtFaults_A20260043229_0 := by decide +kernel

end DkLaw.C.B20210014205
