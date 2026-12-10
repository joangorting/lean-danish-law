import DkLaw.Basic
import DkLaw.D.A20210112229
import DkLaw.D.A20260001329

namespace DkLaw.C.A20160011229
open DkLaw

def extRefs_A20210112229_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20210112229", "5", 0⟩, ⟨"§ 3, stk. 1", "A20210112229", "7", 0⟩, ⟨"§ 17, stk. 2", "A20210112229", "5", 0⟩, ⟨"§ 17, stk. 2", "A20210112229", "6", 0⟩, ⟨"§ 17, stk. 2", "A20210112229", "7", 0⟩]
def expectedExtFaults_A20210112229_0 : List ParaFault := []
theorem ext_verified_A20210112229_0 : checkExtParaRefsTo DkLaw.D.A20210112229.law extRefs_A20210112229_0 = expectedExtFaults_A20210112229_0 := by decide +kernel

def extRefs_A20260001329_0 : List ExtParaRef := [⟨"§ 20, stk. 3", "A20260001329", "60", 0⟩]
def expectedExtFaults_A20260001329_0 : List ParaFault := []
theorem ext_verified_A20260001329_0 : checkExtParaRefsTo DkLaw.D.A20260001329.law extRefs_A20260001329_0 = expectedExtFaults_A20260001329_0 := by decide +kernel

end DkLaw.C.A20160011229
