import DkLaw.Basic
import DkLaw.D.A20250103829
import DkLaw.D.B20260058905

namespace DkLaw.C.B20140049405
open DkLaw

def extRefs_A20250103829_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20250103829", "52", 2⟩, ⟨"§ 2, stk. 1", "A20250103829", "66", 2⟩, ⟨"§ 2, stk. 1", "A20250103829", "52", 3⟩, ⟨"§ 2, stk. 1", "A20250103829", "52", 4⟩, ⟨"§ 2, stk. 1", "A20250103829", "52", 5⟩, ⟨"§ 2, stk. 1", "A20250103829", "66", 3⟩, ⟨"§ 2, stk. 1", "A20250103829", "66", 4⟩, ⟨"§ 2, stk. 1", "A20250103829", "66", 5⟩]
def expectedExtFaults_A20250103829_0 : List ParaFault := []
theorem ext_verified_A20250103829_0 : checkExtParaRefsTo DkLaw.D.A20250103829.law extRefs_A20250103829_0 = expectedExtFaults_A20250103829_0 := by decide +kernel

def extRefs_B20260058905_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "B20260058905", "36", 0⟩]
def expectedExtFaults_B20260058905_0 : List ParaFault := []
theorem ext_verified_B20260058905_0 : checkExtParaRefsTo DkLaw.D.B20260058905.law extRefs_B20260058905_0 = expectedExtFaults_B20260058905_0 := by decide +kernel

end DkLaw.C.B20140049405
