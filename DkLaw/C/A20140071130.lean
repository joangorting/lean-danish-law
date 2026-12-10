import DkLaw.Basic
import DkLaw.D.A20200202029
import DkLaw.D.A20250032129

namespace DkLaw.C.A20140071130
open DkLaw

def extRefs_A20200202029_0 : List ExtParaRef := [⟨"§ 11, stk. 1", "A20200202029", "1", 1⟩]
def expectedExtFaults_A20200202029_0 : List ParaFault := []
theorem ext_verified_A20200202029_0 : checkExtParaRefsTo DkLaw.D.A20200202029.law extRefs_A20200202029_0 = expectedExtFaults_A20200202029_0 := by decide +kernel

def extRefs_A20250032129_0 : List ExtParaRef := [⟨"§ 11, stk. 1", "A20250032129", "1", 1⟩, ⟨"§ 11, stk. 1", "A20250032129", "2", 2⟩]
def expectedExtFaults_A20250032129_0 : List ParaFault := []
theorem ext_verified_A20250032129_0 : checkExtParaRefsTo DkLaw.D.A20250032129.law extRefs_A20250032129_0 = expectedExtFaults_A20250032129_0 := by decide +kernel

end DkLaw.C.A20140071130
