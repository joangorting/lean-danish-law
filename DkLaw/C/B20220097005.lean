import DkLaw.Basic
import DkLaw.D.A20240116229

namespace DkLaw.C.B20220097005
open DkLaw

def extRefs_A20240116229_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240116229", "9 j", 0⟩]
def expectedExtFaults_A20240116229_0 : List ParaFault := []
theorem ext_verified_A20240116229_0 : checkExtParaRefsTo DkLaw.D.A20240116229.law extRefs_A20240116229_0 = expectedExtFaults_A20240116229_0 := by decide +kernel

end DkLaw.C.B20220097005
