import DkLaw.Basic
import DkLaw.D.A20230063929

namespace DkLaw.C.B20240143505
open DkLaw

def extRefs_A20230063929_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20230063929", "37", 1⟩, ⟨"Indledning (hjemmel)", "A20230063929", "37", 3⟩, ⟨"Indledning (hjemmel)", "A20230063929", "49", 3⟩, ⟨"Indledning (hjemmel)", "A20230063929", "52 c", 1⟩, ⟨"Indledning (hjemmel)", "A20230063929", "54", 3⟩]
def expectedExtFaults_A20230063929_0 : List ParaFault := []
theorem ext_verified_A20230063929_0 : checkExtParaRefsTo DkLaw.D.A20230063929.law extRefs_A20230063929_0 = expectedExtFaults_A20230063929_0 := by decide +kernel

end DkLaw.C.B20240143505
