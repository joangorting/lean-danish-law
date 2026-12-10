import DkLaw.Basic
import DkLaw.D.A20260038129

namespace DkLaw.C.B20240024205
open DkLaw

def extRefs_A20260038129_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260038129", "66 y", 1⟩, ⟨"§ 2, stk. 1", "A20260038129", "12", 1⟩, ⟨"§ 2, stk. 1", "A20260038129", "12", 2⟩, ⟨"§ 2, stk. 1", "A20260038129", "38", 2⟩, ⟨"Indledning (hjemmel)", "A20260038129", "4", 1⟩, ⟨"Indledning (hjemmel)", "A20260038129", "68", 0⟩]
def expectedExtFaults_A20260038129_0 : List ParaFault := []
theorem ext_verified_A20260038129_0 : checkExtParaRefsTo DkLaw.D.A20260038129.law extRefs_A20260038129_0 = expectedExtFaults_A20260038129_0 := by decide +kernel

end DkLaw.C.B20240024205
