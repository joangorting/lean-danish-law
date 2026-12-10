import DkLaw.Basic
import DkLaw.D.A20250033129
import DkLaw.D.A20260046829

namespace DkLaw.C.B20140023905
open DkLaw

def extRefs_A20250033129_0 : List ExtParaRef := [⟨"§ 15, stk. 7", "A20250033129", "144", 0⟩, ⟨"§ 15, stk. 7", "A20250033129", "149", 0⟩]
def expectedExtFaults_A20250033129_0 : List ParaFault := []
theorem ext_verified_A20250033129_0 : checkExtParaRefsTo DkLaw.D.A20250033129.law extRefs_A20250033129_0 = expectedExtFaults_A20250033129_0 := by decide +kernel

def extRefs_A20260046829_0 : List ExtParaRef := [⟨"§ 1", "A20260046829", "131", 1⟩, ⟨"§ 6, stk. 2", "A20260046829", "131", 6⟩]
def expectedExtFaults_A20260046829_0 : List ParaFault := []
theorem ext_verified_A20260046829_0 : checkExtParaRefsTo DkLaw.D.A20260046829.law extRefs_A20260046829_0 = expectedExtFaults_A20260046829_0 := by decide +kernel

end DkLaw.C.B20140023905
