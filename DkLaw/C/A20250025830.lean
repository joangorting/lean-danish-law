import DkLaw.Basic
import DkLaw.D.A20120035430
import DkLaw.D.A20250128629

namespace DkLaw.C.A20250025830
open DkLaw

def extRefs_A20120035430_0 : List ExtParaRef := [⟨"§ 38, stk. 5", "A20120035430", "16", 0⟩]
def expectedExtFaults_A20120035430_0 : List ParaFault := []
theorem ext_verified_A20120035430_0 : checkExtParaRefsTo DkLaw.D.A20120035430.law extRefs_A20120035430_0 = expectedExtFaults_A20120035430_0 := by decide +kernel

def extRefs_A20250128629_0 : List ExtParaRef := [⟨"§ 38, stk. 3", "A20250128629", "30 a", 5⟩]
def expectedExtFaults_A20250128629_0 : List ParaFault := []
theorem ext_verified_A20250128629_0 : checkExtParaRefsTo DkLaw.D.A20250128629.law extRefs_A20250128629_0 = expectedExtFaults_A20250128629_0 := by decide +kernel

end DkLaw.C.A20250025830
