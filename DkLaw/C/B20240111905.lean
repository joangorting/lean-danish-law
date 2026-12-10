import DkLaw.Basic
import DkLaw.D.A20260066929
import DkLaw.D.B20240175505

namespace DkLaw.C.B20240111905
open DkLaw

def extRefs_A20260066929_0 : List ExtParaRef := [⟨"§ 9, stk. 2", "A20260066929", "36", 1⟩, ⟨"Indledning (hjemmel)", "A20260066929", "25 e", 0⟩]
def expectedExtFaults_A20260066929_0 : List ParaFault := []
theorem ext_verified_A20260066929_0 : checkExtParaRefsTo DkLaw.D.A20260066929.law extRefs_A20260066929_0 = expectedExtFaults_A20260066929_0 := by decide +kernel

def extRefs_B20240175505_0 : List ExtParaRef := [⟨"§ 3", "B20240175505", "61", 1⟩, ⟨"§ 4", "B20240175505", "61", 1⟩]
def expectedExtFaults_B20240175505_0 : List ParaFault := []
theorem ext_verified_B20240175505_0 : checkExtParaRefsTo DkLaw.D.B20240175505.law extRefs_B20240175505_0 = expectedExtFaults_B20240175505_0 := by decide +kernel

end DkLaw.C.B20240111905
