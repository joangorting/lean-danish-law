import DkLaw.Basic
import DkLaw.D.A20250122129
import DkLaw.D.A20260020629
import DkLaw.D.A20260038129
import DkLaw.D.A20260044029

namespace DkLaw.C.B20140002305
open DkLaw

def extRefs_A20250122129_0 : List ExtParaRef := [⟨"§ 2, stk. 2", "A20250122129", "54", 1⟩, ⟨"§ 5, stk. 3", "A20250122129", "54", 1⟩]
def expectedExtFaults_A20250122129_0 : List ParaFault := []
theorem ext_verified_A20250122129_0 : checkExtParaRefsTo DkLaw.D.A20250122129.law extRefs_A20250122129_0 = expectedExtFaults_A20250122129_0 := by decide +kernel

def extRefs_A20260020629_0 : List ExtParaRef := [⟨"§ 2, stk. 2", "A20260020629", "39", 1⟩, ⟨"§ 5, stk. 3", "A20260020629", "39", 1⟩]
def expectedExtFaults_A20260020629_0 : List ParaFault := []
theorem ext_verified_A20260020629_0 : checkExtParaRefsTo DkLaw.D.A20260020629.law extRefs_A20260020629_0 = expectedExtFaults_A20260020629_0 := by decide +kernel

def extRefs_A20260038129_0 : List ExtParaRef := [⟨"§ 2, stk. 3", "A20260038129", "19", 2⟩, ⟨"§ 2, stk. 3", "A20260038129", "19", 3⟩, ⟨"§ 5, stk. 1", "A20260038129", "66 a", 2⟩, ⟨"Indledning (hjemmel)", "A20260038129", "66 k", 3⟩]
def expectedExtFaults_A20260038129_0 : List ParaFault := []
theorem ext_verified_A20260038129_0 : checkExtParaRefsTo DkLaw.D.A20260038129.law extRefs_A20260038129_0 = expectedExtFaults_A20260038129_0 := by decide +kernel

def extRefs_A20260044029_0 : List ExtParaRef := [⟨"§ 2, stk. 3", "A20260044029", "15", 5⟩, ⟨"§ 2, stk. 3", "A20260044029", "15", 6⟩]
def expectedExtFaults_A20260044029_0 : List ParaFault := []
theorem ext_verified_A20260044029_0 : checkExtParaRefsTo DkLaw.D.A20260044029.law extRefs_A20260044029_0 = expectedExtFaults_A20260044029_0 := by decide +kernel

end DkLaw.C.B20140002305
