import DkLaw.Basic
import DkLaw.D.A20260054429

namespace DkLaw.C.B20260089005
open DkLaw

def extRefs_A20260054429_0 : List ExtParaRef := [⟨"§ 4", "A20260054429", "25", 2⟩, ⟨"Indledning (hjemmel)", "A20260054429", "25", 1⟩, ⟨"Indledning (hjemmel)", "A20260054429", "26", 3⟩, ⟨"Indledning (hjemmel)", "A20260054429", "73 a", 3⟩, ⟨"Indledning (hjemmel)", "A20260054429", "78", 7⟩, ⟨"Indledning (hjemmel)", "A20260054429", "88", 0⟩]
def expectedExtFaults_A20260054429_0 : List ParaFault := []
theorem ext_verified_A20260054429_0 : checkExtParaRefsTo DkLaw.D.A20260054429.law extRefs_A20260054429_0 = expectedExtFaults_A20260054429_0 := by decide +kernel

end DkLaw.C.B20260089005
