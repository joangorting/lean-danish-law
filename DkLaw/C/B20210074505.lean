import DkLaw.Basic
import DkLaw.D.A20180069930
import DkLaw.D.A20240043529

namespace DkLaw.C.B20210074505
open DkLaw

def extRefs_A20180069930_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20180069930", "5", 0⟩]
def expectedExtFaults_A20180069930_0 : List ParaFault := []
theorem ext_verified_A20180069930_0 : checkExtParaRefsTo DkLaw.D.A20180069930.law extRefs_A20180069930_0 = expectedExtFaults_A20180069930_0 := by decide +kernel

def extRefs_A20240043529_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20240043529", "90", 1⟩, ⟨"§ 2, stk. 1", "A20240043529", "90", 2⟩, ⟨"§ 2, stk. 1", "A20240043529", "90", 0⟩]
def expectedExtFaults_A20240043529_0 : List ParaFault := []
theorem ext_verified_A20240043529_0 : checkExtParaRefsTo DkLaw.D.A20240043529.law extRefs_A20240043529_0 = expectedExtFaults_A20240043529_0 := by decide +kernel

end DkLaw.C.B20210074505
