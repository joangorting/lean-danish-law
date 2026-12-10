import DkLaw.Basic
import DkLaw.D.A20230054229
import DkLaw.D.A20250056829
import DkLaw.D.A20260001329

namespace DkLaw.C.A20250053729
open DkLaw

def extRefs_A20230054229_0 : List ExtParaRef := [⟨"§ 35", "A20230054229", "3", 1⟩]
def expectedExtFaults_A20230054229_0 : List ParaFault := [⟨"§ 35", "A20230054229 § 3", "repealed_para"⟩]
theorem ext_verified_A20230054229_0 : checkExtParaRefsTo DkLaw.D.A20230054229.law extRefs_A20230054229_0 = expectedExtFaults_A20230054229_0 := by decide +kernel

def extRefs_A20250056829_0 : List ExtParaRef := [⟨"§ 5, stk. 10", "A20250056829", "14", 1⟩]
def expectedExtFaults_A20250056829_0 : List ParaFault := []
theorem ext_verified_A20250056829_0 : checkExtParaRefsTo DkLaw.D.A20250056829.law extRefs_A20250056829_0 = expectedExtFaults_A20250056829_0 := by decide +kernel

def extRefs_A20260001329_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260001329", "60", 0⟩, ⟨"§ 2, stk. 3", "A20260001329", "24", 3⟩]
def expectedExtFaults_A20260001329_0 : List ParaFault := []
theorem ext_verified_A20260001329_0 : checkExtParaRefsTo DkLaw.D.A20260001329.law extRefs_A20260001329_0 = expectedExtFaults_A20260001329_0 := by decide +kernel

end DkLaw.C.A20250053729
