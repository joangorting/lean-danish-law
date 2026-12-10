import DkLaw.Basic
import DkLaw.D.A20170001329
import DkLaw.D.A20210112229

namespace DkLaw.C.B20080028105
open DkLaw

def extRefs_A20170001329_0 : List ExtParaRef := [⟨"§ 4, stk. 4", "A20170001329", "7", 0⟩, ⟨"§ 5, stk. 1", "A20170001329", "7", 0⟩, ⟨"§ 8, stk. 3", "A20170001329", "12", 3⟩, ⟨"Indledning (hjemmel)", "A20170001329", "11", 0⟩, ⟨"Indledning (hjemmel)", "A20170001329", "12", 0⟩, ⟨"Indledning (hjemmel)", "A20170001329", "13", 0⟩]
def expectedExtFaults_A20170001329_0 : List ParaFault := []
theorem ext_verified_A20170001329_0 : checkExtParaRefsTo DkLaw.D.A20170001329.law extRefs_A20170001329_0 = expectedExtFaults_A20170001329_0 := by decide +kernel

def extRefs_A20210112229_0 : List ExtParaRef := [⟨"§ 4, stk. 4", "A20210112229", "5", 0⟩, ⟨"§ 5, stk. 1", "A20210112229", "5", 0⟩]
def expectedExtFaults_A20210112229_0 : List ParaFault := []
theorem ext_verified_A20210112229_0 : checkExtParaRefsTo DkLaw.D.A20210112229.law extRefs_A20210112229_0 = expectedExtFaults_A20210112229_0 := by decide +kernel

end DkLaw.C.B20080028105
