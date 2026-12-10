import DkLaw.Basic
import DkLaw.D.A20210173629
import DkLaw.D.B20140095605

namespace DkLaw.C.B20210013205
open DkLaw

def extRefs_A20210173629_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20210173629", "1 b", 1⟩, ⟨"Indledning (hjemmel)", "A20210173629", "1 b", 4⟩, ⟨"Indledning (hjemmel)", "A20210173629", "10", 4⟩]
def expectedExtFaults_A20210173629_0 : List ParaFault := []
theorem ext_verified_A20210173629_0 : checkExtParaRefsTo DkLaw.D.A20210173629.law extRefs_A20210173629_0 = expectedExtFaults_A20210173629_0 := by decide +kernel

def extRefs_B20140095605_0 : List ExtParaRef := [⟨"§ 6, stk. 2", "B20140095605", "5", 0⟩]
def expectedExtFaults_B20140095605_0 : List ParaFault := []
theorem ext_verified_B20140095605_0 : checkExtParaRefsTo DkLaw.D.B20140095605.law extRefs_B20140095605_0 = expectedExtFaults_B20140095605_0 := by decide +kernel

end DkLaw.C.B20210013205
