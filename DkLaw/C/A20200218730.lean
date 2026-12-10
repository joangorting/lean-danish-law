import DkLaw.Basic
import DkLaw.D.A20140043329
import DkLaw.D.A20250122829
import DkLaw.D.A20260043329

namespace DkLaw.C.A20200218730
open DkLaw

def extRefs_A20140043329_0 : List ExtParaRef := [⟨"§ 10", "A20140043329", "3", 0⟩, ⟨"§ 10", "A20140043329", "4", 0⟩]
def expectedExtFaults_A20140043329_0 : List ParaFault := []
theorem ext_verified_A20140043329_0 : checkExtParaRefsTo DkLaw.D.A20140043329.law extRefs_A20140043329_0 = expectedExtFaults_A20140043329_0 := by decide +kernel

def extRefs_A20250122829_0 : List ExtParaRef := [⟨"§ 11", "A20250122829", "17", 0⟩]
def expectedExtFaults_A20250122829_0 : List ParaFault := []
theorem ext_verified_A20250122829_0 : checkExtParaRefsTo DkLaw.D.A20250122829.law extRefs_A20250122829_0 = expectedExtFaults_A20250122829_0 := by decide +kernel

def extRefs_A20260043329_0 : List ExtParaRef := [⟨"§ 7, stk. 1", "A20260043329", "69 c", 1⟩]
def expectedExtFaults_A20260043329_0 : List ParaFault := [⟨"§ 7, stk. 1", "A20260043329 § 69 c", "repealed_para"⟩]
theorem ext_verified_A20260043329_0 : checkExtParaRefsTo DkLaw.D.A20260043329.law extRefs_A20260043329_0 = expectedExtFaults_A20260043329_0 := by decide +kernel

end DkLaw.C.A20200218730
