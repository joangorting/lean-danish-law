import DkLaw.Basic
import DkLaw.D.A20140043329
import DkLaw.D.A20260064129

namespace DkLaw.C.B20240141305
open DkLaw

def extRefs_A20140043329_0 : List ExtParaRef := [⟨"§ 18, stk. 1", "A20140043329", "3", 0⟩, ⟨"§ 18, stk. 1", "A20140043329", "6", 0⟩]
def expectedExtFaults_A20140043329_0 : List ParaFault := []
theorem ext_verified_A20140043329_0 : checkExtParaRefsTo DkLaw.D.A20140043329.law extRefs_A20140043329_0 = expectedExtFaults_A20140043329_0 := by decide +kernel

def extRefs_A20260064129_0 : List ExtParaRef := [⟨"§ 1", "A20260064129", "131 b", 1⟩, ⟨"§ 1", "A20260064129", "130 a", 6⟩, ⟨"§ 4", "A20260064129", "130 a", 8⟩, ⟨"§ 10", "A20260064129", "131 b", 0⟩, ⟨"Indledning (hjemmel)", "A20260064129", "130 a", 7⟩, ⟨"Indledning (hjemmel)", "A20260064129", "130 a", 9⟩]
def expectedExtFaults_A20260064129_0 : List ParaFault := []
theorem ext_verified_A20260064129_0 : checkExtParaRefsTo DkLaw.D.A20260064129.law extRefs_A20260064129_0 = expectedExtFaults_A20260064129_0 := by decide +kernel

end DkLaw.C.B20240141305
