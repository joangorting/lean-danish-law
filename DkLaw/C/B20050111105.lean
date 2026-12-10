import DkLaw.Basic
import DkLaw.D.A20260084929
import DkLaw.D.A20260098429

namespace DkLaw.C.B20050111105
open DkLaw

def extRefs_A20260084929_0 : List ExtParaRef := [⟨"§ 1", "A20260084929", "13 a", 0⟩]
def expectedExtFaults_A20260084929_0 : List ParaFault := []
theorem ext_verified_A20260084929_0 : checkExtParaRefsTo DkLaw.D.A20260084929.law extRefs_A20260084929_0 = expectedExtFaults_A20260084929_0 := by decide +kernel

def extRefs_A20260098429_0 : List ExtParaRef := [⟨"§ 1", "A20260098429", "1", 1⟩]
def expectedExtFaults_A20260098429_0 : List ParaFault := []
theorem ext_verified_A20260098429_0 : checkExtParaRefsTo DkLaw.D.A20260098429.law extRefs_A20260098429_0 = expectedExtFaults_A20260098429_0 := by decide +kernel

end DkLaw.C.B20050111105
