import DkLaw.Basic
import DkLaw.D.A20220001029

namespace DkLaw.C.B20250121505
open DkLaw

def extRefs_A20220001029_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20220001029", "1", 1⟩, ⟨"§ 20, stk. 1", "A20220001029", "8 a", 0⟩, ⟨"§ 20, stk. 2", "A20220001029", "8 a", 0⟩, ⟨"§ 21, stk. 1", "A20220001029", "8 a", 0⟩, ⟨"§ 21, stk. 4", "A20220001029", "8 a", 2⟩, ⟨"§ 21, stk. 5", "A20220001029", "8 a", 3⟩, ⟨"§ 24, stk. 1", "A20220001029", "8 a", 2⟩, ⟨"Indledning (hjemmel)", "A20220001029", "8", 3⟩, ⟨"Indledning (hjemmel)", "A20220001029", "8", 4⟩, ⟨"Indledning (hjemmel)", "A20220001029", "8", 5⟩, ⟨"Indledning (hjemmel)", "A20220001029", "8", 6⟩, ⟨"Indledning (hjemmel)", "A20220001029", "8", 8⟩, ⟨"Indledning (hjemmel)", "A20220001029", "8", 9⟩, ⟨"Indledning (hjemmel)", "A20220001029", "8 a", 4⟩, ⟨"Indledning (hjemmel)", "A20220001029", "8 c", 0⟩, ⟨"Indledning (hjemmel)", "A20220001029", "8 d", 0⟩, ⟨"Indledning (hjemmel)", "A20220001029", "9", 0⟩, ⟨"Indledning (hjemmel)", "A20220001029", "10 a", 1⟩, ⟨"Indledning (hjemmel)", "A20220001029", "10 c", 1⟩, ⟨"Indledning (hjemmel)", "A20220001029", "10 c", 2⟩]
def expectedExtFaults_A20220001029_0 : List ParaFault := []
theorem ext_verified_A20220001029_0 : checkExtParaRefsTo DkLaw.D.A20220001029.law extRefs_A20220001029_0 = expectedExtFaults_A20220001029_0 := by decide +kernel

end DkLaw.C.B20250121505
