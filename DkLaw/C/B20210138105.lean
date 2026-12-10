import DkLaw.Basic
import DkLaw.D.A20210087630
import DkLaw.D.A20260080729

namespace DkLaw.C.B20210138105
open DkLaw

def extRefs_A20210087630_0 : List ExtParaRef := [⟨"§ 1", "A20210087630", "6", 1⟩, ⟨"§ 2", "A20210087630", "4", 1⟩, ⟨"§ 3", "A20210087630", "4", 1⟩, ⟨"Indledning (hjemmel)", "A20210087630", "4", 4⟩, ⟨"Indledning (hjemmel)", "A20210087630", "6", 2⟩]
def expectedExtFaults_A20210087630_0 : List ParaFault := []
theorem ext_verified_A20210087630_0 : checkExtParaRefsTo DkLaw.D.A20210087630.law extRefs_A20210087630_0 = expectedExtFaults_A20210087630_0 := by decide +kernel

def extRefs_A20260080729_0 : List ExtParaRef := [⟨"§ 1", "A20260080729", "1 a", 0⟩, ⟨"§ 2", "A20260080729", "31", 0⟩]
def expectedExtFaults_A20260080729_0 : List ParaFault := []
theorem ext_verified_A20260080729_0 : checkExtParaRefsTo DkLaw.D.A20260080729.law extRefs_A20260080729_0 = expectedExtFaults_A20260080729_0 := by decide +kernel

end DkLaw.C.B20210138105
