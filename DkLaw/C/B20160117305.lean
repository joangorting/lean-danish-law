import DkLaw.Basic
import DkLaw.D.A20250129829

namespace DkLaw.C.B20160117305
open DkLaw

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20250129829", "148 a", 1⟩, ⟨"§ 1, stk. 2", "A20250129829", "148 a", 3⟩, ⟨"§ 1, stk. 2", "A20250129829", "148 a", 4⟩, ⟨"§ 1, stk. 2", "A20250129829", "148 a", 5⟩, ⟨"§ 1, stk. 2", "A20250129829", "148 a", 6⟩, ⟨"§ 5, stk. 3", "A20250129829", "251", 0⟩, ⟨"§ 5, stk. 3", "A20250129829", "252", 0⟩, ⟨"§ 8, stk. 1", "A20250129829", "148 a", 4⟩, ⟨"§ 9, stk. 2", "A20250129829", "148 a", 1⟩, ⟨"Indledning (hjemmel)", "A20250129829", "148 a", 9⟩, ⟨"Indledning (hjemmel)", "A20250129829", "148 b", 5⟩, ⟨"Indledning (hjemmel)", "A20250129829", "204", 3⟩, ⟨"Indledning (hjemmel)", "A20250129829", "348", 5⟩, ⟨"Indledning (hjemmel)", "A20250129829", "351", 6⟩, ⟨"Indledning (hjemmel)", "A20250129829", "373", 3⟩, ⟨"Indledning (hjemmel)", "A20250129829", "376", 4⟩, ⟨"Indledning (hjemmel)", "A20250129829", "410", 7⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

end DkLaw.C.B20160117305
