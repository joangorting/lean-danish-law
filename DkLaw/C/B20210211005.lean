import DkLaw.Basic
import DkLaw.D.A20120010129
import DkLaw.D.A20260036629
import DkLaw.D.A20260044029

namespace DkLaw.C.B20210211005
open DkLaw

def extRefs_A20120010129_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20120010129", "2", 1⟩, ⟨"§ 3, stk. 1", "A20120010129", "3", 0⟩, ⟨"Indledning (hjemmel)", "A20120010129", "9", 0⟩]
def expectedExtFaults_A20120010129_0 : List ParaFault := []
theorem ext_verified_A20120010129_0 : checkExtParaRefsTo DkLaw.D.A20120010129.law extRefs_A20120010129_0 = expectedExtFaults_A20120010129_0 := by decide +kernel

def extRefs_A20260036629_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260036629", "42", 2⟩, ⟨"Indledning (hjemmel)", "A20260036629", "42", 4⟩]
def expectedExtFaults_A20260036629_0 : List ParaFault := []
theorem ext_verified_A20260036629_0 : checkExtParaRefsTo DkLaw.D.A20260036629.law extRefs_A20260036629_0 = expectedExtFaults_A20260036629_0 := by decide +kernel

def extRefs_A20260044029_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260044029", "26", 2⟩, ⟨"Indledning (hjemmel)", "A20260044029", "26", 5⟩]
def expectedExtFaults_A20260044029_0 : List ParaFault := []
theorem ext_verified_A20260044029_0 : checkExtParaRefsTo DkLaw.D.A20260044029.law extRefs_A20260044029_0 = expectedExtFaults_A20260044029_0 := by decide +kernel

end DkLaw.C.B20210211005
