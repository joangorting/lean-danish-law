import DkLaw.Basic
import DkLaw.D.A20240100829

namespace DkLaw.C.B20140060205
open DkLaw

def extRefs_A20240100829_0 : List ExtParaRef := [⟨"§ 1, stk. 3", "A20240100829", "54", 1⟩, ⟨"§ 1, stk. 3", "A20240100829", "55", 1⟩, ⟨"§ 1, stk. 3", "A20240100829", "58", 1⟩, ⟨"§ 1, stk. 3", "A20240100829", "59", 1⟩, ⟨"§ 1, stk. 3", "A20240100829", "60", 1⟩, ⟨"§ 1, stk. 3", "A20240100829", "61", 1⟩, ⟨"§ 1, stk. 3", "A20240100829", "62", 1⟩, ⟨"§ 1, stk. 3", "A20240100829", "63", 1⟩, ⟨"§ 1, stk. 3", "A20240100829", "64", 1⟩, ⟨"§ 1, stk. 3", "A20240100829", "65", 1⟩, ⟨"§ 1, stk. 3", "A20240100829", "68", 1⟩, ⟨"§ 1, stk. 3", "A20240100829", "68", 2⟩, ⟨"§ 1, stk. 3", "A20240100829", "70", 1⟩, ⟨"§ 1, stk. 3", "A20240100829", "70 a", 1⟩]
def expectedExtFaults_A20240100829_0 : List ParaFault := []
theorem ext_verified_A20240100829_0 : checkExtParaRefsTo DkLaw.D.A20240100829.law extRefs_A20240100829_0 = expectedExtFaults_A20240100829_0 := by decide +kernel

end DkLaw.C.B20140060205
