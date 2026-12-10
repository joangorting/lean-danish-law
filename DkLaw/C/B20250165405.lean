import DkLaw.Basic
import DkLaw.D.A20250077430
import DkLaw.D.A20250129429

namespace DkLaw.C.B20250165405
open DkLaw

def extRefs_A20250077430_0 : List ExtParaRef := [⟨"§ 27, stk. 2", "A20250077430", "14", 2⟩, ⟨"§ 48, stk. 2", "A20250077430", "14", 2⟩, ⟨"§ 52", "A20250077430", "35", 1⟩, ⟨"Indledning (hjemmel)", "A20250077430", "13", 8⟩, ⟨"Indledning (hjemmel)", "A20250077430", "28", 1⟩, ⟨"Indledning (hjemmel)", "A20250077430", "28", 2⟩, ⟨"Indledning (hjemmel)", "A20250077430", "29", 0⟩, ⟨"Indledning (hjemmel)", "A20250077430", "33", 1⟩, ⟨"Indledning (hjemmel)", "A20250077430", "36", 4⟩]
def expectedExtFaults_A20250077430_0 : List ParaFault := []
theorem ext_verified_A20250077430_0 : checkExtParaRefsTo DkLaw.D.A20250077430.law extRefs_A20250077430_0 = expectedExtFaults_A20250077430_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 4, stk. 2", "A20250129429", "78", 2⟩, ⟨"§ 49, stk. 1", "A20250129429", "78", 2⟩, ⟨"§ 49, stk. 6", "A20250129429", "78", 3⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

end DkLaw.C.B20250165405
