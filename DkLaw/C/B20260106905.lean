import DkLaw.Basic
import DkLaw.D.A20230020529
import DkLaw.D.A20240092329

namespace DkLaw.C.B20260106905
open DkLaw

def extRefs_A20230020529_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20230020529", "10 c", 0⟩, ⟨"Indledning (hjemmel)", "A20230020529", "130", 2⟩]
def expectedExtFaults_A20230020529_0 : List ParaFault := []
theorem ext_verified_A20230020529_0 : checkExtParaRefsTo DkLaw.D.A20230020529.law extRefs_A20230020529_0 = expectedExtFaults_A20230020529_0 := by decide +kernel

def extRefs_A20240092329_0 : List ExtParaRef := [⟨"§ 5, stk. 2", "A20240092329", "52", 0⟩, ⟨"§ 5, stk. 2", "A20240092329", "52", 3⟩]
def expectedExtFaults_A20240092329_0 : List ParaFault := []
theorem ext_verified_A20240092329_0 : checkExtParaRefsTo DkLaw.D.A20240092329.law extRefs_A20240092329_0 = expectedExtFaults_A20240092329_0 := by decide +kernel

end DkLaw.C.B20260106905
