import DkLaw.Basic
import DkLaw.D.A20140043329
import DkLaw.D.A20250103829

namespace DkLaw.C.A20180069230
open DkLaw

def extRefs_A20140043329_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20140043329", "1", 1⟩, ⟨"§ 1, stk. 2", "A20140043329", "1", 2⟩]
def expectedExtFaults_A20140043329_0 : List ParaFault := []
theorem ext_verified_A20140043329_0 : checkExtParaRefsTo DkLaw.D.A20140043329.law extRefs_A20140043329_0 = expectedExtFaults_A20140043329_0 := by decide +kernel

def extRefs_A20250103829_0 : List ExtParaRef := [⟨"§ 1, stk. 3", "A20250103829", "19", 5⟩]
def expectedExtFaults_A20250103829_0 : List ParaFault := []
theorem ext_verified_A20250103829_0 : checkExtParaRefsTo DkLaw.D.A20250103829.law extRefs_A20250103829_0 = expectedExtFaults_A20250103829_0 := by decide +kernel

end DkLaw.C.A20180069230
