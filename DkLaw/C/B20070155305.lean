import DkLaw.Basic
import DkLaw.D.A20210134729
import DkLaw.D.A20250117629

namespace DkLaw.C.B20070155305
open DkLaw

def extRefs_A20210134729_0 : List ExtParaRef := [⟨"§ 12", "A20210134729", "37", 2⟩, ⟨"§ 12", "A20210134729", "37", 3⟩, ⟨"Indledning (hjemmel)", "A20210134729", "39", 0⟩]
def expectedExtFaults_A20210134729_0 : List ParaFault := []
theorem ext_verified_A20210134729_0 : checkExtParaRefsTo DkLaw.D.A20210134729.law extRefs_A20210134729_0 = expectedExtFaults_A20210134729_0 := by decide +kernel

def extRefs_A20250117629_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20250117629", "38", 0⟩]
def expectedExtFaults_A20250117629_0 : List ParaFault := []
theorem ext_verified_A20250117629_0 : checkExtParaRefsTo DkLaw.D.A20250117629.law extRefs_A20250117629_0 = expectedExtFaults_A20250117629_0 := by decide +kernel

end DkLaw.C.B20070155305
