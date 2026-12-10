import DkLaw.Basic
import DkLaw.D.A20240124429
import DkLaw.D.A20250104629
import DkLaw.D.A20260038129

namespace DkLaw.C.B20250169705
open DkLaw

def extRefs_A20240124429_0 : List ExtParaRef := [⟨"§ 11, stk. 1", "A20240124429", "1", 0⟩]
def expectedExtFaults_A20240124429_0 : List ParaFault := []
theorem ext_verified_A20240124429_0 : checkExtParaRefsTo DkLaw.D.A20240124429.law extRefs_A20240124429_0 = expectedExtFaults_A20240124429_0 := by decide +kernel

def extRefs_A20250104629_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20250104629", "2", 0⟩, ⟨"§ 2, stk. 1", "A20250104629", "4", 0⟩, ⟨"§ 6, stk. 1", "A20250104629", "4", 2⟩, ⟨"§ 9, stk. 1", "A20250104629", "4 a", 0⟩, ⟨"§ 11, stk. 1", "A20250104629", "7 a", 2⟩, ⟨"Indledning (hjemmel)", "A20250104629", "4", 4⟩, ⟨"Indledning (hjemmel)", "A20250104629", "4 a", 3⟩, ⟨"Indledning (hjemmel)", "A20250104629", "7 a", 3⟩]
def expectedExtFaults_A20250104629_0 : List ParaFault := []
theorem ext_verified_A20250104629_0 : checkExtParaRefsTo DkLaw.D.A20250104629.law extRefs_A20250104629_0 = expectedExtFaults_A20250104629_0 := by decide +kernel

def extRefs_A20260038129_0 : List ExtParaRef := [⟨"§ 5, stk. 1", "A20260038129", "66 y", 1⟩, ⟨"§ 8, stk. 6", "A20260038129", "66 y", 1⟩]
def expectedExtFaults_A20260038129_0 : List ParaFault := []
theorem ext_verified_A20260038129_0 : checkExtParaRefsTo DkLaw.D.A20260038129.law extRefs_A20260038129_0 = expectedExtFaults_A20260038129_0 := by decide +kernel

end DkLaw.C.B20250169705
