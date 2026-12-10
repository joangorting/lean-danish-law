import DkLaw.Basic
import DkLaw.D.A20250068129

namespace DkLaw.C.B20110038505
open DkLaw

def extRefs_A20250068129_0 : List ExtParaRef := [⟨"§ 1", "A20250068129", "41", 2⟩, ⟨"§ 2", "A20250068129", "46", 1⟩, ⟨"§ 4", "A20250068129", "2", 0⟩, ⟨"§ 4", "A20250068129", "41", 2⟩, ⟨"§ 5, stk. 1", "A20250068129", "41", 2⟩, ⟨"§ 8", "A20250068129", "41", 2⟩, ⟨"§ 10, stk. 1", "A20250068129", "41", 2⟩, ⟨"§ 11, stk. 2", "A20250068129", "73", 0⟩]
def expectedExtFaults_A20250068129_0 : List ParaFault := []
theorem ext_verified_A20250068129_0 : checkExtParaRefsTo DkLaw.D.A20250068129.law extRefs_A20250068129_0 = expectedExtFaults_A20250068129_0 := by decide +kernel

end DkLaw.C.B20110038505
