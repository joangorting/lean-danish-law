import DkLaw.Basic
import DkLaw.D.A20240104029
import DkLaw.D.A20250122829

namespace DkLaw.C.B20130090805
open DkLaw

def extRefs_A20240104029_0 : List ExtParaRef := [⟨"§ 1", "A20240104029", "6", 0⟩, ⟨"§ 1", "A20240104029", "4", 1⟩, ⟨"§ 1", "A20240104029", "4", 2⟩, ⟨"§ 1", "A20240104029", "7", 0⟩]
def expectedExtFaults_A20240104029_0 : List ParaFault := []
theorem ext_verified_A20240104029_0 : checkExtParaRefsTo DkLaw.D.A20240104029.law extRefs_A20240104029_0 = expectedExtFaults_A20240104029_0 := by decide +kernel

def extRefs_A20250122829_0 : List ExtParaRef := [⟨"§ 1", "A20250122829", "20", 0⟩, ⟨"§ 1", "A20250122829", "19", 0⟩, ⟨"Indledning (hjemmel)", "A20250122829", "35", 3⟩]
def expectedExtFaults_A20250122829_0 : List ParaFault := []
theorem ext_verified_A20250122829_0 : checkExtParaRefsTo DkLaw.D.A20250122829.law extRefs_A20250122829_0 = expectedExtFaults_A20250122829_0 := by decide +kernel

end DkLaw.C.B20130090805
