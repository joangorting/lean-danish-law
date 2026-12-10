import DkLaw.Basic
import DkLaw.D.A20240057229
import DkLaw.D.A20250101729

namespace DkLaw.C.A20240061430
open DkLaw

def extRefs_A20240057229_0 : List ExtParaRef := [⟨"§ 4, stk. 3", "A20240057229", "11 a", 8⟩]
def expectedExtFaults_A20240057229_0 : List ParaFault := []
theorem ext_verified_A20240057229_0 : checkExtParaRefsTo DkLaw.D.A20240057229.law extRefs_A20240057229_0 = expectedExtFaults_A20240057229_0 := by decide +kernel

def extRefs_A20250101729_0 : List ExtParaRef := [⟨"§ 14", "A20250101729", "29 j", 2⟩]
def expectedExtFaults_A20250101729_0 : List ParaFault := []
theorem ext_verified_A20250101729_0 : checkExtParaRefsTo DkLaw.D.A20250101729.law extRefs_A20250101729_0 = expectedExtFaults_A20250101729_0 := by decide +kernel

end DkLaw.C.A20240061430
