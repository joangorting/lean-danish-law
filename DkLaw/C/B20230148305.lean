import DkLaw.Basic
import DkLaw.D.A20250104629
import DkLaw.D.A20260038129
import DkLaw.D.A20260044029

namespace DkLaw.C.B20230148305
open DkLaw

def extRefs_A20250104629_0 : List ExtParaRef := [⟨"§ 6, stk. 1", "A20250104629", "13", 2⟩]
def expectedExtFaults_A20250104629_0 : List ParaFault := []
theorem ext_verified_A20250104629_0 : checkExtParaRefsTo DkLaw.D.A20250104629.law extRefs_A20250104629_0 = expectedExtFaults_A20250104629_0 := by decide +kernel

def extRefs_A20260038129_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260038129", "66 b", 0⟩, ⟨"§ 1, stk. 1", "A20260038129", "66 e", 2⟩, ⟨"§ 1, stk. 2", "A20260038129", "66 f", 0⟩, ⟨"§ 2, stk. 2", "A20260038129", "66 r", 3⟩, ⟨"§ 3", "A20260038129", "19", 2⟩, ⟨"§ 3", "A20260038129", "19", 3⟩, ⟨"§ 5, stk. 1", "A20260038129", "66 e", 2⟩, ⟨"§ 6, stk. 1", "A20260038129", "66 t", 2⟩, ⟨"Indledning (hjemmel)", "A20260038129", "66 k", 1⟩, ⟨"Indledning (hjemmel)", "A20260038129", "66 t", 3⟩]
def expectedExtFaults_A20260038129_0 : List ParaFault := []
theorem ext_verified_A20260038129_0 : checkExtParaRefsTo DkLaw.D.A20260038129.law extRefs_A20260038129_0 = expectedExtFaults_A20260038129_0 := by decide +kernel

def extRefs_A20260044029_0 : List ExtParaRef := [⟨"§ 3", "A20260044029", "15", 5⟩, ⟨"§ 3", "A20260044029", "15", 6⟩]
def expectedExtFaults_A20260044029_0 : List ParaFault := []
theorem ext_verified_A20260044029_0 : checkExtParaRefsTo DkLaw.D.A20260044029.law extRefs_A20260044029_0 = expectedExtFaults_A20260044029_0 := by decide +kernel

end DkLaw.C.B20230148305
