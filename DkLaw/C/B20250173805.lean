import DkLaw.Basic
import DkLaw.D.A20140045929
import DkLaw.D.A20240015129

namespace DkLaw.C.B20250173805
open DkLaw

def extRefs_A20140045929_0 : List ExtParaRef := [⟨"§ 7", "A20140045929", "5", 0⟩]
def expectedExtFaults_A20140045929_0 : List ParaFault := []
theorem ext_verified_A20140045929_0 : checkExtParaRefsTo DkLaw.D.A20140045929.law extRefs_A20140045929_0 = expectedExtFaults_A20140045929_0 := by decide +kernel

def extRefs_A20240015129_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20240015129", "3", 0⟩, ⟨"§ 1, stk. 1", "A20240015129", "23", 0⟩, ⟨"§ 2, stk. 1", "A20240015129", "3", 0⟩, ⟨"§ 4", "A20240015129", "23", 0⟩, ⟨"Indledning (hjemmel)", "A20240015129", "23", 3⟩, ⟨"Indledning (hjemmel)", "A20240015129", "23", 5⟩, ⟨"Indledning (hjemmel)", "A20240015129", "23", 6⟩]
def expectedExtFaults_A20240015129_0 : List ParaFault := []
theorem ext_verified_A20240015129_0 : checkExtParaRefsTo DkLaw.D.A20240015129.law extRefs_A20240015129_0 = expectedExtFaults_A20240015129_0 := by decide +kernel

end DkLaw.C.B20250173805
