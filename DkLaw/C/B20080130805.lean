import DkLaw.Basic
import DkLaw.D.A20260066729
import DkLaw.D.A20260097629

namespace DkLaw.C.B20080130805
open DkLaw

def extRefs_A20260066729_0 : List ExtParaRef := [⟨"§ 30, stk. 2", "A20260066729", "66", 0⟩, ⟨"§ 33", "A20260066729", "65 d", 3⟩, ⟨"§ 41, stk. 2", "A20260066729", "63", 0⟩, ⟨"Indledning (hjemmel)", "A20260066729", "65 k", 0⟩]
def expectedExtFaults_A20260066729_0 : List ParaFault := []
theorem ext_verified_A20260066729_0 : checkExtParaRefsTo DkLaw.D.A20260066729.law extRefs_A20260066729_0 = expectedExtFaults_A20260066729_0 := by decide +kernel

def extRefs_A20260097629_0 : List ExtParaRef := [⟨"§ 41, stk. 2", "A20260097629", "24 c", 5⟩]
def expectedExtFaults_A20260097629_0 : List ParaFault := []
theorem ext_verified_A20260097629_0 : checkExtParaRefsTo DkLaw.D.A20260097629.law extRefs_A20260097629_0 = expectedExtFaults_A20260097629_0 := by decide +kernel

end DkLaw.C.B20080130805
