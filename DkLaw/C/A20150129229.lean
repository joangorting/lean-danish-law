import DkLaw.Basic
import DkLaw.D.A20170051029
import DkLaw.D.A20170051129

namespace DkLaw.C.A20150129229
open DkLaw

def extRefs_A20170051029_0 : List ExtParaRef := [⟨"§ 35, stk. 2", "A20170051029", "19", 2⟩]
def expectedExtFaults_A20170051029_0 : List ParaFault := []
theorem ext_verified_A20170051029_0 : checkExtParaRefsTo DkLaw.D.A20170051029.law extRefs_A20170051029_0 = expectedExtFaults_A20170051029_0 := by decide +kernel

def extRefs_A20170051129_0 : List ExtParaRef := [⟨"§ 3, stk. 2", "A20170051129", "32", 0⟩]
def expectedExtFaults_A20170051129_0 : List ParaFault := []
theorem ext_verified_A20170051129_0 : checkExtParaRefsTo DkLaw.D.A20170051129.law extRefs_A20170051129_0 = expectedExtFaults_A20170051129_0 := by decide +kernel

end DkLaw.C.A20150129229
