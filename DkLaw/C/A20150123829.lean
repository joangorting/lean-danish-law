import DkLaw.Basic
import DkLaw.D.A20240116229
import DkLaw.D.A20260066729

namespace DkLaw.C.A20150123829
open DkLaw

def extRefs_A20240116229_0 : List ExtParaRef := [⟨"§ 17, stk. 3", "A20240116229", "13", 0⟩]
def expectedExtFaults_A20240116229_0 : List ParaFault := []
theorem ext_verified_A20240116229_0 : checkExtParaRefsTo DkLaw.D.A20240116229.law extRefs_A20240116229_0 = expectedExtFaults_A20240116229_0 := by decide +kernel

def extRefs_A20260066729_0 : List ExtParaRef := [⟨"§ 3, stk. 4", "A20260066729", "7", 0⟩]
def expectedExtFaults_A20260066729_0 : List ParaFault := []
theorem ext_verified_A20260066729_0 : checkExtParaRefsTo DkLaw.D.A20260066729.law extRefs_A20260066729_0 = expectedExtFaults_A20260066729_0 := by decide +kernel

end DkLaw.C.A20150123829
