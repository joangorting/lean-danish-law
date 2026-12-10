import DkLaw.Basic
import DkLaw.D.A20250125029
import DkLaw.D.B20180048805

namespace DkLaw.C.B20240172405
open DkLaw

def extRefs_A20250125029_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20250125029", "19", 6⟩, ⟨"§ 2, stk. 2", "A20250125029", "30", 5⟩, ⟨"§ 3", "A20250125029", "29", 0⟩, ⟨"§ 11, stk. 3", "A20250125029", "30", 5⟩, ⟨"§ 11, stk. 4", "A20250125029", "30", 5⟩, ⟨"Indledning (hjemmel)", "A20250125029", "32", 1⟩, ⟨"Indledning (hjemmel)", "A20250125029", "32", 2⟩]
def expectedExtFaults_A20250125029_0 : List ParaFault := []
theorem ext_verified_A20250125029_0 : checkExtParaRefsTo DkLaw.D.A20250125029.law extRefs_A20250125029_0 = expectedExtFaults_A20250125029_0 := by decide +kernel

def extRefs_B20180048805_0 : List ExtParaRef := [⟨"§ 11, stk. 6", "B20180048805", "5", 0⟩]
def expectedExtFaults_B20180048805_0 : List ParaFault := []
theorem ext_verified_B20180048805_0 : checkExtParaRefsTo DkLaw.D.B20180048805.law extRefs_B20180048805_0 = expectedExtFaults_B20180048805_0 := by decide +kernel

end DkLaw.C.B20240172405
