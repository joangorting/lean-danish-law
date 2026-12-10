import DkLaw.Basic
import DkLaw.D.A20230063929

namespace DkLaw.C.B20250023805
open DkLaw

def extRefs_A20230063929_0 : List ExtParaRef := [⟨"§ 3, stk. 3", "A20230063929", "55", 1⟩, ⟨"§ 56, stk. 2", "A20230063929", "1", 1⟩, ⟨"Indledning (hjemmel)", "A20230063929", "23", 4⟩, ⟨"Indledning (hjemmel)", "A20230063929", "40", 4⟩, ⟨"Indledning (hjemmel)", "A20230063929", "41", 1⟩, ⟨"Indledning (hjemmel)", "A20230063929", "43", 2⟩, ⟨"Indledning (hjemmel)", "A20230063929", "44", 2⟩, ⟨"Indledning (hjemmel)", "A20230063929", "45", 1⟩, ⟨"Indledning (hjemmel)", "A20230063929", "49", 1⟩, ⟨"Indledning (hjemmel)", "A20230063929", "49", 2⟩, ⟨"Indledning (hjemmel)", "A20230063929", "49", 3⟩, ⟨"Indledning (hjemmel)", "A20230063929", "49", 6⟩, ⟨"Indledning (hjemmel)", "A20230063929", "52 b", 0⟩, ⟨"Indledning (hjemmel)", "A20230063929", "52 c", 1⟩, ⟨"Indledning (hjemmel)", "A20230063929", "52 c", 2⟩, ⟨"Indledning (hjemmel)", "A20230063929", "52 c", 4⟩, ⟨"Indledning (hjemmel)", "A20230063929", "53", 0⟩, ⟨"Indledning (hjemmel)", "A20230063929", "54", 3⟩]
def expectedExtFaults_A20230063929_0 : List ParaFault := []
theorem ext_verified_A20230063929_0 : checkExtParaRefsTo DkLaw.D.A20230063929.law extRefs_A20230063929_0 = expectedExtFaults_A20230063929_0 := by decide +kernel

end DkLaw.C.B20250023805
