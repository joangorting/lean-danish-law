import DkLaw.Basic
import DkLaw.D.A20240114929

namespace DkLaw.C.B20240158905
open DkLaw

def extRefs_A20240114929_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20240114929", "64 b", 2⟩, ⟨"§ 3", "A20240114929", "64 b", 2⟩, ⟨"§ 6", "A20240114929", "64 b", 1⟩, ⟨"§ 6", "A20240114929", "64 b", 3⟩, ⟨"§ 7, stk. 1", "A20240114929", "64 b", 1⟩, ⟨"§ 7, stk. 1", "A20240114929", "64 b", 3⟩, ⟨"§ 7, stk. 1", "A20240114929", "64 c", 1⟩, ⟨"Indledning (hjemmel)", "A20240114929", "9 a", 0⟩, ⟨"Indledning (hjemmel)", "A20240114929", "64 b", 4⟩]
def expectedExtFaults_A20240114929_0 : List ParaFault := []
theorem ext_verified_A20240114929_0 : checkExtParaRefsTo DkLaw.D.A20240114929.law extRefs_A20240114929_0 = expectedExtFaults_A20240114929_0 := by decide +kernel

end DkLaw.C.B20240158905
