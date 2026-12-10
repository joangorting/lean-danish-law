import DkLaw.Basic
import DkLaw.D.A20240100829
import DkLaw.D.A20260089629

namespace DkLaw.C.B20090121905
open DkLaw

def extRefs_A20240100829_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20240100829", "1", 3⟩, ⟨"§ 2", "A20240100829", "20", 2⟩, ⟨"Indledning (hjemmel)", "A20240100829", "18", 0⟩]
def expectedExtFaults_A20240100829_0 : List ParaFault := []
theorem ext_verified_A20240100829_0 : checkExtParaRefsTo DkLaw.D.A20240100829.law extRefs_A20240100829_0 = expectedExtFaults_A20240100829_0 := by decide +kernel

def extRefs_A20260089629_0 : List ExtParaRef := [⟨"§ 2", "A20260089629", "182", 0⟩, ⟨"§ 2", "A20260089629", "178", 0⟩, ⟨"Indledning (hjemmel)", "A20260089629", "220", 0⟩]
def expectedExtFaults_A20260089629_0 : List ParaFault := []
theorem ext_verified_A20260089629_0 : checkExtParaRefsTo DkLaw.D.A20260089629.law extRefs_A20260089629_0 = expectedExtFaults_A20260089629_0 := by decide +kernel

end DkLaw.C.B20090121905
