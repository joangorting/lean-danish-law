import DkLaw.Basic
import DkLaw.D.A20260089629

namespace DkLaw.C.B20250180305
open DkLaw

def extRefs_A20260089629_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260089629", "140", 3⟩, ⟨"Indledning (hjemmel)", "A20260089629", "140", 5⟩, ⟨"Indledning (hjemmel)", "A20260089629", "140", 6⟩, ⟨"Indledning (hjemmel)", "A20260089629", "140", 7⟩, ⟨"Indledning (hjemmel)", "A20260089629", "140", 8⟩, ⟨"Indledning (hjemmel)", "A20260089629", "140", 9⟩]
def expectedExtFaults_A20260089629_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20260089629 § 140, stk. 8", "stk_out_of_range"⟩, ⟨"Indledning (hjemmel)", "A20260089629 § 140, stk. 9", "stk_out_of_range"⟩]
theorem ext_verified_A20260089629_0 : checkExtParaRefsTo DkLaw.D.A20260089629.law extRefs_A20260089629_0 = expectedExtFaults_A20260089629_0 := by decide +kernel

end DkLaw.C.B20250180305
