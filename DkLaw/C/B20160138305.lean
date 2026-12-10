import DkLaw.Basic
import DkLaw.D.A20230069229
import DkLaw.D.A20240057229

namespace DkLaw.C.B20160138305
open DkLaw

def extRefs_A20230069229_0 : List ExtParaRef := [⟨"§ 1", "A20230069229", "36", 0⟩]
def expectedExtFaults_A20230069229_0 : List ParaFault := []
theorem ext_verified_A20230069229_0 : checkExtParaRefsTo DkLaw.D.A20230069229.law extRefs_A20230069229_0 = expectedExtFaults_A20230069229_0 := by decide +kernel

def extRefs_A20240057229_0 : List ExtParaRef := [⟨"§ 5", "A20240057229", "5 u", 0⟩, ⟨"§ 5", "A20240057229", "19", 0⟩, ⟨"§ 5", "A20240057229", "35", 0⟩, ⟨"Indledning (hjemmel)", "A20240057229", "3", 1⟩, ⟨"Indledning (hjemmel)", "A20240057229", "3", 3⟩]
def expectedExtFaults_A20240057229_0 : List ParaFault := []
theorem ext_verified_A20240057229_0 : checkExtParaRefsTo DkLaw.D.A20240057229.law extRefs_A20240057229_0 = expectedExtFaults_A20240057229_0 := by decide +kernel

end DkLaw.C.B20160138305
