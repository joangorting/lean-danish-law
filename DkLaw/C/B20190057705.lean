import DkLaw.Basic
import DkLaw.D.A20240100829
import DkLaw.D.A20250129429

namespace DkLaw.C.B20190057705
open DkLaw

def extRefs_A20240100829_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20240100829", "7", 0⟩, ⟨"§ 1, stk. 1", "A20240100829", "7 a", 0⟩, ⟨"§ 1, stk. 1", "A20240100829", "8", 0⟩, ⟨"§ 1, stk. 2", "A20240100829", "12", 2⟩, ⟨"§ 1, stk. 2", "A20240100829", "7 b", 1⟩, ⟨"§ 1, stk. 2", "A20240100829", "8 a", 1⟩, ⟨"§ 1, stk. 2", "A20240100829", "9", 0⟩, ⟨"§ 1, stk. 2", "A20240100829", "9 b", 1⟩, ⟨"§ 1, stk. 2", "A20240100829", "10", 1⟩, ⟨"§ 1, stk. 2", "A20240100829", "10 b", 1⟩, ⟨"§ 1, stk. 2", "A20240100829", "10 c", 1⟩, ⟨"§ 1, stk. 2", "A20240100829", "36", 0⟩, ⟨"§ 1, stk. 2", "A20240100829", "51", 0⟩, ⟨"§ 1, stk. 3", "A20240100829", "10 d", 0⟩, ⟨"§ 1, stk. 3", "A20240100829", "37", 1⟩, ⟨"§ 1, stk. 3", "A20240100829", "51", 0⟩]
def expectedExtFaults_A20240100829_0 : List ParaFault := []
theorem ext_verified_A20240100829_0 : checkExtParaRefsTo DkLaw.D.A20240100829.law extRefs_A20240100829_0 = expectedExtFaults_A20240100829_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20250129429", "79", 1⟩, ⟨"§ 1, stk. 1", "A20250129429", "79", 4⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

end DkLaw.C.B20190057705
