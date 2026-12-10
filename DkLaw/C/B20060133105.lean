import DkLaw.Basic
import DkLaw.D.A20250125029
import DkLaw.D.A20260089629

namespace DkLaw.C.B20060133105
open DkLaw

def extRefs_A20250125029_0 : List ExtParaRef := [⟨"§ 12, stk. 1", "A20250125029", "8", 0⟩]
def expectedExtFaults_A20250125029_0 : List ParaFault := []
theorem ext_verified_A20250125029_0 : checkExtParaRefsTo DkLaw.D.A20250125029.law extRefs_A20250125029_0 = expectedExtFaults_A20250125029_0 := by decide +kernel

def extRefs_A20260089629_0 : List ExtParaRef := [⟨"§ 6, stk. 2", "A20260089629", "160", 0⟩, ⟨"§ 11, stk. 2", "A20260089629", "258", 0⟩]
def expectedExtFaults_A20260089629_0 : List ParaFault := []
theorem ext_verified_A20260089629_0 : checkExtParaRefsTo DkLaw.D.A20260089629.law extRefs_A20260089629_0 = expectedExtFaults_A20260089629_0 := by decide +kernel

end DkLaw.C.B20060133105
