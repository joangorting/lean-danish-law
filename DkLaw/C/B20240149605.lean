import DkLaw.Basic
import DkLaw.D.A20140043329
import DkLaw.D.A20250125029

namespace DkLaw.C.B20240149605
open DkLaw

def extRefs_A20140043329_0 : List ExtParaRef := [⟨"§ 15", "A20140043329", "27", 0⟩]
def expectedExtFaults_A20140043329_0 : List ParaFault := []
theorem ext_verified_A20140043329_0 : checkExtParaRefsTo DkLaw.D.A20140043329.law extRefs_A20140043329_0 = expectedExtFaults_A20140043329_0 := by decide +kernel

def extRefs_A20250125029_0 : List ExtParaRef := [⟨"§ 2", "A20250125029", "14", 0⟩, ⟨"§ 6", "A20250125029", "14", 3⟩, ⟨"§ 11, stk. 2", "A20250125029", "16", 1⟩, ⟨"§ 11, stk. 2", "A20250125029", "12", 4⟩, ⟨"Indledning (hjemmel)", "A20250125029", "2", 6⟩, ⟨"Indledning (hjemmel)", "A20250125029", "13", 3⟩]
def expectedExtFaults_A20250125029_0 : List ParaFault := []
theorem ext_verified_A20250125029_0 : checkExtParaRefsTo DkLaw.D.A20250125029.law extRefs_A20250125029_0 = expectedExtFaults_A20250125029_0 := by decide +kernel

end DkLaw.C.B20240149605
