import DkLaw.Basic
import DkLaw.D.A20260079329
import DkLaw.D.A20260089629

namespace DkLaw.C.B20250156405
open DkLaw

def extRefs_A20260079329_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20260079329", "82 b", 0⟩]
def expectedExtFaults_A20260079329_0 : List ParaFault := []
theorem ext_verified_A20260079329_0 : checkExtParaRefsTo DkLaw.D.A20260079329.law extRefs_A20260079329_0 = expectedExtFaults_A20260079329_0 := by decide +kernel

def extRefs_A20260089629_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260089629", "156", 1⟩, ⟨"§ 1, stk. 1", "A20260089629", "144", 0⟩, ⟨"§ 1, stk. 1", "A20260089629", "148", 0⟩, ⟨"§ 1, stk. 1", "A20260089629", "151", 0⟩, ⟨"§ 1, stk. 1", "A20260089629", "158 a", 0⟩, ⟨"§ 1, stk. 2", "A20260089629", "156", 2⟩, ⟨"§ 2", "A20260089629", "144", 0⟩, ⟨"§ 2", "A20260089629", "158 a", 0⟩, ⟨"§ 2", "A20260089629", "145", 0⟩, ⟨"§ 2", "A20260089629", "148", 0⟩, ⟨"§ 2", "A20260089629", "151", 0⟩, ⟨"§ 3, stk. 1", "A20260089629", "146", 0⟩, ⟨"§ 3, stk. 2", "A20260089629", "145", 0⟩, ⟨"§ 3, stk. 2", "A20260089629", "148", 0⟩, ⟨"§ 3, stk. 2", "A20260089629", "151", 0⟩, ⟨"§ 9", "A20260089629", "145", 0⟩, ⟨"§ 9", "A20260089629", "148", 0⟩, ⟨"§ 9", "A20260089629", "151", 0⟩, ⟨"§ 11", "A20260089629", "168", 1⟩, ⟨"Indledning (hjemmel)", "A20260089629", "156", 3⟩]
def expectedExtFaults_A20260089629_0 : List ParaFault := []
theorem ext_verified_A20260089629_0 : checkExtParaRefsTo DkLaw.D.A20260089629.law extRefs_A20260089629_0 = expectedExtFaults_A20260089629_0 := by decide +kernel

end DkLaw.C.B20250156405
