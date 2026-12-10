import DkLaw.Basic
import DkLaw.D.A20140045929
import DkLaw.D.A20240061230

namespace DkLaw.C.B20260106605
open DkLaw

def extRefs_A20140045929_0 : List ExtParaRef := [⟨"§ 4", "A20140045929", "3", 0⟩]
def expectedExtFaults_A20140045929_0 : List ParaFault := []
theorem ext_verified_A20140045929_0 : checkExtParaRefsTo DkLaw.D.A20140045929.law extRefs_A20140045929_0 = expectedExtFaults_A20140045929_0 := by decide +kernel

def extRefs_A20240061230_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240061230", "15", 3⟩]
def expectedExtFaults_A20240061230_0 : List ParaFault := []
theorem ext_verified_A20240061230_0 : checkExtParaRefsTo DkLaw.D.A20240061230.law extRefs_A20240061230_0 = expectedExtFaults_A20240061230_0 := by decide +kernel

end DkLaw.C.B20260106605
