import DkLaw.Basic
import DkLaw.D.A20200040029
import DkLaw.D.A20240014729

namespace DkLaw.C.B20220093405
open DkLaw

def extRefs_A20200040029_0 : List ExtParaRef := [⟨"§ 1", "A20200040029", "9", 0⟩, ⟨"§ 1", "A20200040029", "13", 0⟩]
def expectedExtFaults_A20200040029_0 : List ParaFault := []
theorem ext_verified_A20200040029_0 : checkExtParaRefsTo DkLaw.D.A20200040029.law extRefs_A20200040029_0 = expectedExtFaults_A20200040029_0 := by decide +kernel

def extRefs_A20240014729_0 : List ExtParaRef := [⟨"§ 1", "A20240014729", "25", 1⟩, ⟨"§ 2", "A20240014729", "25", 2⟩, ⟨"Indledning (hjemmel)", "A20240014729", "25", 3⟩]
def expectedExtFaults_A20240014729_0 : List ParaFault := []
theorem ext_verified_A20240014729_0 : checkExtParaRefsTo DkLaw.D.A20240014729.law extRefs_A20240014729_0 = expectedExtFaults_A20240014729_0 := by decide +kernel

end DkLaw.C.B20220093405
