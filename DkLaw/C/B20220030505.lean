import DkLaw.Basic
import DkLaw.D.A20050139630
import DkLaw.D.A20260089629

namespace DkLaw.C.B20220030505
open DkLaw

def extRefs_A20050139630_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20050139630", "4", 0⟩]
def expectedExtFaults_A20050139630_0 : List ParaFault := []
theorem ext_verified_A20050139630_0 : checkExtParaRefsTo DkLaw.D.A20050139630.law extRefs_A20050139630_0 = expectedExtFaults_A20050139630_0 := by decide +kernel

def extRefs_A20260089629_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260089629", "235", 3⟩]
def expectedExtFaults_A20260089629_0 : List ParaFault := []
theorem ext_verified_A20260089629_0 : checkExtParaRefsTo DkLaw.D.A20260089629.law extRefs_A20260089629_0 = expectedExtFaults_A20260089629_0 := by decide +kernel

end DkLaw.C.B20220030505
