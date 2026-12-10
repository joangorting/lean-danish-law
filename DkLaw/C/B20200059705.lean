import DkLaw.Basic
import DkLaw.D.A20250003229
import DkLaw.D.B20170013105

namespace DkLaw.C.B20200059705
open DkLaw

def extRefs_A20250003229_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250003229", "58", 3⟩, ⟨"Indledning (hjemmel)", "A20250003229", "58", 5⟩]
def expectedExtFaults_A20250003229_0 : List ParaFault := []
theorem ext_verified_A20250003229_0 : checkExtParaRefsTo DkLaw.D.A20250003229.law extRefs_A20250003229_0 = expectedExtFaults_A20250003229_0 := by decide +kernel

def extRefs_B20170013105_0 : List ExtParaRef := [⟨"§ 3, stk. 2", "B20170013105", "7", 0⟩, ⟨"§ 3, stk. 3", "B20170013105", "9", 2⟩]
def expectedExtFaults_B20170013105_0 : List ParaFault := []
theorem ext_verified_B20170013105_0 : checkExtParaRefsTo DkLaw.D.B20170013105.law extRefs_B20170013105_0 = expectedExtFaults_B20170013105_0 := by decide +kernel

end DkLaw.C.B20200059705
