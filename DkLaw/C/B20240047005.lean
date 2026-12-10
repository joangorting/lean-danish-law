import DkLaw.Basic
import DkLaw.D.A20230063929

namespace DkLaw.C.B20240047005
open DkLaw

def extRefs_A20230063929_0 : List ExtParaRef := [⟨"§ 6, stk. 2", "A20230063929", "1", 1⟩, ⟨"Indledning (hjemmel)", "A20230063929", "3", 2⟩, ⟨"Indledning (hjemmel)", "A20230063929", "3", 3⟩, ⟨"Indledning (hjemmel)", "A20230063929", "4", 2⟩, ⟨"Indledning (hjemmel)", "A20230063929", "20", 4⟩, ⟨"Indledning (hjemmel)", "A20230063929", "49", 3⟩, ⟨"Indledning (hjemmel)", "A20230063929", "54", 3⟩]
def expectedExtFaults_A20230063929_0 : List ParaFault := []
theorem ext_verified_A20230063929_0 : checkExtParaRefsTo DkLaw.D.A20230063929.law extRefs_A20230063929_0 = expectedExtFaults_A20230063929_0 := by decide +kernel

end DkLaw.C.B20240047005
