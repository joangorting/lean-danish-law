import DkLaw.Basic
import DkLaw.D.A20240023029

namespace DkLaw.C.B20250026605
open DkLaw

def extRefs_A20240023029_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20240023029", "2", 1⟩, ⟨"§ 1, stk. 2", "A20240023029", "2", 1⟩, ⟨"§ 1, stk. 2", "A20240023029", "2", 3⟩, ⟨"§ 1, stk. 2", "A20240023029", "3", 0⟩, ⟨"§ 1, stk. 2", "A20240023029", "13", 6⟩, ⟨"§ 1, stk. 3", "A20240023029", "9", 0⟩, ⟨"§ 1, stk. 4", "A20240023029", "8", 3⟩, ⟨"Indledning (hjemmel)", "A20240023029", "7", 1⟩, ⟨"Indledning (hjemmel)", "A20240023029", "10", 5⟩]
def expectedExtFaults_A20240023029_0 : List ParaFault := []
theorem ext_verified_A20240023029_0 : checkExtParaRefsTo DkLaw.D.A20240023029.law extRefs_A20240023029_0 = expectedExtFaults_A20240023029_0 := by decide +kernel

end DkLaw.C.B20250026605
