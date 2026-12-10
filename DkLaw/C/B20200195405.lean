import DkLaw.Basic
import DkLaw.D.A20260036629
import DkLaw.D.A20260044029
import DkLaw.D.A20260065829

namespace DkLaw.C.B20200195405
open DkLaw

def extRefs_A20260036629_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260036629", "39", 0⟩]
def expectedExtFaults_A20260036629_0 : List ParaFault := []
theorem ext_verified_A20260036629_0 : checkExtParaRefsTo DkLaw.D.A20260036629.law extRefs_A20260036629_0 = expectedExtFaults_A20260036629_0 := by decide +kernel

def extRefs_A20260044029_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260044029", "25", 2⟩]
def expectedExtFaults_A20260044029_0 : List ParaFault := []
theorem ext_verified_A20260044029_0 : checkExtParaRefsTo DkLaw.D.A20260044029.law extRefs_A20260044029_0 = expectedExtFaults_A20260044029_0 := by decide +kernel

def extRefs_A20260065829_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260065829", "36", 2⟩]
def expectedExtFaults_A20260065829_0 : List ParaFault := []
theorem ext_verified_A20260065829_0 : checkExtParaRefsTo DkLaw.D.A20260065829.law extRefs_A20260065829_0 = expectedExtFaults_A20260065829_0 := by decide +kernel

end DkLaw.C.B20200195405
