import DkLaw.Basic
import DkLaw.D.A20240104029
import DkLaw.D.A20250122829

namespace DkLaw.C.B20230015105
open DkLaw

def extRefs_A20240104029_0 : List ExtParaRef := [⟨"§ 45, stk. 2", "A20240104029", "18", 0⟩, ⟨"§ 45, stk. 2", "A20240104029", "19", 0⟩]
def expectedExtFaults_A20240104029_0 : List ParaFault := []
theorem ext_verified_A20240104029_0 : checkExtParaRefsTo DkLaw.D.A20240104029.law extRefs_A20240104029_0 = expectedExtFaults_A20240104029_0 := by decide +kernel

def extRefs_A20250122829_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250122829", "35", 1⟩, ⟨"Indledning (hjemmel)", "A20250122829", "35", 2⟩, ⟨"Indledning (hjemmel)", "A20250122829", "35", 3⟩, ⟨"Indledning (hjemmel)", "A20250122829", "35", 4⟩]
def expectedExtFaults_A20250122829_0 : List ParaFault := []
theorem ext_verified_A20250122829_0 : checkExtParaRefsTo DkLaw.D.A20250122829.law extRefs_A20250122829_0 = expectedExtFaults_A20250122829_0 := by decide +kernel

end DkLaw.C.B20230015105
