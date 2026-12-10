import DkLaw.Basic
import DkLaw.D.A20140043329
import DkLaw.D.A20250125029

namespace DkLaw.C.B20240092105
open DkLaw

def extRefs_A20140043329_0 : List ExtParaRef := [⟨"§ 19", "A20140043329", "27", 0⟩]
def expectedExtFaults_A20140043329_0 : List ParaFault := []
theorem ext_verified_A20140043329_0 : checkExtParaRefsTo DkLaw.D.A20140043329.law extRefs_A20140043329_0 = expectedExtFaults_A20140043329_0 := by decide +kernel

def extRefs_A20250125029_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20250125029", "29", 0⟩, ⟨"§ 2, stk. 1", "A20250125029", "58 a", 1⟩, ⟨"§ 2, stk. 2", "A20250125029", "58 a", 2⟩, ⟨"§ 2, stk. 2", "A20250125029", "58 a", 4⟩, ⟨"§ 2, stk. 4", "A20250125029", "58 a", 2⟩, ⟨"§ 4", "A20250125029", "58 b", 1⟩, ⟨"§ 5, stk. 1", "A20250125029", "58 a", 9⟩, ⟨"§ 5, stk. 4", "A20250125029", "60 a", 0⟩, ⟨"§ 8, stk. 2", "A20250125029", "58 a", 6⟩, ⟨"§ 14", "A20250125029", "29", 0⟩, ⟨"§ 17, stk. 2", "A20250125029", "58 b", 1⟩, ⟨"Indledning (hjemmel)", "A20250125029", "58 a", 8⟩, ⟨"Indledning (hjemmel)", "A20250125029", "58 a", 11⟩, ⟨"Indledning (hjemmel)", "A20250125029", "58 b", 5⟩]
def expectedExtFaults_A20250125029_0 : List ParaFault := []
theorem ext_verified_A20250125029_0 : checkExtParaRefsTo DkLaw.D.A20250125029.law extRefs_A20250125029_0 = expectedExtFaults_A20250125029_0 := by decide +kernel

end DkLaw.C.B20240092105
