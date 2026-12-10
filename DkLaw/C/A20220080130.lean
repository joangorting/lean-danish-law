import DkLaw.Basic
import DkLaw.D.A20250011629
import DkLaw.D.A20250068129

namespace DkLaw.C.A20220080130
open DkLaw

def extRefs_A20250011629_0 : List ExtParaRef := [⟨"§ 52, stk. 1", "A20250011629", "40", 3⟩]
def expectedExtFaults_A20250011629_0 : List ParaFault := []
theorem ext_verified_A20250011629_0 : checkExtParaRefsTo DkLaw.D.A20250011629.law extRefs_A20250011629_0 = expectedExtFaults_A20250011629_0 := by decide +kernel

def extRefs_A20250068129_0 : List ExtParaRef := [⟨"§ 3", "A20250068129", "2", 0⟩]
def expectedExtFaults_A20250068129_0 : List ParaFault := []
theorem ext_verified_A20250068129_0 : checkExtParaRefsTo DkLaw.D.A20250068129.law extRefs_A20250068129_0 = expectedExtFaults_A20250068129_0 := by decide +kernel

end DkLaw.C.A20220080130
