import DkLaw.Basic
import DkLaw.D.A20260089629

namespace DkLaw.C.B20250061905
open DkLaw

def extRefs_A20260089629_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260089629", "152", 1⟩, ⟨"§ 2, stk. 1", "A20260089629", "152", 5⟩, ⟨"§ 3", "A20260089629", "152 a", 1⟩, ⟨"§ 4", "A20260089629", "145", 0⟩, ⟨"§ 4", "A20260089629", "153", 1⟩, ⟨"§ 5, stk. 1", "A20260089629", "148", 0⟩, ⟨"§ 5, stk. 1", "A20260089629", "153", 1⟩, ⟨"§ 6", "A20260089629", "151", 0⟩, ⟨"§ 6", "A20260089629", "153", 1⟩, ⟨"§ 7, stk. 1", "A20260089629", "157", 0⟩, ⟨"§ 7, stk. 2", "A20260089629", "157", 0⟩, ⟨"Indledning (hjemmel)", "A20260089629", "152 a", 3⟩, ⟨"Indledning (hjemmel)", "A20260089629", "154", 1⟩, ⟨"Indledning (hjemmel)", "A20260089629", "154", 2⟩, ⟨"Indledning (hjemmel)", "A20260089629", "154", 4⟩]
def expectedExtFaults_A20260089629_0 : List ParaFault := [⟨"§ 7, stk. 1", "A20260089629 § 157", "repealed_para"⟩, ⟨"§ 7, stk. 2", "A20260089629 § 157", "repealed_para"⟩]
theorem ext_verified_A20260089629_0 : checkExtParaRefsTo DkLaw.D.A20260089629.law extRefs_A20260089629_0 = expectedExtFaults_A20260089629_0 := by decide +kernel

end DkLaw.C.B20250061905
