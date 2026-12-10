import DkLaw.Basic
import DkLaw.D.A20250129829

namespace DkLaw.C.B20130081605
open DkLaw

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 1", "A20250129829", "155", 0⟩, ⟨"§ 2, stk. 2", "A20250129829", "58", 2⟩, ⟨"§ 2, stk. 2", "A20250129829", "58", 3⟩, ⟨"§ 2, stk. 2", "A20250129829", "58", 4⟩, ⟨"§ 2, stk. 2", "A20250129829", "58", 5⟩, ⟨"§ 2, stk. 3", "A20250129829", "57", 1⟩, ⟨"§ 4, stk. 2", "A20250129829", "155", 0⟩, ⟨"§ 8", "A20250129829", "159 a", 0⟩, ⟨"§ 15, stk. 1", "A20250129829", "157", 1⟩, ⟨"§ 15, stk. 1", "A20250129829", "157 a", 2⟩, ⟨"§ 16, stk. 2", "A20250129829", "157", 1⟩, ⟨"§ 18", "A20250129829", "58", 1⟩, ⟨"§ 18", "A20250129829", "58", 3⟩, ⟨"§ 18", "A20250129829", "58", 4⟩, ⟨"Indledning (hjemmel)", "A20250129829", "58", 6⟩, ⟨"Indledning (hjemmel)", "A20250129829", "165", 1⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

end DkLaw.C.B20130081605
