import DkLaw.Basic
import DkLaw.D.A20230063929

namespace DkLaw.C.B20110072005
open DkLaw

def extRefs_A20230063929_0 : List ExtParaRef := [⟨"§ 10, stk. 2", "A20230063929", "1", 1⟩, ⟨"Indledning (hjemmel)", "A20230063929", "6", 1⟩, ⟨"Indledning (hjemmel)", "A20230063929", "6", 2⟩, ⟨"Indledning (hjemmel)", "A20230063929", "49", 1⟩, ⟨"Indledning (hjemmel)", "A20230063929", "49", 3⟩, ⟨"Indledning (hjemmel)", "A20230063929", "54", 3⟩, ⟨"Indledning (hjemmel)", "A20230063929", "54", 4⟩, ⟨"Indledning (hjemmel)", "A20230063929", "54", 8⟩]
def expectedExtFaults_A20230063929_0 : List ParaFault := []
theorem ext_verified_A20230063929_0 : checkExtParaRefsTo DkLaw.D.A20230063929.law extRefs_A20230063929_0 = expectedExtFaults_A20230063929_0 := by decide +kernel

end DkLaw.C.B20110072005
