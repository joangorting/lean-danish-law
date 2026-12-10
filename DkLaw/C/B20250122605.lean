import DkLaw.Basic
import DkLaw.D.A20220001029

namespace DkLaw.C.B20250122605
open DkLaw

def extRefs_A20220001029_0 : List ExtParaRef := [⟨"§ 1", "A20220001029", "1", 1⟩, ⟨"§ 4, stk. 1", "A20220001029", "1", 1⟩, ⟨"§ 13, stk. 1", "A20220001029", "1", 1⟩, ⟨"§ 22, stk. 2", "A20220001029", "8 b", 0⟩, ⟨"§ 23, stk. 1", "A20220001029", "8 a", 0⟩, ⟨"§ 23, stk. 1", "A20220001029", "8 b", 0⟩, ⟨"§ 23, stk. 1", "A20220001029", "8 e", 0⟩, ⟨"§ 23, stk. 2", "A20220001029", "8 a", 0⟩, ⟨"§ 23, stk. 2", "A20220001029", "8 b", 0⟩, ⟨"§ 23, stk. 2", "A20220001029", "8 e", 0⟩, ⟨"§ 26, stk. 1", "A20220001029", "8 a", 0⟩, ⟨"§ 26, stk. 1", "A20220001029", "8 b", 0⟩, ⟨"§ 26, stk. 1", "A20220001029", "8 e", 0⟩, ⟨"§ 26, stk. 4", "A20220001029", "8 a", 2⟩, ⟨"§ 26, stk. 5", "A20220001029", "8 a", 3⟩, ⟨"§ 27, stk. 4", "A20220001029", "8 a", 0⟩, ⟨"§ 29, stk. 1", "A20220001029", "8 a", 2⟩, ⟨"§ 32, stk. 1", "A20220001029", "8 a", 0⟩, ⟨"§ 32, stk. 1", "A20220001029", "8 b", 0⟩, ⟨"§ 32, stk. 1", "A20220001029", "8 e", 0⟩, ⟨"Indledning (hjemmel)", "A20220001029", "8", 3⟩, ⟨"Indledning (hjemmel)", "A20220001029", "8", 4⟩, ⟨"Indledning (hjemmel)", "A20220001029", "8", 5⟩, ⟨"Indledning (hjemmel)", "A20220001029", "8", 6⟩, ⟨"Indledning (hjemmel)", "A20220001029", "8", 8⟩, ⟨"Indledning (hjemmel)", "A20220001029", "8", 9⟩, ⟨"Indledning (hjemmel)", "A20220001029", "8 a", 4⟩, ⟨"Indledning (hjemmel)", "A20220001029", "8 a", 5⟩, ⟨"Indledning (hjemmel)", "A20220001029", "8 b", 3⟩, ⟨"Indledning (hjemmel)", "A20220001029", "8 c", 0⟩, ⟨"Indledning (hjemmel)", "A20220001029", "8 d", 0⟩, ⟨"Indledning (hjemmel)", "A20220001029", "8 e", 1⟩, ⟨"Indledning (hjemmel)", "A20220001029", "8 e", 3⟩, ⟨"Indledning (hjemmel)", "A20220001029", "9", 0⟩, ⟨"Indledning (hjemmel)", "A20220001029", "10 c", 1⟩, ⟨"Indledning (hjemmel)", "A20220001029", "10 c", 2⟩]
def expectedExtFaults_A20220001029_0 : List ParaFault := []
theorem ext_verified_A20220001029_0 : checkExtParaRefsTo DkLaw.D.A20220001029.law extRefs_A20220001029_0 = expectedExtFaults_A20220001029_0 := by decide +kernel

end DkLaw.C.B20250122605
