import DkLaw.Basic
import DkLaw.D.A20260098229

namespace DkLaw.C.B20220101405
open DkLaw

def extRefs_A20260098229_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260098229", "110", 1⟩, ⟨"§ 1, stk. 2", "A20260098229", "110", 2⟩, ⟨"Indledning (hjemmel)", "A20260098229", "110", 3⟩]
def expectedExtFaults_A20260098229_0 : List ParaFault := []
theorem ext_verified_A20260098229_0 : checkExtParaRefsTo DkLaw.D.A20260098229.law extRefs_A20260098229_0 = expectedExtFaults_A20260098229_0 := by decide +kernel

end DkLaw.C.B20220101405
