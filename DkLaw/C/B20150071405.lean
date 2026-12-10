import DkLaw.Basic
import DkLaw.D.A20260036629
import DkLaw.D.A20260044029

namespace DkLaw.C.B20150071405
open DkLaw

def extRefs_A20260036629_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260036629", "39", 0⟩, ⟨"Indledning (hjemmel)", "A20260036629", "54", 1⟩]
def expectedExtFaults_A20260036629_0 : List ParaFault := []
theorem ext_verified_A20260036629_0 : checkExtParaRefsTo DkLaw.D.A20260036629.law extRefs_A20260036629_0 = expectedExtFaults_A20260036629_0 := by decide +kernel

def extRefs_A20260044029_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260044029", "25", 2⟩, ⟨"Indledning (hjemmel)", "A20260044029", "31", 1⟩]
def expectedExtFaults_A20260044029_0 : List ParaFault := []
theorem ext_verified_A20260044029_0 : checkExtParaRefsTo DkLaw.D.A20260044029.law extRefs_A20260044029_0 = expectedExtFaults_A20260044029_0 := by decide +kernel

end DkLaw.C.B20150071405
