import DkLaw.Basic
import DkLaw.D.A20130068029
import DkLaw.D.A20240005329

namespace DkLaw.C.B20130070205
open DkLaw

def extRefs_A20130068029_0 : List ExtParaRef := [⟨"§ 6", "A20130068029", "4", 2⟩, ⟨"Indledning (hjemmel)", "A20130068029", "4 c", 2⟩, ⟨"Indledning (hjemmel)", "A20130068029", "8", 3⟩]
def expectedExtFaults_A20130068029_0 : List ParaFault := []
theorem ext_verified_A20130068029_0 : checkExtParaRefsTo DkLaw.D.A20130068029.law extRefs_A20130068029_0 = expectedExtFaults_A20130068029_0 := by decide +kernel

def extRefs_A20240005329_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20240005329", "13", 1⟩]
def expectedExtFaults_A20240005329_0 : List ParaFault := []
theorem ext_verified_A20240005329_0 : checkExtParaRefsTo DkLaw.D.A20240005329.law extRefs_A20240005329_0 = expectedExtFaults_A20240005329_0 := by decide +kernel

end DkLaw.C.B20130070205
