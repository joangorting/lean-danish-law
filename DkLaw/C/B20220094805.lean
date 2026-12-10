import DkLaw.Basic
import DkLaw.D.A20190155030
import DkLaw.D.A20260079329

namespace DkLaw.C.B20220094805
open DkLaw

def extRefs_A20190155030_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20190155030", "12", 0⟩]
def expectedExtFaults_A20190155030_0 : List ParaFault := []
theorem ext_verified_A20190155030_0 : checkExtParaRefsTo DkLaw.D.A20190155030.law extRefs_A20190155030_0 = expectedExtFaults_A20190155030_0 := by decide +kernel

def extRefs_A20260079329_0 : List ExtParaRef := [⟨"§ 5, stk. 1", "A20260079329", "91", 1⟩]
def expectedExtFaults_A20260079329_0 : List ParaFault := []
theorem ext_verified_A20260079329_0 : checkExtParaRefsTo DkLaw.D.A20260079329.law extRefs_A20260079329_0 = expectedExtFaults_A20260079329_0 := by decide +kernel

end DkLaw.C.B20220094805
