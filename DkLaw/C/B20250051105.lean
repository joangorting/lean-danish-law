import DkLaw.Basic
import DkLaw.D.A20220002929
import DkLaw.D.A20240145430

namespace DkLaw.C.B20250051105
open DkLaw

def extRefs_A20220002929_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20220002929", "73", 0⟩, ⟨"§ 1, stk. 2", "A20220002929", "80", 2⟩]
def expectedExtFaults_A20220002929_0 : List ParaFault := []
theorem ext_verified_A20220002929_0 : checkExtParaRefsTo DkLaw.D.A20220002929.law extRefs_A20220002929_0 = expectedExtFaults_A20220002929_0 := by decide +kernel

def extRefs_A20240145430_0 : List ExtParaRef := [⟨"§ 2, stk. 3", "A20240145430", "7", 0⟩, ⟨"Indledning (hjemmel)", "A20240145430", "1", 2⟩]
def expectedExtFaults_A20240145430_0 : List ParaFault := []
theorem ext_verified_A20240145430_0 : checkExtParaRefsTo DkLaw.D.A20240145430.law extRefs_A20240145430_0 = expectedExtFaults_A20240145430_0 := by decide +kernel

end DkLaw.C.B20250051105
