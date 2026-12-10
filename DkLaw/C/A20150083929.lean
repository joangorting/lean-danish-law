import DkLaw.Basic
import DkLaw.D.A20140033329
import DkLaw.D.A20250129829

namespace DkLaw.C.A20150083929
open DkLaw

def extRefs_A20140033329_0 : List ExtParaRef := [⟨"§ 11", "A20140033329", "40", 0⟩]
def expectedExtFaults_A20140033329_0 : List ParaFault := []
theorem ext_verified_A20140033329_0 : checkExtParaRefsTo DkLaw.D.A20140033329.law extRefs_A20140033329_0 = expectedExtFaults_A20140033329_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20250129829", "235", 0⟩, ⟨"§ 3, stk. 1", "A20250129829", "239", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

end DkLaw.C.A20150083929
