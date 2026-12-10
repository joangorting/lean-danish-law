import DkLaw.Basic
import DkLaw.D.A20260038129
import DkLaw.D.A20260044029
import DkLaw.D.A20260097629

namespace DkLaw.C.B20230148205
open DkLaw

def extRefs_A20260038129_0 : List ExtParaRef := [⟨"§ 12", "A20260038129", "19", 2⟩, ⟨"§ 12", "A20260038129", "19", 3⟩, ⟨"Indledning (hjemmel)", "A20260038129", "67 a", 3⟩]
def expectedExtFaults_A20260038129_0 : List ParaFault := []
theorem ext_verified_A20260038129_0 : checkExtParaRefsTo DkLaw.D.A20260038129.law extRefs_A20260038129_0 = expectedExtFaults_A20260038129_0 := by decide +kernel

def extRefs_A20260044029_0 : List ExtParaRef := [⟨"§ 12", "A20260044029", "15", 5⟩, ⟨"§ 12", "A20260044029", "15", 6⟩]
def expectedExtFaults_A20260044029_0 : List ParaFault := []
theorem ext_verified_A20260044029_0 : checkExtParaRefsTo DkLaw.D.A20260044029.law extRefs_A20260044029_0 = expectedExtFaults_A20260044029_0 := by decide +kernel

def extRefs_A20260097629_0 : List ExtParaRef := [⟨"§ 16, stk. 1", "A20260097629", "28", 0⟩, ⟨"§ 16, stk. 2", "A20260097629", "28", 0⟩]
def expectedExtFaults_A20260097629_0 : List ParaFault := []
theorem ext_verified_A20260097629_0 : checkExtParaRefsTo DkLaw.D.A20260097629.law extRefs_A20260097629_0 = expectedExtFaults_A20260097629_0 := by decide +kernel

end DkLaw.C.B20230148205
