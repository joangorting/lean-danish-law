import DkLaw.Basic
import DkLaw.D.A20250129429
import DkLaw.D.A20260002329

namespace DkLaw.C.B20210178805
open DkLaw

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 25", "A20250129429", "78", 3⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20260002329_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260002329", "3", 0⟩, ⟨"Indledning (hjemmel)", "A20260002329", "7", 2⟩]
def expectedExtFaults_A20260002329_0 : List ParaFault := []
theorem ext_verified_A20260002329_0 : checkExtParaRefsTo DkLaw.D.A20260002329.law extRefs_A20260002329_0 = expectedExtFaults_A20260002329_0 := by decide +kernel

end DkLaw.C.B20210178805
