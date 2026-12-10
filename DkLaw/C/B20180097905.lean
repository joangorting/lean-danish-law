import DkLaw.Basic
import DkLaw.D.A20140043329
import DkLaw.D.A20250125029

namespace DkLaw.C.B20180097905
open DkLaw

def extRefs_A20140043329_0 : List ExtParaRef := [⟨"§ 18", "A20140043329", "27", 0⟩]
def expectedExtFaults_A20140043329_0 : List ParaFault := []
theorem ext_verified_A20140043329_0 : checkExtParaRefsTo DkLaw.D.A20140043329.law extRefs_A20140043329_0 = expectedExtFaults_A20140043329_0 := by decide +kernel

def extRefs_A20250125029_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20250125029", "16 b", 0⟩, ⟨"§ 2, stk. 3", "A20250125029", "16 a", 4⟩, ⟨"§ 4, stk. 1", "A20250125029", "4 a", 0⟩, ⟨"§ 8, stk. 5", "A20250125029", "16 b", 0⟩, ⟨"§ 11, stk. 1", "A20250125029", "16 c", 3⟩, ⟨"§ 16, stk. 1", "A20250125029", "16 a", 1⟩, ⟨"§ 16, stk. 2", "A20250125029", "16 a", 2⟩, ⟨"Indledning (hjemmel)", "A20250125029", "16 a", 3⟩]
def expectedExtFaults_A20250125029_0 : List ParaFault := []
theorem ext_verified_A20250125029_0 : checkExtParaRefsTo DkLaw.D.A20250125029.law extRefs_A20250125029_0 = expectedExtFaults_A20250125029_0 := by decide +kernel

end DkLaw.C.B20180097905
