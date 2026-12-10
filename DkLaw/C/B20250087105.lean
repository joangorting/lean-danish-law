import DkLaw.Basic
import DkLaw.D.A20260036629
import DkLaw.D.A20260044029
import DkLaw.D.A20260062429

namespace DkLaw.C.B20250087105
open DkLaw

def extRefs_A20260036629_0 : List ExtParaRef := [⟨"§ 1", "A20260036629", "8", 1⟩, ⟨"§ 1", "A20260036629", "8", 2⟩, ⟨"§ 1", "A20260036629", "8", 3⟩, ⟨"§ 1", "A20260036629", "8", 4⟩, ⟨"§ 1", "A20260036629", "8", 5⟩, ⟨"§ 5, stk. 1", "A20260036629", "8", 4⟩, ⟨"§ 6, stk. 3", "A20260036629", "11 j", 2⟩, ⟨"§ 6, stk. 3", "A20260036629", "11 k", 2⟩, ⟨"§ 6, stk. 3", "A20260036629", "9", 0⟩, ⟨"§ 6, stk. 3", "A20260036629", "10", 0⟩, ⟨"§ 9, stk. 1", "A20260036629", "12", 1⟩, ⟨"§ 9, stk. 1", "A20260036629", "12", 2⟩, ⟨"§ 10", "A20260036629", "11 j", 2⟩, ⟨"§ 12", "A20260036629", "11 a", 0⟩, ⟨"§ 13", "A20260036629", "11 a", 1⟩, ⟨"Indledning (hjemmel)", "A20260036629", "8", 7⟩, ⟨"Indledning (hjemmel)", "A20260036629", "11 a", 3⟩, ⟨"Indledning (hjemmel)", "A20260036629", "11 j", 3⟩, ⟨"Indledning (hjemmel)", "A20260036629", "14", 5⟩]
def expectedExtFaults_A20260036629_0 : List ParaFault := []
theorem ext_verified_A20260036629_0 : checkExtParaRefsTo DkLaw.D.A20260036629.law extRefs_A20260036629_0 = expectedExtFaults_A20260036629_0 := by decide +kernel

def extRefs_A20260044029_0 : List ExtParaRef := [⟨"§ 12", "A20260044029", "34 d", 0⟩, ⟨"§ 13", "A20260044029", "34 d", 1⟩, ⟨"Indledning (hjemmel)", "A20260044029", "34 a", 6⟩, ⟨"Indledning (hjemmel)", "A20260044029", "34 d", 3⟩]
def expectedExtFaults_A20260044029_0 : List ParaFault := []
theorem ext_verified_A20260044029_0 : checkExtParaRefsTo DkLaw.D.A20260044029.law extRefs_A20260044029_0 = expectedExtFaults_A20260044029_0 := by decide +kernel

def extRefs_A20260062429_0 : List ExtParaRef := [⟨"§ 9, stk. 2", "A20260062429", "14", 0⟩]
def expectedExtFaults_A20260062429_0 : List ParaFault := []
theorem ext_verified_A20260062429_0 : checkExtParaRefsTo DkLaw.D.A20260062429.law extRefs_A20260062429_0 = expectedExtFaults_A20260062429_0 := by decide +kernel

end DkLaw.C.B20250087105
