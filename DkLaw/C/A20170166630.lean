import DkLaw.Basic
import DkLaw.D.A20150052430
import DkLaw.D.A20240141929
import DkLaw.D.A20250118429

namespace DkLaw.C.A20170166630
open DkLaw

def extRefs_A20150052430_0 : List ExtParaRef := [⟨"§ 10, stk. 2", "A20150052430", "3", 0⟩]
def expectedExtFaults_A20150052430_0 : List ParaFault := []
theorem ext_verified_A20150052430_0 : checkExtParaRefsTo DkLaw.D.A20150052430.law extRefs_A20150052430_0 = expectedExtFaults_A20150052430_0 := by decide +kernel

def extRefs_A20240141929_0 : List ExtParaRef := [⟨"§ 34, stk. 2", "A20240141929", "20", 3⟩, ⟨"§ 37", "A20240141929", "15", 0⟩, ⟨"§ 37", "A20240141929", "16", 0⟩, ⟨"§ 37", "A20240141929", "20", 0⟩]
def expectedExtFaults_A20240141929_0 : List ParaFault := [⟨"§ 34, stk. 2", "A20240141929 § 20, stk. 3", "stk_out_of_range"⟩]
theorem ext_verified_A20240141929_0 : checkExtParaRefsTo DkLaw.D.A20240141929.law extRefs_A20240141929_0 = expectedExtFaults_A20240141929_0 := by decide +kernel

def extRefs_A20250118429_0 : List ExtParaRef := [⟨"§ 6, stk. 3", "A20250118429", "8", 3⟩, ⟨"§ 6, stk. 3", "A20250118429", "12", 0⟩, ⟨"§ 9, stk. 3", "A20250118429", "3", 0⟩, ⟨"§ 40", "A20250118429", "30", 0⟩, ⟨"§ 40", "A20250118429", "31", 0⟩]
def expectedExtFaults_A20250118429_0 : List ParaFault := []
theorem ext_verified_A20250118429_0 : checkExtParaRefsTo DkLaw.D.A20250118429.law extRefs_A20250118429_0 = expectedExtFaults_A20250118429_0 := by decide +kernel

end DkLaw.C.A20170166630
