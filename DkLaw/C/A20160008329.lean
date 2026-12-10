import DkLaw.Basic
import DkLaw.D.A20210112229
import DkLaw.D.A20250122829

namespace DkLaw.C.A20160008329
open DkLaw

def extRefs_A20210112229_0 : List ExtParaRef := [⟨"§ 7", "A20210112229", "5", 0⟩, ⟨"§ 7", "A20210112229", "7", 0⟩, ⟨"§ 9, stk. 2", "A20210112229", "5", 0⟩, ⟨"§ 9, stk. 2", "A20210112229", "7", 0⟩]
def expectedExtFaults_A20210112229_0 : List ParaFault := []
theorem ext_verified_A20210112229_0 : checkExtParaRefsTo DkLaw.D.A20210112229.law extRefs_A20210112229_0 = expectedExtFaults_A20210112229_0 := by decide +kernel

def extRefs_A20250122829_0 : List ExtParaRef := [⟨"§ 25 a", "A20250122829", "35 b", 3⟩]
def expectedExtFaults_A20250122829_0 : List ParaFault := []
theorem ext_verified_A20250122829_0 : checkExtParaRefsTo DkLaw.D.A20250122829.law extRefs_A20250122829_0 = expectedExtFaults_A20250122829_0 := by decide +kernel

end DkLaw.C.A20160008329
