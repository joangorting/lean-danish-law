import DkLaw.Basic
import DkLaw.D.A20170078629
import DkLaw.D.A20260036629
import DkLaw.D.A20260044029

namespace DkLaw.C.B20090058605
open DkLaw

def extRefs_A20170078629_0 : List ExtParaRef := [⟨"§ 1", "A20170078629", "4", 0⟩]
def expectedExtFaults_A20170078629_0 : List ParaFault := []
theorem ext_verified_A20170078629_0 : checkExtParaRefsTo DkLaw.D.A20170078629.law extRefs_A20170078629_0 = expectedExtFaults_A20170078629_0 := by decide +kernel

def extRefs_A20260036629_0 : List ExtParaRef := [⟨"§ 1", "A20260036629", "30", 8⟩, ⟨"Indledning (hjemmel)", "A20260036629", "30", 9⟩, ⟨"Indledning (hjemmel)", "A20260036629", "58", 2⟩]
def expectedExtFaults_A20260036629_0 : List ParaFault := []
theorem ext_verified_A20260036629_0 : checkExtParaRefsTo DkLaw.D.A20260036629.law extRefs_A20260036629_0 = expectedExtFaults_A20260036629_0 := by decide +kernel

def extRefs_A20260044029_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260044029", "18 b", 2⟩]
def expectedExtFaults_A20260044029_0 : List ParaFault := []
theorem ext_verified_A20260044029_0 : checkExtParaRefsTo DkLaw.D.A20260044029.law extRefs_A20260044029_0 = expectedExtFaults_A20260044029_0 := by decide +kernel

end DkLaw.C.B20090058605
