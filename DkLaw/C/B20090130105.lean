import DkLaw.Basic
import DkLaw.D.A20120010129
import DkLaw.D.A20260020729

namespace DkLaw.C.B20090130105
open DkLaw

def extRefs_A20120010129_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20120010129", "3", 0⟩]
def expectedExtFaults_A20120010129_0 : List ParaFault := []
theorem ext_verified_A20120010129_0 : checkExtParaRefsTo DkLaw.D.A20120010129.law extRefs_A20120010129_0 = expectedExtFaults_A20120010129_0 := by decide +kernel

def extRefs_A20260020729_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260020729", "77", 2⟩, ⟨"Indledning (hjemmel)", "A20260020729", "77", 3⟩]
def expectedExtFaults_A20260020729_0 : List ParaFault := []
theorem ext_verified_A20260020729_0 : checkExtParaRefsTo DkLaw.D.A20260020729.law extRefs_A20260020729_0 = expectedExtFaults_A20260020729_0 := by decide +kernel

end DkLaw.C.B20090130105
