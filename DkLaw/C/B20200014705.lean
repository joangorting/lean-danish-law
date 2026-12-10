import DkLaw.Basic
import DkLaw.D.A20260043229
import DkLaw.D.B20250144305

namespace DkLaw.C.B20200014705
open DkLaw

def extRefs_A20260043229_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20260043229", "50", 4⟩, ⟨"Indledning (hjemmel)", "A20260043229", "43", 3⟩, ⟨"Indledning (hjemmel)", "A20260043229", "373", 4⟩]
def expectedExtFaults_A20260043229_0 : List ParaFault := []
theorem ext_verified_A20260043229_0 : checkExtParaRefsTo DkLaw.D.A20260043229.law extRefs_A20260043229_0 = expectedExtFaults_A20260043229_0 := by decide +kernel

def extRefs_B20250144305_0 : List ExtParaRef := [⟨"§ 7, stk. 1", "B20250144305", "14", 0⟩]
def expectedExtFaults_B20250144305_0 : List ParaFault := []
theorem ext_verified_B20250144305_0 : checkExtParaRefsTo DkLaw.D.B20250144305.law extRefs_B20250144305_0 = expectedExtFaults_B20250144305_0 := by decide +kernel

end DkLaw.C.B20200014705
