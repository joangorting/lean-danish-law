import DkLaw.Basic
import DkLaw.D.A20260096429

namespace DkLaw.C.B20130155205
open DkLaw

def extRefs_A20260096429_0 : List ExtParaRef := [⟨"§ 2", "A20260096429", "6", 1⟩, ⟨"§ 4", "A20260096429", "6", 1⟩, ⟨"§ 5", "A20260096429", "6", 1⟩, ⟨"§ 6, stk. 1", "A20260096429", "6", 1⟩, ⟨"Indledning (hjemmel)", "A20260096429", "6", 3⟩, ⟨"Indledning (hjemmel)", "A20260096429", "61", 6⟩, ⟨"Indledning (hjemmel)", "A20260096429", "64 a", 1⟩]
def expectedExtFaults_A20260096429_0 : List ParaFault := []
theorem ext_verified_A20260096429_0 : checkExtParaRefsTo DkLaw.D.A20260096429.law extRefs_A20260096429_0 = expectedExtFaults_A20260096429_0 := by decide +kernel

end DkLaw.C.B20130155205
