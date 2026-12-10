import DkLaw.Basic
import DkLaw.D.A20240100829
import DkLaw.D.A20260089629

namespace DkLaw.C.B20160149605
open DkLaw

def extRefs_A20240100829_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240100829", "19", 0⟩, ⟨"Indledning (hjemmel)", "A20240100829", "82", 0⟩]
def expectedExtFaults_A20240100829_0 : List ParaFault := []
theorem ext_verified_A20240100829_0 : checkExtParaRefsTo DkLaw.D.A20240100829.law extRefs_A20240100829_0 = expectedExtFaults_A20240100829_0 := by decide +kernel

def extRefs_A20260089629_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260089629", "195", 1⟩, ⟨"Indledning (hjemmel)", "A20260089629", "273 a", 0⟩, ⟨"Indledning (hjemmel)", "A20260089629", "276", 0⟩]
def expectedExtFaults_A20260089629_0 : List ParaFault := []
theorem ext_verified_A20260089629_0 : checkExtParaRefsTo DkLaw.D.A20260089629.law extRefs_A20260089629_0 = expectedExtFaults_A20260089629_0 := by decide +kernel

end DkLaw.C.B20160149605
