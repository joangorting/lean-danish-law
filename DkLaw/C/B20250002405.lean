import DkLaw.Basic
import DkLaw.D.A20250128629
import DkLaw.D.A20260054429

namespace DkLaw.C.B20250002405
open DkLaw

def extRefs_A20250128629_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250128629", "41 a", 0⟩]
def expectedExtFaults_A20250128629_0 : List ParaFault := []
theorem ext_verified_A20250128629_0 : checkExtParaRefsTo DkLaw.D.A20250128629.law extRefs_A20250128629_0 = expectedExtFaults_A20250128629_0 := by decide +kernel

def extRefs_A20260054429_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260054429", "82 b", 0⟩, ⟨"Indledning (hjemmel)", "A20260054429", "45 b", 0⟩, ⟨"Indledning (hjemmel)", "A20260054429", "78", 6⟩, ⟨"Indledning (hjemmel)", "A20260054429", "78", 7⟩]
def expectedExtFaults_A20260054429_0 : List ParaFault := []
theorem ext_verified_A20260054429_0 : checkExtParaRefsTo DkLaw.D.A20260054429.law extRefs_A20260054429_0 = expectedExtFaults_A20260054429_0 := by decide +kernel

end DkLaw.C.B20250002405
