import DkLaw.Basic
import DkLaw.D.A20210112229
import DkLaw.D.A20250033129

namespace DkLaw.C.A20190066729
open DkLaw

def extRefs_A20210112229_0 : List ExtParaRef := [⟨"§ 3, stk. 2", "A20210112229", "5", 0⟩, ⟨"§ 3, stk. 2", "A20210112229", "7", 0⟩]
def expectedExtFaults_A20210112229_0 : List ParaFault := []
theorem ext_verified_A20210112229_0 : checkExtParaRefsTo DkLaw.D.A20210112229.law extRefs_A20210112229_0 = expectedExtFaults_A20210112229_0 := by decide +kernel

def extRefs_A20250033129_0 : List ExtParaRef := [⟨"§ 5, stk. 6", "A20250033129", "226", 0⟩, ⟨"§ 5, stk. 6", "A20250033129", "232", 0⟩]
def expectedExtFaults_A20250033129_0 : List ParaFault := []
theorem ext_verified_A20250033129_0 : checkExtParaRefsTo DkLaw.D.A20250033129.law extRefs_A20250033129_0 = expectedExtFaults_A20250033129_0 := by decide +kernel

end DkLaw.C.A20190066729
