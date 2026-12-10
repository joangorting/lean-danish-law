import DkLaw.Basic
import DkLaw.D.A20260090229

namespace DkLaw.C.B20260114305
open DkLaw

def extRefs_A20260090229_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260090229", "24", 0⟩]
def expectedExtFaults_A20260090229_0 : List ParaFault := []
theorem ext_verified_A20260090229_0 : checkExtParaRefsTo DkLaw.D.A20260090229.law extRefs_A20260090229_0 = expectedExtFaults_A20260090229_0 := by decide +kernel

end DkLaw.C.B20260114305
