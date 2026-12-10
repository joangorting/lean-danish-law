import DkLaw.Basic
import DkLaw.D.A20260054429

namespace DkLaw.C.B20210265705
open DkLaw

def extRefs_A20260054429_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260054429", "2 a", 0⟩, ⟨"Indledning (hjemmel)", "A20260054429", "6 g", 0⟩, ⟨"Indledning (hjemmel)", "A20260054429", "85 a", 0⟩, ⟨"Indledning (hjemmel)", "A20260054429", "88", 0⟩, ⟨"Indledning (hjemmel)", "A20260054429", "90", 0⟩]
def expectedExtFaults_A20260054429_0 : List ParaFault := []
theorem ext_verified_A20260054429_0 : checkExtParaRefsTo DkLaw.D.A20260054429.law extRefs_A20260054429_0 = expectedExtFaults_A20260054429_0 := by decide +kernel

end DkLaw.C.B20210265705
