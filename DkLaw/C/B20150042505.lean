import DkLaw.Basic
import DkLaw.D.A20260098229

namespace DkLaw.C.B20150042505
open DkLaw

def extRefs_A20260098229_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260098229", "112", 0⟩, ⟨"Indledning (hjemmel)", "A20260098229", "114", 2⟩]
def expectedExtFaults_A20260098229_0 : List ParaFault := []
theorem ext_verified_A20260098229_0 : checkExtParaRefsTo DkLaw.D.A20260098229.law extRefs_A20260098229_0 = expectedExtFaults_A20260098229_0 := by decide +kernel

end DkLaw.C.B20150042505
