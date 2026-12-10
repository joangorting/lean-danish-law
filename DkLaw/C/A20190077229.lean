import DkLaw.Basic
import DkLaw.D.A20210112229
import DkLaw.D.A20250129829

namespace DkLaw.C.A20190077229
open DkLaw

def extRefs_A20210112229_0 : List ExtParaRef := [⟨"§ 14, stk. 8", "A20210112229", "6", 0⟩]
def expectedExtFaults_A20210112229_0 : List ParaFault := []
theorem ext_verified_A20210112229_0 : checkExtParaRefsTo DkLaw.D.A20210112229.law extRefs_A20210112229_0 = expectedExtFaults_A20210112229_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 14, stk. 8", "A20250129829", "257", 1⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

end DkLaw.C.A20190077229
