import DkLaw.Basic
import DkLaw.D.A20240103129
import DkLaw.D.A20260054429

namespace DkLaw.C.B20120069205
open DkLaw

def extRefs_A20240103129_0 : List ExtParaRef := [⟨"§ 1", "A20240103129", "49", 1⟩, ⟨"§ 6", "A20240103129", "49", 2⟩, ⟨"Indledning (hjemmel)", "A20240103129", "49", 5⟩, ⟨"Indledning (hjemmel)", "A20240103129", "50", 5⟩, ⟨"Indledning (hjemmel)", "A20240103129", "57", 1⟩, ⟨"Indledning (hjemmel)", "A20240103129", "68", 0⟩, ⟨"Indledning (hjemmel)", "A20240103129", "73", 1⟩, ⟨"Indledning (hjemmel)", "A20240103129", "70", 0⟩]
def expectedExtFaults_A20240103129_0 : List ParaFault := []
theorem ext_verified_A20240103129_0 : checkExtParaRefsTo DkLaw.D.A20240103129.law extRefs_A20240103129_0 = expectedExtFaults_A20240103129_0 := by decide +kernel

def extRefs_A20260054429_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260054429", "85 a", 1⟩, ⟨"Indledning (hjemmel)", "A20260054429", "85 a", 3⟩, ⟨"Indledning (hjemmel)", "A20260054429", "85 a", 4⟩, ⟨"Indledning (hjemmel)", "A20260054429", "92", 0⟩]
def expectedExtFaults_A20260054429_0 : List ParaFault := []
theorem ext_verified_A20260054429_0 : checkExtParaRefsTo DkLaw.D.A20260054429.law extRefs_A20260054429_0 = expectedExtFaults_A20260054429_0 := by decide +kernel

end DkLaw.C.B20120069205
