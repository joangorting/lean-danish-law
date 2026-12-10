import DkLaw.Basic
import DkLaw.D.A20200014529
import DkLaw.D.A20260097629

namespace DkLaw.C.B20230017505
open DkLaw

def extRefs_A20200014529_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20200014529", "4", 2⟩]
def expectedExtFaults_A20200014529_0 : List ParaFault := []
theorem ext_verified_A20200014529_0 : checkExtParaRefsTo DkLaw.D.A20200014529.law extRefs_A20200014529_0 = expectedExtFaults_A20200014529_0 := by decide +kernel

def extRefs_A20260097629_0 : List ExtParaRef := [⟨"§ 1", "A20260097629", "26", 1⟩, ⟨"§ 1", "A20260097629", "26 b", 1⟩, ⟨"§ 1", "A20260097629", "26 b", 2⟩, ⟨"§ 1", "A20260097629", "26 b", 3⟩, ⟨"§ 1", "A20260097629", "26 b", 5⟩, ⟨"§ 1", "A20260097629", "26 c", 3⟩]
def expectedExtFaults_A20260097629_0 : List ParaFault := []
theorem ext_verified_A20260097629_0 : checkExtParaRefsTo DkLaw.D.A20260097629.law extRefs_A20260097629_0 = expectedExtFaults_A20260097629_0 := by decide +kernel

end DkLaw.C.B20230017505
