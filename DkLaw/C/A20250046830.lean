import DkLaw.Basic
import DkLaw.D.A20140043329
import DkLaw.D.A20250129829

namespace DkLaw.C.A20250046830
open DkLaw

def extRefs_A20140043329_0 : List ExtParaRef := [⟨"§ 16, stk. 1", "A20140043329", "19", 0⟩]
def expectedExtFaults_A20140043329_0 : List ParaFault := []
theorem ext_verified_A20140043329_0 : checkExtParaRefsTo DkLaw.D.A20140043329.law extRefs_A20140043329_0 = expectedExtFaults_A20140043329_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 13, stk. 2", "A20250129829", "260", 3⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

end DkLaw.C.A20250046830
