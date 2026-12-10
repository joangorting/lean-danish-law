import DkLaw.Basic
import DkLaw.D.A20260054429

namespace DkLaw.C.B20160044705
open DkLaw

def extRefs_A20260054429_0 : List ExtParaRef := [⟨"§ 9", "A20260054429", "73", 0⟩, ⟨"Indledning (hjemmel)", "A20260054429", "63 a", 1⟩, ⟨"Indledning (hjemmel)", "A20260054429", "63 a", 4⟩, ⟨"Indledning (hjemmel)", "A20260054429", "63 a", 7⟩, ⟨"Indledning (hjemmel)", "A20260054429", "68 a", 1⟩, ⟨"Indledning (hjemmel)", "A20260054429", "88", 0⟩, ⟨"Indledning (hjemmel)", "A20260054429", "90", 0⟩]
def expectedExtFaults_A20260054429_0 : List ParaFault := []
theorem ext_verified_A20260054429_0 : checkExtParaRefsTo DkLaw.D.A20260054429.law extRefs_A20260054429_0 = expectedExtFaults_A20260054429_0 := by decide +kernel

end DkLaw.C.B20160044705
