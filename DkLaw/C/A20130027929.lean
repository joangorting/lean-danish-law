import DkLaw.Basic
import DkLaw.D.A20170051129
import DkLaw.D.A20210128429
import DkLaw.D.A20250129829

namespace DkLaw.C.A20130027929
open DkLaw

def extRefs_A20170051129_0 : List ExtParaRef := [⟨"§ 15, stk. 3", "A20170051129", "91", 7⟩, ⟨"§ 22, stk. 4", "A20170051129", "91", 0⟩]
def expectedExtFaults_A20170051129_0 : List ParaFault := [⟨"§ 15, stk. 3", "A20170051129 § 91", "missing_para"⟩, ⟨"§ 22, stk. 4", "A20170051129 § 91", "missing_para"⟩]
theorem ext_verified_A20170051129_0 : checkExtParaRefsTo DkLaw.D.A20170051129.law extRefs_A20170051129_0 = expectedExtFaults_A20170051129_0 := by decide +kernel

def extRefs_A20210128429_0 : List ExtParaRef := [⟨"§ 24, stk. 2", "A20210128429", "7", 0⟩, ⟨"§ 24, stk. 2", "A20210128429", "8 a", 2⟩]
def expectedExtFaults_A20210128429_0 : List ParaFault := []
theorem ext_verified_A20210128429_0 : checkExtParaRefsTo DkLaw.D.A20210128429.law extRefs_A20210128429_0 = expectedExtFaults_A20210128429_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 10, stk. 1", "A20250129829", "1018", 0⟩, ⟨"§ 10, stk. 2", "A20250129829", "1018", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

end DkLaw.C.A20130027929
