import DkLaw.Basic
import DkLaw.D.A20260036629
import DkLaw.D.A20260062429

namespace DkLaw.C.B20200091105
open DkLaw

def extRefs_A20260036629_0 : List ExtParaRef := [⟨"§ 4", "A20260036629", "47 a", 0⟩, ⟨"§ 5, stk. 2", "A20260036629", "47", 1⟩, ⟨"§ 5, stk. 2", "A20260036629", "48", 1⟩, ⟨"§ 13, stk. 2", "A20260036629", "47", 2⟩, ⟨"§ 13, stk. 3", "A20260036629", "47", 3⟩, ⟨"Indledning (hjemmel)", "A20260036629", "49 a", 1⟩, ⟨"Indledning (hjemmel)", "A20260036629", "55", 1⟩]
def expectedExtFaults_A20260036629_0 : List ParaFault := []
theorem ext_verified_A20260036629_0 : checkExtParaRefsTo DkLaw.D.A20260036629.law extRefs_A20260036629_0 = expectedExtFaults_A20260036629_0 := by decide +kernel

def extRefs_A20260062429_0 : List ExtParaRef := [⟨"§ 3, stk. 4", "A20260062429", "41", 1⟩, ⟨"§ 4", "A20260062429", "65", 2⟩, ⟨"§ 4", "A20260062429", "65", 3⟩, ⟨"§ 13, stk. 2", "A20260062429", "45", 3⟩, ⟨"§ 13, stk. 2", "A20260062429", "75", 5⟩]
def expectedExtFaults_A20260062429_0 : List ParaFault := [⟨"§ 13, stk. 2", "A20260062429 § 75, stk. 5", "stk_out_of_range"⟩]
theorem ext_verified_A20260062429_0 : checkExtParaRefsTo DkLaw.D.A20260062429.law extRefs_A20260062429_0 = expectedExtFaults_A20260062429_0 := by decide +kernel

end DkLaw.C.B20200091105
