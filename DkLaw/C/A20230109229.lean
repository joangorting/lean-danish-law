import DkLaw.Basic
import DkLaw.D.A20210112229
import DkLaw.D.A20260068029

namespace DkLaw.C.A20230109229
open DkLaw

def extRefs_A20210112229_0 : List ExtParaRef := [⟨"§ 21, stk. 1", "A20210112229", "35", 1⟩]
def expectedExtFaults_A20210112229_0 : List ParaFault := []
theorem ext_verified_A20210112229_0 : checkExtParaRefsTo DkLaw.D.A20210112229.law extRefs_A20210112229_0 = expectedExtFaults_A20210112229_0 := by decide +kernel

def extRefs_A20260068029_0 : List ExtParaRef := [⟨"§ 23 a, stk. 1", "A20260068029", "64 a", 0⟩]
def expectedExtFaults_A20260068029_0 : List ParaFault := []
theorem ext_verified_A20260068029_0 : checkExtParaRefsTo DkLaw.D.A20260068029.law extRefs_A20260068029_0 = expectedExtFaults_A20260068029_0 := by decide +kernel

end DkLaw.C.A20230109229
