import DkLaw.Basic
import DkLaw.D.A20260045329
import DkLaw.D.A20260079329

namespace DkLaw.C.B20120119005
open DkLaw

def extRefs_A20260045329_0 : List ExtParaRef := [⟨"§ 1", "A20260045329", "28 a", 0⟩]
def expectedExtFaults_A20260045329_0 : List ParaFault := [⟨"§ 1", "A20260045329 § 28 a", "missing_para"⟩]
theorem ext_verified_A20260045329_0 : checkExtParaRefsTo DkLaw.D.A20260045329.law extRefs_A20260045329_0 = expectedExtFaults_A20260045329_0 := by decide +kernel

def extRefs_A20260079329_0 : List ExtParaRef := [⟨"§ 1", "A20260079329", "25 b", 0⟩, ⟨"§ 2", "A20260079329", "11", 0⟩, ⟨"§ 2", "A20260079329", "25 b", 0⟩]
def expectedExtFaults_A20260079329_0 : List ParaFault := []
theorem ext_verified_A20260079329_0 : checkExtParaRefsTo DkLaw.D.A20260079329.law extRefs_A20260079329_0 = expectedExtFaults_A20260079329_0 := by decide +kernel

end DkLaw.C.B20120119005
