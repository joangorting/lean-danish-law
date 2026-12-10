import DkLaw.Basic
import DkLaw.D.A20230105229

namespace DkLaw.C.B20260108805
open DkLaw

def extRefs_A20230105229_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20230105229", "9", 1⟩]
def expectedExtFaults_A20230105229_0 : List ParaFault := []
theorem ext_verified_A20230105229_0 : checkExtParaRefsTo DkLaw.D.A20230105229.law extRefs_A20230105229_0 = expectedExtFaults_A20230105229_0 := by decide +kernel

end DkLaw.C.B20260108805
