import DkLaw.Basic
import DkLaw.D.A20260028529
import DkLaw.D.A20260066229

namespace DkLaw.C.A20210112229
open DkLaw

def extRefs_A20260028529_0 : List ExtParaRef := [⟨"§ 6, stk. 3", "A20260028529", "48", 0⟩]
def expectedExtFaults_A20260028529_0 : List ParaFault := []
theorem ext_verified_A20260028529_0 : checkExtParaRefsTo DkLaw.D.A20260028529.law extRefs_A20260028529_0 = expectedExtFaults_A20260028529_0 := by decide +kernel

def extRefs_A20260066229_0 : List ExtParaRef := [⟨"§ 25, stk. 2", "A20260066229", "2", 3⟩]
def expectedExtFaults_A20260066229_0 : List ParaFault := []
theorem ext_verified_A20260066229_0 : checkExtParaRefsTo DkLaw.D.A20260066229.law extRefs_A20260066229_0 = expectedExtFaults_A20260066229_0 := by decide +kernel

end DkLaw.C.A20210112229
