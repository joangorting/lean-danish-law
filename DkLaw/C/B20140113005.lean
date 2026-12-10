import DkLaw.Basic
import DkLaw.D.A20250031929

namespace DkLaw.C.B20140113005
open DkLaw

def extRefs_A20250031929_0 : List ExtParaRef := [⟨"§ 14, stk. 2", "A20250031929", "31", 1⟩, ⟨"§ 17", "A20250031929", "31", 2⟩, ⟨"Indledning (hjemmel)", "A20250031929", "14 e", 0⟩]
def expectedExtFaults_A20250031929_0 : List ParaFault := []
theorem ext_verified_A20250031929_0 : checkExtParaRefsTo DkLaw.D.A20250031929.law extRefs_A20250031929_0 = expectedExtFaults_A20250031929_0 := by decide +kernel

end DkLaw.C.B20140113005
