import DkLaw.Basic
import DkLaw.D.A20250104629
import DkLaw.D.A20260038129

namespace DkLaw.C.B20250169805
open DkLaw

def extRefs_A20250104629_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20250104629", "2", 0⟩, ⟨"Indledning (hjemmel)", "A20250104629", "15", 0⟩]
def expectedExtFaults_A20250104629_0 : List ParaFault := []
theorem ext_verified_A20250104629_0 : checkExtParaRefsTo DkLaw.D.A20250104629.law extRefs_A20250104629_0 = expectedExtFaults_A20250104629_0 := by decide +kernel

def extRefs_A20260038129_0 : List ExtParaRef := [⟨"§ 4, stk. 1", "A20260038129", "66 y", 1⟩, ⟨"§ 7, stk. 5", "A20260038129", "66 y", 1⟩]
def expectedExtFaults_A20260038129_0 : List ParaFault := []
theorem ext_verified_A20260038129_0 : checkExtParaRefsTo DkLaw.D.A20260038129.law extRefs_A20260038129_0 = expectedExtFaults_A20260038129_0 := by decide +kernel

end DkLaw.C.B20250169805
