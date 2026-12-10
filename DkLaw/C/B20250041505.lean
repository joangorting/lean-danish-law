import DkLaw.Basic
import DkLaw.D.A20120010129
import DkLaw.D.A20260020729

namespace DkLaw.C.B20250041505
open DkLaw

def extRefs_A20120010129_0 : List ExtParaRef := [⟨"§ 28", "A20120010129", "3", 0⟩]
def expectedExtFaults_A20120010129_0 : List ParaFault := []
theorem ext_verified_A20120010129_0 : checkExtParaRefsTo DkLaw.D.A20120010129.law extRefs_A20120010129_0 = expectedExtFaults_A20120010129_0 := by decide +kernel

def extRefs_A20260020729_0 : List ExtParaRef := [⟨"§ 6, stk. 2", "A20260020729", "3", 0⟩, ⟨"§ 6, stk. 2", "A20260020729", "61 a", 0⟩, ⟨"§ 6, stk. 2", "A20260020729", "59", 1⟩, ⟨"§ 6, stk. 2", "A20260020729", "59", 2⟩]
def expectedExtFaults_A20260020729_0 : List ParaFault := []
theorem ext_verified_A20260020729_0 : checkExtParaRefsTo DkLaw.D.A20260020729.law extRefs_A20260020729_0 = expectedExtFaults_A20260020729_0 := by decide +kernel

end DkLaw.C.B20250041505
