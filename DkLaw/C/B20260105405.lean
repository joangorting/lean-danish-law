import DkLaw.Basic
import DkLaw.D.A20260046629

namespace DkLaw.C.B20260105405
open DkLaw

def extRefs_A20260046629_0 : List ExtParaRef := [⟨"§ 1", "A20260046629", "10", 6⟩, ⟨"Indledning (hjemmel)", "A20260046629", "10", 12⟩]
def expectedExtFaults_A20260046629_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20260046629 § 10, stk. 12", "stk_out_of_range"⟩]
theorem ext_verified_A20260046629_0 : checkExtParaRefsTo DkLaw.D.A20260046629.law extRefs_A20260046629_0 = expectedExtFaults_A20260046629_0 := by decide +kernel

end DkLaw.C.B20260105405
