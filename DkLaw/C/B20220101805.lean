import DkLaw.Basic
import DkLaw.D.A20260098229

namespace DkLaw.C.B20220101805
open DkLaw

def extRefs_A20260098229_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260098229", "89", 2⟩, ⟨"Indledning (hjemmel)", "A20260098229", "105", 2⟩]
def expectedExtFaults_A20260098229_0 : List ParaFault := []
theorem ext_verified_A20260098229_0 : checkExtParaRefsTo DkLaw.D.A20260098229.law extRefs_A20260098229_0 = expectedExtFaults_A20260098229_0 := by decide +kernel

end DkLaw.C.B20220101805
