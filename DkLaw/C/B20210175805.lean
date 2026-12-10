import DkLaw.Basic
import DkLaw.D.A20250122129
import DkLaw.D.A20260020629
import DkLaw.D.A20260079329

namespace DkLaw.C.B20210175805
open DkLaw

def extRefs_A20250122129_0 : List ExtParaRef := [⟨"§ 5, stk. 1", "A20250122129", "54", 0⟩, ⟨"§ 5, stk. 2", "A20250122129", "54 b", 0⟩, ⟨"§ 7, stk. 1", "A20250122129", "54 b", 0⟩, ⟨"§ 8", "A20250122129", "71", 0⟩, ⟨"§ 14", "A20250122129", "54", 0⟩, ⟨"Indledning (hjemmel)", "A20250122129", "54 c", 0⟩]
def expectedExtFaults_A20250122129_0 : List ParaFault := []
theorem ext_verified_A20250122129_0 : checkExtParaRefsTo DkLaw.D.A20250122129.law extRefs_A20250122129_0 = expectedExtFaults_A20250122129_0 := by decide +kernel

def extRefs_A20260020629_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260020629", "39 a", 0⟩, ⟨"§ 1, stk. 1", "A20260020629", "39", 0⟩, ⟨"§ 1, stk. 2", "A20260020629", "39 a", 0⟩, ⟨"§ 1, stk. 2", "A20260020629", "39 b", 0⟩, ⟨"§ 3, stk. 1", "A20260020629", "39 b", 0⟩, ⟨"§ 4", "A20260020629", "49", 0⟩, ⟨"Indledning (hjemmel)", "A20260020629", "39 c", 0⟩]
def expectedExtFaults_A20260020629_0 : List ParaFault := []
theorem ext_verified_A20260020629_0 : checkExtParaRefsTo DkLaw.D.A20260020629.law extRefs_A20260020629_0 = expectedExtFaults_A20260020629_0 := by decide +kernel

def extRefs_A20260079329_0 : List ExtParaRef := [⟨"§ 9, stk. 1", "A20260079329", "69 x", 1⟩, ⟨"§ 9, stk. 1", "A20260079329", "69 t", 0⟩, ⟨"§ 9, stk. 2", "A20260079329", "69 x", 3⟩, ⟨"§ 11, stk. 1", "A20260079329", "69 x", 3⟩, ⟨"§ 12", "A20260079329", "95", 0⟩, ⟨"Indledning (hjemmel)", "A20260079329", "69 x", 5⟩]
def expectedExtFaults_A20260079329_0 : List ParaFault := []
theorem ext_verified_A20260079329_0 : checkExtParaRefsTo DkLaw.D.A20260079329.law extRefs_A20260079329_0 = expectedExtFaults_A20260079329_0 := by decide +kernel

end DkLaw.C.B20210175805
