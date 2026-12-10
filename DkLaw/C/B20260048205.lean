import DkLaw.Basic
import DkLaw.D.A20250104629
import DkLaw.D.A20260038129

namespace DkLaw.C.B20260048205
open DkLaw

def extRefs_A20250104629_0 : List ExtParaRef := [⟨"§ 7, stk. 1", "A20250104629", "8 a", 3⟩, ⟨"§ 7, stk. 3", "A20250104629", "8 a", 3⟩, ⟨"§ 18, stk. 1", "A20250104629", "12 a", 2⟩, ⟨"§ 20, stk. 1", "A20250104629", "12 c", 0⟩, ⟨"§ 20, stk. 2", "A20250104629", "12 c", 0⟩, ⟨"§ 23, stk. 4", "A20250104629", "12 c", 1⟩]
def expectedExtFaults_A20250104629_0 : List ParaFault := [⟨"§ 7, stk. 1", "A20250104629 § 8 a", "missing_para"⟩, ⟨"§ 7, stk. 3", "A20250104629 § 8 a", "missing_para"⟩, ⟨"§ 18, stk. 1", "A20250104629 § 12 a, stk. 2", "stk_out_of_range"⟩, ⟨"§ 20, stk. 1", "A20250104629 § 12 c", "repealed_para"⟩, ⟨"§ 20, stk. 2", "A20250104629 § 12 c", "repealed_para"⟩, ⟨"§ 23, stk. 4", "A20250104629 § 12 c", "repealed_para"⟩]
theorem ext_verified_A20250104629_0 : checkExtParaRefsTo DkLaw.D.A20250104629.law extRefs_A20250104629_0 = expectedExtFaults_A20250104629_0 := by decide +kernel

def extRefs_A20260038129_0 : List ExtParaRef := [⟨"§ 12, stk. 3", "A20260038129", "24", 2⟩]
def expectedExtFaults_A20260038129_0 : List ParaFault := []
theorem ext_verified_A20260038129_0 : checkExtParaRefsTo DkLaw.D.A20260038129.law extRefs_A20260038129_0 = expectedExtFaults_A20260038129_0 := by decide +kernel

end DkLaw.C.B20260048205
