import DkLaw.Basic
import DkLaw.D.A20250129429
import DkLaw.D.A20260011829

namespace DkLaw.C.B20220152305
open DkLaw

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 9, stk. 4", "A20250129429", "78", 3⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20260011829_0 : List ExtParaRef := [⟨"§ 1", "A20260011829", "60 a", 3⟩, ⟨"§ 1", "A20260011829", "132 a", 1⟩, ⟨"§ 5, stk. 1", "A20260011829", "53", 0⟩, ⟨"Indledning (hjemmel)", "A20260011829", "134 a", 2⟩]
def expectedExtFaults_A20260011829_0 : List ParaFault := []
theorem ext_verified_A20260011829_0 : checkExtParaRefsTo DkLaw.D.A20260011829.law extRefs_A20260011829_0 = expectedExtFaults_A20260011829_0 := by decide +kernel

end DkLaw.C.B20220152305
