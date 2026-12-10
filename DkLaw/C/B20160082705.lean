import DkLaw.Basic
import DkLaw.D.A20230063929

namespace DkLaw.C.B20160082705
open DkLaw

def extRefs_A20230063929_0 : List ExtParaRef := [⟨"§ 2, stk. 2", "A20230063929", "11", 1⟩, ⟨"§ 9, stk. 2", "A20230063929", "1", 1⟩, ⟨"Indledning (hjemmel)", "A20230063929", "11", 2⟩, ⟨"Indledning (hjemmel)", "A20230063929", "11", 3⟩, ⟨"Indledning (hjemmel)", "A20230063929", "49", 1⟩, ⟨"Indledning (hjemmel)", "A20230063929", "49", 3⟩, ⟨"Indledning (hjemmel)", "A20230063929", "49", 5⟩, ⟨"Indledning (hjemmel)", "A20230063929", "54", 3⟩, ⟨"Indledning (hjemmel)", "A20230063929", "54", 4⟩]
def expectedExtFaults_A20230063929_0 : List ParaFault := []
theorem ext_verified_A20230063929_0 : checkExtParaRefsTo DkLaw.D.A20230063929.law extRefs_A20230063929_0 = expectedExtFaults_A20230063929_0 := by decide +kernel

end DkLaw.C.B20160082705
