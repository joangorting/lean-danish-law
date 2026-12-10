import DkLaw.Basic
import DkLaw.D.A20260062429

namespace DkLaw.C.B20240071005
open DkLaw

def extRefs_A20260062429_0 : List ExtParaRef := [⟨"§ 2", "A20260062429", "26", 3⟩, ⟨"Indledning (hjemmel)", "A20260062429", "23", 3⟩, ⟨"Indledning (hjemmel)", "A20260062429", "24", 3⟩, ⟨"Indledning (hjemmel)", "A20260062429", "25", 8⟩, ⟨"Indledning (hjemmel)", "A20260062429", "37", 7⟩, ⟨"Indledning (hjemmel)", "A20260062429", "41", 5⟩, ⟨"Indledning (hjemmel)", "A20260062429", "52", 0⟩, ⟨"Indledning (hjemmel)", "A20260062429", "65", 5⟩]
def expectedExtFaults_A20260062429_0 : List ParaFault := []
theorem ext_verified_A20260062429_0 : checkExtParaRefsTo DkLaw.D.A20260062429.law extRefs_A20260062429_0 = expectedExtFaults_A20260062429_0 := by decide +kernel

end DkLaw.C.B20240071005
