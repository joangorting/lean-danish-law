import DkLaw.Basic
import DkLaw.D.A20130160430
import DkLaw.D.A20200135029

namespace DkLaw.C.B20240013005
open DkLaw

def extRefs_A20130160430_0 : List ExtParaRef := [⟨"§ 6, stk. 2", "A20130160430", "1", 0⟩]
def expectedExtFaults_A20130160430_0 : List ParaFault := []
theorem ext_verified_A20130160430_0 : checkExtParaRefsTo DkLaw.D.A20130160430.law extRefs_A20130160430_0 = expectedExtFaults_A20130160430_0 := by decide +kernel

def extRefs_A20200135029_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20200135029", "45", 5⟩]
def expectedExtFaults_A20200135029_0 : List ParaFault := []
theorem ext_verified_A20200135029_0 : checkExtParaRefsTo DkLaw.D.A20200135029.law extRefs_A20200135029_0 = expectedExtFaults_A20200135029_0 := by decide +kernel

end DkLaw.C.B20240013005
