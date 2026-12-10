import DkLaw.Basic
import DkLaw.D.A20220034130
import DkLaw.D.A20220144629

namespace DkLaw.C.B20220075105
open DkLaw

def extRefs_A20220034130_0 : List ExtParaRef := [⟨"§ 1", "A20220034130", "129", 1⟩, ⟨"§ 6, stk. 2", "A20220034130", "128", 0⟩, ⟨"Indledning (hjemmel)", "A20220034130", "129", 5⟩]
def expectedExtFaults_A20220034130_0 : List ParaFault := []
theorem ext_verified_A20220034130_0 : checkExtParaRefsTo DkLaw.D.A20220034130.law extRefs_A20220034130_0 = expectedExtFaults_A20220034130_0 := by decide +kernel

def extRefs_A20220144629_0 : List ExtParaRef := [⟨"§ 1", "A20220144629", "31", 3⟩, ⟨"Indledning (hjemmel)", "A20220144629", "31", 8⟩]
def expectedExtFaults_A20220144629_0 : List ParaFault := []
theorem ext_verified_A20220144629_0 : checkExtParaRefsTo DkLaw.D.A20220144629.law extRefs_A20220144629_0 = expectedExtFaults_A20220144629_0 := by decide +kernel

end DkLaw.C.B20220075105
