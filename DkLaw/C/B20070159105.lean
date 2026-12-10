import DkLaw.Basic
import DkLaw.D.A20070124029

namespace DkLaw.C.B20070159105
open DkLaw

def extRefs_A20070124029_0 : List ExtParaRef := [⟨"§ 2, stk. 2", "A20070124029", "2", 1⟩, ⟨"§ 2, stk. 3", "A20070124029", "2", 1⟩, ⟨"§ 2, stk. 5", "A20070124029", "2", 1⟩, ⟨"§ 5", "A20070124029", "1", 3⟩, ⟨"§ 5", "A20070124029", "2", 1⟩, ⟨"Indledning (hjemmel)", "A20070124029", "2", 2⟩, ⟨"Indledning (hjemmel)", "A20070124029", "3", 0⟩, ⟨"Indledning (hjemmel)", "A20070124029", "5", 0⟩, ⟨"Indledning (hjemmel)", "A20070124029", "6", 2⟩, ⟨"Indledning (hjemmel)", "A20070124029", "8", 0⟩]
def expectedExtFaults_A20070124029_0 : List ParaFault := []
theorem ext_verified_A20070124029_0 : checkExtParaRefsTo DkLaw.D.A20070124029.law extRefs_A20070124029_0 = expectedExtFaults_A20070124029_0 := by decide +kernel

end DkLaw.C.B20070159105
