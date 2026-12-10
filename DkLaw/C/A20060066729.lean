import DkLaw.Basic
import DkLaw.D.A20050053030
import DkLaw.D.A20170051129

namespace DkLaw.C.A20060066729
open DkLaw

def extRefs_A20050053030_0 : List ExtParaRef := [⟨"§ 16, stk. 2", "A20050053030", "39", 0⟩]
def expectedExtFaults_A20050053030_0 : List ParaFault := []
theorem ext_verified_A20050053030_0 : checkExtParaRefsTo DkLaw.D.A20050053030.law extRefs_A20050053030_0 = expectedExtFaults_A20050053030_0 := by decide +kernel

def extRefs_A20170051129_0 : List ExtParaRef := [⟨"§ 6", "A20170051129", "27", 0⟩]
def expectedExtFaults_A20170051129_0 : List ParaFault := []
theorem ext_verified_A20170051129_0 : checkExtParaRefsTo DkLaw.D.A20170051129.law extRefs_A20170051129_0 = expectedExtFaults_A20170051129_0 := by decide +kernel

end DkLaw.C.A20060066729
