import DkLaw.Basic
import DkLaw.D.A20260046429

namespace DkLaw.C.B20180045705
open DkLaw

def extRefs_A20260046429_0 : List ExtParaRef := [⟨"§ 1", "A20260046429", "58 a", 0⟩, ⟨"Indledning (hjemmel)", "A20260046429", "58 a", 3⟩]
def expectedExtFaults_A20260046429_0 : List ParaFault := [⟨"§ 1", "A20260046429 § 58 a", "repealed_para"⟩, ⟨"Indledning (hjemmel)", "A20260046429 § 58 a", "repealed_para"⟩]
theorem ext_verified_A20260046429_0 : checkExtParaRefsTo DkLaw.D.A20260046429.law extRefs_A20260046429_0 = expectedExtFaults_A20260046429_0 := by decide +kernel

end DkLaw.C.B20180045705
