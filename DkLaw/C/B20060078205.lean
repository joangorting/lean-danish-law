import DkLaw.Basic
import DkLaw.D.A20260020729
import DkLaw.D.A20260064129

namespace DkLaw.C.B20060078205
open DkLaw

def extRefs_A20260020729_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260020729", "185 c", 0⟩, ⟨"§ 2, stk. 1", "A20260020729", "185 c", 0⟩, ⟨"§ 2, stk. 2", "A20260020729", "185 c", 0⟩, ⟨"§ 6", "A20260020729", "185 c", 1⟩]
def expectedExtFaults_A20260020729_0 : List ParaFault := []
theorem ext_verified_A20260020729_0 : checkExtParaRefsTo DkLaw.D.A20260020729.law extRefs_A20260020729_0 = expectedExtFaults_A20260020729_0 := by decide +kernel

def extRefs_A20260064129_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260064129", "186", 0⟩, ⟨"§ 2, stk. 1", "A20260064129", "186", 0⟩, ⟨"§ 2, stk. 2", "A20260064129", "186", 0⟩, ⟨"§ 6", "A20260064129", "186", 1⟩]
def expectedExtFaults_A20260064129_0 : List ParaFault := []
theorem ext_verified_A20260064129_0 : checkExtParaRefsTo DkLaw.D.A20260064129.law extRefs_A20260064129_0 = expectedExtFaults_A20260064129_0 := by decide +kernel

end DkLaw.C.B20060078205
