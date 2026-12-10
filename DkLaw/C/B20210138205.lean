import DkLaw.Basic
import DkLaw.D.A20210087630
import DkLaw.D.A20260080829

namespace DkLaw.C.B20210138205
open DkLaw

def extRefs_A20210087630_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20210087630", "3", 1⟩, ⟨"§ 2", "A20210087630", "1", 1⟩, ⟨"Indledning (hjemmel)", "A20210087630", "1", 4⟩, ⟨"Indledning (hjemmel)", "A20210087630", "3", 3⟩]
def expectedExtFaults_A20210087630_0 : List ParaFault := []
theorem ext_verified_A20210087630_0 : checkExtParaRefsTo DkLaw.D.A20210087630.law extRefs_A20210087630_0 = expectedExtFaults_A20210087630_0 := by decide +kernel

def extRefs_A20260080829_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260080829", "74", 0⟩, ⟨"§ 2", "A20260080829", "77 a", 0⟩]
def expectedExtFaults_A20260080829_0 : List ParaFault := []
theorem ext_verified_A20260080829_0 : checkExtParaRefsTo DkLaw.D.A20260080829.law extRefs_A20260080829_0 = expectedExtFaults_A20260080829_0 := by decide +kernel

end DkLaw.C.B20210138205
