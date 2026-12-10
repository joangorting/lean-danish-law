import DkLaw.Basic
import DkLaw.D.A20200202029
import DkLaw.D.A20250031829
import DkLaw.D.A20250032129

namespace DkLaw.C.B20130067305
open DkLaw

def extRefs_A20200202029_0 : List ExtParaRef := [⟨"§ 3, stk. 2", "A20200202029", "6", 0⟩]
def expectedExtFaults_A20200202029_0 : List ParaFault := []
theorem ext_verified_A20200202029_0 : checkExtParaRefsTo DkLaw.D.A20200202029.law extRefs_A20200202029_0 = expectedExtFaults_A20200202029_0 := by decide +kernel

def extRefs_A20250031829_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20250031829", "3 c", 0⟩, ⟨"§ 2, stk. 1", "A20250031829", "3 a", 3⟩, ⟨"§ 7", "A20250031829", "12 a", 2⟩, ⟨"Indledning (hjemmel)", "A20250031829", "3 a", 4⟩]
def expectedExtFaults_A20250031829_0 : List ParaFault := []
theorem ext_verified_A20250031829_0 : checkExtParaRefsTo DkLaw.D.A20250031829.law extRefs_A20250031829_0 = expectedExtFaults_A20250031829_0 := by decide +kernel

def extRefs_A20250032129_0 : List ExtParaRef := [⟨"§ 3, stk. 2", "A20250032129", "7", 0⟩]
def expectedExtFaults_A20250032129_0 : List ParaFault := []
theorem ext_verified_A20250032129_0 : checkExtParaRefsTo DkLaw.D.A20250032129.law extRefs_A20250032129_0 = expectedExtFaults_A20250032129_0 := by decide +kernel

end DkLaw.C.B20130067305
