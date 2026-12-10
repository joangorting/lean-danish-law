import DkLaw.Basic
import DkLaw.D.A20240028029
import DkLaw.D.A20260038029

namespace DkLaw.C.B20170051205
open DkLaw

def extRefs_A20240028029_0 : List ExtParaRef := [⟨"§ 2", "A20240028029", "2", 0⟩, ⟨"§ 18, stk. 2", "A20240028029", "2", 0⟩]
def expectedExtFaults_A20240028029_0 : List ParaFault := []
theorem ext_verified_A20240028029_0 : checkExtParaRefsTo DkLaw.D.A20240028029.law extRefs_A20240028029_0 = expectedExtFaults_A20240028029_0 := by decide +kernel

def extRefs_A20260038029_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260038029", "1", 3⟩, ⟨"§ 5, stk. 1", "A20260038029", "2", 4⟩, ⟨"§ 6, stk. 1", "A20260038029", "2", 1⟩, ⟨"§ 6, stk. 1", "A20260038029", "2", 2⟩, ⟨"§ 6, stk. 1", "A20260038029", "2", 3⟩]
def expectedExtFaults_A20260038029_0 : List ParaFault := []
theorem ext_verified_A20260038029_0 : checkExtParaRefsTo DkLaw.D.A20260038029.law extRefs_A20260038029_0 = expectedExtFaults_A20260038029_0 := by decide +kernel

end DkLaw.C.B20170051205
