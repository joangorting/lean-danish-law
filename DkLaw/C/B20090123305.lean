import DkLaw.Basic
import DkLaw.D.A20170052129

namespace DkLaw.C.B20090123305
open DkLaw

def extRefs_A20170052129_0 : List ExtParaRef := [⟨"§ 6, stk. 1", "A20170052129", "3 a", 0⟩, ⟨"§ 8, stk. 1", "A20170052129", "3 a", 0⟩, ⟨"§ 8, stk. 4", "A20170052129", "3 a", 0⟩, ⟨"§ 10, stk. 2", "A20170052129", "3 a", 0⟩, ⟨"§ 11, stk. 2", "A20170052129", "3 a", 0⟩, ⟨"§ 14, stk. 1", "A20170052129", "6", 5⟩, ⟨"§ 14, stk. 2", "A20170052129", "6", 3⟩, ⟨"§ 14, stk. 4", "A20170052129", "3 a", 0⟩, ⟨"§ 14, stk. 4", "A20170052129", "6", 5⟩, ⟨"Indledning (hjemmel)", "A20170052129", "12", 4⟩]
def expectedExtFaults_A20170052129_0 : List ParaFault := []
theorem ext_verified_A20170052129_0 : checkExtParaRefsTo DkLaw.D.A20170052129.law extRefs_A20170052129_0 = expectedExtFaults_A20170052129_0 := by decide +kernel

end DkLaw.C.B20090123305
