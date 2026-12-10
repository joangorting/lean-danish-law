import DkLaw.Basic
import DkLaw.D.A20170051029
import DkLaw.D.A20170051129

namespace DkLaw.C.B20100030205
open DkLaw

def extRefs_A20170051029_0 : List ExtParaRef := [⟨"§ 4, stk. 1", "A20170051029", "9", 1⟩]
def expectedExtFaults_A20170051029_0 : List ParaFault := []
theorem ext_verified_A20170051029_0 : checkExtParaRefsTo DkLaw.D.A20170051029.law extRefs_A20170051029_0 = expectedExtFaults_A20170051029_0 := by decide +kernel

def extRefs_A20170051129_0 : List ExtParaRef := [⟨"§ 4, stk. 1", "A20170051129", "12", 0⟩, ⟨"Indledning (hjemmel)", "A20170051129", "5", 8⟩]
def expectedExtFaults_A20170051129_0 : List ParaFault := []
theorem ext_verified_A20170051129_0 : checkExtParaRefsTo DkLaw.D.A20170051129.law extRefs_A20170051129_0 = expectedExtFaults_A20170051129_0 := by decide +kernel

end DkLaw.C.B20100030205
