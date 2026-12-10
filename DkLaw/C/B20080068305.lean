import DkLaw.Basic
import DkLaw.D.A20020117529
import DkLaw.D.A20140043329

namespace DkLaw.C.B20080068305
open DkLaw

def extRefs_A20020117529_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20020117529", "7", 0⟩, ⟨"§ 1, stk. 1", "A20020117529", "1", 0⟩, ⟨"Indledning (hjemmel)", "A20020117529", "7", 0⟩]
def expectedExtFaults_A20020117529_0 : List ParaFault := []
theorem ext_verified_A20020117529_0 : checkExtParaRefsTo DkLaw.D.A20020117529.law extRefs_A20020117529_0 = expectedExtFaults_A20020117529_0 := by decide +kernel

def extRefs_A20140043329_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20140043329", "3", 0⟩]
def expectedExtFaults_A20140043329_0 : List ParaFault := []
theorem ext_verified_A20140043329_0 : checkExtParaRefsTo DkLaw.D.A20140043329.law extRefs_A20140043329_0 = expectedExtFaults_A20140043329_0 := by decide +kernel

end DkLaw.C.B20080068305
