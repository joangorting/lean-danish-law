import DkLaw.Basic
import DkLaw.D.A20140016430

namespace DkLaw.C.B20260063505
open DkLaw

def extRefs_A20140016430_0 : List ExtParaRef := [⟨"§ 4, stk. 1", "A20140016430", "9", 0⟩, ⟨"§ 4, stk. 1", "A20140016430", "24", 0⟩, ⟨"§ 4, stk. 1", "A20140016430", "19", 0⟩, ⟨"§ 4, stk. 1", "A20140016430", "10", 3⟩, ⟨"§ 4, stk. 1", "A20140016430", "32", 2⟩, ⟨"§ 4, stk. 1", "A20140016430", "20", 0⟩, ⟨"Indledning (hjemmel)", "A20140016430", "8", 1⟩]
def expectedExtFaults_A20140016430_0 : List ParaFault := []
theorem ext_verified_A20140016430_0 : checkExtParaRefsTo DkLaw.D.A20140016430.law extRefs_A20140016430_0 = expectedExtFaults_A20140016430_0 := by decide +kernel

end DkLaw.C.B20260063505
