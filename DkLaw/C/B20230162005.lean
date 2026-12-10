import DkLaw.Basic
import DkLaw.D.A20240090729
import DkLaw.D.A20260097629

namespace DkLaw.C.B20230162005
open DkLaw

def extRefs_A20240090729_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20240090729", "19", 2⟩, ⟨"§ 1, stk. 1", "A20240090729", "19", 6⟩, ⟨"§ 2", "A20240090729", "37", 0⟩, ⟨"Indledning (hjemmel)", "A20240090729", "19", 6⟩]
def expectedExtFaults_A20240090729_0 : List ParaFault := []
theorem ext_verified_A20240090729_0 : checkExtParaRefsTo DkLaw.D.A20240090729.law extRefs_A20240090729_0 = expectedExtFaults_A20240090729_0 := by decide +kernel

def extRefs_A20260097629_0 : List ExtParaRef := [⟨"§ 3, stk. 2", "A20260097629", "15", 1⟩]
def expectedExtFaults_A20260097629_0 : List ParaFault := []
theorem ext_verified_A20260097629_0 : checkExtParaRefsTo DkLaw.D.A20260097629.law extRefs_A20260097629_0 = expectedExtFaults_A20260097629_0 := by decide +kernel

end DkLaw.C.B20230162005
