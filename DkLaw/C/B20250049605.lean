import DkLaw.Basic
import DkLaw.D.A20260054429

namespace DkLaw.C.B20250049605
open DkLaw

def extRefs_A20260054429_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260054429", "9 a", 1⟩, ⟨"Indledning (hjemmel)", "A20260054429", "9 a", 2⟩, ⟨"Indledning (hjemmel)", "A20260054429", "90", 1⟩, ⟨"Indledning (hjemmel)", "A20260054429", "92 b", 0⟩]
def expectedExtFaults_A20260054429_0 : List ParaFault := []
theorem ext_verified_A20260054429_0 : checkExtParaRefsTo DkLaw.D.A20260054429.law extRefs_A20260054429_0 = expectedExtFaults_A20260054429_0 := by decide +kernel

end DkLaw.C.B20250049605
