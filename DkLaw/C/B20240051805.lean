import DkLaw.Basic
import DkLaw.D.A20250020629
import DkLaw.D.A20250033129
import DkLaw.D.A20260040229

namespace DkLaw.C.B20240051805
open DkLaw

def extRefs_A20250020629_0 : List ExtParaRef := [⟨"§ 5, stk. 10", "A20250020629", "10", 1⟩, ⟨"§ 6, stk. 9", "A20250020629", "1 a", 1⟩, ⟨"§ 10, stk. 9", "A20250020629", "10", 1⟩, ⟨"§ 13, stk. 6", "A20250020629", "10", 1⟩, ⟨"§ 17, stk. 8", "A20250020629", "10", 1⟩, ⟨"§ 19, stk. 5", "A20250020629", "10", 1⟩, ⟨"Indledning (hjemmel)", "A20250020629", "16", 5⟩, ⟨"Indledning (hjemmel)", "A20250020629", "54", 2⟩]
def expectedExtFaults_A20250020629_0 : List ParaFault := []
theorem ext_verified_A20250020629_0 : checkExtParaRefsTo DkLaw.D.A20250020629.law extRefs_A20250020629_0 = expectedExtFaults_A20250020629_0 := by decide +kernel

def extRefs_A20250033129_0 : List ExtParaRef := [⟨"§ 19, stk. 3", "A20250033129", "2", 0⟩]
def expectedExtFaults_A20250033129_0 : List ParaFault := []
theorem ext_verified_A20250033129_0 : checkExtParaRefsTo DkLaw.D.A20250033129.law extRefs_A20250033129_0 = expectedExtFaults_A20250033129_0 := by decide +kernel

def extRefs_A20260040229_0 : List ExtParaRef := [⟨"§ 10, stk. 4", "A20260040229", "135", 1⟩]
def expectedExtFaults_A20260040229_0 : List ParaFault := []
theorem ext_verified_A20260040229_0 : checkExtParaRefsTo DkLaw.D.A20260040229.law extRefs_A20260040229_0 = expectedExtFaults_A20260040229_0 := by decide +kernel

end DkLaw.C.B20240051805
