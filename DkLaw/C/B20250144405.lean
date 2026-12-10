import DkLaw.Basic
import DkLaw.D.A20260064129
import DkLaw.D.A20260089629

namespace DkLaw.C.B20250144405
open DkLaw

def extRefs_A20260064129_0 : List ExtParaRef := [⟨"§ 17, stk. 1", "A20260064129", "104", 0⟩, ⟨"§ 17, stk. 1", "A20260064129", "110", 0⟩]
def expectedExtFaults_A20260064129_0 : List ParaFault := []
theorem ext_verified_A20260064129_0 : checkExtParaRefsTo DkLaw.D.A20260064129.law extRefs_A20260064129_0 = expectedExtFaults_A20260064129_0 := by decide +kernel

def extRefs_A20260089629_0 : List ExtParaRef := [⟨"§ 8, stk. 3", "A20260089629", "64 b", 0⟩, ⟨"§ 10, stk. 1", "A20260089629", "64 b", 0⟩, ⟨"§ 13, stk. 4", "A20260089629", "64 b", 0⟩, ⟨"§ 15, stk. 1", "A20260089629", "64 b", 0⟩, ⟨"§ 20, stk. 1", "A20260089629", "135", 0⟩, ⟨"§ 20, stk. 2", "A20260089629", "135", 0⟩, ⟨"§ 20, stk. 3", "A20260089629", "135", 0⟩, ⟨"§ 21, stk. 5", "A20260089629", "71", 0⟩, ⟨"§ 21, stk. 5", "A20260089629", "72", 0⟩, ⟨"§ 21, stk. 5", "A20260089629", "57 e", 0⟩, ⟨"§ 21, stk. 5", "A20260089629", "64 b", 0⟩, ⟨"Indledning (hjemmel)", "A20260089629", "78", 2⟩, ⟨"Indledning (hjemmel)", "A20260089629", "129", 3⟩, ⟨"Indledning (hjemmel)", "A20260089629", "130", 0⟩, ⟨"Indledning (hjemmel)", "A20260089629", "131", 4⟩, ⟨"Indledning (hjemmel)", "A20260089629", "132", 2⟩, ⟨"Indledning (hjemmel)", "A20260089629", "133", 5⟩, ⟨"Indledning (hjemmel)", "A20260089629", "134", 2⟩, ⟨"Indledning (hjemmel)", "A20260089629", "134 a", 4⟩, ⟨"Indledning (hjemmel)", "A20260089629", "136", 0⟩, ⟨"Indledning (hjemmel)", "A20260089629", "137", 2⟩, ⟨"Indledning (hjemmel)", "A20260089629", "164", 0⟩, ⟨"Indledning (hjemmel)", "A20260089629", "166", 7⟩]
def expectedExtFaults_A20260089629_0 : List ParaFault := []
theorem ext_verified_A20260089629_0 : checkExtParaRefsTo DkLaw.D.A20260089629.law extRefs_A20260089629_0 = expectedExtFaults_A20260089629_0 := by decide +kernel

end DkLaw.C.B20250144405
