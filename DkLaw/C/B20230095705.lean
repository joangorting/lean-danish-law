import DkLaw.Basic
import DkLaw.D.A20260038129

namespace DkLaw.C.B20230095705
open DkLaw

def extRefs_A20260038129_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260038129", "31", 2⟩, ⟨"§ 1, stk. 1", "A20260038129", "46", 0⟩, ⟨"§ 4", "A20260038129", "47", 1⟩, ⟨"Indledning (hjemmel)", "A20260038129", "46", 4⟩]
def expectedExtFaults_A20260038129_0 : List ParaFault := []
theorem ext_verified_A20260038129_0 : checkExtParaRefsTo DkLaw.D.A20260038129.law extRefs_A20260038129_0 = expectedExtFaults_A20260038129_0 := by decide +kernel

end DkLaw.C.B20230095705
