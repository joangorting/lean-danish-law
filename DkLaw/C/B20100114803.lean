import DkLaw.Basic
import DkLaw.D.A20100107929
import DkLaw.D.A20250129429

namespace DkLaw.C.B20100114803
open DkLaw

def extRefs_A20100107929_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20100107929", "1", 0⟩]
def expectedExtFaults_A20100107929_0 : List ParaFault := []
theorem ext_verified_A20100107929_0 : checkExtParaRefsTo DkLaw.D.A20100107929.law extRefs_A20100107929_0 = expectedExtFaults_A20100107929_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 2, stk. 4", "A20250129429", "110 c", 0⟩, ⟨"§ 4, stk. 4", "A20250129429", "110 c", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

end DkLaw.C.B20100114803
