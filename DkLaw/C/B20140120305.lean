import DkLaw.Basic
import DkLaw.D.A20170052129

namespace DkLaw.C.B20140120305
open DkLaw

def extRefs_A20170052129_0 : List ExtParaRef := [⟨"§ 6, stk. 3", "A20170052129", "3 a", 0⟩, ⟨"§ 7, stk. 2", "A20170052129", "3 a", 0⟩, ⟨"§ 7, stk. 4", "A20170052129", "10", 0⟩, ⟨"§ 10, stk. 1", "A20170052129", "3 a", 0⟩, ⟨"§ 11, stk. 1", "A20170052129", "3 a", 0⟩, ⟨"§ 13, stk. 2", "A20170052129", "3 a", 0⟩, ⟨"§ 14, stk. 2", "A20170052129", "3 a", 0⟩, ⟨"§ 18, stk. 2", "A20170052129", "5", 2⟩, ⟨"§ 19, stk. 2", "A20170052129", "3 a", 0⟩, ⟨"§ 19, stk. 2", "A20170052129", "6", 5⟩, ⟨"Indledning (hjemmel)", "A20170052129", "3", 0⟩, ⟨"Indledning (hjemmel)", "A20170052129", "12", 4⟩]
def expectedExtFaults_A20170052129_0 : List ParaFault := []
theorem ext_verified_A20170052129_0 : checkExtParaRefsTo DkLaw.D.A20170052129.law extRefs_A20170052129_0 = expectedExtFaults_A20170052129_0 := by decide +kernel

end DkLaw.C.B20140120305
