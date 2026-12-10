import DkLaw.Basic
import DkLaw.D.A20140043329
import DkLaw.D.A20250122829

namespace DkLaw.C.B20130156405
open DkLaw

def extRefs_A20140043329_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20140043329", "16", 5⟩]
def expectedExtFaults_A20140043329_0 : List ParaFault := []
theorem ext_verified_A20140043329_0 : checkExtParaRefsTo DkLaw.D.A20140043329.law extRefs_A20140043329_0 = expectedExtFaults_A20140043329_0 := by decide +kernel

def extRefs_A20250122829_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20250122829", "35 b", 3⟩, ⟨"§ 2, stk. 2", "A20250122829", "35 b", 3⟩]
def expectedExtFaults_A20250122829_0 : List ParaFault := []
theorem ext_verified_A20250122829_0 : checkExtParaRefsTo DkLaw.D.A20250122829.law extRefs_A20250122829_0 = expectedExtFaults_A20250122829_0 := by decide +kernel

end DkLaw.C.B20130156405
