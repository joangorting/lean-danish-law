import DkLaw.Basic
import DkLaw.D.A20170051129
import DkLaw.D.A20260067629

namespace DkLaw.C.B20130131405
open DkLaw

def extRefs_A20170051129_0 : List ExtParaRef := [⟨"§ 5, stk. 3", "A20170051129", "5", 4⟩, ⟨"§ 5, stk. 3", "A20170051129", "5", 5⟩, ⟨"§ 10, stk. 3", "A20170051129", "5", 4⟩, ⟨"§ 10, stk. 3", "A20170051129", "5", 5⟩, ⟨"§ 13, stk. 3", "A20170051129", "5", 4⟩, ⟨"§ 13, stk. 3", "A20170051129", "5", 5⟩]
def expectedExtFaults_A20170051129_0 : List ParaFault := []
theorem ext_verified_A20170051129_0 : checkExtParaRefsTo DkLaw.D.A20170051129.law extRefs_A20170051129_0 = expectedExtFaults_A20170051129_0 := by decide +kernel

def extRefs_A20260067629_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260067629", "14 e", 0⟩]
def expectedExtFaults_A20260067629_0 : List ParaFault := []
theorem ext_verified_A20260067629_0 : checkExtParaRefsTo DkLaw.D.A20260067629.law extRefs_A20260067629_0 = expectedExtFaults_A20260067629_0 := by decide +kernel

end DkLaw.C.B20130131405
