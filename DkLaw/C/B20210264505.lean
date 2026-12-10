import DkLaw.Basic
import DkLaw.D.A20250129429
import DkLaw.D.A20250129829

namespace DkLaw.C.B20210264505
open DkLaw

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20250129429", "110 c", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20250129829", "110 a", 1⟩, ⟨"§ 2", "A20250129829", "110 b", 1⟩, ⟨"§ 2", "A20250129829", "110 b", 8⟩, ⟨"Indledning (hjemmel)", "A20250129829", "110 a", 3⟩, ⟨"Indledning (hjemmel)", "A20250129829", "110 b", 8⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

end DkLaw.C.B20210264505
