import DkLaw.Basic
import DkLaw.D.A20260038129

namespace DkLaw.C.B20070151705
open DkLaw

def extRefs_A20260038129_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260038129", "46", 1⟩, ⟨"§ 1, stk. 2", "A20260038129", "44", 4⟩, ⟨"§ 1, stk. 2", "A20260038129", "44", 5⟩, ⟨"§ 2", "A20260038129", "47", 3⟩, ⟨"§ 3, stk. 1", "A20260038129", "46", 0⟩, ⟨"§ 3, stk. 2", "A20260038129", "44", 4⟩, ⟨"§ 3, stk. 2", "A20260038129", "44", 5⟩, ⟨"§ 3, stk. 3", "A20260038129", "46", 0⟩, ⟨"Indledning (hjemmel)", "A20260038129", "47", 4⟩]
def expectedExtFaults_A20260038129_0 : List ParaFault := []
theorem ext_verified_A20260038129_0 : checkExtParaRefsTo DkLaw.D.A20260038129.law extRefs_A20260038129_0 = expectedExtFaults_A20260038129_0 := by decide +kernel

end DkLaw.C.B20070151705
