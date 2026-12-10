import DkLaw.Basic
import DkLaw.D.A20060066729
import DkLaw.D.A20070019829

namespace DkLaw.C.B20100029405
open DkLaw

def extRefs_A20060066729_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20060066729", "2", 0⟩]
def expectedExtFaults_A20060066729_0 : List ParaFault := []
theorem ext_verified_A20060066729_0 : checkExtParaRefsTo DkLaw.D.A20060066729.law extRefs_A20060066729_0 = expectedExtFaults_A20060066729_0 := by decide +kernel

def extRefs_A20070019829_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20070019829", "8", 0⟩]
def expectedExtFaults_A20070019829_0 : List ParaFault := []
theorem ext_verified_A20070019829_0 : checkExtParaRefsTo DkLaw.D.A20070019829.law extRefs_A20070019829_0 = expectedExtFaults_A20070019829_0 := by decide +kernel

end DkLaw.C.B20100029405
