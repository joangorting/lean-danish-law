import DkLaw.Basic
import DkLaw.D.A20240103129
import DkLaw.D.A20260054429

namespace DkLaw.C.B20100132205
open DkLaw

def extRefs_A20240103129_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240103129", "70", 0⟩]
def expectedExtFaults_A20240103129_0 : List ParaFault := []
theorem ext_verified_A20240103129_0 : checkExtParaRefsTo DkLaw.D.A20240103129.law extRefs_A20240103129_0 = expectedExtFaults_A20240103129_0 := by decide +kernel

def extRefs_A20260054429_0 : List ExtParaRef := [⟨"§ 6, stk. 2", "A20260054429", "28", 2⟩, ⟨"§ 12", "A20260054429", "63 a", 6⟩, ⟨"Indledning (hjemmel)", "A20260054429", "63 a", 2⟩, ⟨"Indledning (hjemmel)", "A20260054429", "63 a", 3⟩, ⟨"Indledning (hjemmel)", "A20260054429", "63 a", 4⟩, ⟨"Indledning (hjemmel)", "A20260054429", "63 a", 7⟩, ⟨"Indledning (hjemmel)", "A20260054429", "68 a", 0⟩, ⟨"Indledning (hjemmel)", "A20260054429", "84", 2⟩, ⟨"Indledning (hjemmel)", "A20260054429", "88", 0⟩, ⟨"Indledning (hjemmel)", "A20260054429", "90", 0⟩, ⟨"Indledning (hjemmel)", "A20260054429", "92", 0⟩]
def expectedExtFaults_A20260054429_0 : List ParaFault := []
theorem ext_verified_A20260054429_0 : checkExtParaRefsTo DkLaw.D.A20260054429.law extRefs_A20260054429_0 = expectedExtFaults_A20260054429_0 := by decide +kernel

end DkLaw.C.B20100132205
