import DkLaw.Basic
import DkLaw.D.A20140043329
import DkLaw.D.A20190083629

namespace DkLaw.C.B20190089605
open DkLaw

def extRefs_A20140043329_0 : List ExtParaRef := [⟨"§ 2, stk. 7", "A20140043329", "22", 0⟩, ⟨"§ 2, stk. 7", "A20140043329", "24", 0⟩, ⟨"§ 2, stk. 7", "A20140043329", "25", 0⟩]
def expectedExtFaults_A20140043329_0 : List ParaFault := []
theorem ext_verified_A20140043329_0 : checkExtParaRefsTo DkLaw.D.A20140043329.law extRefs_A20140043329_0 = expectedExtFaults_A20140043329_0 := by decide +kernel

def extRefs_A20190083629_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20190083629", "3", 3⟩, ⟨"§ 1, stk. 3", "A20190083629", "17", 2⟩, ⟨"§ 2, stk. 1", "A20190083629", "3", 4⟩, ⟨"§ 2, stk. 7", "A20190083629", "17", 2⟩, ⟨"§ 2, stk. 8", "A20190083629", "3", 4⟩, ⟨"Indledning (hjemmel)", "A20190083629", "3", 5⟩, ⟨"Indledning (hjemmel)", "A20190083629", "24 a", 2⟩]
def expectedExtFaults_A20190083629_0 : List ParaFault := []
theorem ext_verified_A20190083629_0 : checkExtParaRefsTo DkLaw.D.A20190083629.law extRefs_A20190083629_0 = expectedExtFaults_A20190083629_0 := by decide +kernel

end DkLaw.C.B20190089605
