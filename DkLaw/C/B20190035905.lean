import DkLaw.Basic
import DkLaw.D.A20260089629

namespace DkLaw.C.B20190035905
open DkLaw

def extRefs_A20260089629_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260089629", "5", 0⟩, ⟨"§ 1, stk. 4", "A20260089629", "17", 2⟩, ⟨"§ 1, stk. 4", "A20260089629", "18", 1⟩, ⟨"§ 7, stk. 1", "A20260089629", "29", 1⟩, ⟨"§ 9, stk. 1", "A20260089629", "41", 1⟩, ⟨"§ 10, stk. 1", "A20260089629", "42 d", 1⟩, ⟨"§ 10, stk. 1", "A20260089629", "43", 1⟩, ⟨"§ 10, stk. 2", "A20260089629", "43", 1⟩, ⟨"§ 10, stk. 3", "A20260089629", "43", 1⟩, ⟨"Indledning (hjemmel)", "A20260089629", "15", 5⟩, ⟨"Indledning (hjemmel)", "A20260089629", "16", 6⟩, ⟨"Indledning (hjemmel)", "A20260089629", "29 a", 2⟩, ⟨"Indledning (hjemmel)", "A20260089629", "42", 2⟩, ⟨"Indledning (hjemmel)", "A20260089629", "42 e", 3⟩, ⟨"Indledning (hjemmel)", "A20260089629", "44", 3⟩, ⟨"Indledning (hjemmel)", "A20260089629", "49", 0⟩]
def expectedExtFaults_A20260089629_0 : List ParaFault := []
theorem ext_verified_A20260089629_0 : checkExtParaRefsTo DkLaw.D.A20260089629.law extRefs_A20260089629_0 = expectedExtFaults_A20260089629_0 := by decide +kernel

end DkLaw.C.B20190035905
