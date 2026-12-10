import DkLaw.Basic
import DkLaw.D.A20230105129
import DkLaw.D.A20260001329

namespace DkLaw.C.B20070122005
open DkLaw

def extRefs_A20230105129_0 : List ExtParaRef := [⟨"§ 1", "A20230105129", "25", 3⟩, ⟨"§ 1", "A20230105129", "25", 1⟩, ⟨"§ 5, stk. 1", "A20230105129", "1", 0⟩, ⟨"§ 7, stk. 3", "A20230105129", "19", 2⟩, ⟨"§ 23, stk. 3", "A20230105129", "25", 1⟩]
def expectedExtFaults_A20230105129_0 : List ParaFault := []
theorem ext_verified_A20230105129_0 : checkExtParaRefsTo DkLaw.D.A20230105129.law extRefs_A20230105129_0 = expectedExtFaults_A20230105129_0 := by decide +kernel

def extRefs_A20260001329_0 : List ExtParaRef := [⟨"§ 7, stk. 4", "A20260001329", "68", 1⟩]
def expectedExtFaults_A20260001329_0 : List ParaFault := []
theorem ext_verified_A20260001329_0 : checkExtParaRefsTo DkLaw.D.A20260001329.law extRefs_A20260001329_0 = expectedExtFaults_A20260001329_0 := by decide +kernel

end DkLaw.C.B20070122005
