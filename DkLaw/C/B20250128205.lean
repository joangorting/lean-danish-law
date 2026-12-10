import DkLaw.Basic
import DkLaw.D.A20220056530
import DkLaw.D.B20250128305

namespace DkLaw.C.B20250128205
open DkLaw

def extRefs_A20220056530_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20220056530", "7", 1⟩]
def expectedExtFaults_A20220056530_0 : List ParaFault := []
theorem ext_verified_A20220056530_0 : checkExtParaRefsTo DkLaw.D.A20220056530.law extRefs_A20220056530_0 = expectedExtFaults_A20220056530_0 := by decide +kernel

def extRefs_B20250128305_0 : List ExtParaRef := [⟨"§ 3", "B20250128305", "6", 0⟩]
def expectedExtFaults_B20250128305_0 : List ParaFault := []
theorem ext_verified_B20250128305_0 : checkExtParaRefsTo DkLaw.D.B20250128305.law extRefs_B20250128305_0 = expectedExtFaults_B20250128305_0 := by decide +kernel

end DkLaw.C.B20250128205
