import DkLaw.Basic
import DkLaw.D.A20140043329
import DkLaw.D.A20250129829

namespace DkLaw.C.B20060142605
open DkLaw

def extRefs_A20140043329_0 : List ExtParaRef := [⟨"§ 6", "A20140043329", "27", 0⟩]
def expectedExtFaults_A20140043329_0 : List ParaFault := []
theorem ext_verified_A20140043329_0 : checkExtParaRefsTo DkLaw.D.A20140043329.law extRefs_A20140043329_0 = expectedExtFaults_A20140043329_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20250129829", "111", 1⟩, ⟨"§ 1, stk. 2", "A20250129829", "112", 1⟩, ⟨"§ 1, stk. 2", "A20250129829", "112", 2⟩, ⟨"§ 1, stk. 2", "A20250129829", "112", 3⟩, ⟨"§ 1, stk. 2", "A20250129829", "112", 4⟩, ⟨"§ 1, stk. 2", "A20250129829", "112", 5⟩, ⟨"§ 5", "A20250129829", "112", 4⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

end DkLaw.C.B20060142605
