import DkLaw.Basic
import DkLaw.D.A20260097629

namespace DkLaw.C.B20130135205
open DkLaw

def extRefs_A20260097629_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260097629", "24 a", 6⟩, ⟨"Indledning (hjemmel)", "A20260097629", "32 a", 2⟩]
def expectedExtFaults_A20260097629_0 : List ParaFault := []
theorem ext_verified_A20260097629_0 : checkExtParaRefsTo DkLaw.D.A20260097629.law extRefs_A20260097629_0 = expectedExtFaults_A20260097629_0 := by decide +kernel

end DkLaw.C.B20130135205
