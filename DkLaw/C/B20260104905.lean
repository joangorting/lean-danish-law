import DkLaw.Basic
import DkLaw.D.A20210028530
import DkLaw.D.A20260089629

namespace DkLaw.C.B20260104905
open DkLaw

def extRefs_A20210028530_0 : List ExtParaRef := [⟨"§ 1", "A20210028530", "2", 2⟩, ⟨"§ 1", "A20210028530", "2", 3⟩, ⟨"Indledning (hjemmel)", "A20210028530", "6", 1⟩]
def expectedExtFaults_A20210028530_0 : List ParaFault := []
theorem ext_verified_A20210028530_0 : checkExtParaRefsTo DkLaw.D.A20210028530.law extRefs_A20210028530_0 = expectedExtFaults_A20210028530_0 := by decide +kernel

def extRefs_A20260089629_0 : List ExtParaRef := [⟨"§ 2", "A20260089629", "2", 0⟩]
def expectedExtFaults_A20260089629_0 : List ParaFault := []
theorem ext_verified_A20260089629_0 : checkExtParaRefsTo DkLaw.D.A20260089629.law extRefs_A20260089629_0 = expectedExtFaults_A20260089629_0 := by decide +kernel

end DkLaw.C.B20260104905
