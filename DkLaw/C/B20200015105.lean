import DkLaw.Basic
import DkLaw.D.A20170074629

namespace DkLaw.C.B20200015105
open DkLaw

def extRefs_A20170074629_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20170074629", "1", 2⟩, ⟨"Indledning (hjemmel)", "A20170074629", "3", 2⟩, ⟨"Indledning (hjemmel)", "A20170074629", "12", 2⟩]
def expectedExtFaults_A20170074629_0 : List ParaFault := []
theorem ext_verified_A20170074629_0 : checkExtParaRefsTo DkLaw.D.A20170074629.law extRefs_A20170074629_0 = expectedExtFaults_A20170074629_0 := by decide +kernel

end DkLaw.C.B20200015105
