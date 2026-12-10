import DkLaw.Basic
import DkLaw.D.A20240100829
import DkLaw.D.A20260089629

namespace DkLaw.C.B20250136105
open DkLaw

def extRefs_A20240100829_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240100829", "21", 2⟩, ⟨"Indledning (hjemmel)", "A20240100829", "22", 4⟩, ⟨"Indledning (hjemmel)", "A20240100829", "24", 2⟩, ⟨"Indledning (hjemmel)", "A20240100829", "25", 3⟩, ⟨"Indledning (hjemmel)", "A20240100829", "25", 4⟩, ⟨"Indledning (hjemmel)", "A20240100829", "25", 6⟩, ⟨"Indledning (hjemmel)", "A20240100829", "91", 0⟩]
def expectedExtFaults_A20240100829_0 : List ParaFault := []
theorem ext_verified_A20240100829_0 : checkExtParaRefsTo DkLaw.D.A20240100829.law extRefs_A20240100829_0 = expectedExtFaults_A20240100829_0 := by decide +kernel

def extRefs_A20260089629_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260089629", "6", 0⟩, ⟨"§ 5, stk. 1", "A20260089629", "6", 0⟩, ⟨"§ 14", "A20260089629", "17", 0⟩, ⟨"§ 14", "A20260089629", "18", 0⟩, ⟨"§ 17, stk. 4", "A20260089629", "18", 2⟩, ⟨"§ 17, stk. 4", "A20260089629", "18", 4⟩, ⟨"§ 18, stk. 1", "A20260089629", "18", 1⟩, ⟨"§ 26, stk. 2", "A20260089629", "27 d", 0⟩, ⟨"§ 26, stk. 2", "A20260089629", "27 e", 0⟩, ⟨"§ 29, stk. 1", "A20260089629", "41", 1⟩, ⟨"§ 29, stk. 1", "A20260089629", "43", 1⟩, ⟨"§ 29, stk. 1", "A20260089629", "51", 4⟩, ⟨"§ 29, stk. 1", "A20260089629", "42 a", 3⟩, ⟨"§ 29, stk. 1", "A20260089629", "42 d", 1⟩, ⟨"§ 29, stk. 4", "A20260089629", "41", 5⟩, ⟨"§ 29, stk. 4", "A20260089629", "43", 4⟩, ⟨"§ 32, stk. 1", "A20260089629", "6", 0⟩, ⟨"§ 47, stk. 3", "A20260089629", "41", 2⟩]
def expectedExtFaults_A20260089629_0 : List ParaFault := []
theorem ext_verified_A20260089629_0 : checkExtParaRefsTo DkLaw.D.A20260089629.law extRefs_A20260089629_0 = expectedExtFaults_A20260089629_0 := by decide +kernel

end DkLaw.C.B20250136105
