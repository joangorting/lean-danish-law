import DkLaw.Basic
import DkLaw.D.A20210112229
import DkLaw.D.A20250129429
import DkLaw.D.A20260005729

namespace DkLaw.C.B20170160805
open DkLaw

def extRefs_A20210112229_0 : List ExtParaRef := [⟨"§ 13, stk. 1", "A20210112229", "5", 0⟩, ⟨"§ 13, stk. 1", "A20210112229", "7", 0⟩]
def expectedExtFaults_A20210112229_0 : List ParaFault := []
theorem ext_verified_A20210112229_0 : checkExtParaRefsTo DkLaw.D.A20210112229.law extRefs_A20210112229_0 = expectedExtFaults_A20210112229_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 16, stk. 1", "A20250129429", "78", 2⟩, ⟨"§ 16, stk. 2", "A20250129429", "78", 3⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20260005729_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20260005729", "3", 0⟩, ⟨"§ 3, stk. 2", "A20260005729", "3", 0⟩]
def expectedExtFaults_A20260005729_0 : List ParaFault := []
theorem ext_verified_A20260005729_0 : checkExtParaRefsTo DkLaw.D.A20260005729.law extRefs_A20260005729_0 = expectedExtFaults_A20260005729_0 := by decide +kernel

end DkLaw.C.B20170160805
