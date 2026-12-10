import DkLaw.Basic
import DkLaw.D.A20260098229

namespace DkLaw.C.B20260022705
open DkLaw

def extRefs_A20260098229_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260098229", "2", 4⟩]
def expectedExtFaults_A20260098229_0 : List ParaFault := []
theorem ext_verified_A20260098229_0 : checkExtParaRefsTo DkLaw.D.A20260098229.law extRefs_A20260098229_0 = expectedExtFaults_A20260098229_0 := by decide +kernel

end DkLaw.C.B20260022705
