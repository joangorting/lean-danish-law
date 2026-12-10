import DkLaw.Basic
import DkLaw.D.A20170051029
import DkLaw.D.A20240124329

namespace DkLaw.C.A20170051129
open DkLaw

def extRefs_A20170051029_0 : List ExtParaRef := [⟨"§ 32, stk. 5", "A20170051029", "4", 0⟩, ⟨"§ 32, stk. 5", "A20170051029", "4 a", 1⟩, ⟨"§ 33 a, stk. 1", "A20170051029", "4", 1⟩, ⟨"§ 33 a, stk. 1", "A20170051029", "4", 2⟩]
def expectedExtFaults_A20170051029_0 : List ParaFault := []
theorem ext_verified_A20170051029_0 : checkExtParaRefsTo DkLaw.D.A20170051029.law extRefs_A20170051029_0 = expectedExtFaults_A20170051029_0 := by decide +kernel

def extRefs_A20240124329_0 : List ExtParaRef := [⟨"§ 12, stk. 3", "A20240124329", "1 a", 0⟩]
def expectedExtFaults_A20240124329_0 : List ParaFault := []
theorem ext_verified_A20240124329_0 : checkExtParaRefsTo DkLaw.D.A20240124329.law extRefs_A20240124329_0 = expectedExtFaults_A20240124329_0 := by decide +kernel

end DkLaw.C.A20170051129
