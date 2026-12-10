import DkLaw.Basic
import DkLaw.D.A20230033929
import DkLaw.D.A20260089629

namespace DkLaw.C.B20250061805
open DkLaw

def extRefs_A20230033929_0 : List ExtParaRef := [⟨"§ 10, stk. 1", "A20230033929", "81", 0⟩, ⟨"§ 12, stk. 1", "A20230033929", "81", 0⟩]
def expectedExtFaults_A20230033929_0 : List ParaFault := []
theorem ext_verified_A20230033929_0 : checkExtParaRefsTo DkLaw.D.A20230033929.law extRefs_A20230033929_0 = expectedExtFaults_A20230033929_0 := by decide +kernel

def extRefs_A20260089629_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260089629", "152", 1⟩, ⟨"§ 2, stk. 1", "A20260089629", "152", 5⟩, ⟨"§ 4, stk. 1", "A20260089629", "152", 0⟩, ⟨"§ 7, stk. 1", "A20260089629", "153", 1⟩, ⟨"§ 7, stk. 1", "A20260089629", "145", 0⟩, ⟨"§ 10, stk. 1", "A20260089629", "153", 1⟩, ⟨"§ 10, stk. 1", "A20260089629", "148", 0⟩, ⟨"§ 10, stk. 1", "A20260089629", "150", 0⟩, ⟨"§ 12, stk. 1", "A20260089629", "153", 1⟩, ⟨"§ 12, stk. 1", "A20260089629", "151", 0⟩, ⟨"§ 12, stk. 1", "A20260089629", "150", 0⟩, ⟨"§ 12, stk. 3", "A20260089629", "155", 0⟩, ⟨"§ 13, stk. 1", "A20260089629", "152", 5⟩, ⟨"§ 13, stk. 1", "A20260089629", "145", 0⟩, ⟨"§ 14, stk. 1", "A20260089629", "152 a", 0⟩, ⟨"§ 16", "A20260089629", "144", 1⟩, ⟨"§ 16", "A20260089629", "144", 2⟩, ⟨"§ 16", "A20260089629", "144", 3⟩, ⟨"§ 17", "A20260089629", "145", 0⟩, ⟨"Indledning (hjemmel)", "A20260089629", "152 a", 3⟩, ⟨"Indledning (hjemmel)", "A20260089629", "154", 1⟩, ⟨"Indledning (hjemmel)", "A20260089629", "154", 2⟩, ⟨"Indledning (hjemmel)", "A20260089629", "154", 4⟩]
def expectedExtFaults_A20260089629_0 : List ParaFault := []
theorem ext_verified_A20260089629_0 : checkExtParaRefsTo DkLaw.D.A20260089629.law extRefs_A20260089629_0 = expectedExtFaults_A20260089629_0 := by decide +kernel

end DkLaw.C.B20250061805
