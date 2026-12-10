import DkLaw.Basic
import DkLaw.D.A20240007229

namespace DkLaw.C.B20100104205
open DkLaw

def extRefs_A20240007229_0 : List ExtParaRef := [⟨"§ 2", "A20240007229", "3", 0⟩, ⟨"§ 2", "A20240007229", "4", 0⟩, ⟨"§ 2", "A20240007229", "5", 0⟩, ⟨"§ 3, stk. 1", "A20240007229", "18", 2⟩, ⟨"§ 3, stk. 2", "A20240007229", "18", 2⟩, ⟨"§ 5, stk. 1", "A20240007229", "7", 4⟩, ⟨"§ 5, stk. 2", "A20240007229", "7", 5⟩, ⟨"§ 7", "A20240007229", "15", 0⟩, ⟨"Indledning (hjemmel)", "A20240007229", "13", 0⟩]
def expectedExtFaults_A20240007229_0 : List ParaFault := []
theorem ext_verified_A20240007229_0 : checkExtParaRefsTo DkLaw.D.A20240007229.law extRefs_A20240007229_0 = expectedExtFaults_A20240007229_0 := by decide +kernel

end DkLaw.C.B20100104205
