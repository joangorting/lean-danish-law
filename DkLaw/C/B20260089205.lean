import DkLaw.Basic
import DkLaw.D.A20260054429
import DkLaw.D.B20260016805

namespace DkLaw.C.B20260089205
open DkLaw

def extRefs_A20260054429_0 : List ExtParaRef := [⟨"§ 15, stk. 2", "A20260054429", "73 a", 0⟩, ⟨"Indledning (hjemmel)", "A20260054429", "24", 4⟩, ⟨"Indledning (hjemmel)", "A20260054429", "24", 5⟩, ⟨"Indledning (hjemmel)", "A20260054429", "28", 2⟩, ⟨"Indledning (hjemmel)", "A20260054429", "68 a", 0⟩, ⟨"Indledning (hjemmel)", "A20260054429", "69", 5⟩, ⟨"Indledning (hjemmel)", "A20260054429", "78", 6⟩, ⟨"Indledning (hjemmel)", "A20260054429", "78", 7⟩]
def expectedExtFaults_A20260054429_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20260054429 § 24, stk. 4", "stk_out_of_range"⟩, ⟨"Indledning (hjemmel)", "A20260054429 § 24, stk. 5", "stk_out_of_range"⟩]
theorem ext_verified_A20260054429_0 : checkExtParaRefsTo DkLaw.D.A20260054429.law extRefs_A20260054429_0 = expectedExtFaults_A20260054429_0 := by decide +kernel

def extRefs_B20260016805_0 : List ExtParaRef := [⟨"§ 21, stk. 1", "B20260016805", "40", 0⟩, ⟨"§ 21, stk. 2", "B20260016805", "42", 0⟩]
def expectedExtFaults_B20260016805_0 : List ParaFault := []
theorem ext_verified_B20260016805_0 : checkExtParaRefsTo DkLaw.D.B20260016805.law extRefs_B20260016805_0 = expectedExtFaults_B20260016805_0 := by decide +kernel

end DkLaw.C.B20260089205
