import DkLaw.Basic
import DkLaw.D.A20210134729
import DkLaw.D.A20240092729

namespace DkLaw.C.B20070155205
open DkLaw

def extRefs_A20210134729_0 : List ExtParaRef := [⟨"§ 8", "A20210134729", "95", 2⟩, ⟨"§ 8", "A20210134729", "95", 3⟩, ⟨"§ 9, stk. 4", "A20210134729", "95", 2⟩, ⟨"§ 9, stk. 4", "A20210134729", "95", 3⟩, ⟨"Indledning (hjemmel)", "A20210134729", "95", 4⟩]
def expectedExtFaults_A20210134729_0 : List ParaFault := []
theorem ext_verified_A20210134729_0 : checkExtParaRefsTo DkLaw.D.A20210134729.law extRefs_A20210134729_0 = expectedExtFaults_A20210134729_0 := by decide +kernel

def extRefs_A20240092729_0 : List ExtParaRef := [⟨"§ 7", "A20240092729", "1", 0⟩, ⟨"§ 7", "A20240092729", "2", 0⟩]
def expectedExtFaults_A20240092729_0 : List ParaFault := []
theorem ext_verified_A20240092729_0 : checkExtParaRefsTo DkLaw.D.A20240092729.law extRefs_A20240092729_0 = expectedExtFaults_A20240092729_0 := by decide +kernel

end DkLaw.C.B20070155205
