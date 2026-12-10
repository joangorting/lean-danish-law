import DkLaw.Basic
import DkLaw.D.A20140043329
import DkLaw.D.A20260095329

namespace DkLaw.C.B20090039305
open DkLaw

def extRefs_A20140043329_0 : List ExtParaRef := [⟨"§ 6, stk. 1", "A20140043329", "3", 0⟩]
def expectedExtFaults_A20140043329_0 : List ParaFault := []
theorem ext_verified_A20140043329_0 : checkExtParaRefsTo DkLaw.D.A20140043329.law extRefs_A20140043329_0 = expectedExtFaults_A20140043329_0 := by decide +kernel

def extRefs_A20260095329_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260095329", "46 f", 0⟩]
def expectedExtFaults_A20260095329_0 : List ParaFault := []
theorem ext_verified_A20260095329_0 : checkExtParaRefsTo DkLaw.D.A20260095329.law extRefs_A20260095329_0 = expectedExtFaults_A20260095329_0 := by decide +kernel

end DkLaw.C.B20090039305
