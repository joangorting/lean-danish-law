import DkLaw.Basic
import DkLaw.D.A20250068129
import DkLaw.D.A20250118429

namespace DkLaw.C.A20210185329
open DkLaw

def extRefs_A20250068129_0 : List ExtParaRef := [⟨"§ 4 a, stk. 4", "A20250068129", "2", 0⟩]
def expectedExtFaults_A20250068129_0 : List ParaFault := []
theorem ext_verified_A20250068129_0 : checkExtParaRefsTo DkLaw.D.A20250068129.law extRefs_A20250068129_0 = expectedExtFaults_A20250068129_0 := by decide +kernel

def extRefs_A20250118429_0 : List ExtParaRef := [⟨"§ 4 a, stk. 4", "A20250118429", "3", 0⟩]
def expectedExtFaults_A20250118429_0 : List ParaFault := []
theorem ext_verified_A20250118429_0 : checkExtParaRefsTo DkLaw.D.A20250118429.law extRefs_A20250118429_0 = expectedExtFaults_A20250118429_0 := by decide +kernel

end DkLaw.C.A20210185329
