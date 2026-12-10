import DkLaw.Basic
import DkLaw.D.A20220001029
import DkLaw.D.B20250122605

namespace DkLaw.C.B20250121705
open DkLaw

def extRefs_A20220001029_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20220001029", "8", 9⟩, ⟨"Indledning (hjemmel)", "A20220001029", "9", 0⟩, ⟨"Indledning (hjemmel)", "A20220001029", "10 a", 1⟩]
def expectedExtFaults_A20220001029_0 : List ParaFault := []
theorem ext_verified_A20220001029_0 : checkExtParaRefsTo DkLaw.D.A20220001029.law extRefs_A20220001029_0 = expectedExtFaults_A20220001029_0 := by decide +kernel

def extRefs_B20250122605_0 : List ExtParaRef := [⟨"§ 3, stk. 3", "B20250122605", "5", 0⟩, ⟨"§ 3, stk. 3", "B20250122605", "8", 0⟩, ⟨"§ 3, stk. 3", "B20250122605", "10", 0⟩, ⟨"§ 3, stk. 3", "B20250122605", "12", 0⟩, ⟨"§ 3, stk. 3", "B20250122605", "14", 0⟩, ⟨"§ 3, stk. 3", "B20250122605", "23", 3⟩, ⟨"§ 3, stk. 3", "B20250122605", "39", 0⟩, ⟨"§ 3, stk. 3", "B20250122605", "40", 0⟩, ⟨"§ 4, stk. 1", "B20250122605", "21", 1⟩, ⟨"§ 4, stk. 2", "B20250122605", "21", 1⟩, ⟨"§ 4, stk. 3", "B20250122605", "21", 1⟩, ⟨"§ 6", "B20250122605", "21", 1⟩]
def expectedExtFaults_B20250122605_0 : List ParaFault := []
theorem ext_verified_B20250122605_0 : checkExtParaRefsTo DkLaw.D.B20250122605.law extRefs_B20250122605_0 = expectedExtFaults_B20250122605_0 := by decide +kernel

end DkLaw.C.B20250121705
