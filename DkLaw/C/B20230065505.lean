import DkLaw.Basic
import DkLaw.D.A20220001029

namespace DkLaw.C.B20230065505
open DkLaw

def extRefs_A20220001029_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20220001029", "8", 3⟩, ⟨"§ 7", "A20220001029", "8 a", 0⟩, ⟨"§ 11, stk. 2", "A20220001029", "1", 1⟩, ⟨"Indledning (hjemmel)", "A20220001029", "8", 3⟩, ⟨"Indledning (hjemmel)", "A20220001029", "8", 4⟩, ⟨"Indledning (hjemmel)", "A20220001029", "8", 5⟩, ⟨"Indledning (hjemmel)", "A20220001029", "8", 6⟩, ⟨"Indledning (hjemmel)", "A20220001029", "8", 8⟩, ⟨"Indledning (hjemmel)", "A20220001029", "9", 0⟩]
def expectedExtFaults_A20220001029_0 : List ParaFault := []
theorem ext_verified_A20220001029_0 : checkExtParaRefsTo DkLaw.D.A20220001029.law extRefs_A20220001029_0 = expectedExtFaults_A20220001029_0 := by decide +kernel

end DkLaw.C.B20230065505
