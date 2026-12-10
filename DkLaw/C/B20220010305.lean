import DkLaw.Basic
import DkLaw.D.A20230033929
import DkLaw.D.B20180082305

namespace DkLaw.C.B20220010305
open DkLaw

def extRefs_A20230033929_0 : List ExtParaRef := [⟨"§ 1", "A20230033929", "77", 1⟩, ⟨"Indledning (hjemmel)", "A20230033929", "80", 4⟩, ⟨"Indledning (hjemmel)", "A20230033929", "104", 3⟩]
def expectedExtFaults_A20230033929_0 : List ParaFault := []
theorem ext_verified_A20230033929_0 : checkExtParaRefsTo DkLaw.D.A20230033929.law extRefs_A20230033929_0 = expectedExtFaults_A20230033929_0 := by decide +kernel

def extRefs_B20180082305_0 : List ExtParaRef := [⟨"§ 1", "B20180082305", "5", 0⟩]
def expectedExtFaults_B20180082305_0 : List ParaFault := []
theorem ext_verified_B20180082305_0 : checkExtParaRefsTo DkLaw.D.B20180082305.law extRefs_B20180082305_0 = expectedExtFaults_B20180082305_0 := by decide +kernel

end DkLaw.C.B20220010305
