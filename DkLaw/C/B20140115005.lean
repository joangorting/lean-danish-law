import DkLaw.Basic
import DkLaw.D.A20240057229
import DkLaw.D.B20190031205

namespace DkLaw.C.B20140115005
open DkLaw

def extRefs_A20240057229_0 : List ExtParaRef := [⟨"§ 16", "A20240057229", "35", 1⟩, ⟨"Indledning (hjemmel)", "A20240057229", "3", 1⟩, ⟨"Indledning (hjemmel)", "A20240057229", "3", 2⟩]
def expectedExtFaults_A20240057229_0 : List ParaFault := []
theorem ext_verified_A20240057229_0 : checkExtParaRefsTo DkLaw.D.A20240057229.law extRefs_A20240057229_0 = expectedExtFaults_A20240057229_0 := by decide +kernel

def extRefs_B20190031205_0 : List ExtParaRef := [⟨"§ 18", "B20190031205", "21", 1⟩]
def expectedExtFaults_B20190031205_0 : List ParaFault := []
theorem ext_verified_B20190031205_0 : checkExtParaRefsTo DkLaw.D.B20190031205.law extRefs_B20190031205_0 = expectedExtFaults_B20190031205_0 := by decide +kernel

end DkLaw.C.B20140115005
