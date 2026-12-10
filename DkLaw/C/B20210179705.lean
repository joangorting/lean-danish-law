import DkLaw.Basic
import DkLaw.D.A20250129429
import DkLaw.D.A20260002329

namespace DkLaw.C.B20210179705
open DkLaw

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 9, stk. 1", "A20250129429", "78", 2⟩, ⟨"§ 19", "A20250129429", "78", 3⟩, ⟨"§ 20", "A20250129429", "78", 3⟩, ⟨"§ 20", "A20250129429", "79", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20260002329_0 : List ExtParaRef := [⟨"§ 9, stk. 1", "A20260002329", "2 a", 1⟩, ⟨"§ 17, stk. 1", "A20260002329", "2 a", 5⟩, ⟨"§ 19", "A20260002329", "2 a", 2⟩, ⟨"Indledning (hjemmel)", "A20260002329", "3", 0⟩, ⟨"Indledning (hjemmel)", "A20260002329", "7", 2⟩]
def expectedExtFaults_A20260002329_0 : List ParaFault := []
theorem ext_verified_A20260002329_0 : checkExtParaRefsTo DkLaw.D.A20260002329.law extRefs_A20260002329_0 = expectedExtFaults_A20260002329_0 := by decide +kernel

end DkLaw.C.B20210179705
