import DkLaw.Basic
import DkLaw.D.A20260036629
import DkLaw.D.A20260038829
import DkLaw.D.A20260044029
import DkLaw.D.A20260065829

namespace DkLaw.C.B20240118005
open DkLaw

def extRefs_A20260036629_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260036629", "54", 3⟩, ⟨"Indledning (hjemmel)", "A20260036629", "57 a", 0⟩]
def expectedExtFaults_A20260036629_0 : List ParaFault := []
theorem ext_verified_A20260036629_0 : checkExtParaRefsTo DkLaw.D.A20260036629.law extRefs_A20260036629_0 = expectedExtFaults_A20260036629_0 := by decide +kernel

def extRefs_A20260038829_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260038829", "26", 3⟩, ⟨"Indledning (hjemmel)", "A20260038829", "30 b", 0⟩]
def expectedExtFaults_A20260038829_0 : List ParaFault := []
theorem ext_verified_A20260038829_0 : checkExtParaRefsTo DkLaw.D.A20260038829.law extRefs_A20260038829_0 = expectedExtFaults_A20260038829_0 := by decide +kernel

def extRefs_A20260044029_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20260044029", "37", 2⟩, ⟨"Indledning (hjemmel)", "A20260044029", "31", 3⟩, ⟨"Indledning (hjemmel)", "A20260044029", "38 b", 0⟩]
def expectedExtFaults_A20260044029_0 : List ParaFault := []
theorem ext_verified_A20260044029_0 : checkExtParaRefsTo DkLaw.D.A20260044029.law extRefs_A20260044029_0 = expectedExtFaults_A20260044029_0 := by decide +kernel

def extRefs_A20260065829_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260065829", "53", 2⟩]
def expectedExtFaults_A20260065829_0 : List ParaFault := []
theorem ext_verified_A20260065829_0 : checkExtParaRefsTo DkLaw.D.A20260065829.law extRefs_A20260065829_0 = expectedExtFaults_A20260065829_0 := by decide +kernel

end DkLaw.C.B20240118005
