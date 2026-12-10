import DkLaw.Basic
import DkLaw.D.A20130028429
import DkLaw.D.A20260066729

namespace DkLaw.C.B20160147905
open DkLaw

def extRefs_A20130028429_0 : List ExtParaRef := [⟨"§ 4", "A20130028429", "4", 0⟩, ⟨"Indledning (hjemmel)", "A20130028429", "3", 1⟩, ⟨"Indledning (hjemmel)", "A20130028429", "3", 2⟩]
def expectedExtFaults_A20130028429_0 : List ParaFault := []
theorem ext_verified_A20130028429_0 : checkExtParaRefsTo DkLaw.D.A20130028429.law extRefs_A20130028429_0 = expectedExtFaults_A20130028429_0 := by decide +kernel

def extRefs_A20260066729_0 : List ExtParaRef := [⟨"§ 7, stk. 1", "A20260066729", "15", 0⟩]
def expectedExtFaults_A20260066729_0 : List ParaFault := []
theorem ext_verified_A20260066729_0 : checkExtParaRefsTo DkLaw.D.A20260066729.law extRefs_A20260066729_0 = expectedExtFaults_A20260066729_0 := by decide +kernel

end DkLaw.C.B20160147905
