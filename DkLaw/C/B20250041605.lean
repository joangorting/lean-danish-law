import DkLaw.Basic
import DkLaw.D.A20240165330
import DkLaw.D.A20260097029

namespace DkLaw.C.B20250041605
open DkLaw

def extRefs_A20240165330_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20240165330", "3", 1⟩, ⟨"§ 2", "A20240165330", "7", 3⟩, ⟨"§ 3", "A20240165330", "7", 4⟩, ⟨"Indledning (hjemmel)", "A20240165330", "3", 2⟩, ⟨"Indledning (hjemmel)", "A20240165330", "7", 5⟩, ⟨"Indledning (hjemmel)", "A20240165330", "9", 3⟩]
def expectedExtFaults_A20240165330_0 : List ParaFault := []
theorem ext_verified_A20240165330_0 : checkExtParaRefsTo DkLaw.D.A20240165330.law extRefs_A20240165330_0 = expectedExtFaults_A20240165330_0 := by decide +kernel

def extRefs_A20260097029_0 : List ExtParaRef := [⟨"§ 4, stk. 2", "A20260097029", "1 a", 0⟩, ⟨"§ 5, stk. 2", "A20260097029", "1 a", 0⟩, ⟨"§ 6, stk. 3", "A20260097029", "1 a", 0⟩]
def expectedExtFaults_A20260097029_0 : List ParaFault := []
theorem ext_verified_A20260097029_0 : checkExtParaRefsTo DkLaw.D.A20260097029.law extRefs_A20260097029_0 = expectedExtFaults_A20260097029_0 := by decide +kernel

end DkLaw.C.B20250041605
