import DkLaw.Basic
import DkLaw.D.A20250129429
import DkLaw.D.A20260011829

namespace DkLaw.C.B20230057905
open DkLaw

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 2, stk. 2", "A20250129429", "78", 2⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20260011829_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260011829", "86 a", 1⟩, ⟨"Indledning (hjemmel)", "A20260011829", "86 a", 3⟩, ⟨"Indledning (hjemmel)", "A20260011829", "86 a", 4⟩, ⟨"Indledning (hjemmel)", "A20260011829", "118", 13⟩]
def expectedExtFaults_A20260011829_0 : List ParaFault := []
theorem ext_verified_A20260011829_0 : checkExtParaRefsTo DkLaw.D.A20260011829.law extRefs_A20260011829_0 = expectedExtFaults_A20260011829_0 := by decide +kernel

end DkLaw.C.B20230057905
