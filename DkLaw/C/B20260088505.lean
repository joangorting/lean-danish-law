import DkLaw.Basic
import DkLaw.D.A20250043330

namespace DkLaw.C.B20260088505
open DkLaw

def extRefs_A20250043330_0 : List ExtParaRef := [⟨"§ 1", "A20250043330", "3", 0⟩, ⟨"§ 2", "A20250043330", "3", 0⟩]
def expectedExtFaults_A20250043330_0 : List ParaFault := []
theorem ext_verified_A20250043330_0 : checkExtParaRefsTo DkLaw.D.A20250043330.law extRefs_A20250043330_0 = expectedExtFaults_A20250043330_0 := by decide +kernel

end DkLaw.C.B20260088505
