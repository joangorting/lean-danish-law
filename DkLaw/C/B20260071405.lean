import DkLaw.Basic
import DkLaw.D.A20210258430
import DkLaw.D.B20230150305

namespace DkLaw.C.B20260071405
open DkLaw

def extRefs_A20210258430_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20210258430", "2", 4⟩]
def expectedExtFaults_A20210258430_0 : List ParaFault := []
theorem ext_verified_A20210258430_0 : checkExtParaRefsTo DkLaw.D.A20210258430.law extRefs_A20210258430_0 = expectedExtFaults_A20210258430_0 := by decide +kernel

def extRefs_B20230150305_0 : List ExtParaRef := [⟨"§ 6, stk. 1", "B20230150305", "1", 0⟩, ⟨"§ 6, stk. 2", "B20230150305", "1", 0⟩, ⟨"§ 7, stk. 1", "B20230150305", "1", 0⟩, ⟨"§ 7, stk. 2", "B20230150305", "1", 0⟩, ⟨"§ 7, stk. 4", "B20230150305", "1", 0⟩]
def expectedExtFaults_B20230150305_0 : List ParaFault := []
theorem ext_verified_B20230150305_0 : checkExtParaRefsTo DkLaw.D.B20230150305.law extRefs_B20230150305_0 = expectedExtFaults_B20230150305_0 := by decide +kernel

end DkLaw.C.B20260071405
