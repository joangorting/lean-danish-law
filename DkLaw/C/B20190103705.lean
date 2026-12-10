import DkLaw.Basic
import DkLaw.D.A20250154529

namespace DkLaw.C.B20190103705
open DkLaw

def extRefs_A20250154529_0 : List ExtParaRef := [⟨"§ 1", "A20250154529", "3", 0⟩, ⟨"§ 2, stk. 2", "A20250154529", "9", 0⟩]
def expectedExtFaults_A20250154529_0 : List ParaFault := []
theorem ext_verified_A20250154529_0 : checkExtParaRefsTo DkLaw.D.A20250154529.law extRefs_A20250154529_0 = expectedExtFaults_A20250154529_0 := by decide +kernel

end DkLaw.C.B20190103705
